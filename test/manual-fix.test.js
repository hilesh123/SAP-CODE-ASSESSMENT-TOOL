const assert = require('node:assert/strict')
const test = require('node:test')
const crypto = require('node:crypto')
const fs = require('node:fs/promises')
const cds = require('@sap/cds')
// The service registers the tsx loader, so it must be required before the .ts client
const service = require('../srv/mock-assessment-service')
const { MockSapClient } = require('../src/shared/mock-sap-client.ts')
const { PLAYBOOKS } = require('../srv/shared/fix-agent/playbooks')

test('manual playbooks complete immediately while auto playbooks request the agent', async t => {
  t.mock.method(fs, 'rm', async () => {})
  const savedEntities = Object.getOwnPropertyDescriptor(cds, 'entities')
  const savedTx = Object.getOwnPropertyDescriptor(cds, 'tx')
  const savedSelect = Object.getOwnPropertyDescriptor(global, 'SELECT')
  const savedUpdate = Object.getOwnPropertyDescriptor(global, 'UPDATE')
  const savedMode = process.env.FIX_MODE
  const savedUrl = process.env.FIX_AGENT_URL
  const restore = (object, key, descriptor) => descriptor
    ? Object.defineProperty(object, key, descriptor)
    : delete object[key]
  t.after(() => {
    restore(cds, 'entities', savedEntities)
    restore(cds, 'tx', savedTx)
    restore(global, 'SELECT', savedSelect)
    restore(global, 'UPDATE', savedUpdate)
    if (savedMode === undefined) delete process.env.FIX_MODE
    else process.env.FIX_MODE = savedMode
    if (savedUrl === undefined) delete process.env.FIX_AGENT_URL
    else process.env.FIX_AGENT_URL = savedUrl
  })

  const entities = {
    Finding: { name: 'assessment.mock.Finding' },
    MockObject: { name: 'assessment.mock.MockObject' }
  }
  const source = [
    'REPORT z_demo.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    'MOVE lv_a TO lv_b.'
  ].join('\n')
  t.mock.method(MockSapClient.prototype, 'getSource', async () => ({ source }))
  Object.defineProperty(cds, 'entities', { configurable: true, value: () => entities })
  Object.defineProperty(cds, 'tx', {
    configurable: true,
    value: () => ({ run: async query => query.SELECT ? [] : 1 })
  })
  let finding
  const updates = []
  Object.defineProperty(global, 'SELECT', {
    configurable: true,
    value: { one: { from: () => ({ where: async () => finding }) } }
  })
  Object.defineProperty(global, 'UPDATE', {
    configurable: true,
    value: () => ({ with: async values => { updates.push(values) } })
  })
  const handlers = {}
  let readFinding
  service.call({
    on: (event, entity, handler) => {
      if (event === 'fix' && entity === 'Finding') handlers.fix = handler
    },
    after: (event, entity, handler) => {
      if (event === 'READ' && entity === 'Finding') readFinding = handler
    }
  })
  const invoke = async rule => {
    finding = {
      ID: crypto.randomUUID(),
      object_name: 'Z_TEST',
      rule,
      line: 2,
      sourceCode: "REPORT z_test.\nUPDATE mara SET mtart = 'X' WHERE matnr = '1'."
    }
    return handlers.fix({
      params: [{ ID: finding.ID }],
      data: {},
      headers: {},
      error: (status, message) => { throw new Error(`${status}: ${message}`) }
    })
  }

  delete process.env.FIX_AGENT_URL
  process.env.FIX_MODE = 'mock'
  assert.equal(await invoke('EXEC_SQL_KERNEL'), 'Review required')
  assert.equal(updates.length, 1)
  assert.equal(updates[0].status, 'FIX PROPOSED')
  assert.equal(updates[0].outcome, 'REVIEW_REQUIRED')
  assert.equal(updates[0].fixRequestId, updates[0].fixResultRequestId)
  assert.equal(updates[0].proposedCode, null)
  const playbook = PLAYBOOKS.EXEC_SQL_KERNEL
  assert.equal(updates[0].aiRecommendation, `${playbook.change} ${playbook.replacement} Effort: ${playbook.effort}`)

  delete process.env.FIX_MODE
  assert.equal(await invoke('SELECT_IN_LOOP'), 'Fix requested, waiting for the Copilot agent')
  assert.equal(updates.length, 2)
  assert.equal(updates[1].status, 'FIX REQUESTED')

  assert.equal(await invoke('S4_DIRECT_STANDARD_TABLE_WRITE'), 'Review required')
  assert.equal(updates[2].proposedCode, '')
  assert.equal(updates[2].aiAction, 'MANUAL_FIX_ONLY')
  assert.equal(updates[2].aiRecommendedAction, 'MANUAL_FIX_ONLY')
  assert.match(updates[2].aiRecommendation, /confirm the released replacement/i)

  assert.equal(await invoke('UNKNOWN_RULE'), 'Review required')
  assert.equal(updates[3].proposedCode, '')
  assert.equal(updates[3].aiRecommendedAction, 'MANUAL_FIX_ONLY')
  assert.match(updates[3].aiRecommendation, /no fix-agent playbook is registered/i)

  finding = {
    ID: crypto.randomUUID(),
    object_name: 'Z_TEST',
    status: 'FIX PROPOSED',
    rule: 'OBSOLETE_STATEMENT',
    line: 5,
    endLine: 5,
    statement: 'MOVE lv_a TO lv_b.',
    problemCode: 'MOVE lv_a TO lv_b.',
    proposedCode: source.split('\n').map(line => `${line}  `).join('\r\n') + '\r\n',
    aiAction: 'FIX_CODE',
    aiVerified: 'Syntax check passed; ATC finding resolved',
    aiChange: 'Applied the requested change.',
    aiRecommendation: 'Run ATC.'
  }
  await readFinding([finding], { query: { SELECT: { columns: [] } } })
  assert.equal(finding.status, 'FIX PROPOSED')
  assert.equal(finding.fixScore, null)
  assert.equal(finding.fixScoreDetails, 'No change proposed')
  assert.equal(finding.fixResultStatus, 'NOT FIXED, NEEDS MANUAL WORK (MOCK ONLY)')
  assert.equal(finding.proposedCodeNotice, 'No code change proposed. See recommendation.')
  assert.match(finding.aiRecommendation, /Run ATC/)

  finding = {
    ID: crypto.randomUUID(),
    object_name: 'Z_TEST',
    status: 'FIX PROPOSED',
    rule: 'OBSOLETE_STATEMENT',
    line: 5,
    endLine: 5,
    problemCode: 'MOVE lv_a TO lv_b.',
    proposedCode: '',
    aiAction: 'MANUAL_FIX_ONLY',
    aiRecommendation: 'Confirm the replacement with the owner.'
  }
  await readFinding([finding], { query: { SELECT: { columns: [] } } })
  assert.equal(finding.fixScore, null)
  assert.equal(finding.proposedCodeNotice, 'No code change proposed. See recommendation.')
  assert.match(finding.fixNextAction, /Confirm the replacement/)
})

test('proposal is empty unless the fix really changes code', () => {
  const original = 'REPORT z_demo.\nUPDATE t093d FROM TABLE x093d.'
  const submit = (action, edits, recommendation = 'Ask the owner.') => service.finalizeProposal({
    code: edits ? service.applyFixEdits(original, edits) : '',
    aiAction: action,
    outcome: '',
    aiRecommendation: recommendation,
    proposedCodeSection: edits ? 'x' : '',
    proposedCodeDiff: edits ? 'x' : ''
  }, original)

  // (a) MANUAL_FIX_ONLY never keeps code, even if the original comes back unchanged
  const manual = service.finalizeProposal({ code: original, aiAction: 'MANUAL_FIX_ONLY' }, original)
  assert.equal(manual.code, '')

  // (b) only REVIEW / S/4 fix comments added
  const commentsOnly = submit('FIX CODE', [{
    find: 'UPDATE t093d FROM TABLE x093d.',
    replace: '" REVIEW: direct write\n* S/4 fix: note\nUPDATE t093d FROM TABLE x093d. " S/4 fix'
  }])
  assert.equal(commentsOnly.code, '')
  assert.equal(commentsOnly.aiAction, 'MANUAL_FIX_ONLY')
  assert.equal(commentsOnly.aiRecommendation, 'Ask the owner.')
  assert.equal(commentsOnly.proposedCodeDiff, '')

  // (c) a real edit keeps the proposal
  const real = submit('FIX CODE', [{
    find: 'UPDATE t093d FROM TABLE x093d.',
    replace: 'IF x093d[] IS NOT INITIAL.\n  UPDATE t093d FROM TABLE x093d.\nENDIF.'
  }])
  assert.match(real.code, /IF x093d\[\] IS NOT INITIAL/)
  assert.equal(real.aiAction, 'FIX CODE')

  // (d) no edits
  const empty = submit('FIX CODE', null, '')
  assert.equal(empty.code, '')
  assert.equal(empty.aiAction, 'MANUAL_FIX_ONLY')
  assert.equal(empty.aiRecommendation, 'No code change was produced.')
})

test('mock agent returns unchanged source for an unknown rule', () => {
  const source = "REPORT z_test.\nUPDATE mara SET mtart = 'X'."
  assert.doesNotThrow(() => {
    assert.equal(service.mockFixAgent({ rule: 'S4_DIRECT_STANDARD_TABLE_WRITE', source }), source)
  })
})

test('approveFix rejects a normalized identical proposal before writing a version', async t => {
  const savedEntities = Object.getOwnPropertyDescriptor(cds, 'entities')
  const savedSelect = Object.getOwnPropertyDescriptor(global, 'SELECT')
  const savedUpdate = Object.getOwnPropertyDescriptor(global, 'UPDATE')
  const savedInsert = Object.getOwnPropertyDescriptor(global, 'INSERT')
  const restore = (object, key, descriptor) => descriptor
    ? Object.defineProperty(object, key, descriptor)
    : delete object[key]
  t.after(() => {
    restore(cds, 'entities', savedEntities)
    restore(global, 'SELECT', savedSelect)
    restore(global, 'UPDATE', savedUpdate)
    restore(global, 'INSERT', savedInsert)
  })

  const source = 'REPORT z_demo.\nWRITE / sy-uname.'
  t.mock.method(MockSapClient.prototype, 'getSource', async () => ({ source }))
  const entities = {
    Finding: { name: 'assessment.mock.Finding' },
    MockObject: { name: 'assessment.mock.MockObject' },
    ObjectVersion: { name: 'assessment.mock.ObjectVersion' }
  }
  Object.defineProperty(cds, 'entities', { configurable: true, value: () => entities })
  const finding = {
    ID: crypto.randomUUID(),
    object_name: 'Z_NOCHANGE_TEST',
    status: 'FIX PROPOSED',
    outcome: 'REVIEW_REQUIRED',
    proposedCode: 'REPORT z_demo. \r\nWRITE / sy-uname.\t\r\n'
  }
  Object.defineProperty(global, 'SELECT', {
    configurable: true,
    value: { one: { from: () => ({ where: async () => finding }) } }
  })
  let writeCount = 0
  Object.defineProperty(global, 'UPDATE', {
    configurable: true,
    value: () => ({ with: async () => { writeCount++ } })
  })
  Object.defineProperty(global, 'INSERT', {
    configurable: true,
    value: { into: () => ({ entries: async () => { writeCount++ } }) }
  })

  let approveFix
  service.call({
    on: (event, entity, handler) => {
      if (event === 'approveFix' && entity === 'Finding') approveFix = handler
    },
    after() {}
  })
  const req = {
    params: [{ ID: finding.ID }],
    data: {},
    user: { is: () => true },
    error: (status, message) => {
      const error = new Error(message)
      error.status = status
      throw error
    }
  }

  await assert.rejects(approveFix(req), error =>
    error.status === 400 && /No code change proposed/.test(error.message))
  assert.equal(writeCount, 0)
})
