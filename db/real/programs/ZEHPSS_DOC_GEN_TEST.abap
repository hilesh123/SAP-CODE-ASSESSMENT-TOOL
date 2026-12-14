*&---------------------------------------------------------------------*
*& Report  ZEHPSS_DOC_GEN_TEST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zehpss_doc_gen_test.

PARAMETERS: p_dockey TYPE zehpss_document_key,
            p_appl   TYPE dappl DEFAULT 'PDF'.

DATA gt_report TYPE TABLE OF rcgrepfile.
DATA gv_bin_filesize TYPE i.
DATA gv_filename TYPE string.
DATA gv_temp_dir TYPE string.
DATA gv_file_separator TYPE c.

DATA gv_rep_recn TYPE eserecn.
DATA gv_material_number TYPE matnr.
DATA go_document_data TYPE REF TO zcl_ehpss_od_document_data.
DATA gv_document_data TYPE xstring.


gv_rep_recn = p_dockey+0(20).
gv_material_number = p_dockey+20(18).

CREATE OBJECT go_document_data.

go_document_data->generate_document(
  EXPORTING
    iv_document_key = gv_rep_recn
    iv_material_number = gv_material_number
    iv_document_format = p_appl
  IMPORTING
    ev_document_data = gv_document_data
).

CALL FUNCTION 'SCMS_XSTRING_TO_BINARY'
  EXPORTING
    buffer        = gv_document_data
  IMPORTING
    output_length = gv_bin_filesize
  TABLES
    binary_tab    = gt_report.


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
