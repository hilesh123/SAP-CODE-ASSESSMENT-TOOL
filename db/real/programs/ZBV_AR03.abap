REPORT ZBV_AR03.
*
* Archivcustomizing SAP Walldorf (Anzeige 3.0 - 4.0)
* Bertram Vielsack 16.07.98
*
* Bertram Vielsack 27.07.98
* dbhost in Pfad f r Logdatei
*
* Bertram Vielsack 03.01.99
* check ob RFC-Destination <> SPACE
*
* Bertram Vielsack 12.05.99
* HTTP-Version pr fen
*
*
PARAMETERS:   DIR_PATH(200) LOWER CASE,
              DBHOST(200) LOWER CASE.
TABLES: TOAAR, PATH, RFCDES, FILENAMECI.
*
DATA:
  LOG_AR_PATH(200),
  BEGIN OF LOG_AR OCCURS 1,
    LINE(255),
  END OF LOG_AR,
  BEGIN OF I_TOAAR OCCURS 1.
        INCLUDE STRUCTURE TOAAR.
DATA:
  END OF I_TOAAR,
*
  BEGIN OF I_PATH OCCURS 1.
        INCLUDE STRUCTURE PATH.
DATA:
  END OF I_PATH,
*
  BEGIN OF S_RFCDES.
        INCLUDE STRUCTURE RFCDES.
DATA:
  END OF S_RFCDES,
*
  BEGIN OF DFIES_TAB0 OCCURS 1.
        INCLUDE STRUCTURE DFIES.
DATA:
  END OF DFIES_TAB0,
*
  BEGIN OF DFIES_TAB OCCURS 1.
        INCLUDE STRUCTURE DFIES.
DATA:
  END OF DFIES_TAB.
*
DATA:
  PATHINTERN LIKE FILENAMECI-PATHINTERN.
*
FIELD-SYMBOLS:
  <F>.
*
SELECT * FROM TOAAR INTO TABLE I_TOAAR.
*
PERFORM DDIF_FIELDINFO_GET TABLES DFIES_TAB0 USING 'TOAAR'.
CHECK SY-SUBRC = 0.
*
LOOP AT I_TOAAR.
  PERFORM CONCATENATE6 USING DIR_PATH '/log/' SY-SYSID '_'
                       DBHOST '_' LOG_AR_PATH.
  PERFORM CONCATENATE4 USING LOG_AR_PATH
              SPACE I_TOAAR-ARCHIV_ID '.log' LOG_AR_PATH.
  REFRESH LOG_AR.
  CLEAR LOG_AR.
*
  LOOP AT DFIES_TAB0.
    ASSIGN COMPONENT DFIES_TAB0-POSITION
           OF STRUCTURE I_TOAAR TO <F>.
    IF SY-SUBRC = 0 AND <F> <> SPACE.
      PERFORM CONCATENATE4 USING 'TOAAR-' DFIES_TAB0-FIELDNAME '=' <F>
                LOG_AR-LINE.
      APPEND LOG_AR.
    ENDIF.
  ENDLOOP.
  LOG_AR-LINE = SPACE. APPEND LOG_AR.
*
  IF I_TOAAR-RPC_SERVIC <> SPACE.
    SELECT SINGLE * FROM RFCDES INTO S_RFCDES
         WHERE RFCDEST = I_TOAAR-RPC_SERVIC.
    IF SY-SUBRC = 0.
      PERFORM DDIF_FIELDINFO_GET TABLES DFIES_TAB USING 'RFCDES'.
      LOOP AT DFIES_TAB.
        ASSIGN COMPONENT DFIES_TAB-POSITION
               OF STRUCTURE S_RFCDES TO <F>.
        IF SY-SUBRC = 0 AND <F> <> SPACE.
       PERFORM CONCATENATE4 USING 'RFCDES-' DFIES_TAB-FIELDNAME '=' <F>
                       LOG_AR-LINE.
          APPEND LOG_AR.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDIF.
*
  PATHINTERN = SPACE.
  SELECT SINGLE * FROM FILENAMECI
    WHERE FILEINTERN = I_TOAAR-BASICPATH.
  IF SY-SUBRC = 0.
    PERFORM DDIF_FIELDINFO_GET TABLES DFIES_TAB USING 'FILENAMECI'.
    LOOP AT DFIES_TAB.
      ASSIGN COMPONENT DFIES_TAB-FIELDNAME
             OF STRUCTURE FILENAMECI TO <F>.
      IF <F> <> SPACE.
        CONCATENATE 'FILENAMECI-' DFIES_TAB-FIELDNAME '=' <F>
                  INTO LOG_AR-LINE.
        APPEND LOG_AR.
      ENDIF.
      IF DFIES_TAB-FIELDNAME = 'PATHINTERN'.
        PATHINTERN = <F>.
      ENDIF.
    ENDLOOP.
    LOG_AR-LINE = SPACE. APPEND LOG_AR.
  ENDIF.
*
  PERFORM DDIF_FIELDINFO_GET TABLES DFIES_TAB USING 'PATH'.
  SELECT * FROM PATH INTO TABLE I_PATH
    WHERE PATHINTERN = PATHINTERN.
  LOOP AT I_PATH.
    LOOP AT DFIES_TAB.
      ASSIGN COMPONENT DFIES_TAB-FIELDNAME
             OF STRUCTURE I_PATH TO <F>.
      IF <F> <> SPACE.
        CONCATENATE 'PATH-' DFIES_TAB-FIELDNAME '=' <F>
                  INTO LOG_AR-LINE.
        APPEND LOG_AR.
      ENDIF.
    ENDLOOP.
  ENDLOOP.
  LOG_AR-LINE = SPACE. APPEND LOG_AR.
*
  PATHINTERN = SPACE.
  SELECT SINGLE * FROM FILENAMECI
    WHERE FILEINTERN = I_TOAAR-ARCHIVPATH.
  IF SY-SUBRC = 0.
    PERFORM DDIF_FIELDINFO_GET TABLES DFIES_TAB USING 'FILENAMECI'.
    LOOP AT DFIES_TAB.
      ASSIGN COMPONENT DFIES_TAB-FIELDNAME
             OF STRUCTURE FILENAMECI TO <F>.
      IF <F> <> SPACE.
        CONCATENATE 'FILENAMECI-' DFIES_TAB-FIELDNAME '=' <F>
                  INTO LOG_AR-LINE.
        APPEND LOG_AR.
      ENDIF.
      IF DFIES_TAB-FIELDNAME = 'PATHINTERN'.
        PATHINTERN = <F>.
      ENDIF.
    ENDLOOP.
    LOG_AR-LINE = SPACE. APPEND LOG_AR.
  ENDIF.
*
  PERFORM DDIF_FIELDINFO_GET TABLES DFIES_TAB USING 'PATH'.
  SELECT * FROM PATH INTO TABLE I_PATH
    WHERE PATHINTERN = PATHINTERN.
  LOOP AT I_PATH.
    LOOP AT DFIES_TAB.
      ASSIGN COMPONENT DFIES_TAB-FIELDNAME
             OF STRUCTURE I_PATH TO <F>.
      IF <F> <> SPACE.
        CONCATENATE 'PATH-' DFIES_TAB-FIELDNAME '=' <F>
                  INTO LOG_AR-LINE.
        APPEND LOG_AR.
      ENDIF.
    ENDLOOP.
  ENDLOOP.
  LOG_AR-LINE = SPACE. APPEND LOG_AR.
*
  DATA:
    SERVER_PVERSION(10).
*
  CALL FUNCTION 'FUNCTION_EXISTS'
       EXPORTING
            FUNCNAME           = 'SCMS_HTTP_SERVER_INFO'
       EXCEPTIONS
            FUNCTION_NOT_EXIST = 1
            OTHERS             = 2.
  IF SY-SUBRC = 0.
    CALL FUNCTION 'SCMS_HTTP_SERVER_INFO'
         EXPORTING
              CREP_ID                    = I_TOAAR-ARCHIV_ID
         IMPORTING
*               SERVER_STATUS              =
*               SERVER_VENDOR              =
*               SERVER_BUILD               =
*               SERVER_TIME                =
*               SERVER_DATE                =
*               SERVER_STATUS_DESCRIPTION  =
              SERVER_PVERSION            = SERVER_PVERSION
*               CONTREP_DESCRIPTION        =
*               CONTREP_STATUS             =
*               CONTREP_STATUS_DESCRIPTION =
         EXCEPTIONS
              ERROR_HTTP                 = 1
              OTHERS                     = 2
              .
    IF SY-SUBRC = 0.
      IF SERVER_PVERSION <> I_TOAAR-VERSION.
        IF SERVER_PVERSION LT I_TOAAR-VERSION.
          CONCATENATE 'ERROR-VERSION' '=' I_TOAAR-VERSION
                      '(' SERVER_PVERSION ')'
                INTO LOG_AR-LINE.
        ELSE.
          CONCATENATE 'WARNING-VERSION' '=' I_TOAAR-VERSION
                      '(' SERVER_PVERSION ')'
                INTO LOG_AR-LINE.
        ENDIF.
        APPEND LOG_AR.
      ENDIF.
    ENDIF.
  ENDIF.
*
  PERFORM WRITE_LOG_AR.
ENDLOOP.
*
*
*
*---------------------------------------------------------------------*
*       FORM DDIF_FIELDINFO_GET                                       *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  DFIES_TAB                                                     *
*  -->  TAB                                                           *
*---------------------------------------------------------------------*
FORM DDIF_FIELDINFO_GET
     TABLES DFIES_TAB STRUCTURE DFIES
     USING TAB.
  IF SY-SAPRL GE '3100'.
    CALL FUNCTION 'DDIF_FIELDINFO_GET'
         EXPORTING
              TABNAME        = TAB
         TABLES
              DFIES_TAB      = DFIES_TAB
         EXCEPTIONS
              NOT_FOUND      = 1
              INTERNAL_ERROR = 2
              OTHERS         = 3.
  ELSE.
    CLEAR DFIES_TAB.
    REFRESH DFIES_TAB.
    CASE TAB.
      WHEN 'TOAAR'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 1 'ARCHIV_ID'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 2 'INTERFACE'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 3 'SCAN_ID'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 4 'ARCHIVNAME'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 5 'ARCHIVPATH'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 6 'BASICPATH'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 7 'ARCHIV_SNA'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 8 'FUNCTIONS'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 9 'IN_VERSION'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 10 'PROTOKOLL'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 11 'RPC_HOST'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 12 'RPC_SERVIC'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 13 'VERSION'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 14 'VIEWER'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 15 'VIEWOPTION'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 16 'RPC'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 17 'RFC'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 18 'FILES'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 19 'HTTP'.
      WHEN 'RFCDES'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 1 'RFCDEST'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 2 'RFCTYPE'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 3 'RFCOPTIONS'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 4 'RFCOPTIONT'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 5 'RFCOPTIONU'.
        PERFORM DFIES_APPEND TABLES DFIES_TAB USING 6 'RFCOPTIONV'.
    ENDCASE.
  ENDIF.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM DFIES_APPEND                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  DFIES_TAB                                                     *
*  -->  P                                                             *
*  -->  V                                                             *
*---------------------------------------------------------------------*
FORM DFIES_APPEND TABLES DFIES_TAB STRUCTURE DFIES USING P V.
  DFIES_TAB-POSITION = P.
  DFIES_TAB-FIELDNAME = V.   APPEND DFIES_TAB.
ENDFORM.
*
*
*
*
*
*---------------------------------------------------------------------*
*       FORM WRITE_LOG_AR                                             *
*---------------------------------------------------------------------*
FORM WRITE_LOG_AR.
  DELETE DATASET LOG_AR_PATH.
  OPEN DATASET LOG_AR_PATH FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
  IF SY-SUBRC <> 0.
    WRITE: / 'Cannot open', LOG_AR_PATH INTENSIFIED, '!'.
    EXIT.
  ENDIF.
  LOG_AR-LINE = '#'.
  LOG_AR-LINE+2 = SY-REPID.
  TRANSFER LOG_AR TO LOG_AR_PATH.
  LOOP AT LOG_AR.
    TRANSFER LOG_AR TO LOG_AR_PATH.
  ENDLOOP.
  CLOSE DATASET LOG_AR_PATH.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM CONCATENATE4                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ARG1                                                          *
*  -->  ARG2                                                          *
*  -->  ARG3                                                          *
*  -->  ARG4                                                          *
*  -->  DEST                                                          *
*---------------------------------------------------------------------*
FORM CONCATENATE4 USING ARG1 ARG2 ARG3 ARG4 DEST.
  PERFORM CONCATENATE6 USING ARG1 ARG2 ARG3 ARG4 SPACE SPACE DEST.
ENDFORM.
*
*---------------------------------------------------------------------*
*       FORM CONCATENATE6                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ARG1                                                          *
*  -->  ARG2                                                          *
*  -->  ARG3                                                          *
*  -->  ARG4                                                          *
*  -->  ARG5                                                          *
*  -->  ARG6                                                          *
*  -->  DEST                                                          *
*---------------------------------------------------------------------*
FORM CONCATENATE6 USING ARG1 ARG2 ARG3 ARG4 ARG5 ARG6 DEST.
  DATA:
    POS TYPE I, LEN TYPE I, LEN2 TYPE I.
  FIELD-SYMBOLS: <F>.
*
  POS = 0.
  DESCRIBE FIELD DEST LENGTH LEN IN CHARACTER MODE.
*
  DEST = ARG1.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG1.
  LEN2 = STRLEN( ARG1 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG2.
  LEN2 = STRLEN( ARG2 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG3.
  LEN2 = STRLEN( ARG3 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG4.
  LEN2 = STRLEN( ARG4 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG5.
  LEN2 = STRLEN( ARG5 ).
  LEN = LEN - LEN2.
  POS = POS + LEN2.
*
  CHECK LEN > 0.
  ASSIGN DEST+POS(LEN) TO <F>.
  <F> = ARG6.
ENDFORM.
