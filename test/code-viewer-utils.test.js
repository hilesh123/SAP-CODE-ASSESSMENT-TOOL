const assert = require('node:assert/strict')
const test = require('node:test')
const { buildLineStates, splitCodeLines } = require('../app/assessment/webapp/control/CodeViewerUtils')

test('code line splitting preserves empty lines and handles CRLF', () => {
  assert.deepEqual(splitCodeLines(''), [''])
  assert.deepEqual(splitCodeLines('A\r\n\r\nB\r\n'), ['A', '', 'B'])
  assert.deepEqual(splitCodeLines('A\n\nB'), ['A', '', 'B'])
})

test('line states mark the issue range and multiple supplied issue lines', () => {
  const states = buildLineStates(5, {
    issueLine: 3,
    issueEndLine: 4,
    issueLines: '[1, 5]'
  })

  assert.deepEqual(
    states.filter(state => state.issue).map(state => state.lineNumber),
    [1, 3, 4, 5]
  )
})

test('line states label proposed added and changed lines', () => {
  const states = buildLineStates(4, {
    changedLines: '[{"line":2,"type":"added"},{"line":4,"type":"changed"}]'
  })

  test('line states show original source lines and leave inserted lines unnumbered', () => {
    const states = buildLineStates(3, {
      originalLineNumbers: '[21,null,22]',
      changedLines: '[{"line":2,"type":"added"}]'
    })

    assert.deepEqual(states.map(state => state.originalLineNumber), [21, null, 22])
    assert.deepEqual(states.map(state => state.change), [null, 'added', null])
  })

  assert.deepEqual(states.map(state => state.change), [null, 'added', null, 'changed'])
})
