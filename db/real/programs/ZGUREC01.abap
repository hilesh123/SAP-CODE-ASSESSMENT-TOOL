REPORT RGUREC01  MESSAGE-ID GI.
***********************************************************************
* This is a program that creates test data for the report
* RGUREC00
* For further information see editor of RGUREC00
***********************************************************************

*Input parameters
PARAMETERS: P_FILE LIKE RLGRAP-FILENAME
                   OBLIGATORY DEFAULT 'C:\Temp\zgurec00'.

*Internal table for test data
DATA: BEGIN OF T_FILE OCCURS 0.
DATA:   BUDAT LIKE GLU1-BUDAT,
* 4.6 poper und ryear d rfen nicht mehr gef llt werden, daf r muss
* glx_budat gef llt werden!!
        POPER LIKE GLU1-POPER,
        RYEAR  LIKE GLU1-RYEAR,
        GLX_BUDAT LIKE GLU1-BUDAT,
        BUKRS  LIKE GLU1-BUKRS,
        DOCTY LIKE GLU1-DOCTY,
        DOCNR LIKE GLU1-DOCNR,
        DOCLN LIKE GLU1-DOCLN,
        REFDOCNR LIKE GLU1-REFDOCNR,
        USNAM  LIKE GLU1-USNAM,
        DRCRK  LIKE GLU1-DRCRK,
        RTCUR  LIKE GLU1-RTCUR,
* company code currency
        LCURR LIKE T001-WAERS,
        RUNIT  LIKE GLU1-RUNIT,
        SGTXT  LIKE GLU1-SGTXT,
        RACCT  LIKE GLU1-RACCT,
        RBUSA LIKE GLU1-RBUSA,
        RCNTR LIKE GLU1-RCNTR,
        TSL   LIKE E1GLPER-TSL,
        HSL   LIKE E1GLPER-HSL,
        MSL   LIKE E1GLPER-MSL,
END OF T_FILE.

TABLES: RLGRAP.
DATA: FILELENGTH TYPE P.

******************Start of processing**********************************
START-OF-SELECTION.

*Fill sequential file
*Document 1
  CLEAR T_FILE.
  T_FILE-BUDAT = SY-DATLO.
  T_FILE-GLX_BUDAT = SY-DATLO.
  T_FILE-POPER = '003'.
  T_FILE-RYEAR = '2001'.
  T_FILE-BUKRS = '1000'.
  T_FILE-DOCTY = 'A0'.
  T_FILE-DOCNR    = 'DOCUMENT1'.
  T_FILE-DOCLN = '001'.
  T_FILE-REFDOCNR = 'DOCUMENT1'.
  T_FILE-USNAM  = SY-UNAME.
  T_FILE-DRCRK  = 'S'.
  T_FILE-RTCUR  = 'FRF'.
  SELECT SINGLE WAERS FROM T001 INTO T_FILE-LCURR
     WHERE BUKRS = '1000'.
  T_FILE-RUNIT  = SPACE.
  T_FILE-SGTXT  = 'Text for document 1 line 1'.
  T_FILE-RACCT  = '0000400000'.
  T_FILE-RBUSA  = '0001'.
  T_FILE-RCNTR  = '0000001000'.
  T_FILE-TSL    = 1000.
  PERFORM CONVERT_TO_LOCAL.
  T_FILE-MSL    = 0.
  APPEND T_FILE.

  CLEAR T_FILE.
  T_FILE-BUDAT = SY-DATLO.
  T_FILE-GLX_BUDAT = SY-DATLO.
  T_FILE-POPER = '003'.
  T_FILE-RYEAR = '2001'.
  T_FILE-BUKRS = '1000'.
  T_FILE-DOCTY = 'A0'.
  T_FILE-DOCNR    = 'DOCUMENT1'.
  T_FILE-DOCLN = '002'.
  T_FILE-REFDOCNR = 'DOCUMENT1'.
  T_FILE-USNAM  = SY-UNAME.
  T_FILE-DRCRK  = 'H'.
  T_FILE-RTCUR  = 'FRF'.
  SELECT SINGLE WAERS FROM T001 INTO T_FILE-LCURR
     WHERE BUKRS = '1000'.
  T_FILE-RUNIT  = SPACE.
  T_FILE-SGTXT  = 'Text for Document 1 line 2'.
  T_FILE-RACCT  = '0000399999'.
  T_FILE-RBUSA  = SPACE.
  T_FILE-RCNTR  = SPACE.
  T_FILE-TSL    = -1000.
  PERFORM CONVERT_TO_LOCAL.
  T_FILE-MSL    = 0.
  APPEND T_FILE.

*Document 2
  CLEAR T_FILE.
  T_FILE-BUDAT = SY-DATLO.
  T_FILE-GLX_BUDAT = SY-DATLO.
  T_FILE-POPER = '003'.
  T_FILE-RYEAR = '2001'.
  T_FILE-BUKRS = '1000'.
  T_FILE-DOCTY = 'A0'.
  T_FILE-DOCNR    = 'DOCUMENT2'.
  T_FILE-DOCLN = '001'.
  T_FILE-REFDOCNR = 'DOCUMENT2'.
  T_FILE-USNAM  = SY-UNAME.
  T_FILE-DRCRK  = 'S'.
  T_FILE-RTCUR  = 'FRF'.
  SELECT SINGLE WAERS FROM T001 INTO T_FILE-LCURR
     WHERE BUKRS = '1000'.
  T_FILE-RUNIT  = SPACE.
  T_FILE-SGTXT  = 'Text for document 2 line 1'.
  T_FILE-RACCT  = '0000430000'.
  T_FILE-RBUSA  = '0001'.
  T_FILE-RCNTR  = '0000002000'.
  T_FILE-TSL    = 1000.
  PERFORM CONVERT_TO_LOCAL.
  T_FILE-MSL    = 0.
  APPEND T_FILE.

  CLEAR T_FILE.
  T_FILE-BUDAT = SY-DATLO.
  T_FILE-GLX_BUDAT = SY-DATLO.
  T_FILE-POPER = '003'.
  T_FILE-RYEAR = '2001'.
  T_FILE-BUKRS = '1000'.
  T_FILE-DOCTY = 'A0'.
  T_FILE-DOCNR    = 'DOCUMENT2'.
  T_FILE-DOCLN = '002'.
  T_FILE-REFDOCNR = 'DOCUMENT2'.
  T_FILE-USNAM  = SY-UNAME.
  T_FILE-DRCRK  = 'H'.
  T_FILE-RTCUR  = 'FRF'.
  SELECT SINGLE WAERS FROM T001 INTO T_FILE-LCURR
     WHERE BUKRS = '1000'.
  T_FILE-RUNIT  = SPACE.
  T_FILE-SGTXT  = 'Text for Document 2 line 2'.
  T_FILE-RACCT  = '0000399999'.
  T_FILE-RBUSA  = SPACE.
  T_FILE-RCNTR  = SPACE.
  T_FILE-TSL    = -1000.
  PERFORM CONVERT_TO_LOCAL.
  T_FILE-MSL    = 0.
  APPEND T_FILE.

  RLGRAP-FILENAME = P_FILE.
  RLGRAP-FILETYPE = 'ASC'.

*Store data in PC File
*(In UNIX environment use 'TRANSFER TO DATASET')
  CALL FUNCTION 'WS_DOWNLOAD'
       EXPORTING
            FILENAME            = RLGRAP-FILENAME
            FILETYPE            = RLGRAP-FILETYPE
            MODE                = ' '
       IMPORTING
            FILELENGTH          = FILELENGTH
       TABLES
            DATA_TAB            = T_FILE
       EXCEPTIONS
            FILE_OPEN_ERROR     = 01
            FILE_WRITE_ERROR    = 02
            INVALID_FILESIZE    = 03
            INVALID_TABLE_WIDTH = 04
            INVALID_TYPE        = 05
            NO_BATCH            = 06
            UNKNOWN_ERROR       = 07.
  IF SY-SUBRC NE 0.
    MESSAGE A472(GL).
  ENDIF.
*&---------------------------------------------------------------------*
*&      Form  convert_to_local
*&---------------------------------------------------------------------*
FORM CONVERT_TO_LOCAL.
  CALL FUNCTION 'CONVERT_TO_LOCAL_CURRENCY'
       EXPORTING
            DATE             = SY-DATLO
            FOREIGN_AMOUNT   = T_FILE-TSL
            FOREIGN_CURRENCY = T_FILE-RTCUR
            LOCAL_CURRENCY   = T_FILE-LCURR
            TYPE_OF_RATE     = 'M'
       IMPORTING
            LOCAL_AMOUNT     = T_FILE-HSL.
ENDFORM.                               " convert_to_local
