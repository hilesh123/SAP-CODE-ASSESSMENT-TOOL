*&---------------------------------------------------------------------*
*& Report  ZCOPY                                                       *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZCOPY                         .

TABLES dxfile.
TYPES : line_type(1000).

DATA: ok_code LIKE sy-ucomm, save_ok LIKE sy-ucomm.
DATA: f1(1000)..
DATA: rec_tab LIKE TABLE OF f1.
DATA: rec_line TYPE line_type.
DATA: file_name(100).
DATA  return.

PARAMETERS:
loc_app RADIOBUTTON GROUP 1,
app_loc RADIOBUTTON GROUP 1.


INITIALIZATION.
* INCLUDE bc_tools_420x_path_include.
* CONCATENATE path 'BC420_DOC_tab' INTO file_name.


START-OF-SELECTION.

  IF loc_app NE space.
    PERFORM upload.
    PERFORM get_file_name.
    CASE return.
      WHEN ' '.
        OPEN DATASET file_name FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
        IF sy-subrc NE 0.
          WRITE 'Fehler'.
        ENDIF.
        PERFORM copy_local_app.
      WHEN 'C'.
        EXIT.
    ENDCASE.
  ELSE.
    PERFORM get_file_name.

    CASE return.
      WHEN ' '.
        OPEN DATASET file_name FOR INPUT IN TEXT MODE ENCODING DEFAULT.
        IF sy-subrc NE 0.
          WRITE 'Fehler'.
        ENDIF.
        PERFORM copy_app_local.
        PERFORM download.

      WHEN 'C'.
        EXIT.
    ENDCASE.
  ENDIF.


*---------------------------------------------------------------------*
*       FORM copy_app_loc                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM  copy_app_local.
  DO.
    READ DATASET file_name INTO rec_line.
    IF sy-subrc NE 0. EXIT. ENDIF.
    APPEND rec_line TO rec_tab.
    WRITE / rec_line.
  ENDDO.

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  upload
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM upload.
  DATA l_fname TYPE STRING.


  CALL METHOD cl_gui_frontend_services=>gui_upload
         EXPORTING
           filename = 'P:\Course\Bc420\4.6a\Files\tab_test.txt'
           filetype = 'ASC'
         CHANGING
           data_tab = rec_tab[]
         EXCEPTIONS
           others = 8.
*  CALL FUNCTION 'UPLOAD'
*      EXPORTING
**         CODEPAGE                = ' '
*           filename        = 'P:\Course\Bc420\4.6a\Files\tab_test.txt'
*           filetype                = 'ASC'
**         ITEM                    = ' '
**         FILEMASK_MASK           = ' '
**         FILEMASK_TEXT           = ' '
**         FILETYPE_NO_CHANGE      = ' '
**         FILEMASK_ALL            = ' '
**         FILETYPE_NO_SHOW        = ' '
**         LINE_EXIT               = ' '
**         USER_FORM               = ' '
**         USER_PROG               = ' '
**         SILENT                  = 'S'
**    IMPORTING
**         FILESIZE                =
**         CANCEL                  =
**         ACT_FILENAME            =
**         ACT_FILETYPE            =
*       TABLES
*            data_tab                =  rec_tab
*      EXCEPTIONS
**         CONVERSION_ERROR        = 1
**         INVALID_TABLE_WIDTH     = 2
**         INVALID_TYPE            = 3
**         NO_BATCH                = 4
**         UNKNOWN_ERROR           = 5
**         GUI_REFUSE_FILETRANSFER = 6
*            OTHERS                  = 1.
*
*  .
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDFORM.                               " upload
*&---------------------------------------------------------------------*
*&      Form  copy_local_app
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM copy_local_app.
  LOOP AT rec_tab INTO rec_line.
    TRANSFER rec_line TO file_name.
    WRITE / rec_line.
  ENDLOOP.
ENDFORM.                               " copy_local_app

*&---------------------------------------------------------------------*
*&      Form  download
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM download.
  DATA l_fname TYPE STRING.


  CALL METHOD cl_gui_frontend_services=>gui_download
         EXPORTING
           filename = 'c:\ '
           filetype = 'ASC'
         CHANGING
           data_tab = rec_tab[]
         EXCEPTIONS
           others = 8.
*  CALL FUNCTION 'DOWNLOAD'
*      EXPORTING
**         BIN_FILESIZE            = ' '
**         CODEPAGE                = ' '
*           filename                = 'c:\ '
*           filetype                = 'ASC'
**         ITEM                    = ' '
**         MODE                    = ' '
**         WK1_N_FORMAT            = ' '
**         WK1_N_SIZE              = ' '
**         WK1_T_FORMAT            = ' '
**         WK1_T_SIZE              = ' '
**         FILEMASK_MASK           = ' '
**         FILEMASK_TEXT           = ' '
**         FILETYPE_NO_CHANGE      = ' '
**         FILEMASK_ALL            = ' '
**         FILETYPE_NO_SHOW        = ' '
**         SILENT                  = 'S'
**         COL_SELECT              = ' '
**         COL_SELECTMASK          = ' '
**         NO_AUTH_CHECK           = ' '
**    IMPORTING
**         ACT_FILENAME            =
**         ACT_FILETYPE            =
**         FILESIZE                =
**         CANCEL                  =
*       TABLES
*            data_tab                = rec_tab.
**         FIELDNAMES              =
**    EXCEPTIONS
**         INVALID_FILESIZE        = 1
**         INVALID_TABLE_WIDTH     = 2
**         INVALID_TYPE            = 3
**         NO_BATCH                = 4
**         UNKNOWN_ERROR           = 5
**         GUI_REFUSE_FILETRANSFER = 6
**         OTHERS                  = 7
*  .
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  get_file_name
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_file_name.
  CALL FUNCTION 'POPUP_TO_GET_VALUE'
       EXPORTING
            fieldname = 'FILENAME'
            tabname   = 'DXFILE'
            titel     = 'Enter file name'
            valuein   = file_name
       IMPORTING
            answer    = return
            valueout  = file_name.
*    EXCEPTIONS
*         FIELDNAME_NOT_FOUND = 1
*         OTHERS              = 2
  .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                               " get_file_name
