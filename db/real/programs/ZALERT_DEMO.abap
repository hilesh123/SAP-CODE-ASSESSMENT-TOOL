*&---------------------------------------------------------------------*
*& Report  ZALERT_DEMO
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZALERT_DEMO.

DATA: ls_input TYPE ZPRODUCTION_CAPABILITY1.

ls_input-PRODUCTION_CAPABILITY-EQUIP_ID = 'SNS_01'.
ls_input-PRODUCTION_CAPABILITY-LOCATION = '1000'.
ls_input-PRODUCTION_CAPABILITY-REASON_TYPE = 'X'.

CALL FUNCTION 'ZCREATE_WC_ALERT'
  EXPORTING
    INPUT         = ls_input
          .
