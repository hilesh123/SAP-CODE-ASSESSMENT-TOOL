const assert = require('node:assert/strict')
const test = require('node:test')
const { parseReport } = require('../srv/mock-assessment-service')

function report(action, code) {
  const lines = [
    code,
    '" ---- AI FIX REPORT ----',
    `" Action : ${action}`,
    '" Finding : TEST line 1',
    '" Change : test',
    '" Risk : LOW',
    '" Verified : NOT RUN',
    '" Assumed : none'
  ]
  if (action === 'RETIRE') {
    lines.push(
      '" Program purpose : One-time correction',
      '" Outcome : RETIRE_CANDIDATE',
      '" Retirement evidence : Test mode is enabled by default',
      '" Owner questions : Confirm usage before retirement'
    )
  }
  return lines.join('\r\n')
}

test('RETIRE keeps original comments and removes added comments', () => {
  const original = [
    'REPORT z_demo.',
    '" Existing source comment',
    'WRITE / sy-repid.'
  ].join('\n')
  const parsed = parseReport(report('RETIRE', [
    'REPORT z_demo.',
    '" Existing source comment',
    '" RECOMMENDATION: retire this program',
    'WRITE / sy-repid.',
    '" Added explanation'
  ].join('\r\n')), original)

  assert.equal(parsed.code, original)
  assert.equal(parsed.aiRecommendation, 'retire this program')
  assert.equal(parsed.outcome, 'RETIRE_CANDIDATE')
  assert.equal(parsed.programPurpose, 'One-time correction')
  assert.equal(parsed.retirementEvidence, 'Test mode is enabled by default')
  assert.equal(parsed.ownerQuestions, 'Confirm usage before retirement')
})

test('FIX CODE removes recommendation directives but keeps ordinary comments', () => {
  const parsed = parseReport(report('FIX CODE', [
    'REPORT z_demo.',
    '" Keep this comment',
    '" RECOMMENDATION: review this change',
    '" CHECK BEFORE RETIRING: confirm usage',
    'WRITE / sy-repid.'
  ].join('\r\n')))

  assert.equal(parsed.code, [
    'REPORT z_demo.',
    '" Keep this comment',
    'WRITE / sy-repid.'
  ].join('\n'))
})
