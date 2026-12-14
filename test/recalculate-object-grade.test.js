const assert = require('node:assert/strict')
const test = require('node:test')
const { calculateObjectGrade } = require('../srv/shared/recalculate-object-grade')
const { gradeObject } = require('../srv/shared/clean-core-levels')

test('empty objects have Clean status and Clean Core level A', () => {
  assert.deepEqual(calculateObjectGrade([]), {
    cleanCoreLevel: 'A',
    cleanCoreCrit: 3,
    overallStatus: 'Clean',
    overallCrit: 3
  })
})

test('existing Clean Core grading and Overall status rules are preserved', () => {
  assert.deepEqual(calculateObjectGrade([
    { category: 'CLEAN_CORE', rule: 'DIRECT_STANDARD_TABLE_READ', severity: 'MEDIUM' },
    { category: 'PERFORMANCE', rule: 'SELECT_STAR_NO_WHERE', severity: 'HIGH' }
  ]), {
    cleanCoreLevel: 'C',
    cleanCoreCrit: 2,
    overallStatus: 'Critical',
    overallCrit: 1
  })
})

test('findings without a HIGH severity have Needs work overall status', () => {
  assert.deepEqual(calculateObjectGrade([
    { category: 'CLEAN_CORE', rule: 'MATNR_LENGTH', severity: 'MEDIUM' }
  ]), {
    cleanCoreLevel: 'B',
    cleanCoreCrit: 3,
    overallStatus: 'Needs work',
    overallCrit: 2
  })
})

test('scanner CLEAN_CORE rules receive the requested levels', () => {
  for (const rule of [
    'DIRECT_STANDARD_TABLE_UPDATE',
    'NATIVE_SQL_OR_KERNEL_CALL',
    'DYNAMIC_CODE_GENERATION'
  ]) {
    assert.equal(gradeObject([{ category: 'CLEAN_CORE', rule }]).level, 'D')
  }

  for (const rule of [
    'S4_CHANGED_TABLE_READ',
    'SELECT_IN_LOOP',
    'DYNAMIC_SQL_CONCAT',
    'HARDCODED_CREDENTIAL'
  ]) {
    assert.equal(gradeObject([{ category: 'CLEAN_CORE', rule }]).level, 'C')
  }

  for (const rule of [
    'CLASSIC_LIST_OUTPUT',
    'CLASSIC_DYNPRO_OR_BDC',
    'SELECT_STAR',
    'FOR_ALL_ENTRIES_NO_CHECK',
    'NESTED_LOOP_SAME_TABLE',
    'MISSING_AUTHORITY_CHECK',
    'DYNAMIC_FILE_PATH',
    'MISSING_SY_SUBRC_CHECK',
    'OBSOLETE_STATEMENT'
  ]) {
    assert.equal(gradeObject([{ category: 'CLEAN_CORE', rule }]).level, 'B')
  }

  assert.equal(gradeObject([{ category: 'CLEAN_CORE', rule: 'UNKNOWN_RULE' }]).level, 'C')
})

test('scanner rules affect grades across categories while unknown rules retain the fallback', () => {
  for (const rule of ['S4_DIRECT_STANDARD_TABLE_WRITE', 'EXEC_SQL_KERNEL', 'DYNAMIC_CODE']) {
    assert.equal(gradeObject([{ category: 'SECURITY', rule }]).level, 'D')
  }
  for (const rule of ['S4_FI_LINEITEM_TABLE', 'SELECT_IN_LOOP', 'HARDCODED_CREDENTIAL']) {
    assert.equal(gradeObject([{ category: 'PERFORMANCE', rule }]).level, 'C')
  }
  assert.equal(gradeObject([{ category: 'ATC', rule: 'OBSOLETE_STATEMENT' }]).level, 'B')
  assert.equal(gradeObject([{ category: 'CLEAN_CORE', rule: 'UNKNOWN_RULE' }]).level, 'C')
})
