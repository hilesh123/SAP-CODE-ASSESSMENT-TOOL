*3.0
* VWMB040698 121295 Zeitbindung 3 mit Zusatzbedingung ("VWMZB3A)
* VWMB038230 191095 Kopieren in Customizing-PLVAR unzul ssig;
*                   Ausgabe neue Pointerwerte nach dem Kopieren
* VIFA302258 120595 Falscher Set Parameter
* VWMK118000 140295 Umstellung auf Transparenz/neue Tabelleninfotypen/
*                   nur Auswahl eines Objektes m glich
* XFBK113656 120195 Parameter mit DDic-Bezug versehen
*2.1
* VIFK11K059492 241193 Alle R2 Korrekturen  bernommen
*1.1
* QJGK11K001879 260392 Set Parameter eingebaut f r Kopieren Objekt
*5.0D
* QPXK75547 121192 Parameter TEST auf $ bei Aufruf aus Transaktion
* WARK74363 051092 Parameter TEST eingefuegt.
*                  Textelemente: Spaltenueberschriften geloescht, in
*                                num. Texte aufgenommen.
*                  TOP-OF-PAGE eingefuehrt, (Spaltenueberschriften).
*                  START-OF-SELECTION: Parameter fuer Aufruf von
*                                      RH_GET_NEXT_NUMBER korrigiert.
*                  END-OF-SELECTION: FORM AUSGABE_SATZ (int.) ersetzt
*                                    FORM WRITE_PLOGSATZ (ext.).
*50.B
* QJGK56524 15081991 Pruefung ob Quell-Objekt existiert eingebaut
*
REPORT RHCOPY00 USING DATABASE PCH MESSAGE-ID 5A.

TABLES : OBJEC, P1001, PLOG, PPENQ.
TABLES : PLOGI.                                             "VWMA118000
TABLES : PPKEY.                                             "VWMB038230

INCLUDE FPH5ATOP.

DATA: BEGIN OF PLOG_TAB OCCURS 100.
        INCLUDE STRUCTURE WPLOG.
DATA: END OF PLOG_TAB.

DATA: BEGIN OF ERROR_TAB OCCURS 100.                       "VWMB038230
        INCLUDE STRUCTURE WPLOG.                           "VWMB038230
DATA: END OF ERROR_TAB.                                    "VWMB038230

DATA: BEGIN OF INFTY_TAB OCCURS 100.
        INCLUDE STRUCTURE WPLOG.
DATA: END OF INFTY_TAB.

DATA: BEGIN OF OBJECT_TAB OCCURS 100.                      "VWMB038230
        INCLUDE STRUCTURE HROBJECT.                        "VWMB038230
DATA: END OF OBJECT_TAB.                                   "VWMB038230

DATA: COUNT TYPE P.
DATA: RELAT  LIKE PLOG-SUBTY.
DATA: TIMCO1 LIKE T777Z-TIMCO,
      TIMCO2 LIKE T777Z-TIMCO.
DATA: ADDCO1 LIKE T777Z-ADDCO,                             "VWMZB3A
      ADDCO2 LIKE T777Z-ADDCO.                             "VWMZB3A
DATA: SCLAS1 LIKE P1001-SCLAS,                             "VWMZB3A
      SCLAS2 LIKE P1001-SCLAS,                             "VWMZB3A
      NEWENDDA LIKE P1000-ENDDA.

DATA: OLDOBJ LIKE PLOG-OBJID. "Objekt-Id Vorlageobjekt      "VWMA118000
DATA: CUST_PLVAR LIKE T778P-PLVAR VALUE '.:'.               "VWMB038230


INCLUDE RHCOPTAB. "FORMS zum Kopieren Tabelleninfotypen     "VWMA118000

PARAMETERS: NEWOBJ LIKE PLOG-OBJID,
            NEWSHORT LIKE P1000-SHORT,
            NEWBEZ  LIKE P1000-STEXT,
            NEWBEGDA LIKE P1000-BEGDA,
*          RELCO(1),                                        "XFBK113656
           RELCO LIKE PP0C-RELCO,                           "XFBK113656
*           ANZEIGE(1),                                     "XFBK113656
            ANZEIGE LIKE PP0C-ANZEIGE,                      "XFBK113656
*           TEST(1) DEFAULT 'X'.              "WARK74363    "XFBK113656
            TEST LIKE PP0C-TEST DEFAULT 'X'.  "WARK74363    "XFBK113656

INITIALIZATION.                                             "VWMA118000
  $PCH$-ONEOBJID = $ON$.                                    "VWMA118000

AT SELECTION-SCREEN.
  PERFORM CHECK_INPUT.

AT SELECTION-SCREEN ON PCHPLVAR.                           "VWMB038230
  IF PCHPLVAR EQ CUST_PLVAR.                               "VWMB038230
*   Kopieren in Customzing-PLVAR unzul ssig                "VWMB038230
    MESSAGE E274 WITH PCHPLVAR."Pflege Cust.PLVAR unzul.   "VWMB038230
  ENDIF.                                                   "VWMB038230

START-OF-SELECTION.
  IF TEST = '$'.                                            "QPXK75547
    CLEAR TEST.                                             "QPXK75547
    ANZEIGE = 'X'.                                          "QPXK75547
  ENDIF.                                                    "QPXK75547
* CLEAR COUNT.                                              "VWMA118000
* DESCRIBE TABLE PCHOBJID LINES COUNT.                      "VWMA118000
* IF COUNT GT 1.                                            "VWMA118000
*R2 MESSAGE E999 WITH TEXT-001."nur ein objekt erlaubt "R3VIFVWMA118000
*R3 MESSAGE E899 WITH TEXT-001."R3VIF                       "VWMA118000
* ENDIF.                                                    "VWMA118000
  IF NEWOBJ IS INITIAL.
    CALL FUNCTION 'RH_GET_NEXT_NUMBER'
         EXPORTING EXT_NUMBER = NEWOBJ
*                  PLVAR      = OBJEC-PLVAR                 "WARK74363
                   PLVAR      = PC-PLVAR                    "WARK74363
*                  OTYPE      = OBJEC-OTYPE                 "WARK74363
                   OTYPE      = PC-OTYPE                    "WARK74363
         IMPORTING NUMBER     = NEWOBJ.
*   MESSAGE E999 WITH TEXT-NEW.
  ENDIF.
* SET PARAMETER ID 'PNO' FIELD NEWOBJ. "QJGAA001879
  SET PARAMETER ID 'POC' FIELD NEWOBJ.                      "VIFA302258
  CLEAR PPENQ.
  PPENQ-PLVAR = PC-PLVAR.
  PPENQ-OTYPE = PC-OTYPE.
  PPENQ-OBJID = NEWOBJ.
  IF TEST EQ SPACE.                                         "WARK74363
    PERFORM ENQUEUE(SAPFH5AM) USING PPENQ 'E' SUBRC.
  ENDIF.                                                    "WARK74363

GET OBJEC.
* Objekt-Id Vorlageobjekt ablegen                           "VWMA118000
  OLDOBJ = OBJEC-OBJID.                                     "VWMA118000
  NEWENDDA = NEWBEGDA + ( OBJEC-ENDDA - OBJEC-BEGDA ).
  PERFORM READ_INFTY_TO_USE(SAPDBPCH) TABLES INFTY_TAB
    USING 'INSE'
          OBJEC-PLVAR
          OBJEC-OTYPE
          OBJEC-OBJID
          ''
          PC-ISTAT.

END-OF-SELECTION.
* Setzen Routine zum Kopieren des Tabellenteils             "VWMA118000
  PERFORM SET_TAB_INFTY_PROG_FORM(SAPFH5AP)                 "VWMA118000
          USING 'ZHCOPY00' 'GET_TABDATA'.                   "VWMA118000
* PERFORM DEACTIVATE_STRUCTURED_AC(SAPDBPCH).
  CALL FUNCTION 'RH_DEACTIVATE_STRUCTURED_AC'.
  LOOP AT INFTY_TAB.
    PERFORM UMSETZUNG.
  ENDLOOP.
  LOOP AT PLOG_TAB.
*   IF ANZEIGE NE SPACE.                                    "VWMB038230
*     PERFORM WRITE_PLOGSATZ(SAPFH5AM) USING PLOG_TAB 'X'.    "WARK74363
*     PERFORM AUSGABE_SATZ.                       "WARK74363"VWMB038230
*   ELSE.                                         "WARK74363"VWMB038230
*     WRITE: /25 'ohne Anzeige der kopierten Saetze.'(013). "WARK74363
*   ENDIF.                                                  "VWMB038230
    CLEAR TAB_SUBRC.                                        "VWMA118000
    IF TEST EQ SPACE.                                       "WARK74363
      IF PLOG_TAB-INFTY NE RELA_INFTY.

*       neuen Tabelleninfotyp verarbeiten                   "VWMA118000
        PERFORM SET_TABNR_FOR_TABINFTY                      "VWMA118000
                USING PLOG_TAB                              "VWMA118000
                      TAB_SUBRC.                            "VWMA118000

        IF TAB_SUBRC = 0.                                  "VWMA118000
          PERFORM INSERT_INFTY_DIRECT(SAPFH5AP)
                  USING PLOG_TAB 'B' SUBRC.
        ELSE.                                              "VWMB038230
          CLEAR ERROR_TAB.                                 "VWMB038230
          ERROR_TAB = PLOG_TAB.                            "VWMB038230
          APPEND ERROR_TAB.                                "VWMB038230
        ENDIF.                                             "VWMA118000
      ELSE.
        PERFORM INSERT_INFTY(SAPFH5AP)
                USING 'INSE'  PLOG_TAB 'B' SUBRC.
        PERFORM UPDATE_BUFFER(SAPFH5AP).
      ENDIF.
    ENDIF.                                                  "WARK74363
  ENDLOOP.
  IF TEST EQ SPACE.                                         "WARK74363
#R2 PERFORM UPDATE_PLOG_VTASK(SAPFH5AP).                      "R3VIF
#R3 PERFORM UPDATE_PLOG(SAPFH5AP).     "R3VIF
  ENDIF.                                                    "WARK74363
  IF ANZEIGE NE SPACE.                                      "VWMB038230
    IF TEST EQ SPACE.                                       "VWMB038230
*   kopierte Daten lesen                                    "VWMB038230
      REFRESH PLOG_TAB.                                     "VWMB038230
      REFRESH OBJECT_TAB.                                   "VWMB038230
      OBJECT_TAB-PLVAR = PC-PLVAR.                          "VWMB038230
      OBJECT_TAB-OTYPE = PC-OTYPE.                          "VWMB038230
      OBJECT_TAB-OBJID = NEWOBJ.                            "VWMB038230
      APPEND OBJECT_TAB.                                    "VWMB038230
      CALL FUNCTION 'RH_READ_INFTY'                         "VWMB038230
           TABLES                                           "VWMB038230
                INNNN                = PLOG_TAB             "VWMB038230
                OBJECTS              = OBJECT_TAB           "VWMB038230
           EXCEPTIONS                                       "VWMB038230
                ALL_INFTY_WITH_SUBTY = 1                    "VWMB038230
                NOTHING_FOUND        = 2                    "VWMB038230
                NO_OBJECTS           = 3                    "VWMB038230
                WRONG_CONDITION      = 4                    "VWMB038230
                OTHERS               = 5.                   "VWMB038230
      SORT ERROR_TAB.                                       "VWMB038230
    ENDIF.                                                  "VWMB038230
    LOOP AT PLOG_TAB.                                       "VWMB038230
      PERFORM AUSGABE_SATZ.                                 "VWMB038230
    ENDLOOP.                                                "VWMB038230
  ELSE.                                                     "VWMB038230
    WRITE: /25 'ohne Anzeige der kopierten Saetze.'(013).   "VWMB038230
  ENDIF.                                                    "VWMB038230

TOP-OF-PAGE.                                                "WARK74363
  IF TEST NE SPACE.                                         "WARK74363
    WRITE: /35 'T E S T L A U F'(012).                      "WARK74363
  ENDIF.                                                    "WARK74363
  IF ANZEIGE NE SPACE.                                      "WARK74363
    WRITE: / 'Planvar.'(005),                               "WARK74363
          12 'Objekt'(002),                                 "WARK74363
          22 'Inft'(006),                                   "WARK74363
          28 'Subt'(007),                                   "WARK74363
          34 'S'(008),                                      "WARK74363
          38 'Gueltigkeit (von - bis)'(009),                "WARK74363
          64 'var. Daten'(010),                             "WARK74363
          75 'SeqNr'(011).                                  "WARK74363
    ULINE.                                                  "WARK74363
  ENDIF.                                                    "WARK74363

*---------------------------------------------------------------------*
*       FORM UMSETZUNG                                                *
*---------------------------------------------------------------------*
*       Ersetzen der Objekt-ID,Verknuepfungen pruefen                 *
*---------------------------------------------------------------------*
FORM UMSETZUNG.
  CLEAR PLOG_TAB.
  PLOG_TAB = INFTY_TAB.
  PLOG_TAB-OBJID = NEWOBJ.
  PLOG_TAB-BEGDA = NEWBEGDA.
  PLOG_TAB-ENDDA = NEWENDDA.
  IF PLOG_TAB-INFTY EQ ID_INFTY.
    IF NEWSHORT NE SPACE.
      PLOG_TAB-VDATA+0(12) = NEWSHORT.
    ENDIF.
    IF NEWBEZ NE SPACE.
      PLOG_TAB-VDATA+12(40) = NEWBEZ.
    ENDIF.
    APPEND PLOG_TAB.
  ELSE.
    IF PLOG_TAB-INFTY EQ RELA_INFTY AND RELCO NE SPACE.
      CLEAR P1001.
      MOVE-CORRESPONDING PLOG_TAB TO P1001.
      RELAT = PLOG_TAB-SUBTY.
      PERFORM RE777Z_RA(MSTT777Z) USING                      "VWMZB3A
              PLOG_TAB-OTYPE PLOG_TAB-INFTY
              RELAT P1001-SCLAS
              TIMCO1 ADDCO1 SCLAS1 SUBRC.
      IF RELAT(1) EQ 'A'.
        RELAT(1) = 'B'.
      ELSE.
        RELAT(1) = 'A'.
      ENDIF.
      PERFORM RE777Z_RA(MSTT777Z) USING                      "VWMZB3A
              P1001-SCLAS PLOG_TAB-INFTY
              RELAT P1001-OTYPE
              TIMCO2 ADDCO2 SCLAS2 SUBRC.
      IF TIMCO1 LE '3' AND TIMCO2 EQ '3' AND ADDCO2 EQ SPACE."VWMZB3A
        APPEND PLOG_TAB.
      ENDIF.
    ELSE.
      IF PLOG_TAB-INFTY NE RELA_INFTY.
        APPEND PLOG_TAB.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM MODIFY_TABINFTY                               "VWMA118000*
*---------------------------------------------------------------------*
*       Modifizieren Tabelleninfotypsatz:                             *
*       Setzen Objekt-Id des Vorlageobjekts                           *
*---------------------------------------------------------------------*
*  -->  MT_SET                    Tabelleninfotypsatz (Wurzelsatz)    *
*---------------------------------------------------------------------*
FORM MODIFY_TABINFTY USING MT_SET.                         "VWMA118000
  DATA: BEGIN OF MT_WPLOG OCCURS 0.
          INCLUDE STRUCTURE WPLOG.
  DATA: END OF MT_WPLOG.

  CLEAR MT_WPLOG.
  MT_WPLOG = MT_SET.
* Objekt-Id wieder auf Vorlageobjekt zur cksetzen
  MT_WPLOG-OBJID = OLDOBJ.
  MT_SET = MT_WPLOG.
ENDFORM.                                                   "VWMA118000

*---------------------------------------------------------------------*
*       FORM CHECK_INPUT                                              *
*---------------------------------------------------------------------*
*       Eingaben pruefen                                              *
*---------------------------------------------------------------------*
FORM CHECK_INPUT.
  IF PCHPLVAR IS INITIAL.
    MESSAGE E004.
  ENDIF.
  IF PCHOTYPE IS INITIAL.
#R2 MESSAGE E999 WITH TEXT-OTY.                             "R3VIF
#R3 MESSAGE E899 WITH TEXT-OTY.        "R3VIF
  ENDIF.
  IF PCHOBJID-LOW IS INITIAL AND PCHOBJID-HIGH IS INITIAL.
    MESSAGE E018.
  ENDIF.
  IF PCHOBJID-LOW NE PCHOBJID-HIGH AND NOT ( PCHOBJID-HIGH IS INITIAL ).
#R2 MESSAGE E999 WITH TEXT-001.                              "R3VIF
#R3 MESSAGE E899 WITH TEXT-001.        "R3VIF
  ENDIF.
* SELECT * FROM PLOG WHERE PLVAR EQ PCHPLVAR     "QJGK56524"VWMA1180000
  SELECT SINGLE * FROM PLOGI WHERE PLVAR EQ PCHPLVAR        "VWMA118000
                      AND   OTYPE EQ PCHOTYPE               "QJGK56524
                      AND   OBJID EQ PCHOBJID-LOW.          "QJGK56524
*   EXIT.                                         "QJGK56524"VWMA118000
* ENDSELECT.                                      "QJGK56524"VWMA118000
  IF SY-SUBRC NE 0.                                         "QJGK56524
#R2 MESSAGE E999 WITH TEXT-002 PCHOBJID-LOW TEXT-004.        "QJGK56524
#R3 MESSAGE E899 WITH TEXT-002 PCHOBJID-LOW TEXT-004.        "R3VIF
  ENDIF.                                                    "QJGK56524
  CASE PCHISTAT.
    WHEN SPACE.
    WHEN '1'.
    WHEN '+'.
      IF PCHOSTAT NE '1' AND PCHOSTAT NE SPACE.
#R2     MESSAGE E999 WITH TEXT-STA.                          "R3VIF
#R3     MESSAGE E899 WITH TEXT-STA.    "R3VIF
      ENDIF.
    WHEN OTHERS.
#R2   MESSAGE E999 WITH TEXT-STA.                            "R3VIF
#R3   MESSAGE E899 WITH TEXT-STA.      "R3VIF
  ENDCASE.
* SELECT * FROM PLOG WHERE PLVAR EQ PCHPLVAR                "VWMA118000
  SELECT SINGLE * FROM PLOGI WHERE PLVAR EQ PCHPLVAR        "VWMA118000
                     AND   OTYPE EQ PCHOTYPE
                     AND   OBJID EQ NEWOBJ.
*   EXIT.                                                   "VWMA118000
* ENDSELECT.                                                "VWMA118000
  IF SY-SUBRC EQ 0.
#R2 MESSAGE E999 WITH TEXT-002 NEWOBJ TEXT-003. "bereits vorhanden R3VIF
#R3 MESSAGE E899 WITH TEXT-002 NEWOBJ TEXT-003.               "R3VIF
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM AUSGABE_SATZ                                             *
*---------------------------------------------------------------------*
*       Ausgabe eines PLOG-Satzes                                     *
*---------------------------------------------------------------------*
FORM AUSGABE_SATZ.                                          "WARK74363
  WRITE: /4 PLOG_TAB-PLVAR,                                 "WARK74363
         10 PLOG_TAB-OTYPE,                                 "WARK74363
         12 PLOG_TAB-OBJID,                                 "WARK74363
         22 PLOG_TAB-INFTY,                                 "WARK74363
         28 PLOG_TAB-SUBTY,                                 "WARK74363
         34 PLOG_TAB-ISTAT,                                 "WARK74363
         38 PLOG_TAB-BEGDA DD/MM/YYYY,                      "WARK74363
         49 '-',                                            "WARK74363
         51 PLOG_TAB-ENDDA DD/MM/YYYY,                      "WARK74363
         64 PLOG_TAB-VARYF,                                 "WARK74363
*        75 PLOG_TAB-SEQNR,                      "WARK74363 "VWMA118000
         75 PLOG_TAB-SEQNR.                                 "VWMA118000

  CLEAR PPKEY.                                              "VWMB038230
  PPKEY = PLOG_TAB.                                         "VWMB038230
  READ TABLE ERROR_TAB WITH KEY PPKEY BINARY SEARCH.        "VWMB038230
* IF TAB_SUBRC = 0.                              "VWMA118000"VWMB038230
  IF SY-SUBRC NE 0.                                         "VWMB038230
    WRITE :                                                 "VWMA118000
         /  PLOG_TAB-VDATA(79) INTENSIFIED OFF.             "WARK74363
  ELSE.                                                     "VWMA118000
    WRITE : / '-->','Fehler Kopie Tabelleninfotyp'(ERR).    "VWMA118000
  ENDIF.                                                    "VWMA118000
ENDFORM.                                                    "WARK74363
