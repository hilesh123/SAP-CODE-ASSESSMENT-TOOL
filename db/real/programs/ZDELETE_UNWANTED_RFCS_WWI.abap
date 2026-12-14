*&---------------------------------------------------------------------*
*& Report  ZDELETE_UNWANTED_RFCS_WWI
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZDELETE_UNWANTED_RFCS_WWI.


data: itab_unw_rfcs type rfcdes occurs 0 with header line.

select-options: dest for itab_unw_rfcs obligatory no intervals.

initialization.
  dest-sign = 'I'.
  dest-option = 'EQ'.
  dest-low = 'EHS_EXPERT_ID3_800'.
  append dest.
  dest-low = 'EHS_MGMT_ID3'.
  append dest.
  dest-low = 'GENPC_ID3_800_1'.
  append dest.
  dest-low = 'GENPC_ID3_800_SYNC1'.
  append dest.

start-of-selection.

check sy-sysid ne 'ID3'.

  loop at dest.
    DELETE FROM RFCDES WHERE RFCDEST     = dest-low.
    DELETE FROM RFCDOC WHERE RFCDEST     = dest-low.
    DELETE FROM RFCATTRIB WHERE RFCDEST  = dest-low.
    DELETE FROM RFCCHECK WHERE RFCDEST   = dest-low.
    DELETE FROM RFCDESSECU WHERE RFCDEST = dest-low.
  endloop.
