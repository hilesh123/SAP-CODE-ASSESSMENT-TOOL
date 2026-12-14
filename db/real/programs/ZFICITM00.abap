*&---------------------------------------------------------------------*
*& Report  FICITM00                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&  Positionsplan-Kopierer f r Schulungen                              *
*   Achtung: vorerst nur Basic-Sets werden unterst tzt                 *
*&---------------------------------------------------------------------*
* Corrections/Extensions:
* 12.08.1998     first version                    C5007832(Piotr Dudzik)
*----------------------------------------------------------------------*

REPORT ZFICITM00 MESSAGE-ID G0 NO STANDARD PAGE HEADING.

********** Typen-Deklarationen **********
TYPE-POOLS: GSETC, FC00, FC01.

TYPES: BEGIN OF S_SET,
         CLASS(4),
         NAME    TYPE FC00_SETNAME,
         ITCLG   TYPE FC_ITCLG,
         HEADER  LIKE RGSBS,
         FORMULA LIKE RGSBF OCCURS 0,
         BASIC   LIKE RGSBV OCCURS 0,
         DATA    LIKE RGSB3 OCCURS 0,
         MULTI   LIKE RGSB2 OCCURS 0,
         SINGLE  LIKE RGSB1 OCCURS 0,
       END OF S_SET.

********** globale Tabellen & Daten **********
TABLES: TF100, TF101, TF102, TF103, TF104, TF120, TF121, TF658, TF695,
        TF696.

DATA: GT_TF100       LIKE TF100 OCCURS 0 WITH HEADER LINE,
      GT_TF101       LIKE TF101 OCCURS 0 WITH HEADER LINE,
      GT_TF102       LIKE TF102 OCCURS 0 WITH HEADER LINE,
      GT_TF103       LIKE TF103 OCCURS 0 WITH HEADER LINE,
      GT_TF104       LIKE TF104 OCCURS 0 WITH HEADER LINE,
      GT_CHECK       LIKE TF120 OCCURS 0 WITH HEADER LINE,
      GT_TF120       LIKE TF120 OCCURS 0 WITH HEADER LINE,
      GT_TF121       LIKE TF121 OCCURS 0 WITH HEADER LINE,
      GT_TF658       LIKE TF658 OCCURS 0 WITH HEADER LINE,
      GT_TF695       LIKE TF695 OCCURS 0 WITH HEADER LINE,
      GT_TF696       LIKE TF696 OCCURS 0 WITH HEADER LINE,
      GT_SET         TYPE S_SET OCCURS 0 WITH HEADER LINE,
      GS_STRING(100) TYPE C,
      GD_FROM(2)     TYPE N,
      GD_TO(2)       TYPE N.

RANGES RA_ITCLG FOR TF120-ITCLG.

********** Anforderungsbild (nicht generiert) **********
SELECTION-SCREEN BEGIN OF BLOCK B.
SELECTION-SCREEN BEGIN OF BLOCK B01 WITH FRAME TITLE TEXT-B01.
PARAMETERS PA_ITCLG LIKE TF120-ITCLG OBLIGATORY MEMORY ID ITC.
SELECT-OPTIONS SO_ITCLG FOR TF120-ITCLG OBLIGATORY.
SELECTION-SCREEN END OF BLOCK B01.
SELECTION-SCREEN BEGIN OF BLOCK B02 WITH FRAME TITLE TEXT-B02.
PARAMETERS PA_TEST AS CHECKBOX DEFAULT 'X' MEMORY ID TESTRUN.
SELECTION-SCREEN END OF BLOCK B02.
SELECTION-SCREEN END OF BLOCK B.

********** globale Makros **********

* Nachricht ausgeben bei Fehler
DEFINE CHECK_SUBRC.
  IF SY-SUBRC <> 0.
    MESSAGE &1 &2 &3.
  ENDIF.
END-OF-DEFINITION.

* Erfolg/Mi erfolg ausgeben
DEFINE WRITE_RESULT.
  IF SY-SUBRC = 0.
    WRITE:/4 &1 COLOR COL_POSITIVE.
  ELSE.
    WRITE:/4 &2 COLOR COL_NEGATIVE.
  ENDIF.
END-OF-DEFINITION.

* Text mit Platzhalter ausgeben
DEFINE WRITE_TEXT.
  CLEAR GS_STRING.
  MOVE &1 TO GS_STRING.
  REPLACE '$' WITH &2 INTO GS_STRING.
  WRITE:/ GS_STRING.
END-OF-DEFINITION.

********** Initialisierung **********
INITIALIZATION.
  CLEAR: RA_ITCLG, RA_ITCLG[].

* Titel setzen
  SET TITLEBAR '100'.

* lade Positionspl ne (zwecks Eingabe-Verprobung)
  SELECT * FROM TF120 INTO TABLE GT_CHECK
           ORDER BY PRIMARY KEY.

********** Verprobung der Eingabe **********
AT SELECTION-SCREEN ON PA_ITCLG.
  CHECK SY-UCOMM(1) NE '%'.
  READ TABLE GT_CHECK BINARY SEARCH TRANSPORTING NO FIELDS
       WITH KEY MANDT = SY-MANDT
                ITCLG = PA_ITCLG.
  CHECK_SUBRC E100(GK) WITH PA_ITCLG.

AT SELECTION-SCREEN ON SO_ITCLG.
  CHECK SY-UCOMM(1) NE '%'.
  LOOP AT SO_ITCLG.
    IF ( SO_ITCLG-OPTION <> 'EQ' AND SO_ITCLG-OPTION <> 'BT' ) OR
       SO_ITCLG-SIGN <> 'I' .
      MESSAGE E045(G0).
    ENDIF.
    IF SO_ITCLG-OPTION = 'BT' AND
       SO_ITCLG-LOW CN ' 0123456789' AND
       SO_ITCLG-HIGH CN ' 0123456789'.
      MESSAGE E045(G0).
    ENDIF.
  ENDLOOP.

  READ TABLE SO_ITCLG TRANSPORTING NO FIELDS
       WITH KEY LOW = PA_ITCLG.
  IF SY-SUBRC = 0.
    MESSAGE E046(G0) WITH PA_ITCLG.
  ENDIF.
  READ TABLE SO_ITCLG TRANSPORTING NO FIELDS
       WITH KEY HIGH = PA_ITCLG.
  IF SY-SUBRC = 0.
    MESSAGE E046(G0) WITH PA_ITCLG.
  ENDIF.

********** Hauptprogramm **********
START-OF-SELECTION.
  READ TABLE SO_ITCLG WITH KEY OPTION = 'BT'.
  IF SY-SUBRC = 0.
    MOVE: SO_ITCLG-LOW TO GD_FROM,
          SO_ITCLG-HIGH TO GD_TO,
          'I' TO RA_ITCLG-SIGN,
          'EQ' TO RA_ITCLG-OPTION.

    WHILE GD_FROM <= GD_TO.
      MOVE: GD_FROM TO RA_ITCLG-LOW.
      APPEND RA_ITCLG.
      GD_FROM = GD_FROM + 1.
    ENDWHILE.
  ENDIF.

  IF NOT RA_ITCLG IS INITIAL.
    REFRESH SO_ITCLG.
    LOOP AT RA_ITCLG.
      APPEND RA_ITCLG TO SO_ITCLG.
    ENDLOOP.
  ENDIF.

  READ TABLE SO_ITCLG TRANSPORTING NO FIELDS
       WITH KEY LOW = PA_ITCLG.
  IF SY-SUBRC = 0.
    MESSAGE E046(G0) WITH PA_ITCLG.
  ENDIF.

*  berschrift ausgeben
  IF PA_TEST IS INITIAL.
    SET TITLEBAR '100' WITH TEXT-T02.
  ELSE.
    SET TITLEBAR '100' WITH TEXT-T01.
  ENDIF.
  WRITE:/ TEXT-T03.
  ULINE.

  PERFORM GET_DATA.
  PERFORM CHECK_OVERWRITE.
  IF PA_TEST IS INITIAL.
    PERFORM COPY_ITCLG.
  ENDIF.

*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       lade interne Tabellen aus DB
*----------------------------------------------------------------------*
FORM GET_DATA.

  WRITE_TEXT TEXT-T08 PA_ITCLG.

* lade Positionen
  SELECT * INTO TABLE GT_TF100 FROM TF100
           WHERE ITCLG = PA_ITCLG.
  SELECT * INTO TABLE GT_TF101 FROM TF101
           WHERE ITCLG = PA_ITCLG.
  SELECT * INTO TABLE GT_TF102 FROM TF102
           WHERE ITCLG = PA_ITCLG.

* lade Kontierungstypen
  SELECT * INTO TABLE GT_TF103 FROM TF103
           WHERE ITCLG = PA_ITCLG.
  SELECT * INTO TABLE GT_TF104 FROM TF104
           WHERE ITCLG = PA_ITCLG.

* lade Positionspl ne
  SELECT * INTO TABLE GT_TF120 FROM TF120
           WHERE ITCLG = PA_ITCLG.
  SELECT * INTO TABLE GT_TF121 FROM TF121
           WHERE ITCLG = PA_ITCLG.

* lade Fixpositionen-Kapitalkonsolidierung
  SELECT * INTO TABLE GT_TF695 FROM TF695
           WHERE ITCLG = PA_ITCLG AND
                         ( ITKEY = '001' OR
                           ITKEY = '002' OR
                           ITKEY = '003' OR
                           ITKEY = '004' OR
                           ITKEY = '101' OR
                           ITKEY = '102' ).
  SELECT * INTO TABLE GT_TF696 FROM TF696
           WHERE ITCLG = PA_ITCLG.

* lade Vorg nge Meldepositionen Kapital
  SELECT * INTO TABLE GT_TF658 FROM TF658
           WHERE ITCLG = PA_ITCLG.

* lade Sets
  LOOP AT GT_TF658.
    PERFORM GET_SET USING GT_TF658-ITEM.
  ENDLOOP.
ENDFORM.                    " GET_DATA

*&---------------------------------------------------------------------*
*&      Form  CHECK_OVERWRITE
*&---------------------------------------------------------------------*
*       Warnung beim  berschreiben existierender PosPl ne
*----------------------------------------------------------------------*
FORM CHECK_OVERWRITE.

  DATA: LD_OVERKILL  TYPE FC_ITCLG,
        LD_ANSWER    TYPE C VALUE 'N',
        LS_TEXT(100) TYPE C.

  CLEAR LD_OVERKILL.
  LOOP AT SO_ITCLG.
    READ TABLE GT_CHECK BINARY SEARCH TRANSPORTING NO FIELDS
         WITH KEY MANDT = SY-MANDT
                  ITCLG = SO_ITCLG-LOW.
    CHECK SY-SUBRC = 0.
    WRITE_TEXT TEXT-T05 SO_ITCLG-LOW.
    LD_OVERKILL = SO_ITCLG-LOW..
  ENDLOOP.
  IF NOT PA_TEST IS INITIAL.
    WRITE:/ TEXT-T30.
  ENDIF.
  IF PA_TEST IS INITIAL AND NOT LD_OVERKILL IS INITIAL.
    MOVE TEXT-T32 TO LS_TEXT.
    REPLACE '$' WITH LD_OVERKILL INTO LS_TEXT.
    CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_MESSAGE'
         EXPORTING
            DEFAULTOPTION  = 'J'
*           diagnosetext1  = space
*           textline1      = ls_text        "t32 mit PosPlan=ld_overkill
*           textline2      = text-t33
*           textline3      = text-t37
            DIAGNOSETEXT1  = LS_TEXT        "t32 mit PosPlan=ld_overkill
            TEXTLINE1      = TEXT-T33
            TEXTLINE2      = TEXT-T37
            TITEL          = TEXT-T31
            START_COLUMN   = 25
            START_ROW      = 6
       IMPORTING
            ANSWER         = LD_ANSWER.
    IF LD_ANSWER <> 'N'.
      PA_TEST = 'X'.
      WRITE:/ TEXT-T30.
    ENDIF.
  ENDIF.
ENDFORM.                    " CHECK_OVERWRITE

*&---------------------------------------------------------------------*
*&      Form  COPY_ITCLG
*&---------------------------------------------------------------------*
*       Tempor re L sung:
*       funktioniert vorerst nur mit Basic-Sets
*----------------------------------------------------------------------*
FORM COPY_ITCLG.

* Makro zum Modifizieren des PosPlans
  DEFINE MODIFY_ITCLG.
    LOOP AT &1.
      &1-ITCLG = SO_ITCLG-LOW.
      MODIFY &1.
    ENDLOOP.
  END-OF-DEFINITION.

* set new ITCLG-value
  LOOP AT SO_ITCLG.
    WRITE_TEXT TEXT-T11 SO_ITCLG-LOW.

*   prepare internal tables for save to DB
    MODIFY_ITCLG GT_TF100.
    MODIFY_ITCLG GT_TF101.
    MODIFY_ITCLG GT_TF102.
    MODIFY_ITCLG GT_TF103.
    MODIFY_ITCLG GT_TF104.
    MODIFY_ITCLG GT_TF120.
    MODIFY_ITCLG GT_TF121.
    MODIFY_ITCLG GT_TF695.
    MODIFY_ITCLG GT_TF696.

*   special treatment of tf658 - change setid
    LOOP AT GT_TF658.
      GT_TF658-ITCLG = SO_ITCLG-LOW.
      PERFORM TRANSLATE_SETID USING    SO_ITCLG-LOW
                              CHANGING GT_TF658-ITEM.
      MODIFY GT_TF658.
    ENDLOOP.

*   prepare sets for save to DB
    PERFORM PREPARE_SET USING SO_ITCLG-LOW.

*   save data
    MODIFY TF100 FROM TABLE GT_TF100.
    WRITE_RESULT TEXT-T09 TEXT-T10.

    MODIFY TF101 FROM TABLE GT_TF101.
    WRITE_RESULT TEXT-T12 TEXT-T13.

    MODIFY TF102 FROM TABLE GT_TF102.
    WRITE_RESULT TEXT-T14 TEXT-T15.

    MODIFY TF103 FROM TABLE GT_TF103.
    WRITE_RESULT TEXT-T16 TEXT-T17.

    MODIFY TF104 FROM TABLE GT_TF104.
    WRITE_RESULT TEXT-T18 TEXT-T19.

    MODIFY TF120 FROM TABLE GT_TF120.
    WRITE_RESULT TEXT-T20 TEXT-T21.

    MODIFY TF121 FROM TABLE GT_TF121.
    WRITE_RESULT TEXT-T22 TEXT-T23.

    MODIFY TF658 FROM TABLE GT_TF658.
    WRITE_RESULT TEXT-T24 TEXT-T25.

    MODIFY TF695 FROM TABLE GT_TF695.
    WRITE_RESULT TEXT-T26 TEXT-T27.

    MODIFY TF696 FROM TABLE GT_TF696.
    WRITE_RESULT TEXT-T35 TEXT-T36.

*   generiere sets
    PERFORM GENERATE_SET.

*   kopiere Positionenhierarchie
    PERFORM COPY_ITEM_HIERARCHY USING SO_ITCLG-LOW.
  ENDLOOP.
  WRITE:/ TEXT-T34.
ENDFORM.                    " COPY_ITCLG

*&---------------------------------------------------------------------*
*&      Form  GET_SET
*&---------------------------------------------------------------------*
*       lade Set
*----------------------------------------------------------------------*
*      -->I_ID  Set-ID
*----------------------------------------------------------------------*
FORM GET_SET USING I_ID TYPE FC00_SETID.
  CLEAR GT_SET.
  CALL FUNCTION 'FC_SET_DECRYPT_SETID'
       EXPORTING
            E_SETID     = I_ID
       IMPORTING
            I_SETCLASS  = GT_SET-CLASS
            I_SHORTNAME = GT_SET-NAME
            I_ITCLG     = GT_SET-ITCLG.

  CHECK ( NOT GT_SET IS INITIAL ) AND PA_ITCLG = GT_SET-ITCLG.

* lade Set
  CALL FUNCTION 'G_SET_FETCH'
       EXPORTING
            SETNR               = I_ID
       IMPORTING
            SET_HEADER          = GT_SET-HEADER
       TABLES
            FORMULA_LINES       = GT_SET-FORMULA
            SET_LINES_BASIC     = GT_SET-BASIC
            SET_LINES_DATA      = GT_SET-DATA
            SET_LINES_MULTI     = GT_SET-MULTI
            SET_LINES_SINGLE    = GT_SET-SINGLE
       EXCEPTIONS
            NO_AUTHORITY        = 1
            SET_IS_BROKEN       = 2
            SET_NOT_FOUND       = 3
            OTHERS              = 4.
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ELSE.
    APPEND GT_SET.
  ENDIF.
ENDFORM.                    " GET_SET

*&---------------------------------------------------------------------*
*&      Form  PREPARE_SET
*&---------------------------------------------------------------------*
*       Sets zum Speichern vorbereiten
*----------------------------------------------------------------------*
*      -->I_ITCLG  PosPlan
*----------------------------------------------------------------------*
FORM PREPARE_SET USING I_ITCLG.
  LOOP AT GT_SET.
    GT_SET-ITCLG = I_ITCLG.
    CALL FUNCTION 'FC_SET_ENCRYPT_SETID'
         EXPORTING
              E_SETCLASS           = GT_SET-CLASS
              E_SHORTNAME          = GT_SET-NAME
              E_ITCLG              = I_ITCLG
         IMPORTING
              I_SETID              = GT_SET-HEADER-SETNR
         EXCEPTIONS
              ILLEGAL_SETCLASS     = 1
              OTHERS               = 2.
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      DELETE GT_SET.
    ELSE.
      MODIFY GT_SET.
    ENDIF.
  ENDLOOP.
ENDFORM.                    " PREPARE_SET

*&---------------------------------------------------------------------*
*&      Form  GENERATE_SET
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GENERATE_SET.
  LOOP AT GT_SET.
    CALL FUNCTION 'G_GENERATE_BASIC_SET'
         EXPORTING
              SET_HEADER                     = GT_SET-HEADER
         TABLES
              FORMULA_LINES                  = GT_SET-FORMULA
              SET_LINES                      = GT_SET-BASIC
         EXCEPTIONS
              BAD_FORMULA                    = 1
              NOT_UNIQUE                     = 2
              OLD_SET_HAS_WRONG_DATA_ELEMENT = 3
              OLD_SET_HAS_WRONG_TYPE         = 4
              VARIABLE_DOES_NOT_EXIST        = 5
              VARIABLE_HAS_WRONG_DATA_ELEM   = 6
              VARIABLE_HAS_WRONG_TYPE        = 7
              SETNAME_TOO_LONG               = 8
              TABLE_OR_FIELDNAME_MISSING     = 9
              WRONG_INTERVAL                 = 10
              OTHERS                         = 11 .

    WRITE_RESULT TEXT-T28 TEXT-T29.
  ENDLOOP.
ENDFORM.                    " GENERATE_SET

*&---------------------------------------------------------------------*
*&      Form  COPY_ITEM_HIERARCHY
*&---------------------------------------------------------------------*
*       Positionshierarchien kopieren
*----------------------------------------------------------------------*
*      -->I_ITCLG  Ziel-PosPlan
*----------------------------------------------------------------------*
FORM COPY_ITEM_HIERARCHY USING I_ITCLG.

DATA: IT_NODE  TYPE FC01_T_ITCLG_NODE WITH HEADER LINE,
      LD_LINES LIKE SY-INDEX.

  CALL FUNCTION 'FC_ITCLG_IMPORT'
       EXPORTING
            E_ITCLG   = PA_ITCLG
       IMPORTING
            IT_NODE   = IT_NODE[]
       EXCEPTIONS
            NOT_FOUND = 1.

  IF SY-SUBRC = 0.
    DESCRIBE TABLE IT_NODE LINES LD_LINES.

    IF LD_LINES > 0.
      READ TABLE IT_NODE INDEX 1.
      IT_NODE-NAME = I_ITCLG.
      MODIFY IT_NODE INDEX 1.

      CALL FUNCTION 'FC_ITCLG_EXPORT'
         EXPORTING
            E_ITCLG = I_ITCLG
            ET_NODE = IT_NODE[].
    ENDIF.
  ENDIF.

  WRITE_RESULT TEXT-T39 TEXT-T40.
ENDFORM.                    " COPY_ITEM_HIERARCHY

*&---------------------------------------------------------------------*
*&      Form  TRANSLATE_SETID
*&---------------------------------------------------------------------*
*       Adaptiere Set-ID f r neuen PosPlan
*----------------------------------------------------------------------*
*      -->I_ITCLG  PosPlan
*      <--C_SETID  zu adaptierende Set-ID
*----------------------------------------------------------------------*
FORM TRANSLATE_SETID USING    I_ITCLG
                     CHANGING C_SETID.

  DATA: LD_CLASS TYPE FC00_SETCLASS,
        LD_NAME  TYPE FC00_SETNAME.

  CALL FUNCTION 'FC_SET_DECRYPT_SETID'
       EXPORTING
            E_SETID     = C_SETID
       IMPORTING
            I_SETCLASS  = LD_CLASS
            I_SHORTNAME = LD_NAME.

  CALL FUNCTION 'G_SET_ENCRYPT_SETID'
       EXPORTING
            SETCLASS    = LD_CLASS
            SHORTNAME   = LD_NAME
            ECCS_ITCLG  = I_ITCLG
       IMPORTING
            SETID       = C_SETID.
ENDFORM.                    " TRANSLATE_SETID
