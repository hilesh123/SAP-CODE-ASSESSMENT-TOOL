(function (root, factory) {
  const api = factory()
  if (typeof module === 'object' && module.exports) module.exports = api
  root.LineDiff = api
})(typeof globalThis !== 'undefined' ? globalThis : this, function () {
  function splitLines(source) {
    return String(source ?? '').replace(/\r\n/g, '\n').split('\n')
  }

  function numberLines(source, firstLine = 1) {
    return splitLines(source).map((text, index) => ({
      lineNumber: firstLine + index,
      text
    }))
  }

  function foldBlankRuns(lines, { threshold = 5, expanded = false, keepLine = () => false } = {}) {
    if (expanded) return lines.map(line => ({ line }))

    const folded = []
    for (let index = 0; index < lines.length;) {
      const line = lines[index]
      if (line.text.trim() !== '') {
        folded.push({ line })
        index++
        continue
      }

      let end = index + 1
      while (end < lines.length && lines[end].text.trim() === '') end++

      if (end - index >= threshold) {
        let cursor = index
        while (cursor < end) {
          if (keepLine(lines[cursor].lineNumber)) {
            folded.push({ line: lines[cursor++] })
            continue
          }
          const start = cursor++
          while (cursor < end && !keepLine(lines[cursor].lineNumber)) cursor++
          folded.push({
            hidden: {
              start: lines[start].lineNumber,
              end: lines[cursor - 1].lineNumber
            }
          })
        }
      } else {
        for (let cursor = index; cursor < end; cursor++) folded.push({ line: lines[cursor] })
      }
      index = end
    }
    return folded
  }

  function diffLines(currentSource, proposedSource) {
    const current = splitLines(currentSource)
    const proposed = splitLines(proposedSource)
    const lcs = Array.from({ length: current.length + 1 }, () => Array(proposed.length + 1).fill(0))
    for (let i = 1; i <= current.length; i++) {
      for (let j = 1; j <= proposed.length; j++) {
        lcs[i][j] = current[i - 1] === proposed[j - 1]
          ? lcs[i - 1][j - 1] + 1
          : Math.max(lcs[i - 1][j], lcs[i][j - 1])
      }
    }

    const operations = []
    let i = current.length
    let j = proposed.length
    while (i > 0 || j > 0) {
      if (i > 0 && j > 0 && current[i - 1] === proposed[j - 1]) {
        operations.push({ type: 'unchanged', currentLine: i, proposedLine: j, text: current[i - 1] })
        i--
        j--
      } else if (j > 0 && (i === 0 || lcs[i][j - 1] >= lcs[i - 1][j])) {
        operations.push({ type: 'added', proposedLine: j, text: proposed[j - 1] })
        j--
      } else {
        operations.push({ type: 'removed', currentLine: i, text: current[i - 1] })
        i--
      }
    }
    operations.reverse()

    const rows = []
    let added = 0
    let removed = 0
    for (let index = 0; index < operations.length;) {
      if (operations[index].type === 'unchanged') {
        let end = index
        while (end < operations.length && operations[end].type === 'unchanged') end++
        for (let k = index; k < end; k++) {
          const row = operations[k]
          rows.push({ type: 'unchanged', currentLine: row.currentLine, proposedLine: row.proposedLine, text: row.text })
        }
        index = end
        continue
      }

      let end = index
      while (end < operations.length && operations[end].type !== 'unchanged') end++
      const block = operations.slice(index, end)
      const removedRows = block.filter(row => row.type === 'removed')
      const addedRows = block.filter(row => row.type === 'added')
      const blockLength = Math.max(removedRows.length, addedRows.length)
      for (let k = 0; k < blockLength; k++) {
        const removedRow = removedRows[k]
        const addedRow = addedRows[k]
        if (removedRow) removed++
        if (addedRow) added++
        rows.push({
          type: removedRow && addedRow ? 'modified' : removedRow ? 'removed' : 'added',
          currentLine: removedRow?.currentLine ?? null,
          proposedLine: addedRow?.proposedLine ?? null,
          currentText: removedRow?.text ?? '',
          proposedText: addedRow?.text ?? '',
          text: removedRow?.text || addedRow?.text || ''
        })
      }
      index = end
    }
    return { rows, added, removed }
  }

  return { diffLines, splitLines, numberLines, foldBlankRuns }
})
