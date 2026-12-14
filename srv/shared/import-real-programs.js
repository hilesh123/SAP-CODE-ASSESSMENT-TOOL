const cds = require('@sap/cds')
const { createHash } = require('node:crypto')
const { createReadStream, readFileSync } = require('node:fs')
const { readFile, readdir } = require('node:fs/promises')
const readline = require('node:readline')
const path = require('node:path')
const { inflateRawSync } = require('node:zlib')
const { scanProgram } = require('./abap-scanner')
const { recalcObjectGrade } = require('./recalculate-object-grade')
const mockPrograms = require('./mock-programs')

const realProgramsDirectory = path.join(__dirname, '..', '..', 'db', 'real')
const sourceFilePattern = /\.(?:abap|txt|xlsx)$/i
const programDeclarationPattern =
  /^\s*(?:\uFEFF)?\s*(?:REPORT|PROGRAM)\s+([A-Z0-9_/$#]+)(?=\s|\.|$)/i
const includePattern = /^\s*INCLUDE\s+([A-Z0-9_/$#]+)\b/i
const scannerMessagePrefix = '[ABAP Scanner]'

function zipEntries(buffer) {
  const endSignature = 0x06054b50
  const directorySignature = 0x02014b50
  const localSignature = 0x04034b50
  const minimumEndOffset = Math.max(0, buffer.length - 22 - 0xffff)
  let endOffset = -1

  for (let offset = buffer.length - 22; offset >= minimumEndOffset; offset -= 1) {
    if (
      buffer.readUInt32LE(offset) === endSignature &&
      offset + 22 + buffer.readUInt16LE(offset + 20) === buffer.length
    ) {
      endOffset = offset
      break
    }
  }
  if (endOffset < 0) throw new Error('Invalid XLSX ZIP directory')

  const entryCount = buffer.readUInt16LE(endOffset + 10)
  let directoryOffset = buffer.readUInt32LE(endOffset + 16)
  const entries = new Map()

  for (let index = 0; index < entryCount; index += 1) {
    if (buffer.readUInt32LE(directoryOffset) !== directorySignature) {
      throw new Error('Invalid XLSX ZIP entry')
    }
    const flags = buffer.readUInt16LE(directoryOffset + 8)
    const method = buffer.readUInt16LE(directoryOffset + 10)
    const compressedSize = buffer.readUInt32LE(directoryOffset + 20)
    const nameLength = buffer.readUInt16LE(directoryOffset + 28)
    const extraLength = buffer.readUInt16LE(directoryOffset + 30)
    const commentLength = buffer.readUInt16LE(directoryOffset + 32)
    const localOffset = buffer.readUInt32LE(directoryOffset + 42)
    const nameStart = directoryOffset + 46
    const name = buffer.toString('utf8', nameStart, nameStart + nameLength)

    if (flags & 1) throw new Error(`Encrypted XLSX entry is not supported: ${name}`)
    if (method !== 0 && method !== 8) {
      throw new Error(`Unsupported XLSX compression method ${method}: ${name}`)
    }
    if (buffer.readUInt32LE(localOffset) !== localSignature) {
      throw new Error(`Invalid XLSX local entry: ${name}`)
    }

    const localNameLength = buffer.readUInt16LE(localOffset + 26)
    const localExtraLength = buffer.readUInt16LE(localOffset + 28)
    const dataStart = localOffset + 30 + localNameLength + localExtraLength
    const dataEnd = dataStart + compressedSize
    entries.set(name, { method, dataStart, dataEnd })
    directoryOffset += 46 + nameLength + extraLength + commentLength
  }

  return entries
}

function readZipEntry(buffer, entries, name) {
  const entry = entries.get(name)
  if (!entry) return null
  if (entry.dataStart < 0 || entry.dataEnd > buffer.length) {
    throw new Error(`Invalid XLSX data range: ${name}`)
  }
  const compressed = buffer.subarray(entry.dataStart, entry.dataEnd)
  return entry.method === 0 ? compressed : inflateRawSync(compressed)
}

function xmlAttributes(xml) {
  const attributes = Object.create(null)
  for (const match of xml.matchAll(/([A-Za-z_][\w:.-]*)="([^"]*)"/g)) {
    attributes[match[1]] = decodeXml(match[2])
  }
  return attributes
}

function decodeXml(value) {
  return value.replace(
    /&(#x[\da-f]+|#\d+|amp|lt|gt|quot|apos);/g,
    (entity, name) => {
      if (name === 'amp') return '&'
      if (name === 'lt') return '<'
      if (name === 'gt') return '>'
      if (name === 'quot') return '"'
      if (name === 'apos') return "'"
      const codePoint = name[1].toLowerCase() === 'x'
        ? Number.parseInt(name.slice(2), 16)
        : Number.parseInt(name.slice(1), 10)
      return String.fromCodePoint(codePoint)
    }
  )
}

function textRuns(xml) {
  return Array.from(xml.matchAll(/<t\b[^>]*>([\s\S]*?)<\/t>/g), match =>
    decodeXml(match[1])
  ).join('')
}

function worksheetToSourceLines(xml, sharedStrings) {
  const lines = []
  for (const row of xml.matchAll(/<row\b[^>]*>([\s\S]*?)<\/row>/g)) {
    const values = []
    for (const cell of row[1].matchAll(/<c\b([^>]*?)(?:\/>|>([\s\S]*?)<\/c>)/g)) {
      const attributes = xmlAttributes(cell[1])
      const content = cell[2] || ''
      let value = ''
      if (attributes.t === 's') {
        const index = Number.parseInt(content.match(/<v\b[^>]*>([\s\S]*?)<\/v>/)?.[1], 10)
        value = sharedStrings[index] || ''
      } else if (attributes.t === 'inlineStr') {
        value = textRuns(content)
      } else {
        value = decodeXml(content.match(/<v\b[^>]*>([\s\S]*?)<\/v>/)?.[1] || '')
      }
      values.push(value)
    }
    if (values.length > 1 && /^\d+$/.test(values[0].trim())) values.shift()
    lines.push(...values
      .filter(value => value !== '')
      .join('\t')
      .split(/\r\n?|\n/))
  }
  return lines
}

function spreadsheetSharedStrings(xml) {
  return Array.from(xml.matchAll(/<si\b[^>]*>([\s\S]*?)<\/si>/g), item =>
    textRuns(item[1])
  )
}

function spreadsheetWorksheetPaths(workbookXml, relationshipsXml) {
  const relationships = new Map()
  for (const relation of relationshipsXml.matchAll(/<Relationship\b([^>]*)\/?>/g)) {
    const attributes = xmlAttributes(relation[1])
    if (attributes.Id && attributes.Target) relationships.set(attributes.Id, attributes.Target)
  }

  const paths = []
  for (const sheet of workbookXml.matchAll(/<sheet\b([^>]*)\/?>/g)) {
    const relationshipId = xmlAttributes(sheet[1])['r:id']
    const target = relationships.get(relationshipId)
    if (!target) throw new Error(`Missing XLSX worksheet relationship: ${relationshipId}`)
    paths.push(
      target.startsWith('/')
        ? target.slice(1)
        : path.posix.normalize(path.posix.join('xl', target))
    )
  }
  return paths
}

async function* readSpreadsheetLines(file) {
  const buffer = await readFile(file)
  const entries = zipEntries(buffer)
  const workbookXml = readZipEntry(buffer, entries, 'xl/workbook.xml')?.toString('utf8')
  const relationshipsXml = readZipEntry(
    buffer,
    entries,
    'xl/_rels/workbook.xml.rels'
  )?.toString('utf8')
  if (!workbookXml || !relationshipsXml) {
    throw new Error(`Invalid XLSX workbook structure: ${path.basename(file)}`)
  }

  const sharedStringsXml = readZipEntry(buffer, entries, 'xl/sharedStrings.xml')
  const sharedStrings = sharedStringsXml
    ? spreadsheetSharedStrings(sharedStringsXml.toString('utf8'))
    : []
  const worksheetPaths = spreadsheetWorksheetPaths(workbookXml, relationshipsXml)
  if (!worksheetPaths.length) throw new Error(`No worksheets found: ${path.basename(file)}`)

  for (const worksheetPath of worksheetPaths) {
    const worksheet = readZipEntry(buffer, entries, worksheetPath)
    if (!worksheet) throw new Error(`Missing XLSX worksheet: ${worksheetPath}`)
    yield* worksheetToSourceLines(worksheet.toString('utf8'), sharedStrings)
  }
}

async function listSourceFiles(directory) {
  const files = []

  async function visit(currentDirectory) {
    const entries = await readdir(currentDirectory, { withFileTypes: true })
    for (const entry of entries) {
      const entryPath = path.join(currentDirectory, entry.name)
      if (entry.isDirectory()) {
        await visit(entryPath)
      } else if (entry.isFile() && sourceFilePattern.test(entry.name)) {
        files.push(entryPath)
      }
    }
  }

  await visit(directory)
  return files.sort((left, right) => left.localeCompare(right))
}

function parseCsvRow(line) {
  const fields = []
  let field = ''
  let quoted = false

  for (let index = 0; index < line.length; index += 1) {
    const character = line[index]
    if (character === '"') {
      if (quoted && line[index + 1] === '"') {
        field += '"'
        index += 1
      } else {
        quoted = !quoted
      }
    } else if (character === ',' && !quoted) {
      fields.push(field)
      field = ''
    } else {
      field += character
    }
  }
  if (quoted) throw new Error('Unclosed quoted field')
  fields.push(field)
  return fields
}

async function readProgramIndex(directory, types = new Map()) {
  const indexFile = path.join(directory, 'index.csv')
  const input = createReadStream(indexFile, { encoding: 'utf8' })
  const lines = readline.createInterface({ input, crlfDelay: Infinity })
  const names = new Set()
  let programColumn = -1
  let typeColumn = -1
  let lineNumber = 0

  try {
    for await (const rawLine of lines) {
      lineNumber += 1
      const line = lineNumber === 1 ? rawLine.replace(/^\uFEFF/, '') : rawLine
      if (!line.trim()) continue
      const fields = parseCsvRow(line)

      if (programColumn < 0) {
        programColumn = fields.findIndex(field => field.trim().toLowerCase() === 'program')
        typeColumn = fields.findIndex(field => field.trim().toLowerCase() === 'type')
        if (programColumn < 0) {
          throw new Error(`${path.basename(indexFile)} is missing the program column`)
        }
        continue
      }

      const name = fields[programColumn]?.trim()
      if (!name) throw new Error(`Missing program name on ${path.basename(indexFile)}:${lineNumber}`)
      names.add(name.toUpperCase())
      if (typeColumn >= 0) types.set(name.toUpperCase(), (fields[typeColumn] || '').trim().toUpperCase())
    }
  } catch (error) {
    if (error.code !== 'ENOENT') {
      throw new Error(`Unable to read ${path.basename(indexFile)}: ${error.message}`, {
        cause: error
      })
    }
    throw error
  } finally {
    lines.close()
    input.destroy()
  }

  if (programColumn < 0) throw new Error(`${path.basename(indexFile)} has no header row`)
  return names
}

async function* splitProgramLines(lines) {
  let programName = null
  let programLines = []
  let prefixLines = []
  const includeNames = new Set()

  for await (const rawLine of lines) {
    const line = rawLine.replace(/^\uFEFF/, '')
    const declaration = programDeclarationPattern.exec(line)
    if (declaration) {
      if (programName) {
        yield {
          type: 'program',
          name: programName.toUpperCase(),
          source: `${programLines.join('\n')}\n`
        }
        programLines = []
        prefixLines = []
      } else {
        programLines = prefixLines
        prefixLines = []
      }

      programName = declaration[1].toUpperCase()
      programLines.push(line)
      continue
    }

    const include = includePattern.exec(line)
    if (include && !programName) includeNames.add(include[1].toUpperCase())

    if (programName) programLines.push(line)
    else prefixLines.push(line)
  }

  if (programName) {
    yield {
      type: 'program',
      name: programName,
      source: `${programLines.join('\n')}\n`
    }
    return
  }

  yield {
    type: 'unsplittable',
    reason: includeNames.size
      ? `include-only source (${Array.from(includeNames).join(', ')})`
      : 'no static REPORT or PROGRAM statement',
    source: prefixLines.length ? `${prefixLines.join('\n')}\n` : ''
  }
}

async function* sourceLines(file) {
  if (/\.xlsx$/i.test(file)) {
    yield* readSpreadsheetLines(file)
    return
  }

  const input = createReadStream(file, { encoding: 'utf8' })
  const lines = readline.createInterface({ input, crlfDelay: Infinity })
  try {
    for await (const line of lines) yield line
  } finally {
    lines.close()
    input.destroy()
  }
}

async function insertProgram(db, name, source) {
  const { MockObject, ObjectVersion, MockUsage } = cds.entities('assessment.mock')

  return db.tx(async tx => {
    const existing = await tx.run(
      cds.ql.SELECT.from(MockObject).columns('name').where({ name })
    )
    if (existing.length) return false

    const createdAt = new Date().toISOString()
    await tx.run(cds.ql.INSERT.into(MockObject).entries({
      name,
      objectType: 'PROG',
      packageName: 'ZREAL',
      ownerName: null,
      currentVersion: 1
    }))
    await tx.run(cds.ql.INSERT.into(ObjectVersion).entries({
      objectName: name,
      versionNo: 1,
      source,
      sourceHash: createHash('sha256').update(source).digest('hex'),
      changedBy: 'ECC_IMPORT',
      reason: 'Imported from db/real',
      createdAt
    }))
    await tx.run(cds.ql.INSERT.into(MockUsage).entries({
      objectName: name,
      runs90d: 0,
      lastUsed: null
    }))
    return true
  })
}

async function hasImportedVersion(db, name) {
  const { ObjectVersion } = cds.entities('assessment.mock')
  const versions = await db.run(
    cds.ql.SELECT.from(ObjectVersion)
      .columns('objectName')
      .where({ objectName: name, changedBy: 'ECC_IMPORT' })
      .limit(1)
  )
  return versions.length > 0
}

function resolveInclude(name) {
  const directory = path.resolve(realProgramsDirectory, 'includes')
  const file = path.resolve(directory, `${name}.abap`)
  const relative = path.relative(directory, file)
  if (relative.startsWith('..') || path.isAbsolute(relative)) {
    throw new Error(`Invalid include name: ${name}`)
  }
  try {
    return readFileSync(file, 'utf8')
  } catch (error) {
    if (error.code === 'ENOENT') return null
    throw error
  }
}

// Same finding, same ID on every start; repeats within one object get a counter.
function buildFindingIds(name, findings) {
  const seen = new Map()
  return findings.map(finding => {
    const base = [name, finding.ruleCode, finding.line, finding.codeSnippet ?? ''].join('|')
    const count = seen.get(base) || 0
    seen.set(base, count + 1)
    const hex = createHash('sha1').update(count ? `${base}|${count}` : base).digest('hex')
    const variant = ((parseInt(hex[16], 16) & 0x3) | 0x8).toString(16)
    return `${hex.slice(0, 8)}-${hex.slice(8, 12)}-5${hex.slice(13, 16)}-${variant}${hex.slice(17, 20)}-${hex.slice(20, 32)}`
  })
}

async function scanAndPersistProgram(db, name, source, type, includeResolver = resolveInclude) {
  const { Finding } = cds.entities('assessment.mock')
  const findings = scanProgram(source, name, {
    isMain: ['1', 'M', 'S'].includes(type),
    resolveInclude: includeResolver
  })
  const findingIds = buildFindingIds(name, findings)
  const result = await db.tx(async tx => {
    const oldScannerFindings = await tx.run(
      cds.ql.SELECT.from(Finding)
        .columns('ID', 'message')
        .where({ object_name: name, status: 'OPEN' })
    )
    const oldIds = oldScannerFindings
      .filter(finding => finding.message?.startsWith(scannerMessagePrefix))
      .map(finding => finding.ID)
    if (oldIds.length) {
      await tx.run(cds.ql.DELETE.from(Finding).where({ ID: { in: oldIds } }))
    }

    if (findings.length) {
      await tx.run(cds.ql.INSERT.into(Finding).entries(findings.map((finding, index) => ({
        ID: findingIds[index],
        object_name: name,
        category: finding.category,
        rule: finding.ruleCode,
        severity: finding.severity,
        line: finding.line,
        message: `${scannerMessagePrefix} ${finding.message}`,
        statement: finding.codeSnippet,
        includeName: finding.include,
        status: 'OPEN'
      }))))
    }

    const grade = await recalcObjectGrade(name, tx)
    const highFindings = await tx.run(
      cds.ql.SELECT.from(Finding).columns('severity').where({ object_name: name, severity: 'HIGH' })
    )
    return { grade, findings, highFindings: highFindings.length }
  })
  return result
}

async function importRealPrograms(db) {
  const rawLimit = process.env.REAL_IMPORT_LIMIT
  if (rawLimit !== undefined && (!/^\d+$/.test(rawLimit) || !Number.isSafeInteger(Number(rawLimit)))) {
    throw new Error('REAL_IMPORT_LIMIT must be a non-negative integer')
  }
  const limit = rawLimit === undefined ? Infinity : Number(rawLimit)
  const excluded = new Set(mockPrograms.map(program => program.name.toUpperCase()))
  const indexedTypes = new Map()
  let files
  try {
    files = await listSourceFiles(realProgramsDirectory)
  } catch (error) {
    if (error.code !== 'ENOENT') throw error
    console.warn(`Real program directory not found: ${realProgramsDirectory}`)
    console.log('Programs found in db/real: none')
    return
  }

  let indexedNames
  try {
    indexedNames = await readProgramIndex(realProgramsDirectory, indexedTypes)
  } catch (error) {
    if (error.code !== 'ENOENT') throw error
    console.warn('db/real/index.csv not found; sources without REPORT/PROGRAM statements will be skipped.')
    indexedNames = new Set()
  }

  const imported = []
  const skipped = []
  const seenNames = new Set()
  let processed = 0
  const scanSummary = {
    objects: [],
    findingsByRule: new Map(),
    levels: { A: 0, B: 0, C: 0, D: 0 }
  }

  filesLoop: for (const file of files) {
    const relative = path.relative(path.join(realProgramsDirectory, 'includes'), file)
    if (relative && !relative.startsWith('..') && !path.isAbsolute(relative)) continue
    for await (const sourceEntry of splitProgramLines(sourceLines(file))) {
      let entry = sourceEntry
      if (entry.type === 'unsplittable') {
        const indexedName = path.parse(file).name.toUpperCase()
        if (indexedNames.has(indexedName)) {
          entry = { type: 'program', name: indexedName, source: entry.source }
        } else {
          skipped.push({ file, reason: entry.reason })
          continue
        }
      }

      if (entry.name.length > 30) {
        skipped.push({
          file,
          reason: `program name ${entry.name} exceeds the 30-character object-name limit`
        })
        continue
      }
      if (seenNames.has(entry.name)) {
        continue
      }
      seenNames.add(entry.name)
      if (excluded.has(entry.name)) {
        continue
      }
      if (processed >= limit) break filesLoop
      processed++

      const added = await insertProgram(db, entry.name, entry.source)
      if (added) {
        imported.push(entry.name)
      }
      if (added || await hasImportedVersion(db, entry.name)) {
        const scanResult = await scanAndPersistProgram(db, entry.name, entry.source, indexedTypes.get(entry.name))
        for (const finding of scanResult.findings) {
          scanSummary.findingsByRule.set(
            finding.ruleCode,
            (scanSummary.findingsByRule.get(finding.ruleCode) || 0) + 1
          )
        }
        scanSummary.levels[scanResult.grade.cleanCoreLevel]++
        scanSummary.objects.push({
          name: entry.name,
          level: scanResult.grade.cleanCoreLevel,
          highFindings: scanResult.highFindings
        })
      }
    }
  }

  const summary = ['ABAP scan summary:']
  summary.push(`  Objects imported: ${imported.length}`)
  summary.push(`  Objects skipped: ${skipped.length}`)
  for (const item of skipped) summary.push(`    ${path.basename(item.file)}: ${item.reason}`)
  summary.push(`  Objects scanned: ${scanSummary.objects.length}`)
  summary.push('  Findings by ruleCode:')
  if (!scanSummary.findingsByRule.size) summary.push('    (none)')
  for (const [ruleCode, count] of [...scanSummary.findingsByRule].sort(([a], [b]) => a.localeCompare(b))) {
    summary.push(`    ${ruleCode}: ${count}`)
  }
  summary.push(`  Objects per level: A ${scanSummary.levels.A}, B ${scanSummary.levels.B}, C ${scanSummary.levels.C}, D ${scanSummary.levels.D}`)
  const worstObjects = scanSummary.objects
    .sort((left, right) =>
      right.highFindings - left.highFindings ||
      left.name.localeCompare(right.name)
    )
    .slice(0, 10)
  summary.push('  10 objects with the most HIGH findings:')
  if (!worstObjects.length) summary.push('    (none)')
  for (const object of worstObjects) {
    summary.push(`    ${object.name}: ${object.highFindings} HIGH (${object.level})`)
  }
  console.log(summary.join('\n'))
}

module.exports = importRealPrograms
module.exports.listSourceFiles = listSourceFiles
module.exports.readProgramIndex = readProgramIndex
module.exports.splitProgramLines = splitProgramLines
module.exports.worksheetToSourceLines = worksheetToSourceLines
module.exports.scanAndPersistProgram = scanAndPersistProgram
module.exports.buildFindingIds = buildFindingIds
module.exports.resolveInclude = resolveInclude
