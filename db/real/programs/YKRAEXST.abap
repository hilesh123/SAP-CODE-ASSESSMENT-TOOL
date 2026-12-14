REPORT RSLAEXST.
*** Program for exporting all short texts in language EXPLANG but    ***
*** those which can be shown to have master language TARGLANG.       ***
* OBSERVE THAT FOR FORM FORMULAR IT IS IMPORTANT TO START THE EXPORT
* IN THE RELEVANT CLIENT (IN THIS SPECIAL CASE THE TEXTS ARE EXPORTED
* FROM CLIENT ZERO AS WELL AS FROM CLIENT *** SY-MANDT ***)!!!
* UNIX files IADIR and IDD25L are created if not already existing.
PARAMETERS: TARGLANG DEFAULT 'E' OBLIGATORY,
            EXPLANG DEFAULT 'D' OBLIGATORY,
            DIRECT LIKE LTRAN-PATH01 OBLIGATORY.

TABLES: D020S,
        D021T,
        D301T,
        DD01L,
        DD02L,
        DD03L,
        DD04L,
        DD25L,
        DD25T,
        EUDB,
        FUNCT,
        RODIR,
        STXH,
        TADIR,
        TFDIR,
        TFTIT,
        TITLE,
        TRDIR.

DATA: BEGIN OF CONDITIONS OCCURS 2,
        TEXT(72),
      END OF CONDITIONS.

DATA: BEGIN OF CUAPROG OCCURS 0,
        PROG(8),
      END OF CUAPROG.

DATA: BEGIN OF DOM OCCURS 0,
        NAME(10),
      END OF DOM.

DATA: BEGIN OF DTEXTS OCCURS 0.
        INCLUDE STRUCTURE RSMP_DTXT.
DATA: END OF DTEXTS.

DATA: BEGIN OF FUNCTIONS OCCURS 0,
      NAME LIKE TFDIR-FUNCNAME,
      END OF FUNCTIONS.

DATA: BEGIN OF ID020S OCCURS 0.
        INCLUDE STRUCTURE D020S.
DATA: END OF ID020S.

DATA: BEGIN OF IDD25L OCCURS 0,
       VIEWNAME LIKE DD25L-VIEWNAME,
       AGGTYPE LIKE DD25L-AGGTYPE,
       DEVCLASS(4),
      END OF IDD25L.

DATA: BEGIN OF LLFILES OCCURS 0,
        FILENAME(8),
        TABNAME   LIKE DD03L-TABNAME,
        FIELDNAME LIKE DD03L-FIELDNAME,
      END OF LLFILES.
DATA: BEGIN OF XLLFILES OCCURS 0,
        TABNAME   LIKE DD03L-TABNAME,
        FIELDNAME LIKE DD03L-FIELDNAME,
      END OF XLLFILES.

DATA: BEGIN OF NKEY,
        TABNAME LIKE DNTAB-TABNAME,
        FIELDNAME LIKE DNTAB-FIELDNAME,
      END OF NKEY.

DATA: BEGIN OF REPTAB OCCURS 0,
        REPORT(8),
      END OF REPTAB.

DATA: BEGIN OF REPTEXT,
        REPORT LIKE REPTAB-REPORT,
        TEXT(150),
      END OF REPTEXT.

DATA: BEGIN OF ROLL OCCURS 0,
        NAME(10),
      END OF ROLL.

DATA: BEGIN OF TAB OCCURS 0,
        TABNAME(10),
        FIELDNAME(10),
        TABCLASS(8),
      END OF TAB.

DATA: BEGIN OF TEXTPOOL OCCURS 0.
        INCLUDE STRUCTURE TEXTPOOL.
DATA: END OF TEXTPOOL.

DATA: BEGIN OF TEXTS OCCURS 0.
        INCLUDE STRUCTURE RSEU0_FUN.
DATA: END OF TEXTS.

DATA: BEGIN OF IADIR OCCURS 0,
        TYP LIKE TADIR-OBJECT,
        NAME LIKE TADIR-OBJ_NAME,
        DEVCLASS LIKE TADIR-DEVCLASS,
      END OF IADIR.

DATA: BEGIN OF ID301T OCCURS 0.
        INCLUDE STRUCTURE D301T.
DATA: END OF ID301T.

DATA: BEGIN OF IDNTAB OCCURS 0.
        INCLUDE STRUCTURE DNTAB.
DATA: END OF IDNTAB.

DATA: BEGIN OF IEUGUITEXT OCCURS 0.
        INCLUDE STRUCTURE EUGUITEXT.
DATA: END OF IEUGUITEXT.

DATA: BEGIN OF IFDIR OCCURS 0,
        FUNCNAME LIKE TFDIR-FUNCNAME,
        PNAME LIKE TFDIR-PNAME,
      END OF IFDIR.

DATA: BEGIN OF IFUNCT OCCURS 0.
        INCLUDE STRUCTURE FUNCT.
DATA: END OF IFUNCT.

DATA: BEGIN OF IRODIR OCCURS 0,
        FUNCNAME LIKE RODIR-OBJECT,
        DEVCLASS LIKE TADIR-DEVCLASS,
      END OF IRODIR.

DATA: CONDITION LIKE CONDITIONS-TEXT,
      CONDITION1 LIKE CONDITION,
      CONDITION2 LIKE CONDITION,
      ERROR_FLAG,
      FILE LIKE LTRAN-FILE01,
      FILE2 LIKE FILE,
      FILECOUNT(5) TYPE N,
      FILENAME LIKE LTRAN-PATH02,
      FILENAME2 LIKE FILENAME,
      FREE_FLAG,
      MASTER_LANGUAGE,
      OFFSET LIKE DNTAB-OFFSET,
      POSITION LIKE DNTAB-POSITION,
      SAVE_SUBRC LIKE SY-SUBRC,
      NO_EXPORT_FLAG,
      TRANSLATED,
      TEXT(72),
      WORK_AREA(8000).
* End of definitions.
FILE = 'LLFILES'.
PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
CHECK SY-SUBRC = 0.
* Read dataset LLFILES if EXPLANG = TARGLANG.
IF EXPLANG = TARGLANG.
  OPEN DATASET FILENAME FOR INPUT IN TEXT MODE ENCODING DEFAULT.
  IF SY-SUBRC = 0.
    DO.
      READ DATASET FILENAME INTO LLFILES.
      IF SY-SUBRC = 0.
        APPEND LLFILES.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.
  ELSE.
    WRITE:/ FILENAME,
          / 'konnte nicht zum Lesen ge ffnet werden!'(001).
    EXIT.
  ENDIF.
ELSE.
  PERFORM DETERMINE_LLFILES TABLES XLLFILES.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  IF SY-SUBRC = 0.
    LOOP AT LLFILES.
      TRANSFER LLFILES TO FILENAME.
    ENDLOOP.
  ELSE.
    WRITE:/ FILENAME,
          / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
    EXIT.
  ENDIF.
ENDIF.
CLOSE DATASET FILENAME.
* First export tables which require special FORMS.
* ABAP/4 textpool.
LOOP AT LLFILES WHERE TABNAME = 'REPTEXT'.
  PERFORM ABAP_TEXTPOOL.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* GUI texts (Tables D301T and EUGUITEXT).
PERFORM GUITEXTS.
IF ERROR_FLAG = 'X'.
WRITE:/  'Oberfl chentexte konnten daher nicht exportiert werden.'(023).
ENDIF.
* Additional information necessary for exporting DD25T, FUNCT and TFTIT
* is written into tables/files IDD25L and IRODIR, respectively.
* Fill table IADIR which will serve exclusively for filling IDD25L and
* IRODIR.
PERFORM IADIR.
* Fill table IDD25L which will serve exclusively for exporting the
* decisive lines of DD25T.
PERFORM IDD25L.
* Fill table IRODIR which will serve exclusively for exporting the
* decisive lines of FUNCT and TFTIT.
PERFORM IRODIR.
FREE IADIR.
* Views.
LOOP AT LLFILES WHERE TABNAME = 'DD25T'.
  PERFORM DD25T.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
FREE IDD25L.
* Parameters and exceptions of functions.
LOOP AT LLFILES WHERE TABNAME = 'FUNCT'.
  PERFORM FUNCT.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* Titles of functions.
LOOP AT LLFILES WHERE TABNAME = 'TFTIT'.
  PERFORM TFTIT.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
FREE IRODIR.
* Screenpainter texts.
LOOP AT LLFILES WHERE TABNAME = 'D021T'.
  PERFORM D021T.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* Division titles of hyper texts.
LOOP AT LLFILES WHERE TABNAME = 'DSYAT'.
  PERFORM DIVISON_TITLES.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* Titles of hyper text modules.
LOOP AT LLFILES WHERE TABNAME = 'DSYST'.
  PERFORM MODULE_TITLES.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* FORM texts and STIL texts.
LOOP AT LLFILES WHERE TABNAME = 'STXH'.
  PERFORM FORMULAR.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* GUI titles.
LOOP AT LLFILES WHERE TABNAME = 'TITLE'.
  PERFORM TITLE.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* Authorization profiles.
LOOP AT LLFILES WHERE TABNAME = 'USR11'.
  PERFORM USR_TABLES USING 'USR11'.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* Authorization values.
LOOP AT LLFILES WHERE TABNAME = 'USR13'.
  PERFORM USR_TABLES USING 'USR13'.
  DELETE LLFILES.
  EXIT.
ENDLOOP.
* Other exports now follow.
CONDITION = 'LANGUAGE_FIELD = ''EXPLANG''.'.
REPLACE 'EXPLANG' WITH EXPLANG INTO CONDITION.
CONDITION1 = 'LANGUAGE_FIELD = ''EXPLANG'''.
REPLACE 'EXPLANG' WITH EXPLANG INTO CONDITION1.
CONDITION2 = 'AND AS4LOCAL = ''A''.'.
LOOP AT LLFILES.
  REFRESH IDNTAB.
  CALL FUNCTION 'NAMETAB_GET'
       EXPORTING
            LANGU               = SY-LANGU
            ONLY                = ' '
            TABNAME             = LLFILES-TABNAME
       TABLES
            NAMETAB             = IDNTAB
       EXCEPTIONS
            INTERNAL_ERROR      = 01
            TABLE_HAS_NO_FIELDS = 02
            TABLE_NOT_ACTIV     = 03.
  IF SY-SUBRC = 0.
    MOVE EXPLANG TO LLFILES-FILENAME+2(1).
    FILE = LLFILES-FILENAME.
    PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
    CHECK SY-SUBRC = 0.
    REFRESH CONDITIONS.
    SORT IDNTAB BY TABNAME FIELDNAME.
    MOVE LLFILES-TABNAME TO NKEY.
    MOVE 'AS4LOCAL' TO NKEY+10.
    OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      TEXT = 'Tabelle $ konnte daher nicht exportiert werden!'(015).
      REPLACE '$' WITH LLFILES-TABNAME INTO TEXT.
      WRITE:/ FILENAME,
            / 'konnte nicht zum Schreiben ge ffnet werden!'(000),
            / TEXT.
      CHECK TEXT = SPACE.
    ENDIF.
    READ TABLE IDNTAB WITH KEY NKEY BINARY SEARCH.
    IF SY-SUBRC NE 0 OR IDNTAB-KEYFLAG NE 'X'.
      CONDITIONS = CONDITION.
      REPLACE 'LANGUAGE_FIELD' WITH LLFILES-FIELDNAME INTO CONDITIONS.
      APPEND CONDITIONS.
      CLEAR WORK_AREA.
      SELECT * FROM (LLFILES-TABNAME) INTO WORK_AREA
                                      WHERE (CONDITIONS)
                                      ORDER BY PRIMARY KEY.
        TRANSFER WORK_AREA TO FILENAME.
        CLEAR WORK_AREA.
      ENDSELECT.
    ELSE.  "Table LLFILES-TABNAME has a key field AS4LOCAL.
      CONDITIONS = CONDITION1.
      REPLACE 'LANGUAGE_FIELD' WITH LLFILES-FIELDNAME INTO CONDITIONS.
      APPEND CONDITIONS.
      CONDITIONS = CONDITION2.
      APPEND CONDITIONS.
      MOVE 'AS4VERS' TO NKEY+10.
      READ TABLE IDNTAB WITH KEY NKEY BINARY SEARCH.
      IF SY-SUBRC NE 0 OR IDNTAB-KEYFLAG NE 'X'.
        CLEAR WORK_AREA.
        SELECT * FROM (LLFILES-TABNAME) INTO WORK_AREA
                                        WHERE (CONDITIONS)
                                        ORDER BY PRIMARY KEY.
          TRANSFER WORK_AREA TO FILENAME.
          CLEAR WORK_AREA.
        ENDSELECT.
      ELSE.  "Table LLFILES-TABNAME has key fields AS4LOCAL and AS4VERS.
        OFFSET = IDNTAB-OFFSET.
        POSITION = IDNTAB-POSITION.
        ADD 1 TO POSITION.
        LOOP AT IDNTAB WHERE POSITION = POSITION.
          EXIT.
        ENDLOOP.
        IF SY-SUBRC NE 0 OR IDNTAB-KEYFLAG NE 'X'.
          CLEAR WORK_AREA.
          SELECT * FROM (LLFILES-TABNAME) INTO WORK_AREA
                                          WHERE (CONDITIONS)
                                          ORDER BY PRIMARY KEY.
* Clear field 'AS4VERS' before exporting.
            MOVE '0000' TO WORK_AREA+OFFSET(4).
            TRANSFER WORK_AREA TO FILENAME.
            CLEAR WORK_AREA.
          ENDSELECT.
        ELSE.
          TEXT = 'Tabelle $ wurde nicht exportiert'(016).
          REPLACE '$' WITH LLFILES-TABNAME INTO TEXT.
          WRITE: / TEXT,  'Grund:'(011),
 / 'Ihr Schl sselfeld AS4VERS liegt nicht am Ende des Schl ssels,'(017),
 / 'w rde durch das aktuelle Exportprogramm jedoch initialisiert.'(018),
/ 'Nach dieser Modifikation w ren die exportierten Tabellenzeilen'(019),
    / 'voraussichtlich nicht mehr nach Schl ssel sortiert!'(020).
        ENDIF.
      ENDIF.
    ENDIF.
    CLOSE DATASET FILENAME.
  ELSE.     "NAMETAB_GET has returned SY-SUBRC > 0.
    TEXT = 'Tabelle $ konnte nicht exportiert werden!'(010).
    REPLACE '$' WITH LLFILES-TABNAME INTO TEXT.
    WRITE:/ TEXT,
          / 'Grund:'(011).
    CASE SY-SUBRC.
      WHEN 1.
        WRITE:/
        'Interner Fehler in Funktion NAMETAB_GET aufgetreten!'(012).
      WHEN 2.
        WRITE:/ 'Tabelle hat keine Felder!'(013).
      WHEN 3.
        WRITE:/ 'Tabelle ist nicht aktiv!'(014).
    ENDCASE.
  ENDIF.
ENDLOOP.
*---------------------------------------------------------------------*
*    FORM GUITEXTS                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM GUITEXTS.
* GUI texts.
  CLEAR: ERROR_FLAG,
         FILE,
         FILE2.
  LOOP AT LLFILES WHERE TABNAME = 'D301T'.
    FILE = LLFILES-FILENAME.
    DELETE LLFILES.
    EXIT.
  ENDLOOP.
  LOOP AT LLFILES WHERE TABNAME = 'EUGUITEXT'.
    FILE2 = LLFILES-FILENAME.
    DELETE LLFILES.
    EXIT.
  ENDLOOP.
  IF FILE = SPACE OR FILE2 = SPACE.
    TEXT =
    '$ nicht in Liste zu  bersetzender Tabellen gefunden.'(022).
    IF FILE = SPACE.
      REPLACE '$' WITH 'D301T' INTO TEXT.
    ELSE.
      REPLACE '$' WITH 'EUGUITEXT' INTO TEXT.
    ENDIF.
    WRITE:/ TEXT.
    ERROR_FLAG = 'X'.
    EXIT.
  ELSE.
    MOVE EXPLANG TO FILE+2(1).
    MOVE EXPLANG TO FILE2+2(1).
    PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
    IF SY-SUBRC NE 0.
      ERROR_FLAG = 'X'.
      EXIT.
    ENDIF.
    PERFORM FILENAME_CREATE USING DIRECT FILE2 FILENAME2.
    IF SY-SUBRC NE 0.
      ERROR_FLAG = 'X'.
      EXIT.
    ENDIF.
    OPEN DATASET FILENAME FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      WRITE: / FILENAME,
             / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
      ERROR_FLAG = 'X'.
      EXIT.
    ELSE.
      OPEN DATASET FILENAME2 FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
      IF SY-SUBRC NE 0.
        WRITE: / FILENAME2,
               / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
        ERROR_FLAG = 'X'.
        EXIT.
      ENDIF.
    ENDIF.
  ENDIF.
  SELECT * FROM EUDB WHERE RELID EQ 'CU'
                     AND   LANGU NE TARGLANG
                     AND   SRTF2 = 0
                     ORDER BY PRIMARY KEY.
    ON CHANGE OF EUDB-NAME.
      CUAPROG-PROG = EUDB-NAME.
      IF EUDB-NAME = CUAPROG-PROG.
        APPEND CUAPROG.
      ELSE.
        TEXT = 'Zu langer Programmname in EUDB f r Schl ssel $.'(024).
        REPLACE '$' WITH EUDB(37) INTO TEXT.
        WRITE:/ TEXT.
      ENDIF.
    ENDON.
  ENDSELECT.
* CUAPROG now has ascending order.
  CLEAR: ID301T.
* The following fields will have identical values for all lines of
* ID301T and IEUGUITEXT, respectively.
  ID301T-DDLANGUAGE = IEUGUITEXT-SPRSL = EXPLANG.
  ID301T-DDSTATE    = 'A'.
  ID301T-DDMODE     = 'M'.
  ID301T-DDVERSION  = '0001'.
* ID301T-DDPOSITION will remain initial.

  LOOP AT CUAPROG.
    CALL FUNCTION 'RS_CUA_GET_TEXTS'
         EXPORTING
              LANGUAGE          = EXPLANG
              NAME              = CUAPROG-PROG
              DOCU_TEXTS        = 'X'
         IMPORTING
              MASTER_LANGU      = MASTER_LANGUAGE
         TABLES
              TEXTS             = TEXTS
              DTEXTS            = DTEXTS
         EXCEPTIONS
              CUA_NOT_FOUND     = 01
              NO_TEXTS          = 02
              PROGRAM_NOT_FOUND = 03.

    IF SY-SUBRC = 0.
      CHECK MASTER_LANGUAGE NE TARGLANG.
      ID301T-DDNAME = CUAPROG-PROG.
      REFRESH ID301T.
      IF MASTER_LANGUAGE = EXPLANG.
        CLEAR TRANSLATED.
      ELSE.
        TRANSLATED = 'X'.
      ENDIF.
      LOOP AT TEXTS WHERE TRANSLATED = TRANSLATED.
        ID301T-PROGFUN = TEXTS-TEXTNR.
        ID301T-MENUFUN = TEXTS-TYPE.
        ID301T-SHORTTEXT = TEXTS-SHORT.
        ID301T-LONGTEXT = TEXTS-LONG.
        APPEND ID301T.
      ENDLOOP.
      SORT ID301T BY PROGFUN MENUFUN.
      LOOP AT ID301T.
        TRANSFER ID301T TO FILENAME.
      ENDLOOP.
      IEUGUITEXT-PROGNAME = CUAPROG-PROG.
      REFRESH IEUGUITEXT.
      LOOP AT DTEXTS WHERE TRANSLATED = TRANSLATED.
        IEUGUITEXT-TYPE = DTEXTS-TYPE.
        IEUGUITEXT-CODE = DTEXTS-CODE.
        IEUGUITEXT-DOKU_TEXT = DTEXTS-DOKU_TEXT.
        APPEND IEUGUITEXT.
      ENDLOOP.
      SORT IEUGUITEXT BY TYPE CODE.
      LOOP AT IEUGUITEXT.
        TRANSFER IEUGUITEXT TO FILENAME2.
      ENDLOOP.
    ELSE.
      CASE SY-SUBRC.
        WHEN 1.
       TEXT = 'Oberfl che zum Programm $ f r Sprache $ nicht gefunden!'.
        WHEN 2.
      TEXT = 'Oberfl che zum Programm $ hat f r Sprache $ keinen Text!'.
        WHEN 3.
          TEXT = 'Programm $ wurde nicht gefunden!'.
      ENDCASE.
      REPLACE '$' WITH CUAPROG-PROG INTO TEXT.
      REPLACE '$' WITH EXPLANG INTO TEXT.
      WRITE:/ TEXT.
    ENDIF.
  ENDLOOP.
  CLOSE DATASET FILENAME.
  FREE: CUAPROG,
        DTEXTS,
        ID301T,
        IEUGUITEXT,
        TEXTS.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ABAP_TEXTPOOL                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM ABAP_TEXTPOOL.
*** ABAP/4-TEXTPOOL
  EXEC SQL PERFORMING REPORT_APPEND.
    SELECT PROG FROM D010T INTO :REPTAB
                WHERE LANGUAGE = :EXPLANG ORDER BY PROG
  ENDEXEC.
  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  IF SY-SUBRC NE 0.
    WRITE: / FILENAME,
           / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
    EXIT.
  ENDIF.
  LOOP AT REPTAB.
    ON CHANGE OF REPTAB.
      REFRESH TEXTPOOL.
      READ TEXTPOOL REPTAB INTO TEXTPOOL LANGUAGE EXPLANG.
      IF SY-SUBRC EQ 0.
        SORT TEXTPOOL BY ID KEY.
        MOVE REPTAB TO REPTEXT-REPORT.
        LOOP AT TEXTPOOL.
          MOVE TEXTPOOL TO REPTEXT-TEXT.
          CHECK   REPTEXT-TEXT(1) EQ 'I' OR
                  REPTEXT-TEXT(1) EQ 'H'  OR
                  REPTEXT-TEXT(1) EQ 'S'  OR
                  REPTEXT-TEXT(1) EQ 'T'  OR
                  REPTEXT-TEXT(1) EQ 'R'.
* Add check for rubbish entries which must not but can appear in the
* textpool. Ask e.g. Michael Schupp.
          TRANSFER REPTEXT TO FILENAME.
        ENDLOOP.
      ELSE.
     TEXT = 'Textpool zum Programm $ konnte nicht gelesen werden!'(008).
        REPLACE '$' WITH REPTAB INTO TEXT.
        WRITE:/ TEXT.
      ENDIF.
    ENDON.
  ENDLOOP.
  CLOSE DATASET FILENAME.
  FREE: REPTAB,
        TEXTPOOL.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM FUNCT                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM FUNCT.
* Parameters and exceptions of functions.
  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  SELECT * FROM FUNCT INTO TABLE IFUNCT WHERE SPRAS = EXPLANG
                                        AND   KIND NE SPACE
                                        ORDER BY PRIMARY KEY.
* According to Walter Kirchgaessner and Juergen Remmel (Feb 9 1995) the
* field VERSION in the key of FUNCT is always equal to 0001 and
* therefore needs no special care.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  LOOP AT IFUNCT.
    ON CHANGE OF IFUNCT-FUNCNAME.
      CLEAR FREE_FLAG.
      READ TABLE IRODIR WITH KEY IFUNCT-FUNCNAME BINARY SEARCH.
      CHECK SY-SUBRC = 0.
      FREE_FLAG = 'X'.
    ENDON.
    CHECK FREE_FLAG = 'X'.
    TRANSFER IFUNCT TO FILENAME.
  ENDLOOP.
  CLOSE DATASET FILENAME.
  FREE IFUNCT.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM REPORT_APPEND                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM REPORT_APPEND.
*** REPTAB(1)-NAMENSBEREICH 'J' ist f r General Ledger reserviert
*** Diese ABAPs werden generiert
  CHECK REPTAB(1) NA '@J'.
  APPEND REPTAB.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM FILENAME_CREATE                                          *
*---------------------------------------------------------------------*
*   je nach Betriebsystem Filename-Aufbau ver ndern                   *
*---------------------------------------------------------------------*
FORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CALL FUNCTION 'BUILD_FILE_PATH'
       EXPORTING
            INPATH           = DIRECT
            FILE             = FILE
       IMPORTING
            OUTPATH          = FILENAME
       EXCEPTIONS
            NO_PATH          = 01
            NO_FILE          = 02
            INVALID_PATH     = 03
            INVALID_FILENAME = 04.
  CHECK SY-SUBRC NE 0.
  CASE SY-SUBRC.
    WHEN 1.
      WRITE:/
      'INPATH war beim Aufruf von BUILD_FILE_PATH nicht belegt!'(004).
    WHEN 2.
      WRITE:/
      'FILE war beim Aufruf von BUILD_FILE_PATH nicht belegt!'(005).
    WHEN 3.
      WRITE:/
    'Unzul ssiger INPATH-Wert beim Aufruf von BUILD_FILE_PATH:'(006),
            / DIRECT.
    WHEN 4.
      WRITE:/
    'Unzul ssiger FILE-Wert beim Aufruf von BUILD_FILE_PATH:'(007),
            / FILE.
  ENDCASE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM FORMULAR                                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM FORMULAR.

  DATA: BEGIN OF IFORM OCCURS 0.
          INCLUDE STRUCTURE STXH.
  DATA: END OF IFORM.

  DATA: BEGIN OF ISTXH OCCURS 0.
          INCLUDE STRUCTURE STXH.
  DATA: END OF ISTXH.

  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
* Get TDOBJECTs 'FORM' which must be translated.
  SELECT * FROM STXH CLIENT SPECIFIED INTO TABLE IFORM
         WHERE     MANDT      = SY-MANDT
         AND       TDOBJECT   = 'FORM'
         AND       TDID       = 'DEF'
         AND       TDTRANSTAT = '0'
         ORDER BY PRIMARY KEY.
* No object is exported unless its master language TDOSPRAS is different
* from the target language. This is correct even if EXPLANG = TARGLANG!
  SELECT * FROM STXH CLIENT SPECIFIED INTO TABLE ISTXH
         WHERE     MANDT    = SY-MANDT
         AND   (   TDOBJECT = 'FORM'
                OR TDOBJECT = 'STYLE' )
         AND    TDID        NE  'DEF'
         AND    TDSPRAS     =   EXPLANG
         AND    TDOSPRAS    NE  TARGLANG
         ORDER BY PRIMARY KEY.
* Discard TDOBJECTs 'FORM' which are not to be translated, i.e. which
* are not listed in table IFORM.
  LOOP AT ISTXH WHERE TDOBJECT = 'FORM'.
    IFORM = ISTXH.
    READ TABLE IFORM WITH KEY IFORM(83) BINARY SEARCH.
    CHECK SY-SUBRC NE 0.
    DELETE ISTXH.
  ENDLOOP.
  FREE IFORM.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  IF SY-SUBRC NE 0.
    WRITE: / FILENAME,
           / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
    EXIT.
  ENDIF.
  LOOP AT ISTXH.
    TRANSFER ISTXH TO FILENAME.
  ENDLOOP.
  CLOSE DATASET FILENAME.
  FREE ISTXH.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM IRODIR                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM IRODIR.
  FILE = 'IRODIR'.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  IF EXPLANG = TARGLANG.
    OPEN DATASET FILENAME IN TEXT MODE FOR INPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      WRITE:/ FILENAME,
            / 'konnte nicht zum Lesen ge ffnet werden!'(001).
      EXIT.
    ELSE.
      DO.
        READ DATASET FILENAME INTO IRODIR.
        IF SY-SUBRC = 0.
          APPEND IRODIR.
        ELSE.
          EXIT.
        ENDIF.
      ENDDO.
    ENDIF.
  ELSE.
    SELECT * FROM TFDIR ORDER BY FUNCNAME.
      IFDIR-FUNCNAME = TFDIR-FUNCNAME.
      IFDIR-PNAME    = TFDIR-PNAME.
      APPEND IFDIR.
    ENDSELECT.
    IADIR-TYP = 'FUGR'.
    SELECT * FROM RODIR WHERE OBJECTTYPE = 'FUNC'
                        AND   CLIOBJECT  = 'X'
                        AND   RELEASED   = 'X'
                              ORDER BY OBJECT.
      IRODIR-FUNCNAME = RODIR-OBJECT.
      READ TABLE IFDIR WITH KEY IRODIR-FUNCNAME BINARY SEARCH.
      IF SY-SUBRC = 0.
        SHIFT IFDIR-PNAME BY 4 PLACES.
        IADIR-NAME = IFDIR-PNAME.
        READ TABLE IADIR WITH KEY IADIR(34) BINARY SEARCH.
        IF SY-SUBRC = 0.
          CHECK IADIR-DEVCLASS(1) NA '$T' AND IADIR-DEVCLASS NE 'SVER'.
          IRODIR-DEVCLASS = IADIR-DEVCLASS.
        ELSE.
          IRODIR-DEVCLASS = '????'.
        ENDIF.
        APPEND IRODIR.
      ELSE.
        TEXT = 'Keine Funktionsgruppe zu $ gefunden!'(025).
        REPLACE '$' WITH IRODIR-FUNCNAME INTO TEXT.
        WRITE:/ TEXT.
        TEXT = '$ ist jedoch f r Kunden freigegeben!'(026).
        REPLACE '$' WITH IRODIR-FUNCNAME INTO TEXT.
        WRITE:/ TEXT.
      ENDIF.
    ENDSELECT.
    OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      WRITE:/ FILENAME,
            / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
      EXIT.
    ELSE.
      LOOP AT IRODIR.
        TRANSFER IRODIR TO FILENAME.
      ENDLOOP.
    ENDIF.
  ENDIF.
  FREE IFDIR.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM IDD25L                                                   *
*---------------------------------------------------------------------*
*               For finding DEVCLASS of the Objects of DD25T.         *
*               Excepted Object of type 'M' (Matchcodes)              *
*---------------------------------------------------------------------*
FORM IDD25L.
  FILE = 'IDD25L'.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  IF EXPLANG = TARGLANG.
    OPEN DATASET FILENAME IN TEXT MODE FOR INPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      CLOSE DATASET FILENAME.
      WRITE:/ FILENAME,
            / 'konnte nicht zum Lesen ge ffnet werden!'(001).
      EXIT.
    ELSE.
      DO.
        READ DATASET FILENAME INTO IDD25L.
        IF SY-SUBRC = 0.
          APPEND IDD25L.
        ELSE.
          EXIT.
        ENDIF.
      ENDDO.
      CLOSE DATASET FILENAME.
    ENDIF.
  ELSE.
    OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      WRITE: / FILENAME,
             / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
      EXIT.
    ENDIF.
    SELECT * FROM DD25L WHERE AS4LOCAL EQ 'A'
                        AND   AGGTYPE NE 'M'
                        ORDER BY PRIMARY KEY.
      MOVE DD25L-VIEWNAME TO IDD25L-VIEWNAME.
      MOVE DD25L-AGGTYPE TO IDD25L-AGGTYPE.
      CASE  DD25L-AGGTYPE.
        WHEN 'E'.
          MOVE 'ENQU' TO IADIR-TYP.
        WHEN 'V'.
          MOVE 'VIEW' TO IADIR-TYP.
      ENDCASE.
      MOVE DD25L-VIEWNAME TO IADIR-NAME.
      READ TABLE IADIR WITH KEY IADIR(34) BINARY SEARCH.
      IF SY-SUBRC NE 0.
        MOVE '????' TO IDD25L-DEVCLASS.
      ELSE.
        CHECK IADIR-DEVCLASS(1) NA '$T' AND IADIR-DEVCLASS NE 'SVER'.
        MOVE IADIR-DEVCLASS TO IDD25L-DEVCLASS.
      ENDIF.
      APPEND IDD25L.
      TRANSFER IDD25L TO FILENAME.
    ENDSELECT.
    CLOSE DATASET FILENAME.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM IADIR                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM IADIR.
  FILE = 'IADIR'.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  IF EXPLANG = TARGLANG.
    OPEN DATASET FILENAME IN TEXT MODE FOR INPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      WRITE:/ FILENAME,
              'konnte nicht zum Lesen ge ffnet werden!'(001).
      STOP.
    ELSE.
* Read dataset IADIR assuming it to be already ordered by TYP and NAME.
      DO.
        READ DATASET FILENAME INTO IADIR.
        IF SY-SUBRC NE 0.
          EXIT.
        ENDIF.
        APPEND IADIR.
      ENDDO.
      CLOSE DATASET FILENAME.
    ENDIF.
  ELSE.
    SELECT * FROM TADIR
             WHERE    ( PGMID = 'R3OB' AND OBJECT = 'DSYO' )
                    OR
                      ( PGMID = 'R3TR' AND (
                                             OBJECT = 'DOCV' OR
                                             OBJECT = 'DOCT' OR
                                             OBJECT = 'DOMA' OR
                                             OBJECT = 'DTEL' OR
                                             OBJECT = 'DSYS' OR
                                             OBJECT = 'ENQU' OR
                                             OBJECT = 'FORM' OR
                                             OBJECT = 'FUGR' OR
                                             OBJECT = 'LDBA' OR
                                             OBJECT = 'MCOB' OR
                                             OBJECT = 'MCID' OR
                                             OBJECT = 'MSAG' OR
                                             OBJECT = 'PROG' OR
                                             OBJECT = 'STYL' OR
                                             OBJECT = 'SYND' OR
                                             OBJECT = 'TABL' OR
                                             OBJECT = 'TRAN' OR
                                             OBJECT = 'VIEW'  ) )
                                             ORDER BY OBJECT OBJ_NAME.
      IADIR-TYP      = TADIR-OBJECT.
      IADIR-NAME     = TADIR-OBJ_NAME.
      IADIR-DEVCLASS = TADIR-DEVCLASS.
      APPEND IADIR.
    ENDSELECT.
* IADIR now is sorted by TYP and NAME for binary search.
    OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      WRITE: / FILENAME,
             / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
      STOP.
    ELSE.
      LOOP AT IADIR.
        TRANSFER IADIR TO FILENAME.
      ENDLOOP.
      CLOSE DATASET FILENAME.
    ENDIF.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM DD25T                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM DD25T.
* Views.
  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  SELECT * FROM DD25T WHERE  DDLANGUAGE  EQ EXPLANG AND
                             AS4LOCAL    EQ 'A'
                             ORDER BY PRIMARY KEY.
    READ TABLE IDD25L WITH KEY DD25T-VIEWNAME BINARY SEARCH.
    IF SY-SUBRC EQ 0.
      CLEAR DD25T-AS4VERS.
      TRANSFER DD25T TO FILENAME.
    ENDIF.
  ENDSELECT.
  CLOSE DATASET FILENAME.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM TFTIT                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM TFTIT.
* Functions.
  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  SELECT * FROM TFTIT WHERE SPRAS = EXPLANG
                       ORDER BY PRIMARY KEY.
    READ TABLE IRODIR WITH KEY TFTIT-FUNCNAME BINARY SEARCH.
    CHECK SY-SUBRC EQ 0.
    TRANSFER TFTIT TO FILENAME.
  ENDSELECT.
  CLOSE DATASET FILENAME.
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  DETERMINE_LLFILES
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM DETERMINE_LLFILES TABLES XLLFILES.
  TABLES: NOTRA.

  DATA: BEGIN OF INOTRA OCCURS 0.
          INCLUDE STRUCTURE NOTRA.
  DATA: END OF INOTRA.

  DATA: BEGIN OF TAB_EXCEPTIONS OCCURS 0,
          TABNAME LIKE TAB-TABNAME,
        END OF TAB_EXCEPTIONS.

  DATA: PATTERN1(2),
        PATTERN2 LIKE PATTERN1.

  SELECT * FROM DD01L WHERE DATATYPE EQ 'LANG'
                       AND AS4LOCAL = 'A'.
    MOVE DD01L-DOMNAME TO DOM.
    APPEND DOM.
  ENDSELECT.

  LOOP AT DOM.
    SELECT * FROM DD04L WHERE DOMNAME  EQ DOM
                        AND   AS4LOCAL EQ 'A'.
      MOVE DD04L-ROLLNAME TO ROLL.
      APPEND ROLL.
    ENDSELECT.
  ENDLOOP.
  FREE DOM.
  MOVE 'DDLANGUAGE' TO ROLL.
  READ TABLE ROLL.
  IF SY-SUBRC NE 0.
    MOVE 'DDLANGUAGE' TO ROLL.
    APPEND ROLL.
  ENDIF.
  LOOP AT ROLL.
    SELECT * FROM DD03L WHERE AS4LOCAL EQ 'A'
                        AND   ROLLNAME EQ ROLL
                        AND   KEYFLAG  EQ 'X'
                        ORDER BY TABNAME.
      ON CHANGE OF DD03L-TABNAME.
        MOVE DD03L-TABNAME    TO TAB-TABNAME.
        MOVE DD03L-FIELDNAME  TO TAB-FIELDNAME.
        APPEND TAB.
      ENDON.
    ENDSELECT.
  ENDLOOP.
  FREE ROLL.
* Delete tables with development classes '$*', 'T*' or 'SVER'.
  PATTERN1 = 'T%'.
  PATTERN2 = '$%'.
  SELECT * FROM TADIR WHERE    PGMID    = 'R3TR'
                       AND     OBJECT   = 'TABL'
                       AND (   DEVCLASS = 'SVER'
                            OR DEVCLASS LIKE PATTERN1
                            OR DEVCLASS LIKE PATTERN2 )
                       ORDER BY PRIMARY KEY.
    TAB_EXCEPTIONS = TADIR-OBJ_NAME.
    APPEND TAB_EXCEPTIONS.
  ENDSELECT.
  IF SY-SUBRC NE 0.
    TEXT =  'Tabelle $ war nicht lesbar!'(002).
    REPLACE '$' WITH 'TADIR' INTO TEXT.
    WRITE:/ TEXT,
          /
'Tabellen S MTLICHER Entwicklungsklassen wurden daher exportiert!'(021).
  ENDIF.
* Delete tables not to be translated via the work lists.
  SELECT * FROM NOTRA INTO TABLE INOTRA
                WHERE REASON NE 'Z'
                ORDER BY PRIMARY KEY.
  IF SY-SUBRC NE 0.
    TEXT =  'Tabelle $ war nicht lesbar!'(002).
    REPLACE '$' WITH 'NOTRA' INTO TEXT.
    WRITE:/ TEXT,
          / '- Ausnahmetabellen wurden ignoriert!'(003).
  ENDIF.
  LOOP AT TAB.
    IF TAB-TABNAME(3) EQ 'TER'
    OR TAB-TABNAME(2) EQ 'M_'  "These normally are generated tables.
    OR TAB-TABNAME EQ 'TSTAPP'
    OR TAB-TABNAME EQ 'TSTAPPC'
    OR TAB-TABNAME EQ 'TSTUBS'
    OR TAB-TABNAME EQ 'TSTUBSC'.
      DELETE TAB.
      CHECK TAB IS INITIAL.
    ELSE.
      READ TABLE TAB_EXCEPTIONS WITH KEY TAB-TABNAME.
      IF SY-SUBRC = 0.
        DELETE TAB.
        CHECK TAB IS INITIAL.
      ENDIF.
      SELECT * FROM DD02L WHERE AS4LOCAL = 'A'
                          AND   TABNAME  = TAB-TABNAME.
        IF   (     DD02L-TABCLASS NE 'TRANSP'
               AND DD02L-TABCLASS NE 'POOL'
               AND DD02L-TABCLASS NE 'CLUSTER' )
          OR       DD02L-CONTFLAG = 'L'
          OR (     DD02L-CONTFLAG = 'A'
               AND DD02L-CLIDEP   = SPACE      ).
          DELETE TAB.
          CLEAR TAB.
        ELSE.
          MOVE DD02L-TABCLASS TO TAB-TABCLASS.
          MODIFY TAB.
        ENDIF.
        EXIT.
      ENDSELECT.
      CHECK NOT TAB IS INITIAL.
      READ TABLE INOTRA WITH KEY TAB-TABNAME BINARY SEARCH.
* The following interpretation of table NOTRA is correct for its con-
* tents on March 16, 1995. For REASON 'B' and 'C' it should be verified
* periodically that the exclusions made here still are correct.
      CHECK SY-SUBRC EQ 0.
      IF INOTRA-REASON = 'B'.
        CHECK TAB-TABNAME = 'DSYAI'.
      ELSEIF INOTRA-REASON = 'C'.
        CHECK (    TAB-TABNAME NE 'RTXTL'
               AND TAB-TABNAME NE 'STXH' ).
      ELSEIF INOTRA-LANGVECTOR NE SPACE AND INOTRA-REASON CA 'UA'.
        CHECK EXPLANG CA INOTRA-LANGVECTOR.
      ENDIF.
      DELETE TAB.
    ENDIF.
  ENDLOOP.
  FREE: INOTRA,
        TAB_EXCEPTIONS.
* Discard tables existing only in the repository but not yet on the
* data base.
  LOOP AT TAB WHERE TABCLASS = 'TRANSP'.
    CALL FUNCTION 'DB_EXISTS_TABLE'
         EXPORTING
              TABNAME = TAB-TABNAME
         IMPORTING
              SUBRC   = SAVE_SUBRC.
    IF SAVE_SUBRC NE 0.
      DELETE TAB.
    ENDIF.
  ENDLOOP.
* Fill LLFILES.
  LLFILES-FILENAME = 'LL'.
  MOVE EXPLANG     TO LLFILES-FILENAME+2(1).
  ADD 1 TO FILECOUNT.
  MOVE FILECOUNT     TO LLFILES-FILENAME+3.
  MOVE 'REPTEXT'     TO LLFILES-TABNAME.
  APPEND LLFILES.
* The order of the following PERFORMs corresponds to the intended order
* of exports.
  PERFORM APPEND_TAB USING 'D301T'.
  PERFORM APPEND_TAB USING 'EUGUITEXT'.
  PERFORM APPEND_TAB USING 'DD25T'.
  PERFORM APPEND_TAB USING 'FUNCT'.
  PERFORM APPEND_TAB USING 'TFTIT'.
  PERFORM APPEND_TAB USING 'D021T'.
  PERFORM APPEND_TAB USING 'DSYAT'.
  PERFORM APPEND_TAB USING 'DSYST'.
  PERFORM APPEND_TAB USING 'STXH'.
  PERFORM APPEND_TAB USING 'TITLE'.
  PERFORM APPEND_TAB USING 'USR11'.
  PERFORM APPEND_TAB USING 'USR13'.
  SORT TAB BY TABNAME.
  LOOP AT TAB.
    ADD 1 TO FILECOUNT.
    MOVE FILECOUNT     TO LLFILES-FILENAME+3.
    MOVE TAB-TABNAME   TO LLFILES-TABNAME.
    MOVE TAB-FIELDNAME TO LLFILES-FIELDNAME.
    APPEND LLFILES.
  ENDLOOP.
  FREE TAB.
LOOP AT LLFILES.
    MOVE LLFILES-TABNAME   TO XLLFILES(10).
    APPEND XLLFILES.
ENDLOOP.
ENDFORM.                               " DETERMINE_LLFILES

*&---------------------------------------------------------------------*
*&      Form  APPEND_TAB
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM APPEND_TAB USING TABNAME.
  LOOP AT TAB WHERE TABNAME = TABNAME.
    ADD 1 TO FILECOUNT.
    MOVE FILECOUNT TO LLFILES-FILENAME+3.
    MOVE TAB-TABNAME   TO LLFILES-TABNAME.
    MOVE TAB-FIELDNAME TO LLFILES-FIELDNAME.
    APPEND LLFILES.
    DELETE TAB.
    EXIT.
  ENDLOOP.
ENDFORM.                               " APPEND_TAB

*&---------------------------------------------------------------------*
*&      Form  D021T
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM D021T.
* Screenpainter texts.
  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  SELECT * FROM D020S INTO TABLE ID020S WHERE DNUM = 1000
                                        AND   TYPE = 'S'
                                        ORDER BY PROG.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  SELECT * FROM D021T WHERE LANG = EXPLANG
                            ORDER BY PRIMARY KEY.
    CHECK D021T-PROG(1) NA '@J'.
    IF D021T-DYNR = 1000.
      ON CHANGE OF D021T(12).
        READ TABLE ID020S WITH KEY D021T-PROG BINARY SEARCH.
        IF SY-SUBRC = 0.
          NO_EXPORT_FLAG = 'X'.
        ELSE.
          CLEAR NO_EXPORT_FLAG.
        ENDIF.
      ENDON.
      CHECK NO_EXPORT_FLAG IS INITIAL.
    ENDIF.
    TRANSFER D021T TO FILENAME.
  ENDSELECT.
  CLOSE DATASET FILENAME.
ENDFORM.                               " D021T

*&---------------------------------------------------------------------*
*&      Form  TITLE
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM TITLE.
* GUI titles.
  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  SELECT * FROM TITLE WHERE DDLANGUAGE = EXPLANG
                            ORDER BY PRIMARY KEY.
    CHECK TITLE-PROGNAME(1) NA '@J'.
    TRANSFER TITLE TO FILENAME.
  ENDSELECT.
  CLOSE DATASET FILENAME.
ENDFORM.                               " TITLE

*&---------------------------------------------------------------------*
*&      Form  USR_TABLES
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM USR_TABLES USING TABNAME.
  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  REFRESH CONDITIONS.
  CONDITIONS = 'LANGUAGE_FIELD = ''EXPLANG'''.
  REPLACE 'EXPLANG' WITH EXPLANG INTO CONDITIONS.
  REPLACE 'LANGUAGE_FIELD' WITH LLFILES-FIELDNAME INTO CONDITIONS.
  APPEND CONDITIONS.
  CONDITIONS = 'AND AKTPS = ''A''.'.
  APPEND CONDITIONS.
  CLEAR WORK_AREA.
  SELECT * FROM (TABNAME) INTO WORK_AREA WHERE (CONDITIONS)
                          ORDER BY PRIMARY KEY.
    TRANSFER WORK_AREA TO FILENAME.
    CLEAR WORK_AREA.
  ENDSELECT.
  CLOSE DATASET FILENAME.
ENDFORM.                               " USR_TABLES

*&---------------------------------------------------------------------*
*&      Form  DIVISON_TITLES
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM DIVISON_TITLES.

  TABLES: DSYAH,
          DSYAT.

  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  IF EXPLANG NE TARGLANG.
    FILE = 'IDSYAH'.
    PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME2.
    CHECK SY-SUBRC = 0.
    OPEN DATASET FILENAME2 IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
    IF SY-SUBRC NE 0.
      WRITE:/ FILENAME2,
            / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
      EXIT.
    ENDIF.
  ENDIF.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  IF SY-SUBRC NE 0.
    WRITE:/ FILENAME,
          / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
    EXIT.
  ENDIF.
  SELECT * FROM DSYAH WHERE ASPCT      =  'S'
                      AND   SPRAS      =  EXPLANG
                      AND   STATE      =  'A'
                      AND   MASTERLANG NE TARGLANG
                      ORDER BY OUTLINE VERSION DESCENDING.
    ON CHANGE OF DSYAH-OUTLINE.
      SELECT * FROM DSYAT WHERE OUTLINE = DSYAH-OUTLINE
                          AND   ASPCT   = DSYAH-ASPCT
                          AND   SPRAS   = DSYAH-SPRAS
                          AND   VERSION = DSYAH-VERSION
                          ORDER BY PRIMARY KEY.
        TRANSFER DSYAT TO FILENAME.
      ENDSELECT.
      CHECK EXPLANG NE TARGLANG.
      TRANSFER DSYAH TO FILENAME2.
    ENDON.
  ENDSELECT.
  CLOSE DATASET FILENAME.
  CHECK EXPLANG NE TARGLANG.
  CLOSE DATASET FILENAME2.
ENDFORM.                               " DIVISON_TITLES

*&---------------------------------------------------------------------*
*&      Form  MODULE_TITLES
*&---------------------------------------------------------------------*
*       text                                                           *
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM MODULE_TITLES.

  TABLES: DSYST.

  MOVE EXPLANG TO LLFILES-FILENAME+2(1).
  FILE = LLFILES-FILENAME.
  PERFORM FILENAME_CREATE USING DIRECT FILE FILENAME.
  CHECK SY-SUBRC = 0.
  OPEN DATASET FILENAME IN TEXT MODE FOR OUTPUT ENCODING DEFAULT.
  IF SY-SUBRC NE 0.
    WRITE:/ FILENAME,
          / 'konnte nicht zum Schreiben ge ffnet werden!'(000).
    EXIT.
  ENDIF.
  SELECT * FROM DSYST WHERE DOKLANGU = EXPLANG
                      AND   DOKASPCT =  'E'
                      ORDER BY DOKCLASS DOKNAME
                      DOKVERSION DESCENDING.
    ON CHANGE OF DSYST(24).
      TRANSFER DSYST TO FILENAME.
    ENDON.
  ENDSELECT.
  CLOSE DATASET FILENAME.
ENDFORM.                               " MODULE_TITLES
