function splitLines(source) {
  return String(source ?? '').replace(/\r\n/g, '\n').split('\n')
}

function locateStatementRange(source, statement) {
  const sourceLines = splitLines(source)
  const statementLines = splitLines(statement)
    .map(line => line.trim())

  while (statementLines.length && !statementLines[0]) statementLines.shift()
  while (statementLines.length && !statementLines[statementLines.length - 1]) statementLines.pop()
  if (!statementLines.length) return null

  for (let start = 0; start <= sourceLines.length - statementLines.length; start++) {
    const candidate = sourceLines.slice(start, start + statementLines.length)
    const matches = statementLines.length === 1
      ? candidate[0].trim().includes(statementLines[0])
      : candidate.every((line, index) => line.trim() === statementLines[index])
    if (matches) return { line: start + 1, endLine: start + statementLines.length }
  }
  return null
}

function resolveFindingRange(finding, source) {
  const line = Number(finding?.line)
  const endLine = Number(finding?.endLine)
  if (Number.isInteger(line) && line > 0) {
    return {
      line,
      endLine: Number.isInteger(endLine) && endLine >= line ? endLine : line
    }
  }

  const statement = finding?.statement || finding?.problemCode
  const range = locateStatementRange(source, statement)
  if (!range) {
    throw new Error(`Finding ${finding?.ID || '(unknown)'} has no valid line and its statement was not found`)
  }
  return range
}

module.exports = { locateStatementRange, resolveFindingRange }
