'use strict';
// Uses node:test (run with: node --test test/). If your npm test uses jest or mocha, tell Copilot to adapt the imports.
const test = require('node:test');
const assert = require('node:assert');
const { scanProgram } = require('../srv/shared/abap-scanner');

const rules = (src, opts) => scanProgram(src, 'ZT', opts).map((f) => f.ruleCode);
const has = (src, rule, opts) => assert.ok(rules(src, opts).includes(rule), rule + ' expected in ' + JSON.stringify(rules(src, opts)));
const hasNot = (src, rule, opts) => assert.ok(!rules(src, opts).includes(rule), rule + ' not expected');

test('SELECT_IN_LOOP positive and negative', () => {
  has('LOOP AT lt INTO ls.\n  SELECT SINGLE matnr FROM mara INTO lv WHERE matnr = ls-matnr.\nENDLOOP.', 'SELECT_IN_LOOP');
  hasNot('SELECT SINGLE matnr FROM mara INTO lv WHERE matnr = x.\nLOOP AT lt INTO ls.\nENDLOOP.', 'SELECT_IN_LOOP');
});
test('FAE without and with check', () => {
  has('SELECT matnr FROM mara INTO TABLE lt FOR ALL ENTRIES IN lk WHERE matnr = lk-matnr.', 'FAE_NO_EMPTY_CHECK');
  hasNot('IF lk IS NOT INITIAL.\nSELECT matnr FROM mara INTO TABLE lt FOR ALL ENTRIES IN lk WHERE matnr = lk-matnr.\nENDIF.', 'FAE_NO_EMPTY_CHECK');
});
test('SELECT_STAR', () => {
  has('SELECT * FROM mara INTO TABLE lt.', 'SELECT_STAR');
  hasNot('SELECT matnr FROM mara INTO TABLE lt.', 'SELECT_STAR');
});
test('BSEG read maps to universal journal rule with line number', () => {
  const f = scanProgram('* header\nDATA x.\nSELECT belnr FROM bseg INTO TABLE lt\n  WHERE bukrs = p.', 'ZT');
  const hit = f.find((x) => x.ruleCode === 'S4_FI_LINEITEM_TABLE');
  assert.ok(hit); assert.strictEqual(hit.line, 3); assert.match(hit.replacement, /I_JournalEntryItem/);
});
test('other S/4 tables', () => {
  has('SELECT * FROM mseg INTO TABLE lt.', 'S4_MATERIAL_DOCUMENT');
  has('SELECT * FROM konv INTO TABLE lt WHERE knumv = x.', 'S4_PRICING_CONDITIONS');
  has('SELECT * FROM vbuk INTO TABLE lt.', 'S4_SD_STATUS_TABLES');
  has('SELECT * FROM kna1 INTO TABLE lt.', 'S4_BUSINESS_PARTNER');
  has('SELECT * FROM glt0 INTO TABLE lt.', 'S4_FI_CO_TOTALS_TABLE');
});
test('direct write to standard table, not internal or Z tables', () => {
  has("UPDATE mara SET mtart = 'X' WHERE matnr = lv.", 'S4_DIRECT_STANDARD_TABLE_WRITE');
  hasNot("UPDATE zmytab SET a = 'X'.", 'S4_DIRECT_STANDARD_TABLE_WRITE');
  hasNot('MODIFY lt_tab FROM ls INDEX 1.', 'S4_DIRECT_STANDARD_TABLE_WRITE');
});
test('comments and strings never match', () => {
  hasNot('* SELECT * FROM bseg.\nDATA x. " SELECT * FROM bseg.', 'S4_FI_LINEITEM_TABLE');
  hasNot("lv = 'SELECT * FROM bseg'.", 'S4_FI_LINEITEM_TABLE');
});
test('CALL TRANSACTION, EXEC SQL, dynamic code, GUI, ALV', () => {
  has("CALL TRANSACTION 'FB01' USING bdc.", 'CALL_TRANSACTION_BDC');
  has('EXEC SQL.\n SELECT 1.\nENDEXEC.', 'EXEC_SQL_KERNEL');
  has('INSERT REPORT lv FROM lt.', 'DYNAMIC_CODE');
  has("CALL FUNCTION 'GUI_DOWNLOAD' EXPORTING filename = f.", 'GUI_FUNCTION');
  has("CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY' EXPORTING x = y.", 'OBSOLETE_ALV_FM');
});
test('credential, file path, matnr, obsolete, list output', () => {
  has("DATA pwd TYPE string VALUE 'secret'.", 'HARDCODED_CREDENTIAL');
  has('OPEN DATASET lv_file FOR OUTPUT IN TEXT MODE.', 'DYNAMIC_FILE_PATH');
  hasNot("OPEN DATASET '/tmp/x' FOR OUTPUT IN TEXT MODE.", 'DYNAMIC_FILE_PATH');
  has('DATA lv_matnr(18) TYPE c.', 'MATNR_LENGTH_18');
  hasNot('DATA lv_matnr TYPE matnr.', 'MATNR_LENGTH_18');
  has('DATA: BEGIN OF itab OCCURS 0, a TYPE i, END OF itab.', 'OBSOLETE_STATEMENT');
  has("WRITE 'hello'.\nWRITE 'x'.", 'CLASSIC_LIST_OUTPUT');
});
test('authority check only for main programs with SELECT', () => {
  has('SELECT matnr FROM mara INTO TABLE lt.', 'MISSING_AUTHORITY_CHECK');
  hasNot("AUTHORITY-CHECK OBJECT 'M_MATE_WRK' ID 'ACTVT' FIELD '03'.\nSELECT matnr FROM mara INTO TABLE lt.", 'MISSING_AUTHORITY_CHECK');
  hasNot('SELECT matnr FROM mara INTO TABLE lt.', 'MISSING_AUTHORITY_CHECK', { isMain: false });
});
test('INCLUDE is followed and reported with the include name', () => {
  const f = scanProgram('INCLUDE zinc.', 'ZMAIN', { resolveInclude: (n) => (n === 'ZINC' ? 'SELECT * FROM bseg INTO TABLE lt.' : null) });
  assert.ok(f.find((x) => x.ruleCode === 'S4_FI_LINEITEM_TABLE' && x.include === 'ZINC'));
});
test('circular include does not loop', () => {
  scanProgram('INCLUDE zinc.', 'ZMAIN', { resolveInclude: () => 'INCLUDE zinc.' });
});
test('cap per rule', () => {
  const src = Array(40).fill('SELECT * FROM mara INTO TABLE lt.').join('\n');
  assert.strictEqual(scanProgram(src, 'ZT').filter((f) => f.ruleCode === 'SELECT_STAR').length, 25);
});
