*&---------------------------------------------------------------------*
*& Report  ZEXPORTA                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*& Author: Gerardo Salmoran                                            *
*& Function: Exports a documentation dataset to a local file           *
*&---------------------------------------------------------------------*
REPORT  ZEXPORTA                      .
TYPES: T_X011Q_TAB LIKE RF011Q OCCURS 0.

PARAMETERS: SPRACHE  LIKE T011-DSPRA DEFAULT 'S' OBLIGATORY,
            VERSION  LIKE T011-VERSN OBLIGATORY,
            FILENAME LIKE RLGRAP-FILENAME DEFAULT 'C:\' OBLIGATORY.

DATA: X011Q TYPE T_X011Q_TAB WITH HEADER LINE.
DATA: FILELENGTH TYPE I.
DATA l_fname TYPE STRING.


CALL FUNCTION 'FI_IMPORT_BALANCE_SHEET_TEXT'
     EXPORTING
          SPRACHE = SPRACHE
          VERSION = VERSION
     TABLES
          X011Q   = X011Q.
IF SY-SUBRC NE 0.
  WRITE: / TEXT-001. EXIT.
ENDIF.

  l_fname = filename.
  CALL METHOD cl_gui_frontend_services=>gui_download
         EXPORTING
           filename = l_fname
           filetype = 'ASC'
         CHANGING
           data_tab = X011Q[]
         EXCEPTIONS
           others = 8.

*CALL FUNCTION 'WS_DOWNLOAD'
*     EXPORTING
*          FILENAME            = FILENAME
*          FILETYPE            = 'ASC'
*     IMPORTING
*          FILELENGTH          = FILELENGTH
*     TABLES
*          DATA_TAB            = X011Q
*     EXCEPTIONS
*          FILE_OPEN_ERROR     = 1
*          FILE_WRITE_ERROR    = 2
*          INVALID_FILESIZE    = 3
*          INVALID_TABLE_WIDTH = 4
*          INVALID_TYPE        = 5
*          NO_BATCH            = 6
*          UNKNOWN_ERROR       = 7
*          OTHERS              = 8.
IF SY-SUBRC NE 0.
  WRITE: / TEXT-002, SY-SUBRC.
ELSE.
  WRITE: / TEXT-003.
ENDIF.
