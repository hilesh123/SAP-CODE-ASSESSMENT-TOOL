const assert = require('node:assert/strict')
const test = require('node:test')
const {
  isUnchangedProposal,
  resolveResult,
  formatHttpError,
  shouldShowStep,
  hasTimedOut
} = require('../app/assessment/webapp/control/FixResultUtils')

test('isFindingId accepts any UUID version and tolerates quotes, braces and spaces', () => {
  const utils = require('../app/assessment/webapp/control/FixResultUtils')
  for (const id of [
    '0ae1f903-1ef2-48f2-b925-d52b1e4b6c08',
    'd707fb92-9e4e-57ed-86f6-c6388f5aafb8',
    'D707FB92-9E4E-57ED-86F6-C6388F5AAFB8',
    '  "d707fb92-9e4e-57ed-86f6-c6388f5aafb8"  ',
    '{d707fb92-9e4e-57ed-86f6-c6388f5aafb8}'
  ]) assert.equal(utils.isFindingId(id), true, id)
  for (const id of ['', null, undefined, 'not-an-id']) assert.equal(utils.isFindingId(id), false, String(id))
  const context = { getProperty: () => undefined, getPath: () => "/Finding(ID=d707fb92-9e4e-57ed-86f6-c6388f5aafb8,IsActiveEntity=true)" }
  assert.equal(utils.findingIdOf(context), 'd707fb92-9e4e-57ed-86f6-c6388f5aafb8')
})

test('normalizes finding IDs and reads them from the context path', () => {
  const utils = require('../app/assessment/webapp/control/FixResultUtils')
  const id = '0ae1f903-1ef2-48f2-b925-d52b1e4b6c08'
  assert.equal(utils.normalizeId(` {"${id.toUpperCase()}"} `), id)
  assert.equal(utils.findingIdOf({ getProperty: () => `'${id}'` }), id)
  assert.equal(utils.findingIdOf({ getProperty: () => undefined, getPath: () => `/Finding(${id})` }), id)
  assert.equal(utils.findingIdOf(null), '')
})

test('proposal comparison normalizes line endings and trailing whitespace', () => {
  assert.equal(isUnchangedProposal('REPORT z_demo.  \r\nWRITE / sy-uname.\t\r\n', 'REPORT z_demo.\nWRITE / sy-uname.'), true)
  assert.equal(isUnchangedProposal('REPORT z_demo.\nWRITE / sy-uname.', 'REPORT z_demo.\nWRITE / sy-repid.'), false)
  assert.equal(isUnchangedProposal(undefined, 'REPORT z_demo.'), false)
})

test('recognizes a final result with proposed code', () => {
  assert.deepEqual(resolveResult({
    status: 'FIX PROPOSED',
    proposedCode: 'WRITE / sy-uname.'
  }), { state: 'code', code: 'WRITE / sy-uname.' })
})

test('recognizes a final result with an empty proposal as no code', () => {
  assert.deepEqual(resolveResult({
    status: 'NOT FIXED, NEEDS MANUAL WORK (MOCK ONLY)',
    proposedCode: ''
  }), { state: 'no-code' })
})

test('does not wait when a final result omits the proposed code field', () => {
  assert.deepEqual(resolveResult({
    status: 'NOT FIXED, NEEDS MANUAL WORK (MOCK ONLY)'
  }), { state: 'no-code' })
})

test('reports a missing proposed code field for a non-final result', () => {
  assert.deepEqual(resolveResult({ status: 'OPEN' }), {
    state: 'error',
    message: 'Fix result is missing proposedCode.'
  })
})

test('does not treat proposed code without a final status as complete', () => {
  assert.deepEqual(resolveResult({
    status: 'OPEN',
    proposedCode: 'WRITE / sy-uname.'
  }), {
    state: 'error',
    message: 'Fix result has no final status.'
  })
})

test('keeps only an explicit fix-requested status pending', () => {
  assert.deepEqual(resolveResult({
    status: 'FIX REQUESTED',
    proposedCode: null
  }), { state: 'pending' })
})

test('formats HTTP 404 and 413 with their status code and reason', () => {
  assert.equal(formatHttpError(404, 'Finding not found'), 'HTTP 404: Finding not found')
  assert.equal(formatHttpError(413, 'request entity too large'), 'HTTP 413: request entity too large')
})

test('shows a truthful waiting step after five seconds', () => {
  assert.equal(shouldShowStep(4999), false)
  assert.equal(shouldShowStep(5000), true)
})

test('detects the five-minute timeout boundary', () => {
  assert.equal(hasTimedOut(1000, 300999), false)
  assert.equal(hasTimedOut(1000, 301000), true)
})
