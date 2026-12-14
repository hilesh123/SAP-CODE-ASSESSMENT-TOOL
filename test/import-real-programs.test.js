const assert = require('node:assert/strict')
const { mkdtemp, mkdir, rm, writeFile } = require('node:fs/promises')
const os = require('node:os')
const path = require('node:path')
const test = require('node:test')
const cds = require('@sap/cds')
const {
  listSourceFiles,
  readProgramIndex,
  scanAndPersistProgram,
  splitProgramLines,
  worksheetToSourceLines
} = require('../srv/shared/import-real-programs')

test('recursively lists supported source files and ignores the CSV index', async () => {
  const directory = await mkdtemp(path.join(os.tmpdir(), 'real-programs-'))
  try {
    await writeFile(path.join(directory, 'one.abap'), 'REPORT one.')
    await writeFile(path.join(directory, 'two.TXT'), 'PROGRAM two.')
    await writeFile(path.join(directory, 'three.XLSX'), 'spreadsheet')
    await writeFile(path.join(directory, 'index.csv'), 'program,file')
    const nestedDirectory = path.join(directory, 'programs', 'part1')
    await mkdir(nestedDirectory, { recursive: true })
    await writeFile(path.join(nestedDirectory, 'three.txt'), 'REPORT three.')

    const files = await listSourceFiles(directory)
    assert.deepEqual(files.map(file => path.basename(file)).sort(), [
      'one.abap',
      'three.XLSX',
      'three.txt',
      'two.TXT'
    ])
  } finally {
    await rm(directory, { recursive: true, force: true })
  }
})

test('reads program names from the CSV index', async () => {
  const directory = await mkdtemp(path.join(os.tmpdir(), 'real-program-index-'))
  try {
    await writeFile(
      path.join(directory, 'index.csv'),
      'program,type,lines,name_length\n"yfirst",S,13,6\nYSECOND,1,12,7\n'
    )
    const types = new Map()
    const names = await readProgramIndex(directory, types)
    assert.deepEqual([...names], ['YFIRST', 'YSECOND'])
    assert.deepEqual([...types], [['YFIRST', 'S'], ['YSECOND', '1']])
  } finally {
    await rm(directory, { recursive: true, force: true })
  }
})

test('scans and persists findings and recalculates the object grade', async () => {
  cds.model = cds.linked(await cds.load(path.join(__dirname, '..', 'db', 'schema.cds')))
  let rows = [
    { ID: 'old', object_name: 'ZTEST', status: 'OPEN', message: '[ABAP Scanner] old' },
    { ID: 'manual', object_name: 'ZTEST', status: 'OPEN', category: 'ATC', rule: 'OTHER', severity: 'LOW', message: 'manual' }
  ]
  let grade
  const tx = {
    async run(query) {
      if (query.SELECT) {
        if (query.SELECT.columns.length === 1 && query.SELECT.columns[0].ref?.[0] === 'severity') {
          return rows.filter(row => row.severity === 'HIGH')
        }
        return query.SELECT.columns.some(column => column.ref?.[0] === 'ID')
          ? rows.filter(row => row.status === 'OPEN')
          : rows
      }
      if (query.DELETE) {
        assert.match(JSON.stringify(query.DELETE.where), /old/)
        assert.doesNotMatch(JSON.stringify(query.DELETE.where), /manual/)
        rows = rows.filter(row => row.ID !== 'old')
      } else if (query.INSERT) {
        rows.push(...query.INSERT.entries)
      } else if (query.UPDATE) {
        grade = query.UPDATE.data
      } else {
        throw new Error('Unexpected query')
      }
    }
  }
  const db = { tx: fn => fn(tx) }
  const source = 'REPORT ztest.\nINCLUDE zinc.\nSELECT * FROM mara INTO TABLE lt_mara.\nUPDATE bseg FROM TABLE lt_rows.\n'
  const result = await scanAndPersistProgram(db, 'ZTEST', source, 'S', name =>
    name === 'ZINC' ? 'SELECT * FROM bseg INTO TABLE lt_bseg.' : null
  )

  assert.ok(result.findings.some(finding => finding.ruleCode === 'S4_DIRECT_STANDARD_TABLE_WRITE'))
  assert.ok(rows.some(row => row.includeName === 'ZINC' && row.rule === 'S4_FI_LINEITEM_TABLE'))
  assert.ok(rows.some(row => row.rule === 'MISSING_AUTHORITY_CHECK'))
  assert.ok(rows.some(row => row.ID === 'manual'))
  for (const row of rows.filter(row => row.ID !== 'manual')) {
    assert.equal(row.status, 'OPEN')
    assert.match(row.message, /^\[ABAP Scanner\] /)
    assert.equal(Object.hasOwn(row, 'problemCode'), false)
    assert.equal(Object.hasOwn(row, 'proposedCode'), false)
  }
  assert.equal(grade.cleanCoreLevel, 'D')
  assert.equal(grade.overallStatus, 'Critical')
  assert.equal(result.highFindings, rows.filter(row => row.severity === 'HIGH').length)

  rows = []
  await scanAndPersistProgram(db, 'ZTEST', source, 'I', () => null)
  assert.equal(rows.some(row => row.rule === 'MISSING_AUTHORITY_CHECK'), false)
})

test('finding IDs are deterministic, unique UUIDs', () => {
  const { scanProgram } = require('../srv/shared/abap-scanner')
  const { buildFindingIds } = require('../srv/shared/import-real-programs')
  const source = [
    'REPORT ztest.',
    'SELECT * FROM mara INTO TABLE lt_mara.',
    'MOVE a TO b.',
    'SELECT * FROM mara INTO TABLE lt_mara.',
    'WRITE / 1.'
  ].join('\n')
  const scan = () => scanProgram(source, 'ZTEST', { isMain: true, resolveInclude: () => null })
  const first = buildFindingIds('ZTEST', scan())
  const second = buildFindingIds('ZTEST', scan())
  assert.ok(first.length > 0)
  assert.deepEqual(first, second)
  assert.equal(new Set(first).size, first.length)
  for (const id of first) {
    assert.match(id, /^[0-9a-f]{8}-[0-9a-f]{4}-5[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/)
  }

  // Identical findings of one object stay unique, and the object name is part of the ID
  const twin = { ruleCode: 'R', line: 3, codeSnippet: 'X' }
  const ids = buildFindingIds('ZTEST', [twin, twin])
  assert.notEqual(ids[0], ids[1])
  assert.deepEqual(buildFindingIds('ZTEST', [twin, twin]), ids)
  assert.notEqual(buildFindingIds('ZOTHER', [twin])[0], ids[0])
  assert.notEqual(buildFindingIds('ZTEST', [{ ...twin, line: 4 }])[0], ids[0])
})

test('splits programs, uppercases names, and keeps includes in their program', async () => {
  const lines = [
    '* Export header',
    'REPORT zfirst.',
    'INCLUDE zfirsttop.',
    'WRITE / 1.',
    'PROGRAM zsecond.',
    'INCLUDE zsecondtop.'
  ]
  const programs = []
  for await (const entry of splitProgramLines(lines)) programs.push(entry)

  assert.deepEqual(programs.map(program => program.name), ['ZFIRST', 'ZSECOND'])
  assert.match(programs[0].source, /INCLUDE zfirsttop\./)
  assert.match(programs[0].source, /Export header/)
  assert.match(programs[1].source, /INCLUDE zsecondtop\./)
})

test('reports include-only files as unsplittable instead of importing them', async () => {
  const entries = []
  for await (const entry of splitProgramLines([
    'INCLUDE zshared_top.',
    'FORM do_work.',
    'ENDFORM.'
  ])) entries.push(entry)

  assert.deepEqual(entries, [{
    type: 'unsplittable',
    reason: 'include-only source (ZSHARED_TOP)',
    source: 'INCLUDE zshared_top.\nFORM do_work.\nENDFORM.\n'
  }])
})

test('reads XLSX worksheet rows from inline and shared-string cells', () => {
  const worksheet = [
    '<worksheet><sheetData>',
    '<row r="1"><c r="A1" t="inlineStr"><is><t>1</t></is></c>',
    '<c r="B1" t="inlineStr"><is><t>REPORT zfirst.&#10;WRITE / 1.</t></is></c></row>',
    '<row r="2"><c r="A2" t="s"><v>0</v></c></row>',
    '</sheetData></worksheet>'
  ].join('')

  assert.deepEqual(worksheetToSourceLines(worksheet, ['PROGRAM zsecond.']), [
    'REPORT zfirst.',
    'WRITE / 1.',
    'PROGRAM zsecond.'
  ])
})
