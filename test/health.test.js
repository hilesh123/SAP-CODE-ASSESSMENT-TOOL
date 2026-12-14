const assert = require('node:assert/strict')
const http = require('node:http')
const test = require('node:test')
const registerHealthEndpoint = require('../srv/shared/health-endpoint')
const { diffLines, splitLines, numberLines, foldBlankRuns } = require('../app/webapp/line-diff')
const { resolveFindingRange } = require('../srv/shared/finding-locations')

test('GET /health returns an ok status', async () => {
  let healthHandler
  const app = {
    get(path, handler) {
      assert.equal(path, '/health')
      healthHandler = handler
    }
  }
  registerHealthEndpoint(app)
  assert.equal(typeof healthHandler, 'function')

  const server = http.createServer((req, res) => {
    if (req.method !== 'GET' || req.url !== '/health') {
      res.writeHead(404).end()
      return
    }

    healthHandler(req, {
      status(statusCode) {
        res.statusCode = statusCode
        return this
      },
      json(body) {
        res.setHeader('content-type', 'application/json')
        res.end(JSON.stringify(body))
      }
    })
  })

  await new Promise((resolve, reject) => {
    server.once('error', reject)
    server.listen(0, '127.0.0.1', resolve)
  })

  try {
    const { port } = server.address()
    const response = await fetch(`http://127.0.0.1:${port}/health`)
    assert.equal(response.status, 200)
    assert.deepEqual(await response.json(), { status: 'ok' })
  } finally {
    await new Promise((resolve, reject) => {
      server.close(error => error ? reject(error) : resolve())
    })
  }
})

test('line diff is idempotent and reports added and removed lines', () => {
  const source = 'REPORT z_demo.\nWRITE: / \'old\'.'
  const proposed = 'REPORT z_demo.\nWRITE: / \'new\'.'
  const first = diffLines(source, proposed)
  const second = diffLines(source, proposed)

  assert.deepEqual(second, first)
  assert.equal(first.added, 1)
  assert.equal(first.removed, 1)
})

test('line splitting preserves blank lines and source positions', () => {
  assert.deepEqual(splitLines('REPORT z_demo.\n\nWRITE: / 1.\n'), [
    'REPORT z_demo.',
    '',
    'WRITE: / 1.',
    ''
  ])
})

test('numbered lines keep blank rows and folding preserves original positions', () => {
  const lines = numberLines('A\n\n\n\n\n\nB', 7)
  assert.deepEqual(lines.map(line => line.lineNumber), [7, 8, 9, 10, 11, 12, 13])
  assert.deepEqual(foldBlankRuns(lines).map(row =>
    row.hidden ? `hidden:${row.hidden.start}-${row.hidden.end}` : row.line.lineNumber
  ), [7, 'hidden:8-12', 13])
})

test('blank lines in a protected finding range are not folded', () => {
  const lines = numberLines('A\n\n\n\n\n\nB')
  const folded = foldBlankRuns(lines, {
    keepLine: line => line === 4
  })
  assert.deepEqual(folded.map(row =>
    row.hidden ? `hidden:${row.hidden.start}-${row.hidden.end}` : row.line.lineNumber
  ), [1, 'hidden:2-3', 4, 'hidden:5-6', 7])
})

test('short blank runs and fully protected runs remain visible', () => {
  const short = numberLines('A\n\n\nB')
  assert.deepEqual(foldBlankRuns(short).map(row => row.line.lineNumber), [1, 2, 3, 4])
  const protectedLines = numberLines('A\n\n\n\n\n\nB')
  assert.deepEqual(
    foldBlankRuns(protectedLines, { keepLine: line => line >= 2 && line <= 6 })
      .map(row => row.line.lineNumber),
    [1, 2, 3, 4, 5, 6, 7]
  )
})

test('diff line numbers retain source positions across blank runs', () => {
  const result = diffLines('A\n\n\nB', 'A\n\n\nC')
  const changed = result.rows.find(row => row.type === 'modified')
  assert.equal(changed.currentLine, 4)
  assert.equal(changed.proposedLine, 4)
})

test('finding line numbers retain raw positions after leading and repeated blank lines', () => {
  const current = '\n\nREPORT z_demo.\n\n\nSELECT * FROM mara.'
  const proposed = '\n\nREPORT z_demo.\n\n\nSELECT matnr FROM mara.'
  const changed = diffLines(current, proposed).rows.find(row =>
    row.type === 'modified'
  )

  assert.deepEqual(resolveFindingRange({
    line: 6,
    endLine: 6
  }, current), { line: 6, endLine: 6 })
  assert.equal(changed.currentLine, 6)
  assert.equal(changed.proposedLine, 6)
})

test('finding ranges default endLine and locate missing lines from statement text', () => {
  const source = 'REPORT z_demo.\n\n  SELECT * FROM mara.\nWRITE / 1.'
  assert.deepEqual(resolveFindingRange({ line: 3 }, source), { line: 3, endLine: 3 })
  assert.deepEqual(resolveFindingRange({ statement: 'SELECT * FROM mara.' }, source), {
    line: 3,
    endLine: 3
  })
})

test('finding range lookup reports an unmatched statement', () => {
  assert.throws(
    () => resolveFindingRange({ ID: 'finding-1', statement: 'SELECT * FROM vbap.' }, 'REPORT z_demo.'),
    /finding-1.*statement was not found/
  )
})
