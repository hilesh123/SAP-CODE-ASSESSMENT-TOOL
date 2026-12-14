*&---------------------------------------------------------------------*
*& Report  ZEHSM_PRC_CMR_IMPORT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zehsm_prc_cmr_import.

TABLES: lfa1, mara.
INCLUDE: ehprc_i01.

SELECTION-SCREEN BEGIN OF BLOCK cmr1 WITH FRAME TITLE text-cmr.
PARAMETERS: p_file  TYPE  ehprc_filename OBLIGATORY.
SELECT-OPTIONS: lr_lifnr FOR lfa1-lifnr NO-EXTENSION NO INTERVALS OBLIGATORY.
SELECTION-SCREEN END OF BLOCK cmr1.

SELECTION-SCREEN BEGIN OF BLOCK cmr2 WITH FRAME TITLE text-apl.
PARAMETERS: p_all TYPE boolean AS CHECKBOX USER-COMMAND chkbox.
SELECT-OPTIONS: lr_matkl FOR mara-matkl MODIF ID all.
SELECTION-SCREEN END OF BLOCK cmr2.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.

* To provide F4 help for the file
  PERFORM sub_file_f4.

AT SELECTION-SCREEN OUTPUT.

  LOOP AT SCREEN.
    IF screen-group1 = 'ALL'.
      IF p_all = 'X'.
        screen-active = 0.
      ELSE.
        screen-active = 1.
      ENDIF.
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.

START-OF-SELECTION.

  DATA: lt_data   TYPE TABLE OF ehprcs_impdata.
  DATA: ls_data   TYPE ehprcs_impdata.
  DATA: lt_matkl  TYPE TABLE OF matkl.
  DATA: lf_lifnr  TYPE lifnr.
  DATA: lf_imptyp TYPE ehprc_imptyp.
  FIELD-SYMBOLS: <fs_matkl> TYPE matkl.
  DATA: lt_error TYPE TABLE OF ehprcs_imerror.

  SELECT SINGLE lifnr FROM lfa1 INTO lf_lifnr WHERE lifnr IN lr_lifnr.
  IF sy-subrc <> 0.
* add error
    EXIT.
  ELSE.
    CLEAR ls_data.
    ls_data-extid    = 1000.
    ls_data-segment  = 'ADD_DATA'.
    ls_data-field    = 'SUPPLIER'.
    ls_data-segno    = 1.
    ls_data-instance = 1.
    ls_data-value    = lf_lifnr.
    APPEND ls_data TO lt_data.
  ENDIF.

  IF p_all = 'X'.
    CLEAR ls_data.
    ls_data-extid    = 1000.
    ls_data-segment  = 'ADD_DATA'.
    ls_data-field    = 'APPLICABLE_ALL'.
    ls_data-segno    = 1.
    ls_data-instance = 1.
    ls_data-value    = 'X'.
    APPEND ls_data TO lt_data.
  ELSEIF lr_matkl[] IS NOT INITIAL.
    SELECT matkl FROM t023 INTO TABLE lt_matkl WHERE matkl IN lr_matkl.
    LOOP AT lt_matkl ASSIGNING <fs_matkl>.
      CLEAR ls_data.
      ls_data-extid    = 1000.
      ls_data-segment  = 'ADD_DATA'.
      ls_data-field    = 'APPLICABLE_MATKL'.
      ls_data-segno    = 1.
      ls_data-instance = 1.
      ls_data-value    = <fs_matkl>.
      APPEND ls_data TO lt_data.
    ENDLOOP.
  ENDIF.

  lf_imptyp = 'CONMIN'.

  CALL FUNCTION 'ZEHSM_PRC_IM01_IMPORT'
    EXPORTING
      i_filename = p_file
      i_imptyp   = lf_imptyp
      i_source   = ics_import_source-front
    TABLES
      it_data    = lt_data
      et_error   = lt_error.



*&---------------------------------------------------------------------*
*&      Form  SUB_FILE_F4
*&---------------------------------------------------------------------*
*       F4 help for file path
*----------------------------------------------------------------------*
FORM sub_file_f4 .
  DATA:
  l_desktop       TYPE string,
  l_i_files       TYPE filetable,
  l_wa_files      TYPE file_table,
  l_rcode         TYPE int4.

* Finding desktop
  CALL METHOD cl_gui_frontend_services=>get_desktop_directory
    CHANGING
      desktop_directory    = l_desktop
    EXCEPTIONS
      cntl_error           = 1
      error_no_gui         = 2
      not_supported_by_gui = 3
      OTHERS               = 4.
  IF sy-subrc <> 0.
    MESSAGE e001(00) WITH
        'Desktop not found'.
  ENDIF.

* Update View
  CALL METHOD cl_gui_cfw=>update_view
    EXCEPTIONS
      cntl_system_error = 1
      cntl_error        = 2
      OTHERS            = 3.

  CALL METHOD cl_gui_frontend_services=>file_open_dialog
    EXPORTING
      window_title            = 'Select Excel file'
      default_extension       = '.xlsx'
*     default_filename        =
      file_filter             = '.xlsx'
*     with_encoding           =
      initial_directory       = l_desktop
*     multiselection          =
    CHANGING
      file_table              = l_i_files
      rc                      = l_rcode
*     user_action             =
*     file_encoding           =
    EXCEPTIONS
      file_open_dialog_failed = 1
      cntl_error              = 2
      error_no_gui            = 3
      not_supported_by_gui    = 4
      OTHERS                  = 5.
  IF sy-subrc <> 0.
    MESSAGE e001(00) WITH 'Error while opening file'.
  ENDIF.

  READ TABLE l_i_files INDEX 1 INTO l_wa_files.
  IF sy-subrc = 0.
    p_file = l_wa_files-filename.
  ELSE.
    MESSAGE e001(00) WITH 'Error while opening file'.
  ENDIF.

ENDFORM.                    " SUB_FILE_F4
