const { diffLines } = require('../../app/webapp/line-diff')
const {
  isUnchangedProposal,
  NO_CHANGE_SCORE_DETAILS
} = require('../../app/assessment/webapp/control/FixResultUtils')

const KNOWN_RULES = new Set([
  'OBSOLETE_STATEMENT',
  'SELECT_STAR',
  'SELECT_STAR_NO_WHERE',
  'DIRECT_LFA1_UPDATE',
  'DIRECT_STANDARD_TABLE_UPDATE',
  'DIRECT_STANDARD_TABLE_READ',
  'MATNR_LENGTH',
  'CLASSIC_LIST_OUTPUT',
  'HARDCODED_CREDENTIAL',
  'SENSITIVE_DATA_OUTPUT',
  'UNRELEASED_FUNCTION_MODULE',
  'SELECT_IN_LOOP',
  'MISSING_AUTHORITY_CHECK',
  'NO_AUTH_CHECK',
  'COMMIT_WITHOUT_CHECK'
])

const UNRELEASED_FUNCTIONS = new Set([
  'HR_READ_INFOTYPE',
  'HR_READ_PERSONAL_DATA',
  'HR_GET_PAYROLL'
])

function splitLines(source) {
  return String(source ?? '').replace(/\r\n/g, '\n').split('\n')
}

function splitAbapStatements(source) {
  const statements = []
  let statement = ''
  let inString = false

  for (const line of splitLines(source)) {
    if (/^\s*\*/.test(line)) continue

    for (let index = 0; index < line.length; index++) {
      const character = line[index]
      if (character === '"' && !inString) break

      if (character === "'") {
        statement += character
        if (inString && line[index + 1] === "'") {
          statement += line[++index]
        } else {
          inString = !inString
        }
        continue
      }

      statement += character
      if (character === '.' && !inString) {
        statements.push(statement.trim())
        statement = ''
      }
    }

    if (statement) statement += ' '
  }

  if (statement.trim()) statements.push(statement.trim())
  return statements
}

function scanProposedCodeRules(finding, proposedCode) {
  const statements = splitAbapStatements(proposedCode)
  const rules = new Set()

  for (let index = 0; index < statements.length; index++) {
    const statement = statements[index]

    if (/^MOVE\b[\s\S]*\bTO\b[\s\S]*\./i.test(statement)) {
      rules.add('OBSOLETE_STATEMENT')
    }

    if (/^SELECT\s+\*/i.test(statement)) {
      rules.add('SELECT_STAR')
      if (!/\bWHERE\b/i.test(statement)) {
        rules.add('SELECT_STAR_NO_WHERE')
      }
    }

    if (/^UPDATE\s+lfa1\b/i.test(statement)) {
      rules.add('DIRECT_LFA1_UPDATE')
    }

    if (/^UPDATE\s+(?:bseg|konp)\b/i.test(statement)) {
      rules.add('DIRECT_STANDARD_TABLE_UPDATE')
    }

    if (/^SELECT\b[\s\S]*\bFROM\s+(?:bseg|usr02)\b/i.test(statement)) {
      rules.add('DIRECT_STANDARD_TABLE_READ')
    }

    if (/^WRITE\b/i.test(statement)) {
      rules.add('CLASSIC_LIST_OUTPUT')
      if (/\b[\w]*(?:pwd|pass|hash)[\w]*\b/i.test(statement)) {
        rules.add('SENSITIVE_DATA_OUTPUT')
      }
    }

    if (
      /^(?:DATA|CONSTANTS)\b[\s\S]*\b[\w]*(?:pwd|pass|password|credential|secret)[\w]*\b[\s\S]*\bVALUE\s+'(?:[^']|'')*'/i.test(statement)
    ) {
      rules.add('HARDCODED_CREDENTIAL')
    }

    const functionName = statement.match(
      /^CALL\s+FUNCTION\s+'([^']+)'/i
    )?.[1]?.toUpperCase()
    if (functionName && UNRELEASED_FUNCTIONS.has(functionName)) {
      rules.add('UNRELEASED_FUNCTION_MODULE')
    }

    if (/^COMMIT\s+WORK\b/i.test(statement)) {
      const nextStatement = statements[index + 1]
      if (!nextStatement || !/^IF\s+sy-subrc\b/i.test(nextStatement)) {
        rules.add('COMMIT_WITHOUT_CHECK')
      }
    }
  }

  for (let index = 0; index < statements.length; index++) {
    if (!/^LOOP\s+AT\b/i.test(statements[index])) continue

    let depth = 1
    for (let cursor = index + 1; cursor < statements.length; cursor++) {
      if (/^LOOP\b/i.test(statements[cursor])) depth++
      if (/^ENDLOOP\b/i.test(statements[cursor]) && --depth === 0) break

      if (
        depth > 0 &&
        /^SELECT\b/i.test(statements[cursor]) &&
        !/\bFOR\s+ALL\s+ENTRIES\b/i.test(statements[cursor])
      ) {
        rules.add('SELECT_IN_LOOP')
      }
    }
  }

  const firstUpdateIndex = statements.findIndex(statement =>
    /^UPDATE\s+(?:konp|lfa1|bseg)\b/i.test(statement)
  )
  if (
    firstUpdateIndex >= 0 &&
    !statements.slice(0, firstUpdateIndex).some(statement =>
      /^AUTHORITY-CHECK\b/i.test(statement)
    )
  ) {
    rules.add('MISSING_AUTHORITY_CHECK')
    rules.add('NO_AUTH_CHECK')
  }

  if (/\bTYPE\s+c\s*18\b|\bLENGTH\s+18\b/i.test(String(proposedCode))) {
    rules.add('MATNR_LENGTH')
  }

  return rules
}

function checkBasicAbapStructure(proposedCode) {
  const statements = splitAbapStatements(proposedCode)
  if (!statements.length) return false

  let loopDepth = 0
  let ifDepth = 0

  for (const statement of statements) {
    if (!statement.endsWith('.')) return false

    if (/^LOOP\b/i.test(statement)) loopDepth++
    if (/^ENDLOOP\b/i.test(statement) && --loopDepth < 0) return false
    if (/^IF\b/i.test(statement)) ifDepth++
    if (/^ENDIF\b/i.test(statement) && --ifDepth < 0) return false
  }

  return loopDepth === 0 && ifDepth === 0
}

function insertionAnchor(rows, index, currentLineCount) {
  for (let before = index - 1; before >= 0; before--) {
    if (rows[before].currentLine != null) {
      return rows[before].currentLine
    }
  }

  for (let after = index + 1; after < rows.length; after++) {
    if (rows[after].currentLine != null) {
      return rows[after].currentLine - 1
    }
  }

  return currentLineCount
}

function changedRowsAreNearFinding(current, proposed, finding) {
  const line = Number(finding?.line)
  const endLine = Number(finding?.endLine)
  if (!Number.isInteger(line) || line < 1) return false

  const lastFindingLine =
    Number.isInteger(endLine) && endLine >= line ? endLine : line
  const rows = diffLines(current, proposed).rows
  const currentLineCount = splitLines(current).length
  const changedLines = rows.flatMap((row, index) => {
    if (row.type === 'unchanged') return []
    if (
      row.type === 'added' &&
      /^\s*(?:DATA|TYPES|CONSTANTS)\b/i.test(row.proposedText)
    ) {
      return []
    }
    return [row.currentLine == null
      ? insertionAnchor(rows, index, currentLineCount)
      : row.currentLine]
  })

  return changedLines.every(changedLine =>
    changedLine >= line - 5 && changedLine <= lastFindingLine + 5
  )
}

function calculateFixConfidence(finding, currentSource, proposedCode) {
  const current = String(currentSource ?? '')
  const proposed = String(proposedCode ?? '')
  if (isUnchangedProposal(currentSource, proposedCode)) {
    return { score: 0, band: 'LOW', details: NO_CHANGE_SCORE_DETAILS }
  }
  const rule = finding?.rule
  const currentRules = scanProposedCodeRules(finding, current)
  const proposedRules = scanProposedCodeRules(finding, proposed)

  const problemResolved = KNOWN_RULES.has(rule)
    ? !proposedRules.has(rule)
    : !String(finding?.problemCode ?? finding?.statement ?? '')
      .split(/\r?\n/)
      .map(line => line.trim())
      .filter(Boolean)
      .some(line => proposed.includes(line))

  const problemPoints = problemResolved ? 40 : 0
  const hasNewFindings = [...proposedRules].some(candidate =>
    !currentRules.has(candidate)
  )
  const newFindingPoints = hasNewFindings ? 0 : 20
  const nearbyPoints =
    changedRowsAreNearFinding(current, proposed, finding) ? 15 : 0
  const structurePoints = checkBasicAbapStructure(proposed) ? 15 : 0
  const reviewPoints = Math.max(
    0,
    10 - splitLines(proposed)
      .filter(line => /REVIEW:/i.test(line))
      .length * 5
  )

  const score =
    problemPoints +
    newFindingPoints +
    nearbyPoints +
    structurePoints +
    reviewPoints
  const band =
    score >= 80 ? 'HIGH' :
      score >= 50 ? 'MEDIUM' :
        'LOW'
  const details = [
    'mock rule checks',
    `Problem pattern/line: ${problemPoints}/40`,
    `No new findings: ${newFindingPoints}/20`,
    `Nearby source changes: ${nearbyPoints}/15`,
    `Basic ABAP structure: ${structurePoints}/15`,
    `REVIEW lines: ${reviewPoints}/10`
  ].join('\n')

  return { score, band, details }
}

module.exports = {
  calculateFixConfidence,
  scanProposedCodeRules,
  checkBasicAbapStructure,
  splitAbapStatements
}
