require('tsx/cjs')

const cds = require('@sap/cds')
const crypto = require('node:crypto')
const fs = require('node:fs/promises')
const path = require('node:path')
const { MockSapClient } = require('../src/shared/mock-sap-client.ts')
const SOURCES = require('./shared/mock-sources')
const { recalcObjectGrade } = require('./shared/recalculate-object-grade')
const splitLines = s => String(s ?? '').replace(/\r\n/g, '\n').split('\n')
const { resolveFindingRange } = require('./shared/finding-locations')
const { calculateFixConfidence } = require('./shared/fix-confidence')
const { CLASSIC_LIST_OUTPUT_SUGGESTION } = require('./shared/abap-scanner')
const { PLAYBOOKS, STRATEGY } = require('./shared/fix-agent/playbooks')
const {
  hasRealCodeChange,
  NO_CHANGE_SCORE_DETAILS,
  NO_CHANGE_REASON,
  NO_CHANGE_NOTICE
} = require('../app/assessment/webapp/control/FixResultUtils')

function parseFixSubmission(text) {
  const source = String(text ?? '')
  const candidate = source.replace(/^\uFEFF/, '').trim()
  if (!candidate.startsWith('{') && !candidate.startsWith('[')) {
    return { format: 'abap', source }
  }

  let result
  try {
    result = JSON.parse(candidate)
  } catch (error) {
    throw new Error(`Invalid JSON fix result: ${error.message}`)
  }
  if (!result || typeof result !== 'object' || Array.isArray(result)) {
    throw new Error('JSON fix result must be an object')
  }

  if (typeof result.action !== 'string' && typeof result.recommendedAction === 'string') {
    result.action = result.recommendedAction
  }
  if (typeof result.risk !== 'string') result.risk = 'Not assessed'
  if (typeof result.verified !== 'string' && typeof result.verification === 'string') result.verified = result.verification
  if (typeof result.verified !== 'string') result.verified = 'Not run'
  if (typeof result.change !== 'string' && typeof result.whatChanged === 'string') result.change = result.whatChanged
  if (typeof result.change !== 'string') result.change = 'Not assessed'
  if (typeof result.assumed !== 'string' && typeof result.assumptions === 'string') result.assumed = result.assumptions
  if (typeof result.assumed !== 'string') result.assumed = 'Not assessed'
  if (typeof result.recommendation !== 'string') result.recommendation = 'Not assessed'

  for (const field of ['action', 'risk', 'verified', 'change', 'assumed', 'recommendation']) {
    if (typeof result[field] !== 'string') {
      throw new Error(`JSON fix result field "${field}" must be a string`)
    }
  }
  if (!Array.isArray(result.edits)) {
    throw new Error('JSON fix result field "edits" must be an array')
  }
  result.edits.forEach((edit, index) => {
    if (!edit || typeof edit !== 'object' || Array.isArray(edit) ||
      typeof edit.find !== 'string' || typeof edit.replace !== 'string') {
      throw new Error(`Edit ${index + 1} must contain string "find" and "replace" fields`)
    }
  })

  const normalized = {
    format: 'json',
    action: result.action,
    risk: result.risk,
    verified: result.verified,
    change: result.change,
    assumed: result.assumed,
    recommendation: result.recommendation,
    edits: result.edits
  }
  if (Object.hasOwn(result, 'program')) normalized.program = result.program
  if (Object.hasOwn(result, 'line')) normalized.line = result.line
  for (const field of ['programPurpose', 'outcome', 'retirementEvidence', 'ownerQuestions']) {
    if (typeof result[field] === 'string') normalized[field] = result[field]
  }
  if (typeof result.confidence === 'string') normalized.confidence = result.confidence
  if (typeof result.confidenceReason === 'string') normalized.confidenceReason = result.confidenceReason
  if (typeof result.recommendedAction === 'string') normalized.recommendedAction = result.recommendedAction
  return normalized
}

function validateFixIdentity(submission, finding) {
  if (submission.format !== 'json' || typeof submission.program !== 'string' ||
      !submission.program.trim() || !/^\d+$/.test(String(submission.line ?? '')) ||
      !Number.isSafeInteger(Number(submission.line)) || Number(submission.line) < 1) {
    throw new Error('Fix result must be JSON containing the program and line of the selected finding')
  }
  if (submission.program.trim().toUpperCase() !== String(finding.object_name || '').trim().toUpperCase() ||
      Number(submission.line) !== Number(finding.line)) {
    throw new Error(`Fix result identity does not match selected finding ${finding.object_name}:${finding.line}`)
  }
}

function applyFixEdits(originalSource, edits) {
  const source = String(originalSource ?? '')
  const normalizedSource = source.replace(/\r\n/g, '\n')
  const rawOffsets = new Array(normalizedSource.length + 1)
  let rawOffset = 0
  let normalizedOffset = 0
  rawOffsets[0] = 0
  while (rawOffset < source.length) {
    rawOffset += source[rawOffset] === '\r' && source[rawOffset + 1] === '\n' ? 2 : 1
    rawOffsets[++normalizedOffset] = rawOffset
  }
  const newline = source.includes('\r\n') ? '\r\n' : '\n'
  const locatedEdits = edits.map((edit, index) => {
    const find = edit.find.replace(/\r\n/g, '\n')
    const replacement = edit.replace.replace(/\r\n/g, '\n').replace(/\n/g, newline)
    if (!find) throw new Error(`Edit ${index + 1} has an empty "find" value`)

    const matches = []
    let offset = 0
    while (true) {
      const position = normalizedSource.indexOf(find, offset)
      if (position < 0) break
      matches.push(position)
      offset = position + 1
    }
    if (matches.length !== 1) {
      throw new Error(`Edit ${index + 1} "find" matched ${matches.length} times; expected exactly once`)
    }
    const start = matches[0]
    const end = start + find.length
    return {
      index,
      start,
      end,
      rawStart: rawOffsets[start],
      rawEnd: rawOffsets[end],
      replacement
    }
  })

  const inSourceOrder = [...locatedEdits].sort((a, b) => a.start - b.start)
  for (let index = 1; index < inSourceOrder.length; index++) {
    const previous = inSourceOrder[index - 1]
    const current = inSourceOrder[index]
    if (current.start < previous.end) {
      throw new Error(`Edit ${current.index + 1} overlaps edit ${previous.index + 1}`)
    }
  }

  let program = source
  for (const edit of [...locatedEdits].sort((a, b) => b.start - a.start)) {
    program = program.slice(0, edit.rawStart) + edit.replacement + program.slice(edit.rawEnd)
  }
  return program
}

function buildJsonFix(submission, originalSource) {
  const outcome = resolveOutcome(
    submission.outcome,
    submission.recommendedAction || submission.action
  )
  const isRetirementCandidate = outcome === 'RETIRE_CANDIDATE'
  if (isRetirementCandidate && submission.edits.length) {
    throw new Error('A retirement candidate must not include code edits')
  }
  const code = !isRetirementCandidate && submission.edits.length
    ? applyFixEdits(originalSource, submission.edits)
    : ''
  const section = submission.edits.length
    ? buildChangedSection(originalSource, submission.edits)
    : { code: '', lineNumbers: [], changedLines: [], diff: '' }
  return {
    code,
    proposedCodeSection: section.code,
    proposedCodeLineNumbers: JSON.stringify(section.lineNumbers),
    proposedCodeDiff: section.diff,
    changedLines: JSON.stringify(section.changedLines),
    aiAction: isRetirementCandidate
      ? 'RETIRE_CANDIDATE'
      : submission.recommendedAction || submission.action,
    outcome,
    programPurpose: submission.programPurpose || '',
    retirementEvidence: submission.retirementEvidence || '',
    ownerQuestions: submission.ownerQuestions || '',
    aiRisk: submission.risk,
    aiVerified: submission.verified,
    aiChange: submission.change,
    aiAssumed: submission.assumed,
    aiRecommendation: submission.recommendation
  }
}

function splitPatchLines(text) {
  const lines = String(text ?? '').replace(/\r\n/g, '\n').split('\n')
  if (lines[lines.length - 1] === '') lines.pop()
  return lines
}

function buildChangedSection(originalSource, edits) {
  const normalizedSource = String(originalSource ?? '').replace(/\r\n/g, '\n')
  const sourceLines = splitPatchLines(normalizedSource)
  const sections = []
  const diffs = []
  const orderedEdits = edits.map((edit, index) => {
    const find = edit.find.replace(/\r\n/g, '\n')
    const offset = normalizedSource.indexOf(find)
    if (offset < 0) throw new Error(`Edit ${index + 1} was not found in original source`)
    return {
      offset,
      startLine: normalizedSource.slice(0, offset).split('\n').length,
      oldLines: splitPatchLines(find),
      newLines: splitPatchLines(edit.replace)
    }
  }).sort((left, right) => left.offset - right.offset)

  let lineDelta = 0
  for (const edit of orderedEdits) {
    const beforeStart = Math.max(0, edit.startLine - 11)
    const before = sourceLines.slice(beforeStart, edit.startLine - 1)
    const afterStart = edit.startLine - 1 + edit.oldLines.length
    const after = sourceLines.slice(afterStart, afterStart + 10)
    let prefix = 0
    while (prefix < edit.oldLines.length &&
      prefix < edit.newLines.length &&
      edit.oldLines[prefix] === edit.newLines[prefix]) {
      prefix++
    }
    let suffix = 0
    while (suffix < edit.oldLines.length - prefix &&
      suffix < edit.newLines.length - prefix &&
      edit.oldLines[edit.oldLines.length - 1 - suffix] ===
        edit.newLines[edit.newLines.length - 1 - suffix]) {
      suffix++
    }
    const diffLines = [
      `@@ -${beforeStart + 1},${before.length + edit.oldLines.length + after.length} ` +
        `+${beforeStart + 1 + lineDelta},${before.length + edit.newLines.length + after.length} @@`
    ]
    before.forEach(line => diffLines.push(` ${line}`))
    edit.oldLines.slice(0, prefix).forEach(line => diffLines.push(` ${line}`))
    edit.oldLines.slice(prefix, edit.oldLines.length - suffix).forEach(line => diffLines.push(`-${line}`))
    edit.newLines.slice(prefix, edit.newLines.length - suffix).forEach(line => diffLines.push(`+${line}`))
    edit.oldLines.slice(edit.oldLines.length - suffix).forEach(line => diffLines.push(` ${line}`))
    after.forEach(line => diffLines.push(` ${line}`))
    diffs.push(diffLines.join('\n'))
    lineDelta += edit.newLines.length - edit.oldLines.length

    const sectionLines = before.slice()
    const lineNumbers = before.map((_, index) => beforeStart + index + 1)
    const changedLines = []
    edit.newLines.forEach((line, index) => {
      sectionLines.push(line)
      lineNumbers.push(index < edit.oldLines.length ? edit.startLine + index : null)
      if (index >= prefix && index < edit.newLines.length - suffix) {
        changedLines.push({
          line: sectionLines.length,
          type: index < edit.oldLines.length - suffix ? 'changed' : 'added'
        })
      }
    })
    after.forEach((line, index) => {
      sectionLines.push(line)
      lineNumbers.push(afterStart + index + 1)
    })
    if (sections.length) {
      sections.push({ code: '...', lineNumbers: [null], changedLines: [] })
    }
    sections.push({ code: sectionLines.join('\n'), lineNumbers, changedLines })
  }

  let lineOffset = 0
  const changedLines = []
  sections.forEach(section => {
    section.changedLines.forEach(change => {
      changedLines.push({ line: change.line + lineOffset, type: change.type })
    })
    lineOffset += section.lineNumbers.length
  })
  return {
    code: sections.map(section => section.code).join('\n'),
    lineNumbers: sections.flatMap(section => section.lineNumbers),
    diff: diffs.join('\n'),
    changedLines
  }
}

function fixErrorPath(ID) {
  const id = String(ID ?? '')
  if (!/^[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}$/i.test(id)) {
    throw new Error('Finding ID is not a UUID; cannot resolve fix error path')
  }
  return path.resolve(process.cwd(), '.s4-fix', 'results', `${id}.error.txt`)
}

async function writeFixError(ID, message) {
  const errorPath = fixErrorPath(ID)
  await fs.mkdir(path.dirname(errorPath), { recursive: true })
  await fs.writeFile(errorPath, `${message}\n`, 'utf8')
}

function formatFixError(raw) {
  const text = String(raw ?? '').trim()
  if (!text) return ''

  let payload
  try {
    payload = JSON.parse(text)
  } catch (error) {
    if (!(error instanceof SyntaxError)) throw error
    return text
  }
  const details = payload?.error
  if (typeof details?.message !== 'string') return text
  const message = details.message
  const code = details.code == null ? '' : String(details.code)
  return code ? `HTTP ${code}: ${message}` : message
}

async function readFixError(ID) {
  try {
    return formatFixError(await fs.readFile(fixErrorPath(ID), 'utf8'))
  } catch (error) {
    if (error.code === 'ENOENT') return ''
    throw error
  }
}

async function rejectFix(req, ID, status, message, recordCorrelatedError) {
  try {
    await writeFixError(ID, `HTTP ${status}: ${message}`)
  } catch (error) {
    console.error(`Failed to write fix error file for ${ID}:`, error)
    message = `${message} (also failed to write .error.txt: ${error.message})`
  }
  if (recordCorrelatedError) {
    try {
      await recordCorrelatedError(message)
    } catch (error) {
      console.error(`Failed to store correlated fix error for ${ID}:`, error)
      message = `${message} (also failed to store correlated error: ${error.message})`
    }
  }
  return req.error(status, message)
}

function parseReport(text, originalSource) {
  const source = String(text ?? '').replace(/\r\n/g, '\n')
  const lines = source.split('\n')
  const reportIndex = lines.findIndex(line => /^\s*"\s*-+\s*AI FIX REPORT/im.test(line))
  const reportLines = reportIndex >= 0 ? lines.slice(reportIndex) : []
  let code = (reportIndex >= 0 ? lines.slice(0, reportIndex) : lines).join('\n').trimEnd()
  const values = {}
  for (const line of reportLines) {
    const match = line.match(/^\s*"\s*(Action|Finding|Change|Risk|Verified|Assumed|Program purpose|Outcome|Retirement evidence|Owner questions)\s*:\s*(.*)$/i)
    if (!match) continue
    values[match[1].toLowerCase()] = match[2].trim()
  }
  const recommendation = lines.find(line => /^\s*"\s*RECOMMENDATION\s*:/i.test(line))
  const action = values.action || ''
  if (/^(?:RETIRE|MANUAL REVIEW)$/i.test(action) && originalSource !== undefined) {
    const originalComments = new Map()
    for (const line of splitLines(originalSource)) {
      if (!/^\s*"/.test(line) && !/^\*/.test(line)) continue
      originalComments.set(line, (originalComments.get(line) || 0) + 1)
    }
    code = splitLines(code).filter(line => {
      if (!/^\s*"/.test(line) && !/^\*/.test(line)) return true
      const count = originalComments.get(line) || 0
      if (!count) return false
      originalComments.set(line, count - 1)
      return true
    }).join('\n').trimEnd()
  } else if (/^(?:FIX CODE|REPLACE WITH API)$/i.test(action)) {
    code = splitLines(code)
      .filter(line => !/^\s*"\s*(?:RECOMMENDATION|CHECK BEFORE RETIRING)\s*:/i.test(line))
      .join('\n')
      .trimEnd()
  }
  return {
    code,
    aiAction: action,
    outcome: resolveOutcome(values.outcome, action),
    programPurpose: values['program purpose'] || '',
    retirementEvidence: values['retirement evidence'] || '',
    ownerQuestions: values['owner questions'] || '',
    aiRisk: values.risk || '',
    aiVerified: values.verified || '',
    aiChange: values.change || '',
    aiAssumed: values.assumed || '',
    aiRecommendation: recommendation
      ? recommendation.replace(/^\s*"\s*RECOMMENDATION\s*:\s*/i, '').trim()
      : ''
  }
}

function selectsAny(req, fieldNames) {
  const columns = req?.query?.SELECT?.columns
  if (!Array.isArray(columns) || columns.length === 0) return true
  return columns.some(column =>
    column === '*' || column.ref?.[0] === '*' || fieldNames.has(column.ref?.at(-1))
  )
}

// Mock agent, used only when FIX_MODE=mock
function mockFixAgent({ rule, line, source }) {
  const fixes = {
    OBSOLETE_STATEMENT: l => l.replace(/MOVE\s+(.+?)\s+TO\s+(.+?)\./i, '$2 = $1.'),
    SELECT_STAR:        l => l.replace('*', 'matnr, mtart, matkl'),
    NO_AUTH_CHECK:      l => `AUTHORITY-CHECK OBJECT 'M_MATE_WRK' ID 'ACTVT' FIELD '03'.\nIF sy-subrc <> 0.\n  MESSAGE e000(zmm).\nENDIF.\n${l}`,
    DIRECT_LFA1_UPDATE: l => `" S/4: use Business Partner API (CVI) instead of direct LFA1 update\n" ${l}`,
    MATNR_LENGTH:       l => l.replace(/\bc\b.*?\./i, 'matnr.'),
    SELECT_STAR_NO_WHERE: l => {
      const sourceLine = l.toLowerCase()
      if (sourceLine.includes('from bseg')) {
        return "SELECT belnr, dmbtr FROM bseg WHERE bukrs = '1000' AND gjahr = '2026' INTO CORRESPONDING FIELDS OF TABLE @lt_bseg."
      }
      if (sourceLine.includes('from ekko')) {
        return "SELECT ebeln FROM ekko WHERE bukrs = '1000' INTO CORRESPONDING FIELDS OF TABLE @lt_ekko."
      }
      return l
    },
    SELECT_IN_LOOP: l => 'SELECT ebeln, matnr FROM ekpo FOR ALL ENTRIES IN @lt_ekko WHERE ebeln = @lt_ekko-ebeln INTO TABLE @DATA(lt_ekpo).',
    DIRECT_STANDARD_TABLE_READ: l => {
      const sourceLine = l.toLowerCase()
      if (sourceLine.includes('from bseg')) {
        return "SELECT JournalEntry, AmountInCompanyCodeCurrency FROM i_journalentryitem WHERE CompanyCode = '1000' INTO TABLE @DATA(lt_items)."
      }
      if (sourceLine.includes('from usr02')) {
        return 'SELECT SINGLE userid FROM i_user INTO @DATA(ls_usr) WHERE userid = @p_uname.'
      }
      return l
    },
    DIRECT_STANDARD_TABLE_UPDATE: l => l,
    MISSING_AUTHORITY_CHECK: l => "AUTHORITY-CHECK OBJECT 'V_KONH_VKO' ID 'ACTVT' FIELD '02'.\nIF sy-subrc <> 0.\n  MESSAGE 'No authorization' TYPE 'E'.\nENDIF.\nUPDATE konp SET kbetr = p_price WHERE knumh = p_knumh.",
    COMMIT_WITHOUT_CHECK: l => "COMMIT WORK AND WAIT.\nIF sy-subrc <> 0.\n  MESSAGE 'Commit failed' TYPE 'E'.\nENDIF.",
    HARDCODED_CREDENTIAL: l => 'DATA lv_pass TYPE string.',
    UNRELEASED_FUNCTION_MODULE: l => "CALL FUNCTION 'ZHR_READ_INFOTYPE_WRAPPER'",
    SENSITIVE_DATA_OUTPUT: l => l.includes('lv_pass')
      ? "WRITE: / 'Payroll credentials loaded'."
      : l.includes('ls_usr-bname')
        ? 'WRITE: / ls_usr-bname.'
        : l
  }
  const lines = splitLines(source)
  if (!Object.prototype.hasOwnProperty.call(fixes, rule)) return source
  if (lines[line - 1] === undefined) return source + `\n" mock agent: line ${line} not found, no change`
  lines[line - 1] = (fixes[rule] || (l => l))(lines[line - 1])
  return lines.join('\n')
}

// HTTP agent, used only when FIX_AGENT_URL is set
// Request: { objectName, rule, message, line, source }  Response: { fixedSource }
async function callFixAgent(payload) {
  const url = process.env.FIX_AGENT_URL
  if (!url) return mockFixAgent(payload)
  const headers = { 'Content-Type': 'application/json' }
  if (process.env.FIX_AGENT_KEY) headers.Authorization = `Bearer ${process.env.FIX_AGENT_KEY}`
  const safeUrl = new URL(url)
  safeUrl.username = ''
  safeUrl.password = ''
  safeUrl.search = ''
  safeUrl.hash = ''
  let res
  try {
    res = await fetch(url, { method: 'POST', headers, body: JSON.stringify(payload) })
  } catch (error) {
    const reason = error.cause?.message || error.message
    const message = `POST ${safeUrl.href} failed (no HTTP response): ${reason}`
    console.error(message)
    throw new Error(message, { cause: error })
  }
  if (!res.ok) {
    const message = `POST ${safeUrl.href} failed: HTTP ${res.status} ${res.statusText}`
    console.error(message)
    throw new Error(message)
  }
  const data = await res.json()
  if (!data.fixedSource) throw new Error('agent response has no fixedSource')
  return data.fixedSource
}

function resolveOutcome(outcome, action) {
  const values = [outcome, action].map(value => String(value || '').trim().toUpperCase())
  return values.some(value => value === 'RETIRE' || value === 'RETIRE_CANDIDATE')
    ? 'RETIRE_CANDIDATE'
    : String(outcome || '').trim()
}

const NO_CODE_ACTIONS = ['MANUAL_FIX_ONLY', 'REVIEW_REQUIRED', 'MANUAL_REVIEW', 'RETIRE', 'RETIRE_CANDIDATE']
const CODE_ACTIONS = ['FIX_CODE', 'REPLACE_WITH_API']

// Only a real code change may become proposedCode; anything else leaves it empty.
function finalizeProposal(parsed, originalSource) {
  const action = String(parsed.aiAction || '').trim().toUpperCase().replace(/[\s-]+/g, '_')
  const outcome = String(parsed.outcome || '').trim().toUpperCase()
  const noCodeOutcome = NO_CODE_ACTIONS.includes(action) ||
    (!CODE_ACTIONS.includes(action) && NO_CODE_ACTIONS.includes(outcome))
  if (!noCodeOutcome && hasRealCodeChange(originalSource, parsed.code)) return parsed
  const cleared = {
    ...parsed,
    code: '',
    proposedCodeSection: '',
    proposedCodeLineNumbers: '[]',
    proposedCodeDiff: '',
    changedLines: '[]'
  }
  if (noCodeOutcome) return cleared
  return {
    ...cleared,
    aiAction: 'MANUAL_FIX_ONLY',
    outcome: 'MANUAL_FIX_ONLY',
    aiChange: 'No code change was produced.',
    aiRecommendation: String(parsed.aiRecommendation || '').trim() || 'No code change was produced.'
  }
}

function normalizeRetirementResult(parsed) {
  const outcome = resolveOutcome(parsed.outcome, parsed.aiAction)
  if (outcome !== 'RETIRE_CANDIDATE') return { ...parsed, outcome }
  return {
    ...parsed,
    aiAction: 'RETIRE_CANDIDATE',
    outcome,
    code: '',
    proposedCodeSection: '',
    proposedCodeLineNumbers: '[]',
    proposedCodeDiff: '',
    changedLines: '[]'
  }
}

function isOwnerConfirmation(user, ownerName) {
  const owner = String(ownerName || '').trim().toLocaleLowerCase()
  const identities = [
    typeof user === 'string' ? user : user?.id,
    user?.attr?.ownerName,
    user?.attr?.name,
    user?.attr?.email
  ].map(value => String(value || '').trim().toLocaleLowerCase())
  return Boolean(owner && identities.some(identity => identity && identity === owner))
}

function normalizeAssessment(finding, proposedCode) {
  const code = String(proposedCode || '')
  const rule = String(finding?.rule || '').toUpperCase()
  const message = String(finding?.message || '')
  const legacyAction = String(finding?.aiAction || '').trim().toUpperCase()
  const outcome = resolveOutcome(finding?.outcome, legacyAction)
  const verified = String(finding?.aiVerified || '').trim()
  const directStandardWrite = rule === 'DIRECT_STANDARD_TABLE_UPDATE' ||
    rule === 'S4_DIRECT_STANDARD_TABLE_WRITE' ||
    /\b(?:INSERT|UPDATE|DELETE|MODIFY)\b[\s\S]*\b(?:TABLE\s+)?(?:T77INT|LFA1|KONP|EDP21|LSHR|ANEA|ANLC)\b/i.test(code) ||
    /\b(?:INSERT|UPDATE|DELETE|MODIFY)\b[\s\S]*(?:standard table|direct database)/i.test(message)

  const syntaxPassed = /\bsyntax\s+(?:check\s+)?passed\b/i.test(verified) ||
    /\bsyntax\s+ok\b/i.test(verified)
  const atcResolved = /(?:ATC\s+re-run\b.*\bfinding\s+resolved\b|ATC\s+resolved|finding\s+resolved\b)/i.test(verified)
  let confidence
  let reason

  if (directStandardWrite) {
    confidence = 'LOW'
    reason = verified
      ? `Direct modification of a standard SAP table cannot be given HIGH confidence; verification was: ${verified}.`
      : 'Direct modification of a standard SAP table cannot be given HIGH confidence and verification did not run.'
  } else if (!verified) {
    confidence = 'LOW'
    reason = 'Verification did not run because no syntax check or ATC re-run result was provided.'
  } else if (!syntaxPassed || !atcResolved) {
    confidence = 'LOW'
    reason = `Verification failed or was incomplete: ${verified}`
  } else {
    confidence = 'HIGH'
    reason = 'Syntax check passed and the ATC re-run resolved the finding.'
  }

  let recommendedAction = outcome === 'RETIRE_CANDIDATE'
    ? 'RETIRE_CANDIDATE'
    : directStandardWrite
    ? 'MANUAL_FIX_ONLY'
    : legacyAction === 'MANUAL_FIX_ONLY' || legacyAction === 'MANUAL REVIEW' || legacyAction === 'RETIRE'
      ? 'MANUAL_FIX_ONLY'
    : !verified || !syntaxPassed || !atcResolved
      ? 'REVIEW_REQUIRED'
      : 'AUTO_FIX'

  let fallbackRecommendation
  if (directStandardWrite) {
    fallbackRecommendation =
      'Use a released standard API/BAPI or released application class for this standard-table change; no safe direct-table auto-fix exists.'
  } else if (rule === 'CLASSIC_LIST_OUTPUT') {
    fallbackRecommendation =
      String(finding?.suggestedFix || '').trim() || CLASSIC_LIST_OUTPUT_SUGGESTION
  } else if (!code) {
    fallbackRecommendation = 'Review the finding and determine the next action.'
  } else if (!verified) {
    fallbackRecommendation = 'Verification did not run; review the proposed code before approving.'
  } else {
    fallbackRecommendation = 'Review the verification result and proposed code before approving.'
  }
  const storedRecommendation = String(finding?.aiRecommendation || '').trim()
  const recommendation = !code && /\breview\b[^.]*\bproposed code\b[^.]*\bapprov/i.test(storedRecommendation)
    ? fallbackRecommendation
    : storedRecommendation || fallbackRecommendation

  const risk = String(finding?.aiRisk || '').trim() || 'Not assessed'
  const whatChanged = String(finding?.aiChange || '').trim() || 'Not assessed'
  const assumptions = String(finding?.aiAssumed || '').trim() || 'Not assessed'

  return {
    confidence,
    confidenceReason: reason.endsWith('.') ? reason : `${reason}.`,
    outcome,
    recommendedAction,
    risk,
    whatChanged,
    verification: verified || 'Not run',
    assumptions,
    recommendation
  }
}

module.exports = function () {
  const client = new MockSapClient()
  const { Finding, MockObject } = cds.entities('assessment.mock')

  // Serve the sample programs; fall back to the original client for anything else
  const originalGetSource = client.getSource.bind(client)
  client.getSource = async name =>
    SOURCES[name] ? { source: SOURCES[name] } : originalGetSource(name)

  this.on('getSource', async req => {
    const version = await client.getSource(req.data.objectName)
    return version.source
  })

  this.after('READ', 'Finding', async (rows, req) => {
    const list = Array.isArray(rows) ? rows : [rows]
    for (const finding of list.filter(Boolean)) {
      finding.testMode = !process.env.FIX_AGENT_URL && process.env.FIX_MODE === 'mock'
    }
    const aiRequested = selectsAny(req, new Set([
      'aiAction', 'aiRisk', 'aiVerified', 'aiChange', 'aiAssumed', 'aiRecommendation',
      'aiRiskCrit', 'aiConfidence', 'aiConfidenceCrit', 'aiConfidenceReason',
      'proposedCode', 'proposedCodeSection', 'proposedCodeLineNumbers',
      'proposedCodeDiff', 'changedLines', 'proposedCodeNotice',
      'fixResultStatus', 'fixResultReason',
      'fixNextAction', 'fixResultTag', 'sourceCode', 'problemCode',
      'programPurpose', 'outcome', 'retirementEvidence', 'ownerQuestions'
    ]))
    const scoreRequested = selectsAny(req, new Set([
      'fixScore',
      'fixScoreBand',
      'fixScoreDetails',
      'fixScoreCrit'
    ]))
    const sourceRequested = scoreRequested || aiRequested ||
      selectsAny(req, new Set(['currentCode', 'sourceCode', 'problemCode']))
    const rangeRequested = scoreRequested ||
      selectsAny(req, new Set(['line', 'endLine', 'replacesFrom', 'replacesTo']))
    if (!sourceRequested && !rangeRequested) return
    const findings = list.filter(Boolean)
    const unresolved = findings.filter(finding => {
      const validLine = Number.isInteger(Number(finding.line)) && Number(finding.line) > 0
      const hasStatement = finding.statement || finding.problemCode
      const hasObjectName = finding.object_name || finding.object?.name
      return (sourceRequested && !hasObjectName) ||
        (rangeRequested && !validLine && (!hasStatement || !hasObjectName)) ||
        (aiRequested && ['proposedCode', 'aiAction'].some(field => finding[field] === undefined)) ||
        (scoreRequested && [
          'proposedCode', 'rule', 'line', 'endLine', 'problemCode'
        ].some(field => finding[field] === undefined))
    })
    if (unresolved.length) {
      const IDs = unresolved.map(finding => finding.ID).filter(Boolean)
      const lookup = IDs.length
        ? await SELECT.from(Finding)
          .columns(
            'ID',
            'object_name',
            'statement',
            'problemCode',
            'proposedCode',
            'aiAction',
            'aiRisk',
            'aiVerified',
            'aiChange',
            'aiAssumed',
            'aiRecommendation',
            'programPurpose',
            'outcome',
            'retirementEvidence',
            'ownerQuestions',
            'rule',
            'line',
            'endLine'
          )
          .where({ ID: { in: IDs } })
        : []
      const byID = new Map(lookup.map(finding => [finding.ID, finding]))
      for (const finding of unresolved) {
        const stored = byID.get(finding.ID)
        if (stored) {
          finding.object_name ||= stored.object_name
          finding.statement ||= stored.statement
          for (const field of [
            'problemCode', 'proposedCode', 'aiAction', 'aiRisk', 'aiVerified',
            'aiChange', 'aiAssumed', 'aiRecommendation', 'programPurpose', 'outcome',
            'retirementEvidence', 'ownerQuestions', 'rule', 'line', 'endLine'
          ]) {
            if (finding[field] === undefined) finding[field] = stored[field]
          }
        }
      }
    }
    const sourcesNeeded = findings.filter(finding =>
      sourceRequested || !Number.isInteger(Number(finding.line)) || Number(finding.line) < 1
    )
    const objectNames = [...new Set(sourcesNeeded
      .map(finding => finding.object_name || finding.object?.name)
      .filter(Boolean))]
    const sources = new Map(await Promise.all(objectNames.map(async objectName => {
      const { source } = await client.getSource(objectName)
      return [objectName, source]
    })))

    for (const finding of findings) {
      const objectName = finding.object_name || finding.object?.name
      const source = objectName ? sources.get(objectName) : undefined
      const validLine = Number.isInteger(Number(finding.line)) && Number(finding.line) > 0
      if (sourceRequested && source === undefined) {
        throw new Error(`Finding ${finding.ID || '(unknown)'} has no program name for source lookup`)
      }
      if (source !== undefined) {
        finding.currentCode = source
        finding.sourceCode = source
      }
      const hasProposal = typeof finding.proposedCode === 'string' && finding.proposedCode.trim() !== ''
      const unchangedStored = source !== undefined && hasProposal &&
        !hasRealCodeChange(source, finding.proposedCode)
      if (aiRequested) {
        const assessment = normalizeAssessment(finding, finding.proposedCode)
        const risk = assessment.risk.split(/\s+/)[0].toUpperCase()
        const action = assessment.recommendedAction
        const outcome = resolveOutcome(finding.outcome, finding.aiAction) || 'NOT ASSESSED'
        const proposedCode = String(finding.proposedCode || '').trim()
        const actionText = `${finding.aiAction || ''} ${finding.aiChange || ''}`.toUpperCase()
        const hasNoProposedCode = !proposedCode
        const retirementCandidate = outcome === 'RETIRE_CANDIDATE'
        const manualNoCode = unchangedStored || (hasNoProposedCode &&
          (action === 'MANUAL_FIX_ONLY' ||
            actionText.includes('NOT FIXED, NEEDS MANUAL WORK') ||
            actionText.includes('MANUAL_FIX_ONLY')))
        const noChangeProposed = !retirementCandidate && (unchangedStored ||
          (hasNoProposedCode && (manualNoCode || finding.status === 'FIX PROPOSED')))
        const recommendation = String(assessment.recommendation || '').trim()
        const manualNextStep = recommendation && recommendation.toUpperCase() !== 'NOT ASSESSED'
          ? recommendation
          : 'No code change was produced. Review the finding and make the required code change manually.'
        finding.programPurpose = String(finding.programPurpose || '').trim() ||
          'Not provided by the assessment.'
        finding.outcome = outcome
        finding.retirementEvidence = retirementCandidate
          ? String(finding.retirementEvidence || '').trim() ||
            (assessment.whatChanged !== 'Not assessed'
              ? assessment.whatChanged
              : 'No code-based evidence was provided.')
          : finding.retirementEvidence || ''
        finding.ownerQuestions = retirementCandidate
          ? String(finding.ownerQuestions || '').trim() ||
            (String(finding.aiRecommendation || '').trim() &&
              String(finding.aiRecommendation).trim() !== 'Not assessed'
              ? String(finding.aiRecommendation).trim()
              : 'Confirm the report is no longer required; provide SCMON/UPL usage, the job list, and the last-run date.')
          : finding.ownerQuestions || ''
        finding.fixResultStatus = retirementCandidate
          ? 'RETIRE_CANDIDATE'
          : noChangeProposed
            ? 'NOT FIXED, NEEDS MANUAL WORK (MOCK ONLY)'
            : actionText.includes('FIXED, NEEDS REVIEW')
              ? 'FIXED, NEEDS REVIEW (MOCK ONLY)'
              : manualNoCode
                ? 'NOT FIXED, NEEDS MANUAL WORK (MOCK ONLY)'
                : proposedCode
                  ? 'NEEDS REVIEW'
                  : 'NO PROPOSED CODE'
        finding.fixResultReason = !retirementCandidate && noChangeProposed
          ? NO_CHANGE_REASON
          : !retirementCandidate && hasNoProposedCode
            ? assessment.whatChanged
            : ''
        finding.fixNextAction = !retirementCandidate && noChangeProposed
          ? manualNextStep
          : !retirementCandidate && hasNoProposedCode
            ? assessment.recommendation
            : ''
        finding.fixResultTag = 'MOCK ONLY: verified against the mock catalogue, not a real SAP system'
        finding.proposedCodeNotice = retirementCandidate
          ? null
          : noChangeProposed
            ? NO_CHANGE_NOTICE
            : hasNoProposedCode
            ? `No proposed code. Reason: ${finding.fixResultReason} Next action: ${finding.fixNextAction}`
            : null
        finding.aiRiskCrit = risk === 'HIGH' ? 1 : risk === 'MEDIUM' ? 2 : risk === 'LOW' ? 3 : 0
        finding.aiConfidence = assessment.confidence
        finding.aiConfidenceCrit = assessment.confidence === 'HIGH' ? 3 :
          assessment.confidence === 'MEDIUM' ? 2 : 1
        finding.aiConfidenceReason = assessment.confidenceReason
        finding.aiRecommendedAction = noChangeProposed
          ? 'MANUAL_FIX_ONLY'
          : assessment.recommendedAction
        finding.aiRisk = assessment.risk
        finding.aiVerified = assessment.verification
        finding.aiChange = assessment.whatChanged
        finding.aiAssumed = assessment.assumptions
        finding.aiRecommendation = noChangeProposed
          ? manualNextStep
          : assessment.recommendation
      }
      if (!rangeRequested) continue
      if (!validLine && source === undefined) {
        throw new Error(`Finding ${finding.ID || '(unknown)'} has no program name for line lookup`)
      }
      const range = resolveFindingRange(finding, source)
      finding.line = range.line
      finding.endLine = range.endLine
      const replacesFrom = Number(finding.replacesFrom)
      const replacesTo = Number(finding.replacesTo)
      finding.replacesFrom = Number.isInteger(replacesFrom) && replacesFrom > 0
        ? replacesFrom
        : range.line
      finding.replacesTo = Number.isInteger(replacesTo) && replacesTo >= finding.replacesFrom
        ? replacesTo
        : Math.max(finding.replacesFrom, range.endLine)
      if (source !== undefined) {
        finding.problemCode = splitLines(source)
          .slice(range.line - 1, range.endLine)
          .join('\n')
      }
      if (scoreRequested) {
        if (unchangedStored) {
          finding.fixScore = null
          finding.fixScoreBand = null
          finding.fixScoreDetails = NO_CHANGE_SCORE_DETAILS
          finding.fixScoreCrit = null
        } else if (hasProposal) {
          const result = calculateFixConfidence(
            finding,
            source,
            finding.proposedCode
          )
          finding.fixScore = result.score
          finding.fixScoreBand = result.band
          finding.fixScoreDetails = result.details
          finding.fixScoreCrit =
            result.band === 'HIGH' ? 3 :
              result.band === 'MEDIUM' ? 2 :
                1
        } else {
          finding.fixScore = null
          finding.fixScoreBand = null
          finding.fixScoreDetails = null
          finding.fixScoreCrit = null
        }
      }
    }
  })
  this.after('READ', 'MockObject', async rows => {
    const list = Array.isArray(rows) ? rows : [rows]
    const names = [...new Set(list.map(row => row?.name).filter(Boolean))]
    if (!names.length) return

    const grouped = await SELECT.from(Finding)
      .columns('object_name', 'category', {
        func: 'count',
        args: [{ ref: ['ID'] }],
        as: 'findingCount'
      })
      .where({ object_name: { in: names } })
      .groupBy('object_name', 'category')
    const countsByObject = new Map(names.map(name => [name, {
      coreCount: 0,
      atcCount: 0,
      perfCount: 0,
      secCount: 0
    }]))
    const countFieldByCategory = {
      CLEAN_CORE: 'coreCount',
      ATC: 'atcCount',
      PERFORMANCE: 'perfCount',
      SECURITY: 'secCount'
    }

    for (const row of grouped) {
      const counts = countsByObject.get(row.object_name)
      if (!counts) continue
      const count = Number(row.findingCount) || 0
      const countField = countFieldByCategory[row.category]
      if (countField) counts[countField] += count
    }

    for (const object of list) {
      const counts = countsByObject.get(object?.name)
      if (!counts) continue
      object.coreCount = counts.coreCount
      object.atcCount = counts.atcCount
      object.perfCount = counts.perfCount
      object.secCount = counts.secCount
    }
  })

  const keyOf = req => {
    const key = req.params?.at(-1)
    return key?.ID ?? key?.name ?? key
  }
  const fixRequestIdFromRequest = req => {
    const requestId = String(req.headers?.['x-fix-request-id'] || '')
    return /^[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}$/i.test(requestId)
      ? requestId
      : null
  }
  const rejectCurrentFix = (req, ID, status, message, requestId) =>
    rejectFix(req, ID, status, message, requestId
      ? errorMessage => UPDATE(Finding, ID).with({
        fixErrorRequestId: requestId,
        fixErrorAt: new Date().toISOString(),
        fixErrorMessage: errorMessage
      })
      : null)
  const requestFix = async (finding, req) => {
    const requestId = fixRequestIdFromRequest(req) || crypto.randomUUID()
    const requestedAt = new Date(Number(req.headers?.['x-fix-request-started-at']))
    const requestStartedAt = Number.isNaN(requestedAt.getTime())
      ? new Date().toISOString()
      : requestedAt.toISOString()
    const playbook = PLAYBOOKS[finding.rule]
    const unchangedProposal = !playbook || finding.rule === 'S4_DIRECT_STANDARD_TABLE_WRITE'
    const manual = unchangedProposal || playbook?.strategy === STRATEGY.MANUAL
    const recommendation = manual
      ? playbook
        ? finding.rule === 'S4_DIRECT_STANDARD_TABLE_WRITE'
          ? 'Keep the source unchanged; confirm the released replacement for this standard-table write with the application owner before changing code.'
          : `${playbook.change} ${playbook.replacement} Effort: ${playbook.effort}`
        : `No fix-agent playbook is registered for ${finding.rule}. Keep the source unchanged and ask the object owner to confirm an approved replacement before changing it.`
      : null
    const manualChange = playbook?.change ||
      `No automated change was made because no playbook is registered for ${finding.rule}.`
    const assessment = manual ? normalizeAssessment({
      ...finding,
      outcome: 'REVIEW_REQUIRED',
      aiAction: unchangedProposal ? 'MANUAL_FIX_ONLY' : 'REVIEW_REQUIRED',
      aiRisk: playbook?.severity || 'MEDIUM',
      aiVerified: 'Not run',
      aiChange: manualChange,
      aiAssumed: unchangedProposal ? 'No code change is proposed.' : 'Not assessed',
      aiRecommendation: recommendation
    }, '') : null
    await fs.rm(fixErrorPath(finding.ID), { force: true })
    await UPDATE(Finding, finding.ID).with({
      status: manual ? 'FIX PROPOSED' : 'FIX REQUESTED',
      fixRequestId: requestId,
      fixRequestStartedAt: requestStartedAt,
      fixResultRequestId: manual ? requestId : null,
      fixResultDeliveredAt: manual ? new Date().toISOString() : null,
      fixErrorRequestId: null,
      fixErrorAt: null,
      fixErrorMessage: null,
      proposedCode: unchangedProposal ? '' : null,
      proposedCodeSection: null,
      proposedCodeLineNumbers: null,
      proposedCodeDiff: null,
      changedLines: null,
      aiAction: unchangedProposal ? 'MANUAL_FIX_ONLY' : manual ? 'REVIEW_REQUIRED' : null,
      aiRisk: assessment?.risk ?? null,
      aiVerified: assessment?.verification ?? null,
      aiChange: assessment?.whatChanged ?? null,
      aiAssumed: assessment?.assumptions ?? null,
      aiRecommendation: recommendation,
      aiConfidence: assessment?.confidence ?? null,
      aiConfidenceReason: assessment?.confidenceReason ?? null,
      aiRecommendedAction: assessment?.recommendedAction ?? null,
      programPurpose: null,
      outcome: manual ? 'REVIEW_REQUIRED' : null,
      retirementEvidence: null,
      ownerQuestions: null
    })
    if (manual) {
      await recalcObjectGrade(finding.object_name, cds.tx(req))
      return 'Review required'
    }
    if (process.env.FIX_AGENT_URL || process.env.FIX_MODE === 'mock') {
      const source = (await client.getSource(finding.object_name)).source
      const fixed = await callFixAgent({
        objectName: finding.object_name,
        rule: finding.rule,
        message: finding.message,
        line: finding.line,
        source
      })
      const directStandard = finding.rule === 'DIRECT_STANDARD_TABLE_UPDATE'
      const mockAssessment = normalizeAssessment({
        ...finding,
        aiAction: directStandard ? 'MANUAL_FIX_ONLY' : 'REVIEW_REQUIRED',
        aiRisk: directStandard ? 'HIGH' : 'MEDIUM',
        aiVerified: 'Verification did not run',
        aiChange: directStandard
          ? 'No safe standard-table update was substituted.'
          : 'The mock agent applied the rule-specific code change.',
        aiAssumed: 'Not assessed',
        aiRecommendation: directStandard
          ? 'Use a released standard API/BAPI or released application class; no safe direct-table auto-fix exists.'
          : 'Verification did not run; review the proposed code before approving.'
      }, fixed)
      const proposedFix = hasRealCodeChange(source, fixed) ? fixed : ''
      await UPDATE(Finding, finding.ID).with({
        status: 'FIX PROPOSED',
        fixResultRequestId: requestId,
        fixResultDeliveredAt: new Date().toISOString(),
        proposedCode: proposedFix,
        aiAction: mockAssessment.recommendedAction,
        aiRisk: mockAssessment.risk,
        aiVerified: mockAssessment.verification,
        aiChange: mockAssessment.whatChanged,
        aiAssumed: mockAssessment.assumptions,
        aiRecommendation: mockAssessment.recommendation,
        aiConfidence: mockAssessment.confidence,
        aiConfidenceReason: mockAssessment.confidenceReason,
        aiRecommendedAction: mockAssessment.recommendedAction
      })
      await recalcObjectGrade(finding.object_name, cds.tx(req))
      return 'Fix proposed'
    }
    await recalcObjectGrade(finding.object_name, cds.tx(req))
    return 'Fix requested, waiting for the Copilot agent'
  }

  this.on('fix', 'Finding', async req => {
    const ID = keyOf(req)
    const finding = await SELECT.one.from(Finding).where({ ID })
    if (!finding) return req.error(404, 'Finding not found')
    try {
      return await requestFix(finding, req)
    } catch (e) {
      return rejectCurrentFix(
        req,
        ID,
        502,
        `Fix agent failed: ${e.message}`,
        fixRequestIdFromRequest(req)
      )
    }
  })

  this.on('fixAll', 'MockObject', async req => {
    const objectName = keyOf(req)
    if (!objectName) return req.error(400, 'Object not found')
    const findings = await SELECT.from(Finding).where({
      object_name: objectName,
      status: { in: ['OPEN', 'REJECTED'] }
    })
    const failures = []
    for (const finding of findings) {
      try {
        await requestFix(finding, req)
      } catch (e) {
        failures.push(e.message)
      }
    }
    if (failures.length) return req.error(502, `${failures.length} fix request(s) failed: ${failures.join('; ')}`)
    return `${findings.length} fixes requested`
  })

  this.on('getFixError', async req => {
    try {
      return await readFixError(req.data.ID)
    } catch (error) {
      return req.error(500, `Unable to read fix delivery error: ${error.message}`)
    }
  })

  // Accepts a JSON edit result identifying the selected program and finding line
  this.on('submitFix', async req => {
    const { ID, fixedSource } = req.data
    let f
    try {
      f = await SELECT.one.from(Finding).where({ ID })
    } catch (error) {
      return rejectFix(req, ID, 500, `Unable to read finding: ${error.message}`)
    }
    if (!f) return rejectFix(req, ID, 404, 'Finding not found')
    if (typeof fixedSource !== 'string' || !fixedSource.trim()) {
      return rejectCurrentFix(req, ID, 400, 'fixedSource is empty', f.fixRequestId)
    }

    let submission
    try {
      submission = parseFixSubmission(fixedSource)
      validateFixIdentity(submission, f)
    } catch (error) {
      return rejectCurrentFix(req, ID, 400, error.message, f.fixRequestId)
    }

    let parsed
    let proposalSource = ''
    if (submission.format === 'json') {
      let originalSource = ''
      if (submission.edits.length) {
        try {
          originalSource = (await client.getSource(f.object_name)).source
        } catch (error) {
          return rejectCurrentFix(req, ID, 502, `Unable to read original source: ${error.message}`, f.fixRequestId)
        }
        if (typeof originalSource !== 'string') {
          return rejectCurrentFix(req, ID, 502, 'Unable to read original source: source is not text', f.fixRequestId)
        }
      }
      try {
        parsed = buildJsonFix(submission, originalSource)
        proposalSource = originalSource
      } catch (error) {
        return rejectCurrentFix(req, ID, 400, error.message, f.fixRequestId)
      }
    } else {
      try {
        parsed = parseReport(submission.source)
        if (parsed.code.trim() || /^(?:RETIRE|RETIRE_CANDIDATE|MANUAL REVIEW)$/i.test(parsed.aiAction)) {
          const originalSource = (await client.getSource(f.object_name)).source
          if (typeof originalSource !== 'string') {
            return rejectCurrentFix(req, ID, 502, 'Unable to read original source: source is not text', f.fixRequestId)
          }
          parsed = parseReport(submission.source, originalSource)
          proposalSource = originalSource
        }
      } catch (error) {
        return rejectCurrentFix(req, ID, 502, `Unable to process fix result: ${error.message}`, f.fixRequestId)
      }
    }
    parsed = normalizeRetirementResult(finalizeProposal(parsed, proposalSource))
    try {
      const assessmentFinding = {
        ...f,
        outcome: parsed.outcome,
        aiAction: parsed.aiAction,
        aiRisk: parsed.aiRisk,
        aiVerified: parsed.aiVerified,
        aiChange: parsed.aiChange,
        aiAssumed: parsed.aiAssumed,
        aiRecommendation: parsed.aiRecommendation
      }
      const assessment = normalizeAssessment(assessmentFinding, parsed.code)
      await UPDATE(Finding, ID).with({
        status: 'FIX PROPOSED',
        fixResultRequestId: f.fixRequestId,
        fixResultDeliveredAt: new Date().toISOString(),
        fixErrorRequestId: null,
        fixErrorAt: null,
        fixErrorMessage: null,
        proposedCode: parsed.code,
        proposedCodeSection: parsed.proposedCodeSection || '',
        proposedCodeLineNumbers: parsed.proposedCodeLineNumbers || '[]',
        proposedCodeDiff: parsed.proposedCodeDiff || '',
        changedLines: parsed.changedLines || '[]',
        aiAction: parsed.aiAction,
        aiRisk: parsed.aiRisk,
        aiVerified: parsed.aiVerified,
        aiChange: parsed.aiChange,
        aiAssumed: parsed.aiAssumed,
        aiRecommendation: assessment.recommendation,
        aiConfidence: assessment.confidence,
        aiConfidenceReason: assessment.confidenceReason,
        aiRecommendedAction: assessment.recommendedAction,
        programPurpose: parsed.programPurpose || '',
        outcome: parsed.outcome || '',
        retirementEvidence: parsed.retirementEvidence || '',
        ownerQuestions: parsed.ownerQuestions || ''
      })
    } catch (error) {
      return rejectCurrentFix(req, ID, 500, `Unable to store fix result: ${error.message}`, f.fixRequestId)
    }
    try {
      await fs.rm(fixErrorPath(ID), { force: true })
    } catch (error) {
      console.error(`Failed to clear fix error file for ${ID}:`, error)
    }
    await recalcObjectGrade(f.object_name, cds.tx(req))
    return 'Fix received'
  })

  this.on('approveFix', 'Finding', async req => {
    const ID = keyOf(req)
    const f = await SELECT.one.from(Finding).where({ ID })
    if (!f) return req.error(404, 'Finding not found')
    if (resolveOutcome(f.outcome, f.aiAction) === 'RETIRE_CANDIDATE') {
      const object = await SELECT.one.from(MockObject)
        .columns('ownerName')
        .where({ name: f.object_name })
      if (!isOwnerConfirmation(req.user, object?.ownerName)) {
        return req.error(403, object?.ownerName
          ? `Only the configured owner (${object.ownerName}) can confirm retirement.`
          : 'No owner is configured for this program; retirement cannot be confirmed.')
      }
      if (f.status !== 'FIX PROPOSED') return req.error(400, 'Run the fix first')
      const comment = String(req.data.comment || '').trim()
      await UPDATE(Finding, ID).with({
        status: 'RETIREMENT CONFIRMED',
        decisionComment: [
          `Owner confirmed, retire (${req.user.id}).`,
          comment
        ].filter(Boolean).join('\n')
      })
      await recalcObjectGrade(f.object_name, cds.tx(req))
      return 'Owner confirmed retirement. No code was changed or deleted.'
    }
    if (!req.user.is('Admin')) {
      const object = await SELECT.one.from(MockObject).columns('ownerName').where({ name: f.object_name })
      const message = "Your role doesn't have access to fix the code directly. Please contact the object owner."
      return req.error(403, object?.ownerName ? `${message}\nObject owner: ${object.ownerName}` : message)
    }
    if (f?.status !== 'FIX PROPOSED') return req.error(400, 'Run the fix first')

    const objectName = f.object_name
    const proposedCode = f.proposedCode
    const currentSource = (await client.getSource(objectName)).source
    if (!hasRealCodeChange(currentSource, proposedCode)) {
      return req.error(400, NO_CHANGE_NOTICE)
    }

    const { ObjectVersion } = cds.entities('assessment.mock')
    const latest = await SELECT.one.from(ObjectVersion)
      .where({ objectName })
      .orderBy('versionNo desc')
    const currentVersion = latest?.versionNo || 1
    const comment = req.data.comment || ''
    const nextVersion = currentVersion + 1
    const sourceHash = crypto.createHash('sha256').update(proposedCode).digest('hex')

    await INSERT.into(ObjectVersion).entries({
      objectName,
      versionNo: nextVersion,
      source: proposedCode,
      sourceHash,
      changedBy: 'COPILOT',
      reason: f.message,
      createdAt: new Date().toISOString()
    })
    await UPDATE(MockObject).where({ name: objectName }).with({ currentVersion: nextVersion })
    await UPDATE(Finding, ID).with({ status: 'APPROVED', decisionComment: comment })
    await recalcObjectGrade(objectName, cds.tx(req))
    return 'Approved'
  })

  this.on('rejectFix', 'Finding', async req => {
    const ID = keyOf(req)
    const finding = await SELECT.one.from(Finding).columns('object_name').where({ ID })
    await UPDATE(Finding, ID).with({
      status: 'REJECTED',
      decisionComment: req.data.comment || '',
      proposedCode: null,
      proposedCodeSection: null,
      proposedCodeLineNumbers: null,
      proposedCodeDiff: null,
      changedLines: null,
      aiAction: null,
      aiRisk: null,
      aiVerified: null,
      aiChange: null,
      aiAssumed: null,
      aiRecommendation: null,
      aiConfidence: null,
      aiConfidenceReason: null,
      aiRecommendedAction: null,
      programPurpose: null,
      outcome: null,
      retirementEvidence: null,
      ownerQuestions: null
    })
    if (finding?.object_name) {
      await recalcObjectGrade(finding.object_name, cds.tx(req))
    }
    return 'Rejected'
  })

  this.on('refreshFinding', 'Finding', async req => {
    const ID = keyOf(req)
    const finding = await SELECT.one.from(Finding).where({ ID })
    if (!finding) return req.error(404, 'Finding not found')
    return 'Refreshed'
  })
}

module.exports.parseReport = parseReport
module.exports.parseFixSubmission = parseFixSubmission
module.exports.validateFixIdentity = validateFixIdentity
module.exports.applyFixEdits = applyFixEdits
module.exports.finalizeProposal = finalizeProposal
module.exports.buildJsonFix = buildJsonFix
module.exports.buildChangedSection = buildChangedSection
module.exports.normalizeAssessment = normalizeAssessment
module.exports.resolveOutcome = resolveOutcome
module.exports.normalizeRetirementResult = normalizeRetirementResult
module.exports.isOwnerConfirmation = isOwnerConfirmation
module.exports.formatFixError = formatFixError
module.exports.mockFixAgent = mockFixAgent