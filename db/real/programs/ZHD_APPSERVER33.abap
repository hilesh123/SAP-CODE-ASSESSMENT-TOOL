REPORT zhd_appserver33 NO STANDARD PAGE HEADING.


TYPES: BEGIN OF ty_kna1,
         kunnr TYPE kna1-kunnr,
         land1 TYPE kna1-land1,
         name1 TYPE kna1-name1,
         ort01 TYPE kna1-ort01,
         pstlz TYPE kna1-pstlz,
         regio TYPE kna1-regio,
       END OF ty_kna1.

DATA : wa_kna1 TYPE ty_kna1,
       it_kna1 TYPE TABLE OF ty_kna1.

DATA : lv_filepath TYPE string.

DATA : lv_file TYPE string.


PARAMETERS : pa_file  TYPE  rlgrap-filename.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_file.

  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      program_name  = syst-cprog
      dynpro_number = syst-dynnr
      field_name    = 'X'
    IMPORTING
      file_name     = pa_file.
  lv_filepath = pa_file.

  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      filename                = lv_filepath
      filetype                = 'ASC'
      has_field_separator     = 'X'
*     HEADER_LENGTH           = 0
*     READ_BY_LINE            = 'X'
*     DAT_MODE                = ' '
*     CODEPAGE                = ' '
*     IGNORE_CERR             = ABAP_TRUE
*     REPLACEMENT             = '#'
*     CHECK_BOM               = ' '
*     VIRUS_SCAN_PROFILE      =
*     NO_AUTH_CHECK           = ' '
*   IMPORTING
*     FILELENGTH              =
*     HEADER                  =
    TABLES
      data_tab                = it_kna1
*   CHANGING
*     ISSCANPERFORMED         = ' '
    EXCEPTIONS
      file_open_error         = 1
      file_read_error         = 2
      no_batch                = 3
      gui_refuse_filetransfer = 4
      invalid_type            = 5
      no_authority            = 6
      unknown_error           = 7
      bad_data_format         = 8
      header_not_allowed      = 9
      separator_not_allowed   = 10
      header_too_long         = 11
      unknown_dp_error        = 12
      access_denied           = 13
      dp_out_of_memory        = 14
      disk_full               = 15
      dp_timeout              = 16
      OTHERS                  = 17.
*    Application Server
  IF sy-subrc <> 0.
    MESSAGE : 'File Uploading Failed...' TYPE 'E'.
  ENDIF.

  IF it_kna1[] IS NOT INITIAL.
    lv_file = '/usr/sap/tmp/harsha.txt'.
    OPEN DATASET lv_file FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
    IF sy-subrc = 0.
    LOOP AT it_kna1 INTO wa_kna1.
      TRANSFER wa_kna1 TO lv_file.

    ENDLOOP.
    CLOSE DATASET lv_file.

    MESSAGE : 'File Uploaded Successfully' TYPE 'S'.
    ELSE.
     MESSAGE : 'Error--While opening Application Server Path file' TYPE 'E'.
  ENDIF.

ENDIF.
