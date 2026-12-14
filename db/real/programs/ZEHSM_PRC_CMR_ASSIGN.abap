*&---------------------------------------------------------------------*
*& Report  ZEHSM_PRC_CMR_ASSIGN
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zehsm_prc_cmr_assign.

TABLES: lfa1, mara.

SELECT-OPTIONS: pr_lifnr FOR lfa1-lifnr.
SELECT-OPTIONS: pr_matnr FOR mara-matnr.
SELECT-OPTIONS: pr_matkl FOR mara-matkl.
SELECTION-SCREEN SKIP.
PARAMETER: pf_hvr TYPE boolean AS CHECKBOX DEFAULT abap_true.
PARAMETER: pf_pnr TYPE boolean AS CHECKBOX.

START-OF-SELECTION.

  DATA: lo_data TYPE REF TO zcl_ehprc_d_cmr_assign_datamgr.
  DATA: lf_result TYPE boolean.
  DATA: lr_matkl TYPE zehprc_y_matkl_range.
  DATA: lr_matnr TYPE zehprc_y_matnr_range.
  DATA: lr_lifnr TYPE zehprc_y_lifnr_range.

  CREATE OBJECT lo_data.
  CALL METHOD lo_data->init.
*
*  lr_matkl = pr_matkl.
*  lr_matnr = pr_matnr.
*  lf_lifnr = pr_lifnr.

* temp
  DATA: ls_lifnr TYPE zehprc_s_lifnr_range.
  ls_lifnr-sign = 'I'.
  ls_lifnr-option = 'EQ'.
  ls_lifnr-low = 'YHTS_VIS'.
  APPEND ls_lifnr TO lr_lifnr.
  ls_lifnr-low = 'YHTS_KEM'.
  APPEND ls_lifnr TO lr_lifnr.

  CALL METHOD lo_data->search
    EXPORTING
      ir_matkl         = lr_matkl
      ir_lifnr         = lr_lifnr
      ir_matnr         = lr_matnr
      if_need_cmr      = pf_pnr
      if_lifnr_has_cmr = pf_hvr
    RECEIVING
      rf_has_results   = lf_result.

  IF lf_result = abap_false.
    " message - no data found
  ELSE.
    CALL FUNCTION 'ZEHSM_PRC_DL01_ASSIGN_MGR_OPEN'
      EXPORTING
        io_data = lo_data.
  ENDIF.
