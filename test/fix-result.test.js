const assert = require('node:assert/strict')
const test = require('node:test')
const path = require('node:path')
const fs = require('node:fs')
const os = require('node:os')
const { PLAYBOOKS } = require('../srv/shared/fix-agent/playbooks')
const { buildTask } = require('../extension')
const {
  applyFixEdits,
  buildJsonFix,
  buildChangedSection,
  parseFixSubmission,
  validateFixIdentity,
  normalizeAssessment,
  resolveOutcome,
  normalizeRetirementResult,
  isOwnerConfirmation,
  formatFixError
} = require('../srv/mock-assessment-service')

const jsonResult = overrides => ({
  action: 'FIX CODE',
  risk: 'LOW',
  verified: 'NOT RUN',
  change: 'Updated the statement',
  assumed: 'none',
  recommendation: '',
  edits: [],
  ...overrides
})

test('builds a task for only the selected request with playbook guidance', t => {
  const id = '817a2eab-5c83-49c5-8309-8536200650d2'
  const root = fs.mkdtempSync(path.join(os.tmpdir(), 'fix-task-'))
  const folder = path.join(root, '.s4-fix', 'requests')
  fs.mkdirSync(folder, { recursive: true })
  const request = path.join(folder, `${id}.md`)
  t.after(() => {
    fs.unlinkSync(request)
    fs.rmdirSync(folder)
    fs.rmdirSync(path.dirname(folder))
    fs.rmdirSync(root)
  })
  fs.writeFileSync(request, '- Rule: SELECT_IN_LOOP\n')
  const task = buildTask(id, request)
  assert.ok(task.includes(id))
  assert.ok(task.includes(request))
  assert.match(task, /ONLY this request file/)
  assert.doesNotMatch(task, /target system|target release/i)
  assert.match(task, /Lack of verification alone is not a reason to omit an otherwise safe edit/)
  assert.ok(task.includes(PLAYBOOKS.SELECT_IN_LOOP.change))
  assert.ok(task.includes(PLAYBOOKS.SELECT_IN_LOOP.replacement))
  assert.ok(task.includes(PLAYBOOKS.SELECT_IN_LOOP.before))
  assert.ok(task.includes(PLAYBOOKS.SELECT_IN_LOOP.after))
  assert.match(task, /cannot fix safely[\s\S]*REVIEW_REQUIRED[\s\S]*empty edits array/)
  assert.throws(() => buildTask(id, path.join(folder, 'other.md')), /match the selected finding ID/)
  fs.writeFileSync(request, '- Rule: S4_LIS_INFO_STRUCTURE\n')
  assert.match(buildTask(id, request), /needs functional review/)
})

test('a no-code assessment does not ask the user to review proposed code', () => {
  const assessment = normalizeAssessment({
    aiRecommendation: 'Verification did not run; review the proposed code before approving.'
  }, '')
  assert.doesNotMatch(assessment.recommendation, /proposed code/)
  assert.match(assessment.recommendation, /next action/)
})

test('a review-required result with no edits does not need the program source', () => {
  const submission = parseFixSubmission(JSON.stringify(jsonResult({
    action: 'REVIEW_REQUIRED',
    outcome: 'REVIEW_REQUIRED',
    recommendation: 'Review the finding with the owner.'
  })))
  const result = buildJsonFix(submission, '')
  assert.equal(result.outcome, 'REVIEW_REQUIRED')
  assert.equal(result.code, '')
  assert.equal(result.aiRecommendation, 'Review the finding with the owner.')
})

test('accepts legacy ABAP source unchanged', () => {
  const source = 'REPORT z_demo.\nWRITE / sy-repid.'
  assert.deepEqual(parseFixSubmission(source), { format: 'abap', source })
})

test('parses JSON metadata and edits without interpreting field values', () => {
  const result = jsonResult({
    action: ' manual review ',
    risk: 'high - business impact',
    verified: 'custom verification text',
    edits: [{
      find: 'old',
      replace: 'new',
      originalLineStart: 12,
      originalLineEnd: 12,
      contextBefore: ['previous line'],
      contextAfter: ['next line'],
      unifiedDiff: '@@ -12,3 +12,3 @@'
    }]
  })

  assert.deepEqual(parseFixSubmission(JSON.stringify(result)), {
    format: 'json',
    ...result
  })
})

test('requires a fix result to identify the selected program and line', () => {
  const finding = { object_name: 'ZABUCDEL', line: 24 }
  const result = parseFixSubmission(JSON.stringify(jsonResult({ program: 'ZABUCDEL', line: 24 })))
  assert.doesNotThrow(() => validateFixIdentity(result, finding))
  assert.throws(() => validateFixIdentity({ ...result, program: 'ZCHMMPOA', line: 2850 }, finding), /does not match/)
  assert.throws(() => validateFixIdentity({ ...result, line: 25 }, finding), /does not match/)
  assert.throws(() => validateFixIdentity(parseFixSubmission(JSON.stringify(jsonResult())), finding), /containing the program and line/)
  assert.throws(() => validateFixIdentity(parseFixSubmission('REPORT z_demo.'), finding), /must be JSON/)
})

test('formats result delivery errors for the page', () => {
  assert.equal(
    formatFixError('{"error":{"message":"request entity too large","code":"413"}}'),
    'HTTP 413: request entity too large'
  )
  assert.equal(formatFixError('delivery failed'), 'delivery failed')
})

test('applies unique edits against original source while normalizing line endings', () => {
  const original = 'REPORT z_demo.\r\nWRITE / sy-repid.\r\n'
  const result = applyFixEdits(original, [
    { find: 'WRITE / sy-repid.\n', replace: 'WRITE / sy-uname.\n' },
    { find: 'REPORT z_demo.', replace: 'REPORT z_updated.' }
  ])

  assert.equal(result, 'REPORT z_updated.\r\nWRITE / sy-uname.\r\n')
})

test('empty edits produce an empty proposal and preserve JSON metadata', () => {
  const submission = parseFixSubmission(JSON.stringify(jsonResult({
    action: 'RETIRE',
    programPurpose: 'One-time valuation-area copy',
    retirementEvidence: 'P_TEST defaults to X and the report performs direct asset-table writes.',
    ownerQuestions: 'Confirm the report is no longer needed and provide usage data.',
    recommendation: 'Remove this one-off program'
  })))

  assert.deepEqual(buildJsonFix(submission, 'original program'), {
    code: '',
    proposedCodeSection: '',
    proposedCodeLineNumbers: '[]',
    proposedCodeDiff: '',
    changedLines: '[]',
    aiAction: 'RETIRE_CANDIDATE',
    outcome: 'RETIRE_CANDIDATE',
    programPurpose: 'One-time valuation-area copy',
    retirementEvidence: 'P_TEST defaults to X and the report performs direct asset-table writes.',
    ownerQuestions: 'Confirm the report is no longer needed and provide usage data.',
    aiRisk: 'LOW',
    aiVerified: 'NOT RUN',
    aiChange: 'Updated the statement',
    aiAssumed: 'none',
    aiRecommendation: 'Remove this one-off program'
  })
})

test('retirement candidates reject code edits and normalize to an explicit outcome', () => {
  const submission = parseFixSubmission(JSON.stringify(jsonResult({
    action: 'RETIRE_CANDIDATE',
    edits: [{ find: 'old', replace: 'new' }]
  })))

  assert.throws(
    () => buildJsonFix(submission, 'old'),
    /must not include code edits/
  )
  assert.equal(resolveOutcome('', 'RETIRE'), 'RETIRE_CANDIDATE')
  assert.equal(resolveOutcome('RETIRE_CANDIDATE', ''), 'RETIRE_CANDIDATE')
  assert.equal(resolveOutcome('NOT FIXED', ''), 'NOT FIXED')
})

test('retirement results discard source code while preserving metadata', () => {
  const result = normalizeRetirementResult({
    aiAction: 'RETIRE',
    code: 'REPORT z_demo.',
    proposedCodeSection: 'REPORT z_demo.',
    proposedCodeLineNumbers: '[1]',
    proposedCodeDiff: '--- original',
    changedLines: '[1]',
    programPurpose: 'One-time report'
  })

  assert.equal(result.outcome, 'RETIRE_CANDIDATE')
  assert.equal(result.aiAction, 'RETIRE_CANDIDATE')
  assert.equal(result.code, '')
  assert.equal(result.proposedCodeSection, '')
  assert.equal(result.proposedCodeLineNumbers, '[]')
  assert.equal(result.proposedCodeDiff, '')
  assert.equal(result.changedLines, '[]')
  assert.equal(result.programPurpose, 'One-time report')
})

test('retirement confirmation requires an exact configured owner identity', () => {
  assert.equal(isOwnerConfirmation('asset-owner', 'asset-owner'), true)
  assert.equal(isOwnerConfirmation('ASSET-OWNER', 'asset-owner'), true)
  assert.equal(isOwnerConfirmation('admin', 'asset-owner'), false)
  assert.equal(isOwnerConfirmation('asset-owner', ''), false)
  assert.equal(
    isOwnerConfirmation({ id: 'alice', attr: { email: 'asset-owner' } }, 'asset-owner'),
    true
  )
})

test('builds a compact changed section with ten lines of context and original line numbers', () => {
  const original = Array.from({ length: 25 }, (_, index) => `line ${index + 1}`).join('\n')
  const result = buildChangedSection(original, [{
    find: 'line 12',
    replace: 'updated line 12'
  }])

  assert.equal(result.code.split('\n').length, 21)
  assert.deepEqual(result.lineNumbers, [
    ...Array.from({ length: 10 }, (_, index) => index + 2),
    12,
    ...Array.from({ length: 10 }, (_, index) => index + 13)
  ])
  assert.deepEqual(result.changedLines, [{ line: 11, type: 'changed' }])
  assert.match(result.diff, /@@ -2,21 \+2,21 @@/)
  assert.match(result.diff, /-line 12/)
  assert.match(result.diff, /\+updated line 12/)
})

test('rejects edits whose find text is missing or ambiguous with the edit number', () => {
  assert.throws(
    () => applyFixEdits('REPORT z_demo.', [{ find: 'WRITE', replace: 'READ' }]),
    /Edit 1 .*matched 0 times/
  )
  assert.throws(
    () => applyFixEdits('WRITE.\nWRITE.', [{ find: 'WRITE', replace: 'READ' }]),
    /Edit 1 .*matched 2 times/
  )
})

test('rejects overlapping edits against the original source', () => {
  assert.throws(
    () => applyFixEdits('abcdef', [
      { find: 'abc', replace: 'one' },
      { find: 'bcd', replace: 'two' }
    ]),
    /Edit 2 overlaps edit 1/
  )
})

test('rejects malformed JSON result shapes', () => {
  assert.throws(() => parseFixSubmission('{not json'), /Invalid JSON fix result/)
  assert.throws(() => parseFixSubmission(JSON.stringify({ edits: [] })), /field "action"/)
  assert.throws(() => parseFixSubmission(JSON.stringify(jsonResult({
    edits: [{ find: 'x' }]
  }))), /Edit 1 must contain/)
})

test('direct standard-table writes can never receive HIGH confidence', () => {
  const result = normalizeAssessment({
    rule: 'DIRECT_STANDARD_TABLE_UPDATE',
    aiAction: 'FIX CODE',
    aiRisk: 'LOW',
    aiVerified: 'Syntax check passed. ATC re-run resolved the finding.',
    aiChange: 'Added an authority check.',
    aiAssumed: 'None',
    aiRecommendation: ''
  }, 'DELETE FROM t77int WHERE pernr = 00077050.')

  assert.equal(result.confidence, 'LOW')
  assert.equal(result.recommendedAction, 'MANUAL_FIX_ONLY')
  assert.match(result.confidenceReason, /standard SAP table/)
  assert.match(result.recommendation, /API|BAPI|released/)
})

test('classic list output can recommend retirement without auto-selecting it', () => {
  const result = normalizeAssessment({
    rule: 'CLASSIC_LIST_OUTPUT'
  }, '')

  assert.equal(result.recommendedAction, 'REVIEW_REQUIRED')
  assert.match(result.recommendation, /recommend retiring it/)
  assert.match(result.recommendation, /Do not retire it solely because it uses WRITE/)
})

test('explicit retirement outcome is recommended without requiring code verification', () => {
  const result = normalizeAssessment({
    outcome: 'RETIRE_CANDIDATE',
    aiVerified: 'Not run'
  }, '')

  assert.equal(result.outcome, 'RETIRE_CANDIDATE')
  assert.equal(result.recommendedAction, 'RETIRE_CANDIDATE')
})
