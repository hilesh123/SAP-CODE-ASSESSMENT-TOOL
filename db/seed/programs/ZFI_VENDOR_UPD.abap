REPORT zfi_vendor_upd.

DATA lv_vendor TYPE lifnr.

START-OF-SELECTION.
  lv_vendor = '0000100000'.
  CALL FUNCTION 'Z_VENDOR_UPDATE'
    EXPORTING
      iv_vendor = lv_vendor.
