REPORT RHTTBZC7 LINE-SIZE 90.

* Geplante Erweiterungen:
* - Download: Referierte CATTs ber cksichtigen
* - Upload:   Pr fen, ob referierte CATTs vorhanden sind
* - Selektion  ber Appl/SAppl/Komp/Bearbeiter
* - Anzeige der FCodes, wenn CUA nicht da
* - Einbau in SCAM
* - Up-/Download der Dokubausteine mit Sprache E

TABLES: CATA,       "CATT - Allgemeine Daten eines Testablaufs
        CATF,       "CATT - Folgedaten in einem Testablauf
        CATG,       "CATT - Grundtexte eines Testablaufs
        CATU,                          "CATT - Ablaufvarianten
        CATV,                          "CATT - Variablentexte
        CATR,
        TADIR,
        E071.

SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS DNFLAG RADIOBUTTON GROUP GR1.
SELECTION-SCREEN COMMENT 3(31) TEXT-C02.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS UPFLAG RADIOBUTTON GROUP GR1.
SELECTION-SCREEN COMMENT 3(31) TEXT-C01.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN SKIP.

SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS UXFLAG RADIOBUTTON GROUP GR2.
SELECTION-SCREEN COMMENT 3(31) TEXT-C04.
PARAMETERS UXFILE LIKE RLGRAP-FILENAME
           DEFAULT '/net/usr.sap.trans/tmp/CATT.DAT'.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS PCFLAG RADIOBUTTON GROUP GR2.
SELECTION-SCREEN COMMENT 3(31) TEXT-C03.
PARAMETERS PCFILE LIKE IBIPPARMS-PATH DEFAULT 'CATT.DAT'.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN SKIP.

SELECTION-SCREEN BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-BL1.
SELECT-OPTIONS ABLNR FOR CATA-ABLNR.
PARAMETERS     TRKORR LIKE E070-TRKORR.
SELECTION-SCREEN END OF BLOCK BL1.

DATA: FILENAME LIKE RLGRAP-FILENAME,
      FILETYPE LIKE RLGRAP-FILETYPE VALUE 'ASC',
      FILESIZE TYPE I.

DATA: BEGIN OF REC OCCURS 1,
        TABNAME(10),
        DATA(1500),
      END OF REC.

DATA: BEGIN OF HEAD,
        SYSID LIKE SY-SYSID,
        MANDT LIKE SY-MANDT,
        UNAME LIKE SY-UNAME,
        DATUM LIKE SY-DATUM,
        UZEIT LIKE SY-UZEIT,
        TCODE LIKE SY-TCODE,
        REPID LIKE SY-REPID,
      END OF HEAD.

DATA: BEGIN OF ICATA OCCURS 1.
        INCLUDE STRUCTURE CATA.
DATA: END OF ICATA.

DATA: BEGIN OF ICATF OCCURS 1.
        INCLUDE STRUCTURE CATF.
DATA: END OF ICATF.

DATA: BEGIN OF ICATG OCCURS 1.
        INCLUDE STRUCTURE CATG.
DATA: END OF ICATG.

DATA: BEGIN OF ICATU OCCURS 1.
        INCLUDE STRUCTURE CATU.
DATA: END OF ICATU.

DATA: BEGIN OF ICATV OCCURS 1.
        INCLUDE STRUCTURE CATV.
DATA: END OF ICATV.

DATA: BEGIN OF ITADIR OCCURS 1.
        INCLUDE STRUCTURE TADIR.
DATA: END OF ITADIR.

DATA: OBJECT LIKE DOKHL-OBJECT,
      VERSION LIKE DOKHL-DOKVERSION VALUE 1.

DATA: BEGIN OF THEAD.
        INCLUDE STRUCTURE THEAD.
DATA: END OF THEAD.

DATA: BEGIN OF TLINE OCCURS 1.
        INCLUDE STRUCTURE TLINE.
DATA: END OF TLINE.

DATA: BEGIN OF IHEAD OCCURS 1.
        INCLUDE STRUCTURE THEAD.
DATA: END OF IHEAD.

DATA: BEGIN OF ILINE OCCURS 1,
        TDOBJECT LIKE THEAD-TDOBJECT.
        INCLUDE STRUCTURE TLINE.
DATA: END OF ILINE.

DATA: THEAD_LIN TYPE I, TLINE_LIN TYPE I.

RANGES: REF_ABLNR FOR CATA-ABLNR.

DATA: HIDE_ABLNR LIKE CATA-ABLNR,
      FILE(80),
      SEL.

*-----------------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR PCFILE.
  TABLES TFDIR.
  DATA: PROGRAM_NAME  LIKE  SY-REPID,
        DYNPRO_NUMBER LIKE  SY-DYNNR,
        FIELD_NAME    LIKE  DYNPREAD-FIELDNAME.
  SELECT SINGLE * FROM TFDIR WHERE FUNCNAME = 'F4_FILENAME'.
  IF SY-SUBRC = 0.
    PROGRAM_NAME  = SY-REPID.
    DYNPRO_NUMBER = SY-DYNNR.
    FIELD_NAME    = 'PCFILE'.
    CALL FUNCTION 'F4_FILENAME'
         EXPORTING
              PROGRAM_NAME  = PROGRAM_NAME
              DYNPRO_NUMBER = DYNPRO_NUMBER
              FIELD_NAME    = FIELD_NAME
         IMPORTING
              FILE_NAME     = PCFILE
         EXCEPTIONS
              OTHERS        = 1.
  ENDIF.
  IF SY-SUBRC NE 0.
    MESSAGE I508(ID).
  ENDIF.

*-----------------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR ABLNR-LOW.
  CALL FUNCTION 'REPOSITORY_INFO_SYSTEM_F4'
       EXPORTING
            OBJECT_TYPE               = 'SCAT'
*            object_name               =
*            enclosing_object          = 'X'
            SUPPRESS_SELECTION        = ' '
        IMPORTING
             OBJECT_NAME_SELECTED      = ABLNR-LOW
*             enclosing_object_selected =
        EXCEPTIONS
             CANCEL                    = 01
             WRONG_TYPE                = 02.

*-----------------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR ABLNR-HIGH.
  CALL FUNCTION 'REPOSITORY_INFO_SYSTEM_F4'
       EXPORTING
            OBJECT_TYPE               = 'SCAT'
*            object_name               =
*            enclosing_object          = 'X'
            SUPPRESS_SELECTION        = ' '
        IMPORTING
             OBJECT_NAME_SELECTED      = ABLNR-HIGH
*             enclosing_object_selected =
        EXCEPTIONS
             CANCEL                    = 01
             WRONG_TYPE                = 02.

*-----------------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR TRKORR.
* CONCATENATE SY-SYSID 'K*' INTO TRKORR.
  EXPORT MAINT_FLAG FROM 'P' TO MEMORY.
  SUBMIT RDDIT070 AND RETURN VIA SELECTION-SCREEN.
*                 WITH COMNAME   =  TRKORR
*                 WITH UNAME     =  SY-UNAME
*                 WITH STATUS    =  '<>RELE'
*                 WITH FUNCTION  =  'TRAN,CONS,CHEC'
*                 WITH KORRTEXT  =  ' '
*                 WITH TARSYST   =  ' '
*                 WITH DATUM     =  SY-DATUM
  IMPORT E070-TRKORR TO TRKORR FROM MEMORY.
  IF TRKORR  =  SPACE.
    GET PARAMETER ID 'KOR' FIELD TRKORR.
  ENDIF.
  IF TRKORR  =  SPACE.
    GET PARAMETER ID 'KOL' FIELD TRKORR.
  ENDIF.

*-----------------------------------------------------------------------
START-OF-SELECTION.

  FORMAT RESET.

  IF DNFLAG = 'X'.
    SET PF-STATUS 'DOWN'.
    PERFORM LOAD_CATTS.
    PERFORM WRITE_STAT.
    PERFORM WRITE_CATT USING SPACE.
  ELSEIF UPFLAG = 'X'.
    SET PF-STATUS 'UP  '.
    PERFORM UPLOAD.
    IF SY-SUBRC = 0.
      PERFORM WRITE_STAT.
      PERFORM WRITE_CATT USING 'X'.
    ENDIF.
  ENDIF.

*-----------------------------------------------------------------------
AT USER-COMMAND.
  IF SY-UCOMM = 'DOWN'.
    PERFORM PROTOKOLL USING 'DOWN'.
    PERFORM DOWNLOAD.
  ELSEIF SY-UCOMM = 'UP'.
    PERFORM PROTOKOLL USING 'UP  '.
    PERFORM SAVE.
  ENDIF.

*---------------------------------------------------------------------*
*       FORM LOAD_CATTS                                               *
*---------------------------------------------------------------------*
FORM LOAD_CATTS.
  DATA: LIN TYPE I.

  CLEAR: THEAD_LIN, TLINE_LIN.

* Auftrag/Aufgabe lesen
  IF TRKORR NE SPACE.
    CLEAR ABLNR.
    ABLNR-SIGN   = 'I'.
    ABLNR-OPTION = 'EQ'.
*   SELECT * FROM E071           "Schlechte Performance!
*     WHERE TRKORR = TRKORR
*     AND   PGMID  = 'R3TR'
*     AND   OBJECT = 'SCAT'
*     ORDER BY PRIMARY KEY.
    SELECT * FROM E071
      WHERE TRKORR = TRKORR
      ORDER BY PRIMARY KEY.
      CHECK E071-PGMID  = 'R3TR'
      AND   E071-OBJECT = 'SCAT'.

      ABLNR-LOW = E071-OBJ_NAME.
      COLLECT ABLNR.
    ENDSELECT.
  ENDIF.

* Check ABLNR
  DESCRIBE TABLE ABLNR LINES LIN.
  IF LIN = 0.
    MESSAGE E899(5A) WITH 'Keine CATTs selektiert'(M01).
  ENDIF.

* Header
  CLEAR HEAD.
  HEAD-SYSID = SY-SYSID.
  HEAD-MANDT = SY-MANDT.
  HEAD-UNAME = SY-UNAME.
  HEAD-DATUM = SY-DATUM.
  HEAD-UZEIT = SY-UZEIT.
  HEAD-TCODE = SY-TCODE.
  HEAD-REPID = SY-REPID.
  REC-TABNAME  = 'HEAD'. REC-DATA = HEAD. APPEND REC.

* CATA
  SELECT * FROM CATA INTO TABLE ICATA
    WHERE ABLNR IN ABLNR
    ORDER BY PRIMARY KEY.
  CLEAR REC. REC-TABNAME = 'CATA'.
  LOOP AT ICATA. REC-DATA = ICATA. APPEND REC. ENDLOOP.

  DESCRIBE TABLE ICATA LINES LIN.
  IF LIN = 0.
    MESSAGE E899(5A) WITH 'Keine CATTs selektiert'(M01).
  ENDIF.

* CATF
  SELECT * FROM CATF INTO TABLE ICATF
    WHERE ABLNR IN ABLNR
    ORDER BY PRIMARY KEY.
  CLEAR REC. REC-TABNAME = 'CATF'.
  LOOP AT ICATF. REC-DATA = ICATF. APPEND REC. ENDLOOP.

* Referierte CATTs ber cksichtigen
  REFRESH REF_ABLNR.
  CLEAR REF_ABLNR. REF_ABLNR-SIGN = 'I'. REF_ABLNR-OPTION = 'EQ'.
  LOOP AT ICATF
    WHERE FKTC = 'REF'.
    READ TABLE ICATA WITH KEY ICATF-REFNR BINARY SEARCH.
    IF SY-SUBRC NE 0.
      REF_ABLNR-LOW = ICATF-REFNR.
      READ TABLE REF_ABLNR WITH KEY REF_ABLNR BINARY SEARCH.
      IF SY-SUBRC NE 0.
        INSERT REF_ABLNR INDEX SY-TABIX.
      ENDIF.
    ENDIF.
  ENDLOOP.

* CATG
  SELECT * FROM CATG INTO TABLE ICATG
    WHERE ABLNR IN ABLNR
    ORDER BY PRIMARY KEY.
  CLEAR REC. REC-TABNAME = 'CATG'.
  LOOP AT ICATG. REC-DATA = ICATG. APPEND REC. ENDLOOP.

* CATU
  SELECT * FROM CATU INTO TABLE ICATU
    WHERE ABLNR IN ABLNR
    ORDER BY PRIMARY KEY.
  CLEAR REC. REC-TABNAME = 'CATU'.
  LOOP AT ICATU. REC-DATA = ICATU. APPEND REC. ENDLOOP.

* CATV
  SELECT * FROM CATV INTO TABLE ICATV
    WHERE ABLNR IN ABLNR
    ORDER BY PRIMARY KEY.
  CLEAR REC. REC-TABNAME = 'CATV'.
  LOOP AT ICATV. REC-DATA = ICATV. APPEND REC. ENDLOOP.

* TADIR
  SELECT * FROM TADIR INTO TABLE ITADIR
    WHERE PGMID    = 'R3TR'
    AND   OBJECT   = 'SCAT'
    AND   OBJ_NAME IN ABLNR
    ORDER BY PRIMARY KEY.
  CLEAR REC. REC-TABNAME = 'TADIR'.
  LOOP AT ITADIR. REC-DATA = ITADIR. APPEND REC. ENDLOOP.

* Doku
  LOOP AT ICATA.
*   concatenate 'CATE' icata-ablnr into object. "erst ab 3.0
    MOVE 'CATE' TO OBJECT.
    REPLACE SPACE WITH ICATA-ABLNR INTO OBJECT.

    CALL FUNCTION 'DOCU_INIT'
         EXPORTING
              ID     = 'HY'
              OBJECT = OBJECT
              TYP    = 'E'
              LANGU  = 'D'
         IMPORTING
              FOUND  = SY-SUBRC.
    IF SY-SUBRC = 0.
      CALL FUNCTION 'DOCU_READ'
           EXPORTING
                ID       = 'HY'
                OBJECT   = OBJECT
                TYP      = 'E'
                LANGU    = 'D'
                VERSION  = VERSION     "0001"
           IMPORTING
                HEAD     = THEAD
*               DOKTITLE = DSYST-DOKTITLE
           TABLES
                LINE     = TLINE.
      IHEAD = THEAD. APPEND IHEAD.
      ILINE-TDOBJECT = THEAD-TDOBJECT.
      LOOP AT TLINE.
        MOVE-CORRESPONDING TLINE TO ILINE.
        APPEND ILINE.
      ENDLOOP.

      SELECT SINGLE * FROM TADIR
        WHERE PGMID    = 'R3TR'
        AND   OBJECT   = 'DSYS'
        AND   OBJ_NAME = OBJECT.
      IF SY-SUBRC = 0.
        ITADIR = TADIR. APPEND ITADIR.
        CLEAR REC. REC-TABNAME = 'TADIR'. REC-DATA = ITADIR. APPEND REC.
      ENDIF.
    ENDIF.
  ENDLOOP.

  CLEAR REC. REC-TABNAME = 'THEAD'.
  LOOP AT IHEAD. REC-DATA = IHEAD. APPEND REC. ENDLOOP.
  CLEAR REC. REC-TABNAME = 'TLINE'.
  LOOP AT ILINE. REC-DATA = ILINE. APPEND REC. ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM WRITE_STAT                                               *
*---------------------------------------------------------------------*
FORM WRITE_STAT.

  DATA: LEN TYPE I,
        LIN TYPE I.

  FORMAT COLOR COL_HEADING INTENSIFIED ON.
  WRITE: /(76) SY-ULINE.
  WRITE: / SY-VLINE NO-GAP,  (8) 'System',
           SY-VLINE NO-GAP,  (7) 'Mandant',
           SY-VLINE NO-GAP, (12) 'Benutzer',
           SY-VLINE NO-GAP, (10) 'Datum',
           SY-VLINE NO-GAP, (10) 'Uhrzeit',
           SY-VLINE NO-GAP,  (6) 'T-Code',
           SY-VLINE NO-GAP,  (8) 'Program', SY-VLINE NO-GAP.
  WRITE: /(76) SY-ULINE.
  FORMAT RESET.
  WRITE: / SY-VLINE NO-GAP,  (8) HEAD-SYSID,
           SY-VLINE NO-GAP,  (7) HEAD-MANDT,
           SY-VLINE NO-GAP, (12) HEAD-UNAME,
           SY-VLINE NO-GAP, (10) HEAD-DATUM DD/MM/YYYY,
           SY-VLINE NO-GAP, (10) HEAD-UZEIT,
           SY-VLINE NO-GAP,  (6) HEAD-TCODE,
           SY-VLINE NO-GAP,  (8) HEAD-REPID, SY-VLINE NO-GAP.
  WRITE: /(76) SY-ULINE.

  IF SY-UNAME = 'BUCHHOLZF'.
    SKIP.
    WRITE: / 'Tabelle    L nge      Zeilen' COLOR COL_HEADING.

    DESCRIBE FIELD HEAD LENGTH LEN IN BYTE MODE.
    LIN = 1.
    WRITE: / 'HEAD ', LEN, LIN.

    DESCRIBE FIELD CATA LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATA LINES LIN.
    WRITE: / 'CATA ', LEN, LIN.

    DESCRIBE FIELD CATF LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATF LINES LIN.
    WRITE: / 'CATF ', LEN, LIN.

    DESCRIBE FIELD CATG LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATG LINES LIN.
    WRITE: / 'CATG ', LEN, LIN.

    DESCRIBE FIELD CATU LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATU LINES LIN.
    WRITE: / 'CATU ', LEN, LIN.

    DESCRIBE FIELD CATV LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ICATV LINES LIN.
    WRITE: / 'CATV ', LEN, LIN.

    DESCRIBE FIELD TADIR LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ITADIR LINES LIN.
    WRITE: / 'TADIR', LEN, LIN.

    DESCRIBE FIELD IHEAD LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE IHEAD LINES LIN.
    WRITE: / 'THEAD', LEN, LIN.

    DESCRIBE FIELD ILINE LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE ILINE LINES LIN.
    WRITE: / 'TLINE', LEN, LIN.

    FORMAT INTENSIFIED ON.
    DESCRIBE FIELD REC-DATA LENGTH LEN IN BYTE MODE.
    DESCRIBE TABLE REC LINES LIN.
    WRITE: / 'REC  ', LEN, LIN.
  ENDIF.

  FORMAT RESET.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM DOWNLOAD                                                 *
*---------------------------------------------------------------------*
FORM DOWNLOAD.
  IF PCFLAG = 'X'.
*   Download auf Pr sentationsserver
    FILENAME = PCFILE.
    CALL FUNCTION 'DOWNLOAD'
      EXPORTING
*       BIN_FILESIZE        = 1500     "Dateil nge bei Bin rdateien    .
*       CODEPAGE            = ' '      "Codepage bei Ascii-Download    .
        FILENAME            = FILENAME "Name der Datei (Vorschlagswert .
        FILETYPE            = FILETYPE "Dateityp (Ascii, Binaer, ...)  .
        ITEM                = 'CATTs'  " berschrift f r Datei-Dialog   .
        MODE                = ' '      "Schreibmode ( berschreiben, An .
*       WK1_N_FORMAT        = ' '
*       WK1_N_SIZE          = ' '
*       WK1_T_FORMAT        = ' '
*       WK1_T_SIZE          = ' '
        FILEMASK_MASK       = '*.dat'  "Maske f r Dateiauswahl (z.B. ' .
        FILEMASK_TEXT       = 'CATTs'  "Maske f r Dateiauswahl (Erl ut .
        FILETYPE_NO_CHANGE  = 'X'      "'x' verhindert  nderung des Da .
        FILEMASK_ALL        = '*.dat'  "Dateimaske wie FB 'WS_FILENAME .
        FILETYPE_NO_SHOW    = 'X'      "'x' verhinder Anzeige des Date .
      IMPORTING
        ACT_FILENAME        = FILENAME "Name der Datei (eingegebener W .
        ACT_FILETYPE        = FILETYPE "Dateityp (eingegebener Wert)   .
        FILESIZE            = FILESIZE "Anzahl der  bertragenen Bytes  .
*       CANCEL              =          "Wird gesetzt bei 'Abbrechen'   .
      TABLES
        DATA_TAB            = REC      " bergabetabelle                .
*       FIELDNAMES          =          "Feldnamen bei Filetype 'DBF'   .
      EXCEPTIONS
          INVALID_FILESIZE    = 01
          INVALID_TABLE_WIDTH = 02
          INVALID_TYPE        = 03
          NO_BATCH            = 04
          UNKNOWN_ERROR       = 05.
    IF SY-SUBRC = 0.
      MESSAGE S899(5A)
        WITH 'Datei gesichert:'(M02) FILENAME FILESIZE 'Bytes'(M03).
    ENDIF.
  ELSEIF UXFLAG = 'X'.
*   Download auf Applikationsserver
    FILENAME = UXFILE.
    OPEN DATASET FILENAME FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      MESSAGE E899(5A) WITH 'Open'(M04) FILENAME 'fehlgeschlagen'(M05).
    ENDIF.

    LOOP AT REC.
      TRANSFER REC TO FILENAME.
    ENDLOOP.
    CLOSE DATASET FILENAME.
    MESSAGE S899(5A)
      WITH 'Datei gesichert:'(M02) FILENAME.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM UPLOAD                                                   *
*---------------------------------------------------------------------*
FORM UPLOAD.

  CLEAR:   ICATA, ICATF, ICATG, ICATU, ICATV, ITADIR, REC.
  REFRESH: ICATA, ICATF, ICATG, ICATU, ICATV, ITADIR, REC.
  DATA l_fname TYPE STRING.

  IF PCFLAG = 'X'.
*   Upload von Pr sentationsserver
    FILENAME = PCFILE.
    l_fname = pcfile.
    CALL METHOD cl_gui_frontend_services=>gui_upload
           EXPORTING
             FILENAME = l_fname
             FILETYPE = 'ASC'
           CHANGING
             DATA_TAB = rec[]
           EXCEPTIONS
             OTHERS = 8.

*    CALL FUNCTION 'UPLOAD'
*       EXPORTING
**         CODEPAGE            = ' '      "Codepage bei Ascii-Download
*          FILENAME            = FILENAME "Name der Datei
* (Vorschlagswert
*          FILETYPE            = FILETYPE "Dateityp (Ascii, Binaer, ...)
*          ITEM                = 'CATTs'" berschrift f r Datei-Dialog .
*          FILEMASK_MASK       = '*.dat'"Maske f r Dateiauswahl (z.B. '
*          FILEMASK_TEXT       = 'CATTs'"Maske f r Dateiauswahl (Erl ut
*          FILETYPE_NO_CHANGE  = 'X'    "'x' verhindert  nderung des Da
*          FILEMASK_ALL        = '*.dat'"Dateimaske wie FB 'WS_FILENAME
*          FILETYPE_NO_SHOW    = 'X'    "'x' verhinder Anzeige des Date
*       IMPORTING
*          FILESIZE            = FILESIZE
**         CANCEL              =
*          ACT_FILENAME        = FILENAME
*          ACT_FILETYPE        = FILETYPE
*       TABLES
*          DATA_TAB            = REC
*       EXCEPTIONS
*          CONVERSION_ERROR    = 01
*          INVALID_TABLE_WIDTH = 02
*          INVALID_TYPE        = 03
*          NO_BATCH            = 04
*          UNKNOWN_ERROR       = 05.
    IF SY-SUBRC = 0.
      MESSAGE S899(5A)
        WITH 'Datei geladen:'(M06) FILENAME FILESIZE 'Bytes'(M03).
    ELSE.
      EXIT.
    ENDIF.
  ELSEIF UXFLAG = 'X'.
*   Upload von Applikationsserver
    FILENAME = UXFILE.
    OPEN DATASET FILENAME FOR INPUT IN TEXT MODE ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      MESSAGE E899(5A) WITH 'Open'(M04) FILENAME 'fehlgeschlagen'(M05).
    ENDIF.

    DO.
      READ DATASET FILENAME INTO REC.
      IF SY-SUBRC NE 0. EXIT. ENDIF.
      APPEND REC.
    ENDDO.
    CLOSE DATASET FILENAME.
    MESSAGE S899(5A)
      WITH 'Datei geladen:'(M06) FILENAME.
  ENDIF.

  LOOP AT REC.
    CASE REC-TABNAME.
      WHEN 'HEAD'.  HEAD   = REC-DATA.
      WHEN 'THEAD'. IHEAD  = REC-DATA. APPEND IHEAD.
      WHEN 'TLINE'. ILINE  = REC-DATA. APPEND ILINE.
      WHEN 'CATA'.  ICATA  = REC-DATA. APPEND ICATA.
      WHEN 'CATF'.  ICATF  = REC-DATA. APPEND ICATF.
      WHEN 'CATG'.  ICATG  = REC-DATA. APPEND ICATG.
      WHEN 'CATU'.  ICATU  = REC-DATA. APPEND ICATU.
      WHEN 'CATV'.  ICATV  = REC-DATA. APPEND ICATV.
      WHEN 'TADIR'. ITADIR = REC-DATA. APPEND ITADIR.
    ENDCASE.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM SAVE                                                     *
*---------------------------------------------------------------------*
FORM SAVE.
  DO.
*   Listenzeile lesen
    CLEAR SEL.
    READ LINE SY-INDEX FIELD VALUE SEL.
    IF SY-SUBRC NE 0. EXIT. ENDIF.
    CHECK SEL = 'X'.

*   Check: RESTAB notwendig?
    SELECT * FROM CATR UP TO 1 ROWS WHERE ABLNR  = HIDE_ABLNR.
      EXIT.
    ENDSELECT.
    IF SY-SUBRC = 0.
      WRITE: / HIDE_ABLNR,
               'nicht gesichert. Zun chst RESTAB aufrufen'(M07).
    ENDIF.
    CHECK SY-SUBRC NE 0.

*   Ablauf sperren
    CALL FUNCTION 'ENQUEUE_CATA'
         EXPORTING
              ABLNR          = HIDE_ABLNR
         EXCEPTIONS
              FOREIGN_LOCK   = 1
              SYSTEM_FAILURE = 2.
    IF SY-SUBRC NE 0.
      WRITE: / HIDE_ABLNR, 'ist gesperrt'(M08).
    ENDIF.
    CHECK SY-SUBRC = 0.

*   Doku sperren
*   concatenate 'CATE' hide_ablnr into object. "erst ab 3.0
    MOVE 'CATE' TO OBJECT.
    REPLACE SPACE WITH HIDE_ABLNR INTO OBJECT.

    CALL FUNCTION 'ENQUEUE_ESDOC'
         EXPORTING
              ID             = 'HY'
              OBJECT         = OBJECT
              LANGU          = 'D'
              TYP            = 'E'
         EXCEPTIONS
              FOREIGN_LOCK   = 1
              SYSTEM_FAILURE = 2.
    IF SY-SUBRC NE 0.
      WRITE: / HIDE_ABLNR, 'Doku ist gesperrt'(M09).
    ENDIF.
    CHECK SY-SUBRC = 0.

    WRITE: / HIDE_ABLNR, 'wurde  bernommen'(M10).

*   CATT  bernehmen
    DELETE FROM CATA WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATA WHERE ABLNR = HIDE_ABLNR.
      CATA = ICATA. INSERT CATA.
    ENDLOOP.

    DELETE FROM CATF WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATF WHERE ABLNR = HIDE_ABLNR.
      CATF = ICATF. INSERT CATF.
    ENDLOOP.

    DELETE FROM CATG WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATG WHERE ABLNR = HIDE_ABLNR.
      CATG = ICATG. INSERT CATG.
    ENDLOOP.

    DELETE FROM CATU WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATU WHERE ABLNR = HIDE_ABLNR.
      CATU = ICATU. INSERT CATU.
    ENDLOOP.

    DELETE FROM CATV WHERE ABLNR = HIDE_ABLNR.
    LOOP AT ICATV WHERE ABLNR = HIDE_ABLNR.
      CATV = ICATV. INSERT CATV.
    ENDLOOP.

    DELETE FROM TADIR
      WHERE PGMID    = 'R3TR'
      AND   OBJECT   = 'SCAT'
      AND   OBJ_NAME = HIDE_ABLNR.
    LOOP AT ITADIR WHERE OBJECT = 'SCAT' AND OBJ_NAME = HIDE_ABLNR.
      TADIR = ITADIR. INSERT TADIR.
    ENDLOOP.

*   Doku  bernehmen
    CLEAR: THEAD, TLINE. REFRESH TLINE.
    LOOP AT IHEAD WHERE TDOBJECT = OBJECT.
      THEAD = IHEAD. EXIT.
    ENDLOOP.
    LOOP AT ILINE WHERE TDOBJECT = OBJECT.
      MOVE-CORRESPONDING ILINE TO TLINE. APPEND TLINE.
    ENDLOOP.

    CALL FUNCTION 'DOCU_UPDATE'
         EXPORTING
*             ACTCLASS      = ' '
              HEAD          = THEAD
*             NO_MASTERLANG = ' '
              STATE         = 'R'
              TYP           = 'E'
              VERSION       = VERSION
         TABLES
              LINE          = TLINE.

    DELETE FROM TADIR
      WHERE PGMID    = 'R3TR'
      AND   OBJECT   = 'DSYS'
      AND   OBJ_NAME = OBJECT.
    LOOP AT ITADIR WHERE OBJECT = 'DSYS' AND OBJ_NAME = OBJECT.
      TADIR = ITADIR. INSERT TADIR.
    ENDLOOP.

*   Sperren aufheben
    CALL FUNCTION 'DEQUEUE_CATA'
         EXPORTING
              ABLNR = HIDE_ABLNR.

    CALL FUNCTION 'DEQUEUE_ESDOC'
         EXPORTING
              ID     = 'HY'
              OBJECT = OBJECT
              LANGU  = 'D'
              TYP    = 'E'.
*             DOKVERSION   = ' '
  ENDDO.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM WRITE_CATT                                               *
*---------------------------------------------------------------------*
FORM WRITE_CATT USING FLAG.
  SKIP.
  FORMAT COLOR COL_HEADING INTENSIFIED ON.
  WRITE: /(90) SY-ULINE.
  WRITE: / SY-VLINE,  (10) 'CATT'(040),
         SY-VLINE NO-GAP, (4) 'Bau.'(025) NO-GAP,
         SY-VLINE, (40) 'Text'(030),
         SY-VLINE, (12) 'Verantwortl.'(032),
         SY-VLINE, (10) ' nderung'(033),
*        SY-VLINE, (7)  'Prknz.'(026),
         SY-VLINE.
  WRITE: /(90) SY-ULINE.
  LOOP AT ICATA.
    IF FLAG = 'X'.
      CLEAR CATA.
      SELECT SINGLE * FROM CATA WHERE ABLNR = ICATA-ABLNR.
      IF ICATA-AEDAT > CATA-AEDAT
        AND ( CATA-MUSER = SPACE OR CATA-MUSER = SY-UNAME
              OR SY-UNAME = 'BUCHHOLZF' ).
        SEL = 'X'.
      ELSE.
        SEL = ' '.
      ENDIF.
    ENDIF.

    CLEAR ICATG.
    LOOP AT ICATG WHERE ABLNR = ICATA-ABLNR AND SPRAS = SY-LANGU.
      EXIT.
    ENDLOOP.

    FORMAT COLOR COL_POSITIVE INTENSIFIED OFF.
    HIDE_ABLNR = ICATA-ABLNR.
    WRITE: / SY-VLINE NO-GAP.
    IF FLAG = 'X'.
      IF CATA-MUSER = SPACE OR CATA-MUSER = SY-UNAME.
        WRITE: SEL AS CHECKBOX NO-GAP.
      ELSE.
        SEL = ' '.
        WRITE: SEL AS CHECKBOX INPUT OFF NO-GAP.
      ENDIF.
    ELSE.
      SEL = 'X'.
      WRITE: SEL AS CHECKBOX INPUT OFF NO-GAP.
    ENDIF.
    WRITE:   ' ' COLOR OFF, (8) ICATA-ABLNR,
             SY-VLINE, (2) ICATA-MODEL,
             SY-VLINE, (40) ICATG-KTEXT,
             SY-VLINE, (12) ICATA-MUSER,
             SY-VLINE, (10) ICATA-AEDAT.
*   CASE ICATA-PRKNZ.
*     WHEN ' '.
*       WRITE: SY-VLINE NO-GAP, (9) 'ungepr ft'(008) NO-GAP.
*     WHEN '1'.
*       WRITE: SY-VLINE, (7) 'PASS'(006).
*     WHEN '0'.
*       WRITE: SY-VLINE, (7) 'FAIL'(007).
*   ENDCASE.
    WRITE: SY-VLINE.
    HIDE: HIDE_ABLNR.

    IF FLAG = 'X'.
      FORMAT COLOR COL_NEGATIVE INTENSIFIED OFF.
      SELECT SINGLE * FROM CATA WHERE ABLNR = ICATA-ABLNR.
      IF SY-SUBRC = 0.
        CLEAR CATG.
        SELECT SINGLE * FROM CATG
          WHERE ABLNR = ICATA-ABLNR AND SPRAS = SY-LANGU.

        HIDE_ABLNR = ICATA-ABLNR.
        WRITE: / SY-VLINE NO-GAP, (12) SPACE COLOR OFF NO-GAP,
                 SY-VLINE,  (2) CATA-MODEL,
                 SY-VLINE, (40) CATG-KTEXT,
                 SY-VLINE, (12) CATA-MUSER,
                 SY-VLINE, (10) CATA-AEDAT.
*       CASE CATA-PRKNZ.
*         WHEN ' '.
*           WRITE: SY-VLINE NO-GAP, (9) 'ungepr ft'(008) NO-GAP.
*         WHEN '1'.
*           WRITE: SY-VLINE, (7) 'PASS'(006).
*         WHEN '0'.
*           WRITE: SY-VLINE, (7) 'FAIL'(007).
*       ENDCASE.
      ELSE.
        WRITE: / SY-VLINE NO-GAP, (12) SPACE COLOR OFF NO-GAP,
                 SY-VLINE,  (2) SPACE,
                 SY-VLINE, (40) SPACE,
                 SY-VLINE, (12) SPACE,
                 SY-VLINE, (10) SPACE.
*       WRITE:   SY-VLINE,  (7) SPACE.
      ENDIF.
      WRITE: SY-VLINE.
      HIDE: HIDE_ABLNR.
    ENDIF.
  ENDLOOP.
  WRITE: /(90) SY-ULINE.
* Referierte CATTs
  CLEAR SEL.
  LOOP AT REF_ABLNR.
    AT FIRST.
      FORMAT COLOR COL_NEGATIVE INTENSIFIED ON.
      WRITE: / SY-VLINE NO-GAP, '  ' COLOR OFF, (8) SPACE,
               SY-VLINE,  (2) SPACE,
               SY-VLINE, (40) 'Weitere referierte CATTs'(M11),
               SY-VLINE, (12) SPACE,
               SY-VLINE, (10) SPACE.
*       WRITE:   SY-VLINE,  (7) SPACE.
      WRITE: SY-VLINE.
    ENDAT.
    FORMAT COLOR COL_NEGATIVE INTENSIFIED OFF.
    CLEAR CATA.
    SELECT SINGLE * FROM CATA WHERE ABLNR = REF_ABLNR-LOW.
    CLEAR CATG.
    SELECT SINGLE * FROM CATG
      WHERE ABLNR = REF_ABLNR-LOW AND SPRAS = SY-LANGU.
    WRITE: / SY-VLINE NO-GAP, SEL AS CHECKBOX INPUT OFF NO-GAP,
             ' ' COLOR OFF, (8) REF_ABLNR-LOW,
             SY-VLINE,  (2) CATA-MODEL,
             SY-VLINE, (40) CATG-KTEXT,
             SY-VLINE, (12) CATA-MUSER,
             SY-VLINE, (10) CATA-AEDAT.
*   CASE CATA-PRKNZ.
*     WHEN ' '.
*       WRITE: SY-VLINE NO-GAP, (9) 'ungepr ft'(008) NO-GAP.
*     WHEN '1'.
*       WRITE: SY-VLINE, (7) 'PASS'(006).
*     WHEN '0'.
*       WRITE: SY-VLINE, (7) 'FAIL'(007).
*   ENDCASE.
    WRITE:   SY-VLINE.
    HIDE_ABLNR = REF_ABLNR-LOW.
    HIDE: HIDE_ABLNR.
    AT LAST.
      WRITE: /(90) SY-ULINE.
    ENDAT.
  ENDLOOP.

  CLEAR: HIDE_ABLNR, SEL.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM PROTOKOLL                                                *
*---------------------------------------------------------------------*
FORM PROTOKOLL USING CODE.
ENDFORM.
