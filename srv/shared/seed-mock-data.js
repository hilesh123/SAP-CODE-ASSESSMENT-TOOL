const cds = require('@sap/cds')
const { createHash } = require('node:crypto')
const { readFile } = require('node:fs/promises')
const path = require('node:path')
const importRealPrograms = require('./import-real-programs')
const { CLASSIC_LIST_OUTPUT_SUGGESTION } = require('./abap-scanner')
const { recalcAllObjectGrades } = require('./recalculate-object-grade')

const programs = require('./mock-programs')

const programPackages = {
  ZFI_GL_REPORT: 'ZFI',
  ZMM_PO_LOADER: 'ZMM',
  ZSD_PRICE_UPD: 'ZSD',
  ZHR_PAYROLL_X: 'ZHR',
  ZMM_BATCH_CHK: 'ZMM',
  ZBC_LOG_UTIL: 'ZBC'
}

const addedDependencies = [
  { objectName: 'ZFI_GL_REPORT', dependsOn: 'BSEG', dependencyType: 'TABLE' },
  { objectName: 'ZMM_PO_LOADER', dependsOn: 'EKKO', dependencyType: 'TABLE' },
  { objectName: 'ZMM_PO_LOADER', dependsOn: 'EKPO', dependencyType: 'TABLE' },
  { objectName: 'ZSD_PRICE_UPD', dependsOn: 'KONP', dependencyType: 'TABLE' },
  { objectName: 'ZHR_PAYROLL_X', dependsOn: 'HR_READ_INFOTYPE', dependencyType: 'FUNCTION' },
  { objectName: 'ZMM_BATCH_CHK', dependsOn: 'I_BATCH', dependencyType: 'CDS_VIEW' },
  { objectName: 'ZBC_LOG_UTIL', dependsOn: 'USR02', dependencyType: 'TABLE' }
]

const findings = [
  {
    object_name: 'ZOLD_REPORT', category: 'ATC', rule: 'OBSOLETE_STATEMENT', severity: 'HIGH', line: 12,
    message: 'Obsolete statement: MOVE ... TO', suggestedFix: 'Use a modern assignment.',
    cleanCoreLevel: 'B', cleanCoreReason: 'The code uses obsolete classic ABAP syntax instead of released, current syntax.',
    cleanCoreLevelAfterFix: 'A'
  },
  {
    object_name: 'ZOLD_REPORT', category: 'PERFORMANCE', rule: 'SELECT_STAR', severity: 'MEDIUM', line: 30,
    message: 'SELECT * on MARA', suggestedFix: 'Select only required fields.',
    cleanCoreLevel: 'C', cleanCoreReason: 'The unrestricted SELECT accesses an internal table structure instead of a stable released view.',
    cleanCoreLevelAfterFix: 'B'
  },
  {
    object_name: 'ZOLD_REPORT', category: 'SECURITY', rule: 'NO_AUTH_CHECK', severity: 'HIGH', line: 45,
    message: 'Missing authority check', suggestedFix: 'Add an appropriate authority check.',
    cleanCoreLevel: 'C', cleanCoreReason: 'The program performs work without an explicit authorization check.',
    cleanCoreLevelAfterFix: 'A'
  },
  {
    object_name: 'ZOLD_REPORT', category: 'CLEAN_CORE', rule: 'UNRELEASED_API', severity: 'HIGH', line: 30,
    message: 'Direct MARA access; use I_Product', suggestedFix: 'Use the released I_Product view.',
    cleanCoreLevel: 'C', cleanCoreReason: 'Direct access to MARA should be replaced with the released I_Product view.',
    cleanCoreLevelAfterFix: 'A'
  },
  {
    object_name: 'ZOLD_REPORT', category: 'CLEAN_CORE', rule: 'CLASSIC_LIST_OUTPUT', severity: 'LOW', line: 48,
    message: 'Classic list output with WRITE', suggestedFix: CLASSIC_LIST_OUTPUT_SUGGESTION
  },
  {
    object_name: 'ZFI_VENDOR_UPD', category: 'CLEAN_CORE', rule: 'DIRECT_LFA1_UPDATE', severity: 'HIGH', line: 22,
    message: 'Direct update of LFA1 (use BP APIs in S/4)', suggestedFix: 'Use a released Business Partner API.',
    cleanCoreLevel: 'D', cleanCoreReason: 'The finding changes the standard LFA1 table directly instead of using a released Business Partner API.',
    cleanCoreLevelAfterFix: 'A'
  },
  {
    object_name: 'ZFI_VENDOR_UPD', category: 'SECURITY', rule: 'NO_AUTH_CHECK', severity: 'HIGH', line: 22,
    message: 'Missing authority check', suggestedFix: 'Add an appropriate authority check.'
  },
  {
    object_name: 'ZMM_STOCK_LIST', category: 'CLEAN_CORE', rule: 'MATNR_LENGTH', severity: 'MEDIUM', line: 8,
    message: 'MATNR length 18 assumption', suggestedFix: 'Use the MATNR data element.',
    cleanCoreLevel: 'C', cleanCoreReason: 'The field uses a fixed 18-character assumption instead of SAP data element semantics.',
    cleanCoreLevelAfterFix: 'A'
  },
  {
    object_name: 'ZHR_UTIL', category: 'CLEAN_CORE', rule: 'CLASSIC_LIST_OUTPUT', severity: 'LOW', line: 4,
    message: 'Classic list output with WRITE', suggestedFix: CLASSIC_LIST_OUTPUT_SUGGESTION
  },
  {
    object_name: 'ZSD_ORDER_RPT', category: 'ATC', rule: 'MISSING_DOCUMENTATION', severity: 'LOW', line: 1,
    message: 'Program is missing documentation', suggestedFix: 'Add program documentation.'
  },
  {
    ID: 'a72fb33f-c562-5e96-8234-9e0e5d3a995c',
    object_name: 'ZFI_GL_REPORT', category: 'PERFORMANCE', rule: 'SELECT_STAR_NO_WHERE', severity: 'HIGH', line: 6,
    message: 'SELECT * on BSEG without a WHERE clause; restrict fields and rows',
    suggestedFix: 'Select only the needed fields and add a WHERE clause on company code and fiscal year.'
  },
  {
    ID: '57dcea90-eb7d-5a81-85f6-e2925aaf638c',
    object_name: 'ZFI_GL_REPORT', category: 'CLEAN_CORE', rule: 'DIRECT_STANDARD_TABLE_READ', severity: 'MEDIUM', line: 6,
    message: 'Direct read of standard table BSEG; use a released CDS view',
    suggestedFix: 'Read journal entry items through the released CDS view I_JournalEntryItem.',
    cleanCoreLevel: 'C', cleanCoreReason: 'Reads classic table BSEG directly instead of a released interface.',
    cleanCoreLevelAfterFix: 'A'
  },
  {
    ID: '93e1437d-12e4-52c6-aaac-3b9e8d7f5950',
    object_name: 'ZMM_PO_LOADER', category: 'PERFORMANCE', rule: 'SELECT_STAR_NO_WHERE', severity: 'MEDIUM', line: 7,
    message: 'SELECT * on EKKO without a WHERE clause',
    suggestedFix: 'Select only the needed fields and filter by company code.'
  },
  {
    ID: '4272414c-df1e-5de5-9dde-e4d2fc457184',
    object_name: 'ZMM_PO_LOADER', category: 'PERFORMANCE', rule: 'SELECT_IN_LOOP', severity: 'HIGH', line: 9,
    message: 'SELECT SINGLE on EKPO inside LOOP; use FOR ALL ENTRIES or a JOIN',
    suggestedFix: 'Read all items once before the loop with FOR ALL ENTRIES and look them up from the internal table.'
  },
  {
    ID: 'ca77752e-48d7-5389-834a-2cf2fb926d74',
    object_name: 'ZSD_PRICE_UPD', category: 'CLEAN_CORE', rule: 'DIRECT_STANDARD_TABLE_UPDATE', severity: 'HIGH', line: 7,
    message: 'Direct UPDATE of standard table KONP; use a released API',
    suggestedFix: 'Wrap the price change in a released API or a custom wrapper class instead of writing to KONP.',
    cleanCoreLevel: 'D', cleanCoreReason: 'Writes directly to a standard pricing table.',
    cleanCoreLevelAfterFix: 'B'
  },
  {
    ID: '1e3b5776-02d0-5d18-b5dc-b96f370a84f6',
    object_name: 'ZSD_PRICE_UPD', category: 'SECURITY', rule: 'MISSING_AUTHORITY_CHECK', severity: 'MEDIUM', line: 7,
    message: 'Database update without AUTHORITY-CHECK',
    suggestedFix: 'Check change authorization before updating.'
  },
  {
    ID: '898987b8-bab9-5ef6-86b9-523b3dffc2f0',
    object_name: 'ZSD_PRICE_UPD', category: 'ATC', rule: 'COMMIT_WITHOUT_CHECK', severity: 'LOW', line: 8,
    message: 'COMMIT WORK without checking the result',
    suggestedFix: 'Use COMMIT WORK AND WAIT and check sy-subrc.'
  },
  {
    ID: 'b6cc6888-f517-5ec3-85a1-eb8870bf4ac5',
    object_name: 'ZHR_PAYROLL_X', category: 'SECURITY', rule: 'HARDCODED_CREDENTIAL', severity: 'HIGH', line: 3,
    message: 'Hardcoded password in source',
    suggestedFix: 'Remove the literal and read the secret from a secure store at runtime.'
  },
  {
    ID: 'c5fbe3f8-7835-5bff-ae0e-b82f31882157',
    object_name: 'ZHR_PAYROLL_X', category: 'CLEAN_CORE', rule: 'UNRELEASED_FUNCTION_MODULE', severity: 'MEDIUM', line: 6,
    message: 'HR_READ_INFOTYPE is not released for cloud development',
    suggestedFix: 'Call a released API or a wrapper that encapsulates the unreleased function module.',
    cleanCoreLevel: 'C', cleanCoreReason: 'Calls an unreleased function module.',
    cleanCoreLevelAfterFix: 'B'
  },
  {
    ID: 'dd5adc08-b9b5-56be-b592-24a1c9f1de07',
    object_name: 'ZHR_PAYROLL_X', category: 'SECURITY', rule: 'SENSITIVE_DATA_OUTPUT', severity: 'HIGH', line: 10,
    message: 'Password written to list output',
    suggestedFix: 'Never print credentials; output a neutral status message.'
  },
  {
    ID: '3b6ae9d0-07ba-5552-8bc1-47dfc95ba3d6',
    object_name: 'ZBC_LOG_UTIL', category: 'CLEAN_CORE', rule: 'DIRECT_STANDARD_TABLE_READ', severity: 'MEDIUM', line: 6,
    message: 'Direct read of standard table USR02',
    suggestedFix: 'Use the released CDS view I_User instead of reading USR02.',
    cleanCoreLevel: 'C', cleanCoreReason: 'Reads the classic user master table directly.',
    cleanCoreLevelAfterFix: 'A'
  },
  {
    ID: '61b64b85-53ec-5774-9847-c73731f13ba1',
    object_name: 'ZBC_LOG_UTIL', category: 'SECURITY', rule: 'SENSITIVE_DATA_OUTPUT', severity: 'HIGH', line: 7,
    message: 'Password hash written to list output',
    suggestedFix: 'Do not output password hashes; print only the user name.'
  }
].map((finding, index) => ({
  ...finding,
  ID: finding.ID || `f0000000-0000-4000-8000-${String(index + 1).padStart(12, '0')}`,
  status: 'OPEN'
}))

async function seedMockData() {
  const { Finding, MockObject, ObjectVersion, MockUsage, MockDependency } =
    cds.entities('assessment.mock')
  const rows = await Promise.all(
    programs.map(async program => {
      const source = await readFile(
        path.join(__dirname, '..', '..', 'db', 'seed', 'programs', `${program.name}.abap`),
        'utf8'
      )
      return {
        program,
        source,
        sourceHash: createHash('sha256').update(source).digest('hex')
      }
    })
  )
  const db = await cds.connect.to('db')

  await db.tx(async tx => {
    const existingObjects = await tx.run(
      cds.ql.SELECT.from(MockObject).columns('name')
    )
    if (existingObjects.length) return

    const createdAt = new Date().toISOString()
    await tx.run(cds.ql.INSERT.into(MockObject).entries(
      rows.map(({ program }) => ({
        name: program.name,
        objectType: 'PROG',
        packageName: programPackages[program.name] || 'ZDEMO',
        ownerName: program.ownerName || null,
        currentVersion: 1
      }))
    ))
    await tx.run(cds.ql.INSERT.into(ObjectVersion).entries(
      rows.map(({ program, source, sourceHash }) => ({
        objectName: program.name,
        versionNo: 1,
        source,
        sourceHash,
        changedBy: 'DEMO_SEED',
        reason: 'Initial mock ECC source',
        createdAt
      }))
    ))
    await tx.run(cds.ql.INSERT.into(MockUsage).entries(
      rows.map(({ program }) => ({
        objectName: program.name,
        runs90d: program.runs90d,
        lastUsed: program.lastUsed
      }))
    ))
    await tx.run(cds.ql.INSERT.into(MockDependency).entries([
      {
        objectName: 'ZSD_ORDER_RPT',
        dependsOn: 'ZHR_UTIL',
        dependencyType: 'PROGRAM'
      },
      ...addedDependencies
    ]))
    await tx.run(cds.ql.INSERT.into(Finding).entries(findings))
  })

  await db.tx(tx => recalcAllObjectGrades(tx))
  await importRealPrograms(db)
}

module.exports = seedMockData
