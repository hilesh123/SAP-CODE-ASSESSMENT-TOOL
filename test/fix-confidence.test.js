const assert = require('node:assert/strict')
const test = require('node:test')
const {
  calculateFixConfidence,
  checkBasicAbapStructure,
  scanProposedCodeRules
} = require('../srv/shared/fix-confidence')

test('clean obsolete-statement proposal scores 100 HIGH', () => {
  const current = [
    'REPORT z_demo.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    'MOVE lv_a TO lv_b.'
  ].join('\n')
  const proposed = [
    'REPORT z_demo.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    'lv_b = lv_a.'
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'OBSOLETE_STATEMENT',
    line: 5,
    problemCode: 'MOVE lv_a TO lv_b.'
  }, current, proposed)

  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('normalized identical proposals score zero without changing real-fix scoring', () => {
  const source = [
    'REPORT z_demo.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    'MOVE lv_a TO lv_b.'
  ].join('\n')
  const unchangedProposal = source.split('\n')
    .map(line => `${line} \t`)
    .join('\r\n') + '\r\n'
  const result = calculateFixConfidence({
    rule: 'OBSOLETE_STATEMENT',
    line: 5,
    problemCode: 'MOVE lv_a TO lv_b.'
  }, source, unchangedProposal)

  assert.equal(result.score, 0)
  assert.equal(result.band, 'LOW')
  assert.equal(result.details, 'No change proposed')

  const realChange = calculateFixConfidence({
    rule: 'OBSOLETE_STATEMENT',
    line: 5,
    problemCode: 'MOVE lv_a TO lv_b.'
  }, source, source.replace('MOVE lv_a TO lv_b.', 'lv_b = lv_a.'))
  assert.equal(realChange.score, 100)
  assert.equal(realChange.band, 'HIGH')
})

test('two trailing REVIEW comments score 90 HIGH', () => {
  const current = [
    'REPORT z_demo.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    'MOVE lv_a TO lv_b.'
  ].join('\n')
  const proposed = [
    'REPORT z_demo.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    'lv_b = lv_a. " REVIEW: field mapping',
    'lv_b = lv_a. " REVIEW: authorization'
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'OBSOLETE_STATEMENT',
    line: 5,
    problemCode: 'MOVE lv_a TO lv_b.'
  }, current, proposed)

  assert.equal(result.score, 90)
  assert.equal(result.band, 'HIGH')
  assert.match(result.details, /Basic ABAP structure: 15\/15/)
  assert.match(result.details, /REVIEW lines: 0\/10/)
})

test('multiline SELECT is a complete structure statement', () => {
  const source = [
    'REPORT z_demo.',
    'DATA lt_items TYPE STANDARD TABLE OF ekpo.',
    'SELECT ebeln matnr',
    '  FROM ekpo',
    '  FOR ALL ENTRIES IN lt_items',
    '  WHERE ebeln = lt_items-ebeln',
    '  INTO TABLE lt_items.'
  ].join('\n')

  assert.equal(checkBasicAbapStructure(source), true)
})

test('multiline CALL FUNCTION is a complete structure statement', () => {
  const source = [
    'REPORT z_demo.',
    'CALL FUNCTION',
    "  'BAPI_BUPA_CENTRAL_CHANGE'",
    '  EXPORTING',
    '    businesspartner = lv_partner.'
  ].join('\n')

  assert.equal(checkBasicAbapStructure(source), true)
})

test('chained DATA declaration is a complete structure statement', () => {
  const source = [
    'REPORT z_demo.',
    'DATA: lv_a TYPE i,',
    '      lv_b TYPE i.'
  ].join('\n')

  assert.equal(checkBasicAbapStructure(source), true)
})

test('SELECT_IN_LOOP fix with a new top declaration scores 100 HIGH', () => {
  const current = [
    'REPORT zmm_po_loader.',
    'DATA lt_ekko TYPE STANDARD TABLE OF ekko.',
    'DATA ls_ekko TYPE ekko.',
    'DATA ls_ekpo TYPE ekpo.',
    'START-OF-SELECTION.',
    'LOOP AT lt_ekko INTO ls_ekko.',
    '  SELECT SINGLE * FROM ekpo INTO ls_ekpo WHERE ebeln = ls_ekko-ebeln.',
    'ENDLOOP.'
  ].join('\n')
  const proposed = [
    'REPORT zmm_po_loader.',
    'DATA lt_ekpo TYPE STANDARD TABLE OF ekpo.',
    'DATA lt_ekko TYPE STANDARD TABLE OF ekko.',
    'DATA ls_ekko TYPE ekko.',
    'DATA ls_ekpo TYPE ekpo.',
    'START-OF-SELECTION.',
    'SELECT ebeln matnr FROM ekpo FOR ALL ENTRIES IN lt_ekko INTO TABLE lt_ekpo WHERE ebeln = lt_ekko-ebeln.',
    'LOOP AT lt_ekko INTO ls_ekko.',
    '  READ TABLE lt_ekpo INTO ls_ekpo WITH KEY ebeln = ls_ekko-ebeln.',
    'ENDLOOP.'
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'SELECT_IN_LOOP',
    line: 7,
    problemCode: 'SELECT SINGLE * FROM ekpo INTO ls_ekpo WHERE ebeln = ls_ekko-ebeln.'
  }, current, proposed)

  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('BAPI_BUPA_CENTRAL_CHANGE vendor fix scores 100 HIGH', () => {
  const current = [
    'REPORT zfi_vendor_upd.',
    'DATA lv_partner TYPE string.',
    'START-OF-SELECTION.',
    'UPDATE lfa1 SET name1 = p_name WHERE lifnr = p_lifnr.'
  ].join('\n')
  const proposed = [
    'REPORT zfi_vendor_upd.',
    'DATA lv_partner TYPE string.',
    'START-OF-SELECTION.',
    "CALL FUNCTION 'BAPI_BUPA_CENTRAL_CHANGE' EXPORTING businesspartner = lv_partner."
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'DIRECT_LFA1_UPDATE',
    line: 4,
    problemCode: 'UPDATE lfa1 SET name1 = p_name WHERE lifnr = p_lifnr.'
  }, current, proposed)

  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('credential fix scores 100 HIGH', () => {
  const current = [
    'REPORT zhr_payroll_x.',
    "DATA lv_pass TYPE string VALUE 'secret'."
  ].join('\n')
  const proposed = [
    'REPORT zhr_payroll_x.',
    'DATA lv_pass TYPE string.'
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'HARDCODED_CREDENTIAL',
    line: 2,
    problemCode: "DATA lv_pass TYPE string VALUE 'secret'."
  }, current, proposed)

  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('sensitive password-output fix scores 100 HIGH', () => {
  const current = [
    'REPORT zhr_payroll_x.',
    'DATA lv_pass TYPE string.',
    'WRITE: / lv_pass.'
  ].join('\n')
  const proposed = [
    'REPORT zhr_payroll_x.',
    'DATA lv_pass TYPE string.',
    "WRITE: / 'Payroll credentials loaded'."
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'SENSITIVE_DATA_OUTPUT',
    line: 3,
    problemCode: 'WRITE: / lv_pass.'
  }, current, proposed)

  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('checked COMMIT WORK AND WAIT fix scores 100 HIGH', () => {
  const current = [
    'REPORT z_demo.',
    'COMMIT WORK AND WAIT.'
  ].join('\n')
  const proposed = [
    'REPORT z_demo.',
    'COMMIT WORK AND WAIT.',
    'IF sy-subrc <> 0.',
    "  MESSAGE 'Commit failed' TYPE 'E'.",
    'ENDIF.'
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'COMMIT_WITHOUT_CHECK',
    line: 2,
    problemCode: 'COMMIT WORK AND WAIT.'
  }, current, proposed)

  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('ZSD_PRICE_UPD authority-check fix scores 100 HIGH', () => {
  const current = [
    'REPORT zsd_price_upd.',
    'DATA p_knumh TYPE string.',
    'START-OF-SELECTION.',
    'UPDATE konp SET kbetr = p_price WHERE knumh = p_knumh.'
  ].join('\n')
  const proposed = [
    'REPORT zsd_price_upd.',
    'DATA p_knumh TYPE string.',
    'START-OF-SELECTION.',
    "AUTHORITY-CHECK OBJECT 'V_KONH_VKO' ID 'ACTVT' FIELD '02'.",
    'IF sy-subrc <> 0.',
    "  MESSAGE 'No authorization' TYPE 'E'.",
    'ENDIF.',
    'UPDATE konp SET kbetr = p_price WHERE knumh = p_knumh.'
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'MISSING_AUTHORITY_CHECK',
    line: 4,
    problemCode: 'UPDATE konp SET kbetr = p_price WHERE knumh = p_knumh.'
  }, current, proposed)

  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('SELECT * with WHERE does not trigger SELECT_STAR_NO_WHERE', () => {
  const source = [
    'REPORT z_demo.',
    "SELECT * FROM bseg WHERE bukrs = '1000' INTO TABLE lt_bseg."
  ].join('\n')
  const rules = scanProposedCodeRules({
    rule: 'SELECT_STAR_NO_WHERE'
  }, source)

  assert.equal(rules.has('SELECT_STAR_NO_WHERE'), false)
})

test('pre-existing top insertion does not shift a line-15 fix out of range', () => {
  const current = [
    'REPORT z_demo.',
    'DATA lv_inserted TYPE i.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    ...Array(9).fill('WRITE: / lv_a.'),
    'MOVE lv_a TO lv_b.',
    ...Array(5).fill('WRITE: / lv_a.')
  ].join('\n')
  const proposed = [
    'REPORT z_demo.',
    'DATA lv_inserted TYPE i.',
    'DATA lv_a TYPE i.',
    'DATA lv_b TYPE i.',
    'START-OF-SELECTION.',
    ...Array(9).fill('WRITE: / lv_a.'),
    'lv_b = lv_a.',
    ...Array(5).fill('WRITE: / lv_a.')
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'OBSOLETE_STATEMENT',
    line: 15,
    problemCode: 'MOVE lv_a TO lv_b.'
  }, current, proposed)

  assert.equal(current.split('\n').length, 20)
  assert.equal(result.score, 100)
  assert.equal(result.band, 'HIGH')
})

test('an unchanged SELECT_IN_LOOP proposal scores zero', () => {
  const source = [
    'REPORT zmm_po_loader.',
    'DATA lt_ekko TYPE STANDARD TABLE OF ekko.',
    'DATA ls_ekko TYPE ekko.',
    'DATA ls_ekpo TYPE ekpo.',
    'START-OF-SELECTION.',
    'LOOP AT lt_ekko INTO ls_ekko.',
    '  SELECT SINGLE * FROM ekpo INTO ls_ekpo WHERE ebeln = ls_ekko-ebeln.',
    'ENDLOOP.'
  ].join('\n')
  const result = calculateFixConfidence({
    rule: 'SELECT_IN_LOOP',
    line: 7,
    problemCode: 'SELECT SINGLE * FROM ekpo INTO ls_ekpo WHERE ebeln = ls_ekko-ebeln.'
  }, source, source)

  assert.equal(result.score, 0)
  assert.equal(result.band, 'LOW')
  assert.equal(result.details, 'No change proposed')
})
