// Indicative mapping; replace with real ATC cloud-readiness results later.
const { PLAYBOOKS } = require('./fix-agent/playbooks')

const RULE_LEVEL = Object.freeze({
  S4_DIRECT_STANDARD_TABLE_WRITE: 'D',
  EXEC_SQL_KERNEL: 'D',
  DYNAMIC_CODE: 'D',
  S4_FI_LINEITEM_TABLE: 'C',
  S4_FI_CO_TOTALS_TABLE: 'C',
  S4_MATERIAL_DOCUMENT: 'C',
  S4_STOCK_TABLE_READ: 'C',
  S4_SD_STATUS_TABLES: 'C',
  S4_BUSINESS_PARTNER: 'C',
  S4_CREDIT_MANAGEMENT: 'C',
  S4_MATERIAL_LEDGER: 'C',
  UNRELEASED_API: 'C',
  DIRECT_LFA1_UPDATE: 'D',
  CLASSIC_LIST_OUTPUT: 'B',
  MATNR_LENGTH: 'B',
  DIRECT_STANDARD_TABLE_UPDATE: 'D',
  NATIVE_SQL_OR_KERNEL_CALL: 'D',
  DYNAMIC_CODE_GENERATION: 'D',
  S4_CHANGED_TABLE_READ: 'C',
  SELECT_IN_LOOP: 'C',
  DYNAMIC_SQL_CONCAT: 'C',
  HARDCODED_CREDENTIAL: 'C',
  SELECT_STAR: 'B',
  FOR_ALL_ENTRIES_NO_CHECK: 'B',
  NESTED_LOOP_SAME_TABLE: 'B',
  CLASSIC_DYNPRO_OR_BDC: 'B',
  MISSING_AUTHORITY_CHECK: 'B',
  DYNAMIC_FILE_PATH: 'B',
  MISSING_SY_SUBRC_CHECK: 'B',
  OBSOLETE_STATEMENT: 'B'
})

const LEVEL_RANK = { A: 0, B: 1, C: 2, D: 3 }
const LEVEL_CRIT = { A: 3, B: 3, C: 2, D: 1 }

function gradeObject(findings) {
  let level = 'A'
  for (const finding of Array.isArray(findings) ? findings : []) {
    const rule = finding?.ruleCode || finding?.rule
    const isScannerRule = Object.hasOwn(PLAYBOOKS, rule)
    if (!isScannerRule && finding?.category !== 'CLEAN_CORE') continue
    const ruleLevel = Object.hasOwn(RULE_LEVEL, rule) ? RULE_LEVEL[rule] : isScannerRule ? 'B' : 'C'
    if (LEVEL_RANK[ruleLevel] > LEVEL_RANK[level]) level = ruleLevel
  }
  return { level, crit: LEVEL_CRIT[level] }
}

module.exports = { RULE_LEVEL, gradeObject }
