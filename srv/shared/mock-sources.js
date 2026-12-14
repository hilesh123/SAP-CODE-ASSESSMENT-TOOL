// Builds a program with statements at exact line numbers
function program(total, placed) {
  const lines = Array.from({ length: total }, () => '')
  for (const [n, text] of Object.entries(placed)) lines[n - 1] = text
  return lines.join('\n')
}

module.exports = {
  ZOLD_REPORT: program(50, {
    1:  'REPORT zold_report.',
    3:  'DATA: lv_a TYPE i, lv_b TYPE i.',
    4:  'DATA: lt_mara TYPE TABLE OF mara, ls_mara TYPE mara.',
    6:  'START-OF-SELECTION.',
    12: '  MOVE lv_a TO lv_b.',
    30: '  SELECT * FROM mara INTO TABLE lt_mara UP TO 100 ROWS.',
    45: '  READ TABLE lt_mara INTO ls_mara INDEX 1.',
    48: "  WRITE: / 'Report done'."
  }),
  ZFI_VENDOR_UPD: program(26, {
    1:  'REPORT zfi_vendor_upd.',
    3:  'DATA lv_vendor TYPE lifnr.',
    5:  'START-OF-SELECTION.',
    6:  "  lv_vendor = '0000100000'.",
    22: "  UPDATE lfa1 SET sperr = 'X' WHERE lifnr = lv_vendor."
  }),
  ZMM_STOCK_LIST: program(12, {
    1: 'REPORT zmm_stock_list.',
    3: 'START-OF-SELECTION.',
    8: 'DATA lv_matnr(18) TYPE c.'
  }),
  ZCLEAN_OK: program(8, {
    1: 'REPORT zclean_ok.',
    3: 'START-OF-SELECTION.',
    4: "  WRITE: / 'All clean'."
  }),
  ZHR_UTIL: program(8, {
    1: 'REPORT zhr_util.',
    3: 'START-OF-SELECTION.',
    4: "  WRITE: / 'HR utility'."
  }),
  ZSD_ORDER_RPT: program(8, {
    1: 'REPORT zsd_order_rpt.',
    3: 'START-OF-SELECTION.',
    4: "  WRITE: / 'Order report'."
  })
}