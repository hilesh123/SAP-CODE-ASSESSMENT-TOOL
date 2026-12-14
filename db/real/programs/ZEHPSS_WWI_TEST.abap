*&---------------------------------------------------------------------*
*& Report  ZHS_WWI_TEST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zehpss_wwi_test.

TYPE-POOLS: espre, esp8.

TYPES: BEGIN OF gty_docdata_raw,
           orblk LIKE rcgapidd-orblk,
       END OF gty_docdata_raw.

PARAMETERS: p_subid  TYPE esesubid,
            p_sbgvid TYPE eseldepid,
            p_matnr  TYPE matnr,
            p_appl   TYPE dappl DEFAULT 'PDF'.

DATA gs_addinf TYPE rcgaddinf.
DATA gv_report_size TYPE esenumbyte.
DATA gt_param TYPE TABLE OF cvddp.
DATA gt_param_values TYPE TABLE OF cvddp.
DATA gt_report TYPE TABLE OF rcgrepfile.
DATA gs_report_header TYPE espre_apidh_wa_type.
DATA gv_records_found TYPE i.
DATA gt_subid TYPE esp8_subid_tab_type.
DATA gs_subid TYPE esp8_subid_type.
DATA gt_repstatus TYPE espre_repstatus_tab_type.
DATA gs_repstatus TYPE espre_repstatus_type.
DATA gt_keys TYPE TABLE OF rcgstdrecn.
DATA gs_key TYPE rcgstdrecn.
DATA gv_flg_error TYPE esp1_boolean.
DATA gv_flg_warning TYPE esp1_boolean.
DATA gt_api_header TYPE espre_apidh_tab_type.
DATA gs_api_header TYPE espre_apidh_wa_type.
DATA gt_api_applobj TYPE espre_apido_tab_type.
DATA gs_api_applobj TYPE espre_apido_wa_type.
DATA gt_applobj TYPE espre_applobj_tab_type.
DATA gs_applobj TYPE espre_applobj_wa_type.
DATA gv_bin_filesize TYPE i.
DATA gt_docdata TYPE espre_apidd_tab_type.
DATA gs_docdata TYPE espre_apidd_wa_type.
DATA gt_docinfo TYPE espre_apidi_tab_type.
DATA gs_docinfo TYPE espre_apidi_wa_type.
DATA gs_docdata_raw TYPE gty_docdata_raw.
DATA gt_docdata_raw TYPE TABLE OF gty_docdata_raw.
DATA gt_value TYPE TABLE OF tline.
DATA gv_filename TYPE string.
DATA gv_temp_dir TYPE string.
DATA gv_file_separator TYPE c.


gs_report_header-subid = p_subid.
gs_report_header-sbgvid = p_sbgvid.

gs_subid-subid = gs_report_header-subid.
APPEND gs_subid TO gt_subid.

gs_repstatus-repstatus = 'W7'.
APPEND gs_repstatus TO gt_repstatus.

CALL FUNCTION 'C1F3_REPORTS_FIND_BY_SUBLIST'
  EXPORTING
    i_report_header   = gs_report_header
  IMPORTING
    e_records_found   = gv_records_found
  TABLES
    i_subid_tab       = gt_subid[]
*   I_SBGVID_TAB      =
    i_repstatus_tab   = gt_repstatus[]
*   I_RESTRICTION_TAB =
    e_keytab          = gt_keys[]
*   E_SUBID_REP_TAB   =
  .

*gs_key-recn = 2340.
*APPEND gs_key TO gt_keys.

IF ( lines( gt_keys ) > 0 ).
  gs_addinf-valdat = sy-datum.

  LOOP AT gt_keys INTO gs_key.
    gs_api_header-recn = gs_key-recn.
    APPEND gs_api_header TO gt_api_header.
  ENDLOOP.

  CALL FUNCTION 'C1F3_REPORTS_READ'
    EXPORTING
      i_scenario           = espap_info_only_scenario
      i_addinf             = gs_addinf
      i_flg_header         = esp1_true
*     I_FLG_SUBJOIN        = ESP1_FALSE
      i_flg_docdata        = esp1_true
*     I_FLG_PROTOCOL       = ESP1_FALSE
      i_flg_applobjects    = esp1_true
    IMPORTING
*     E_FLG_LOCKFAIL       =
      e_flg_error          = gv_flg_error
      e_flg_warning        = gv_flg_warning
    TABLES
      x_api_header_tab     = gt_api_header[]
*     E_API_SUBJOIN_TAB    =
      e_api_docdata_tab    = gt_docdata
      e_api_docinfo_tab    = gt_docinfo
*     E_API_PROTOCOL_TAB   =
      e_api_applobject_tab = gt_api_applobj[]
    EXCEPTIONS
      no_object_specified  = 1
      parameter_error      = 2
      OTHERS               = 3.

  IF ( sy-subrc <> 0 ).
    WRITE: 'C1F3_REPORT_READ: sy-subrc =', sy-subrc.
    EXIT.
  ENDIF.
  IF ( gv_flg_error = esp1_true ).
    WRITE 'C1F3_REPORT_READ: error occurred'.
    EXIT.
  ENDIF.

  " Use only the most recent version of the docuemnt
  SORT gt_api_header BY intversion DESCENDING.

  READ TABLE gt_api_header INTO gs_api_header INDEX 1.

  IF ( gs_api_header-dmskey IS INITIAL OR gt_docdata IS INITIAL ).
    WRITE 'No document'.
    EXIT.
  ENDIF.

  READ TABLE gt_docinfo INTO gs_docinfo WITH KEY recnroot = gs_api_header-recn.

  LOOP AT gt_api_applobj INTO gs_api_applobj.
    MOVE-CORRESPONDING gs_api_applobj TO gs_applobj.
    APPEND gs_applobj TO gt_applobj.
  ENDLOOP.

  gs_applobj-objectkey = p_matnr.
  MODIFY gt_applobj FROM gs_applobj TRANSPORTING objectkey
   WHERE repappl = 'MATMASTER'.

  CALL FUNCTION 'C1F3_REPORT_DEFAULT_PARAMETER'
    EXPORTING
      i_report_header     = gs_api_header
      i_initiator         = '0001'
      i_valdat            = gs_addinf-valdat
      i_subid             = gs_api_header-subid
    TABLES
      i_applobj_tab       = gt_applobj[]
*     I_APPLOBJ_PARAM_TAB =
      e_param_tab         = gt_param[]
*     E_PROTOCOL_TAB      =
    .

* convert the documentdata
  LOOP AT gt_docdata INTO gs_docdata
       WHERE recnroot = gs_api_header-recn
         AND    appnr = 1.
    MOVE-CORRESPONDING gs_docdata TO gs_docdata_raw.
    APPEND gs_docdata_raw TO gt_docdata_raw.
  ENDLOOP.

* generate the value-file from parameter-values
  CALL FUNCTION 'C1F3_VALUEFILE_GEN_FROM_CVDDP'
    EXPORTING
      i_rephead   = gs_api_header
    TABLES
      i_param_tab = gt_param[]
      e_value_tab = gt_value[]
    EXCEPTIONS
      OTHERS      = 1.


  CALL FUNCTION 'ZEHPSS_WWI_REPORT_GENERATE'
    EXPORTING
      i_wsappl                = p_appl
      i_doc_filesize          = gs_docinfo-filebytes1
    IMPORTING
      e_report_size           = gv_report_size
    TABLES
      i_value_data_tab        = gt_value[]
      i_document_data_tab     = gt_docdata_raw[]
      e_report_data_tab       = gt_report[]
    EXCEPTIONS
      no_temp_path            = 1
      max_downloads_reached   = 2
      download_val_failed     = 3
      download_doc_failed     = 4
      start_appl_failed       = 5
      wwianchor_not_found     = 6
      dest_not_found          = 7
      esnohord_not_found      = 8
      no_wwi_server_available = 9
      wwi_generation_failure  = 10
      its_not_available       = 11
      OTHERS                  = 12.

  IF ( sy-subrc <> 0 ).
    WRITE: 'ZEHPSS_WWI_REPORT_GENERATE: sy-subrc =', sy-subrc.
    EXIT.
  ENDIF.

  cl_gui_frontend_services=>get_temp_directory( CHANGING temp_dir = gv_temp_dir ).
  cl_gui_frontend_services=>get_file_separator( CHANGING file_separator = gv_file_separator ).

  CALL FUNCTION 'CONTROL_FLUSH'
    EXCEPTIONS
      cntl_system_error = 1
      cntl_error        = 2
      OTHERS            = 3.

  IF ( sy-subrc <> 0 ).
    WRITE: 'CONTROL_FLUSH: sy-subrc =', sy-subrc.
    EXIT.
  ENDIF.

  gv_filename = |{ gv_temp_dir }{ gv_file_separator }Report.{ p_appl }|.

  gv_bin_filesize = gv_report_size.
  CALL FUNCTION 'GUI_DOWNLOAD'
    EXPORTING
      bin_filesize                    = gv_bin_filesize
      filename                        = gv_filename
      filetype                        = 'BIN'
*     APPEND                          = ' '
*     WRITE_FIELD_SEPARATOR           = ' '
*     HEADER                          = '00'
*     TRUNC_TRAILING_BLANKS           = ' '
*     WRITE_LF                        = 'X'
*     COL_SELECT                      = ' '
*     COL_SELECT_MASK                 = ' '
*     DAT_MODE                        = ' '
*     CONFIRM_OVERWRITE               = ' '
*     NO_AUTH_CHECK                   = ' '
*     CODEPAGE                        = ' '
*     IGNORE_CERR                     = ABAP_TRUE
*     REPLACEMENT                     = '#'
*     WRITE_BOM                       = ' '
*     TRUNC_TRAILING_BLANKS_EOL       = 'X'
*     WK1_N_FORMAT                    = ' '
*     WK1_N_SIZE                      = ' '
*     WK1_T_FORMAT                    = ' '
*     WK1_T_SIZE                      = ' '
*     WRITE_LF_AFTER_LAST_LINE        = ABAP_TRUE
*     SHOW_TRANSFER_STATUS            = ABAP_TRUE
*   IMPORTING
*     FILELENGTH                      =
    TABLES
      data_tab                        = gt_report
*     FIELDNAMES                      =
    EXCEPTIONS
      file_write_error                = 1
      no_batch                        = 2
      gui_refuse_filetransfer         = 3
      invalid_type                    = 4
      no_authority                    = 5
      unknown_error                   = 6
      header_not_allowed              = 7
      separator_not_allowed           = 8
      filesize_not_allowed            = 9
      header_too_long                 = 10
      dp_error_create                 = 11
      dp_error_send                   = 12
      dp_error_write                  = 13
      unknown_dp_error                = 14
      access_denied                   = 15
      dp_out_of_memory                = 16
      disk_full                       = 17
      dp_timeout                      = 18
      file_not_found                  = 19
      dataprovider_exception          = 20
      control_flush_error             = 21
      OTHERS                          = 22.

  IF ( sy-subrc <> 0 ).
    WRITE: 'GUI_DOWNLOAD: sy-subrc =', sy-subrc.
    EXIT.
  ENDIF.

  cl_gui_frontend_services=>execute( EXPORTING document = gv_filename ).

ENDIF.
