'use strict';
/**
 * Rule-based ABAP scanner (NOT SAP ATC).
 *   scanProgram(source, name, { isMain, resolveInclude, maxPerRule })
 *   -> [{ category, ruleCode, severity, line, message, codeSnippet, replacement, effort, strategy, include }]
 * Comments and string literals are ignored when matching. Line numbers are the
 * first line of the statement and match the original source exactly.
 */
const { PLAYBOOKS, TABLE_RULES } = require('./fix-agent/playbooks');

const INTERNAL = /^(LT_|GT_|IT_|T_|I_|WA_|LS_|GS_|ITAB|<)/;
const LOOP_OPEN = /^(LOOP|DO|WHILE)\b/;
const LOOP_CLOSE = /^(ENDLOOP|ENDDO|ENDWHILE)\b/;
const GUI = /CALL FUNCTION\s+'(GUI_UPLOAD|GUI_DOWNLOAD|WS_UPLOAD|WS_DOWNLOAD|UPLOAD|DOWNLOAD)'/;
const ALV = /CALL FUNCTION\s+'REUSE_ALV_\w+'/;
const MATNR18 = /\b\w*MATNR\w*\b.*\b(?:TYPE C LENGTH 18\b|\(18\)|C\(18\))/;
const WRITE_RX = [/^UPDATE\s+(\w+)\s+(?:SET|FROM)\b/, /^DELETE\s+FROM\s+(\w+)/,
  /^INSERT\s+(?:INTO\s+)?(\w+)\s+(?:FROM|VALUES)\b/, /^MODIFY\s+(\w+)\s+FROM\b/];
const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');

/** Split source into statements. Yields {line, raw, masked}. */
function* statements(lines) {
  let buf = [], start = null;
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    if (line[0] === '*') continue;
    let out = '', q = null;
    for (const ch of line) {
      if (q) { out += ch; if (ch === q) q = null; continue; }
      if (ch === "'" || ch === '`' || ch === '|') { q = ch; out += ch; continue; }
      if (ch === '"') break;
      out += ch;
    }
    if (!out.trim()) continue;
    if (start === null) start = i + 1;
    buf.push(out);
    const masked = buf.join(' ').replace(/'[^']*'|`[^`]*`|\|[^|]*\|/g, "''");
    if (masked.trimEnd().endsWith('.')) {
      yield { line: start, raw: buf.map((x) => x.trim()).join(' '), masked: masked.replace(/\s+/g, ' ').trim() };
      buf = []; start = null;
    }
  }
}

function scanProgram(source, name, opts = {}) {
  const { isMain = true, resolveInclude = null, maxPerRule = 25, _depth = 0, _seen = new Set() } = opts;
  const lines = String(source).split(/\r?\n/);
  const out = [];
  const counts = {};

  const add = (rule, line, snippet, extra = {}) => {
    counts[rule] = (counts[rule] || 0) + 1;
    if (counts[rule] > maxPerRule) return;
    const p = PLAYBOOKS[rule];
    out.push({
      category: p.category, ruleCode: rule, severity: extra.severity || p.severity, line,
      message: (extra.message || p.change), codeSnippet: String(snippet).slice(0, 200),
      replacement: p.replacement, effort: p.effort, strategy: p.strategy, include: extra.include || null
    });
  };

  let depth = 0, seenSelect = false, seenAuth = false, writeFirst = null, writeCount = 0;
  const recent = [];

  for (const { line, raw, masked } of statements(lines)) {
    const up = masked.toUpperCase();
    const first = up.split(' ')[0].replace(/[.:,]+$/, '');
    if (LOOP_CLOSE.test(up)) depth = Math.max(0, depth - 1);

    // INCLUDE resolution (scan included source, report include name)
    const inc = /^INCLUDE\s+([\w/<>=]+)\s*\.$/.exec(up);
    if (inc && resolveInclude && _depth < 5 && !_seen.has(inc[1])) {
      const src = resolveInclude(inc[1]);
      if (src != null) {
        _seen.add(inc[1]);
        for (const f of scanProgram(src, inc[1], { isMain: false, resolveInclude, maxPerRule, _depth: _depth + 1, _seen })) {
          counts[f.ruleCode] = (counts[f.ruleCode] || 0) + 1;
          if (counts[f.ruleCode] <= maxPerRule) out.push({ ...f, include: f.include || inc[1] });
        }
      }
    }

    if (first === 'SELECT') {
      seenSelect = true;
      if (/^SELECT (SINGLE )?\* /.test(up)) add('SELECT_STAR', line, raw);
      if (depth > 0 && !up.includes('ENDSELECT')) add('SELECT_IN_LOOP', line, raw);
      const m = /FOR ALL ENTRIES IN\s+(\S+)/.exec(up);
      if (m) {
        const drv = esc(m[1].replace(/\.$/, ''));
        const re = new RegExp(drv + '.*(IS NOT INITIAL|IS INITIAL)|LINES\\s*\\(\\s*' + drv);
        if (!recent.slice(-15).some((r) => re.test(r))) add('FAE_NO_EMPTY_CHECK', line, raw);
      }
      const tabs = new Set([...up.matchAll(/\b(?:FROM|JOIN)\s+(\w+)/g)].map((x) => x[1]));
      for (const tab of tabs) {
        const rule = TABLE_RULES[tab];
        if (rule) add(rule, line, 'SELECT from ' + tab + ': ' + raw);
      }
    }

    for (const rx of WRITE_RX) {
      const m = rx.exec(up);
      if (!m) continue;
      const tab = m[1];
      const internal = /\b(INDEX|TRANSPORTING|INTO TABLE|ASSIGNING|LINES OF)\b/.test(up);
      if (!/^[ZY]/.test(tab) && !INTERNAL.test(tab) && !internal) {
        if (TABLE_RULES[tab]) add('S4_DIRECT_STANDARD_TABLE_WRITE', line, raw.slice(0, 120),
          { message: 'Direct write to standard table ' + tab + '. ' + PLAYBOOKS.S4_DIRECT_STANDARD_TABLE_WRITE.change });
        else if (/^[A-Z][A-Z0-9_]{2,15}$/.test(tab) && (first === 'UPDATE' || first === 'DELETE'))
          add('S4_DIRECT_STANDARD_TABLE_WRITE', line, raw.slice(0, 120),
            { severity: 'MEDIUM', message: 'Probable direct write to a standard table (' + tab + '). ' + PLAYBOOKS.S4_DIRECT_STANDARD_TABLE_WRITE.change });
      }
      break;
    }

    if (['WRITE', 'ULINE', 'SKIP', 'NEW-LINE'].includes(first)) { writeCount++; if (writeFirst === null) writeFirst = line; }
    if (up.startsWith('CALL TRANSACTION') || up.includes('BDC_INSERT') || up.includes('BDC_DYNPRO') || up.includes("'BDC_OPEN_GROUP'")) add('CALL_TRANSACTION_BDC', line, raw);
    if (up.startsWith('EXEC SQL') || up.startsWith("CALL '") || up.startsWith('SYSTEM-CALL')) add('EXEC_SQL_KERNEL', line, raw);
    if (/^(INSERT REPORT|GENERATE SUBROUTINE|GENERATE REPORT|DELETE REPORT)/.test(up)) add('DYNAMIC_CODE', line, raw);
    const rawUp = raw.toUpperCase().replace(/"/g, "'");
    if (GUI.test(rawUp)) add('GUI_FUNCTION', line, raw);
    if (ALV.test(rawUp)) add('OBSOLETE_ALV_FM', line, raw);
    if (up.startsWith('OPEN DATASET') && !/^OPEN DATASET\s+'/.test(raw.toUpperCase()) && !up.split('FOR')[0].includes("''")) add('DYNAMIC_FILE_PATH', line, raw);
    const ru = raw.toUpperCase();
    if (/\b(PASSWORD|PASSWD|PWD|PASSW)\w*\s*=\s*'[^']+'/.test(ru) || /\b(PASSWORD|PASSWD|PWD)\w*\s+(TYPE|LIKE)\s+\w+\s+VALUE\s+'[^']+'/.test(ru)) add('HARDCODED_CREDENTIAL', line, raw);
    if (/\bOCCURS\b/.test(up) || /^(TABLES[ :]|MOVE |COMPUTE )/.test(up)) add('OBSOLETE_STATEMENT', line, raw);
    if (/^(DATA|PARAMETERS|STATICS|CONSTANTS|TYPES)/.test(up)) {
      for (const part of raw.split(',')) if (MATNR18.test(part.toUpperCase())) { add('MATNR_LENGTH_18', line, part.trim()); break; }
    }
    if (first === 'AUTHORITY-CHECK') seenAuth = true;
    if (LOOP_OPEN.test(up)) depth++;
    recent.push(up);
  }
  if (writeFirst !== null) add('CLASSIC_LIST_OUTPUT', writeFirst, writeCount + ' WRITE/list statements');
  if (isMain && _depth === 0 && seenSelect && !seenAuth) add('MISSING_AUTHORITY_CHECK', 1, 'no AUTHORITY-CHECK found in this program');
  return out;
}

const CLASSIC_LIST_OUTPUT_SUGGESTION = 'Classic WRITE list output is not available in ABAP Cloud. First check whether the report is still used: if it is no longer needed, recommend retiring it instead of rewriting it. Do not retire it solely because it uses WRITE; confirm usage with the owner, and otherwise replace the output with ALV (CL_SALV_TABLE) or a CDS view / RAP service.';

module.exports = { scanProgram, statements, CLASSIC_LIST_OUTPUT_SUGGESTION };
