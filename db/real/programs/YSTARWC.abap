***********************************************************************
*
*   Computer Aided Testtool - Starten von Testablaeufen
*                             mit optionaler Pr fkennzeichenvergabe
***********************************************************************
*
REPORT YSTARWC NO STANDARD PAGE HEADING MESSAGE-ID TT LINE-SIZE 170.

TABLES: CATA, CATG, CATL, CATK, CATW, CATU, RGSEL, TADIR.

DATA: ANZAHL TYPE I.                   "Anzahl Testabl ufe
DATA: ANZAHL_VAR(2) TYPE C.            "Anzahl Varianten pro Testablauf
DATA: ENTRY_INDEX TYPE I.              "Blockanfang
DATA: LEAVE_INDEX TYPE I.              "Blockende
DATA: SHIFT_TABIX TYPE I.              "Laufender Listz hler
DATA: DUMMY_INDEX TYPE I.              "Zwischenspeicher f r Index-Var.
DATA: SEL_INDEX LIKE SY-TABIX.
DATA: INTR  LIKE CATA-ABBRU.
DATA: LVORN LIKE CATK-LVORN.           " Laufende Vorgangsnummer
DATA: RESULT(4) TYPE C.                " Pr fungsresultat (1 = PASS,
                                       " 0 = FAIL, Space = Ungepr ft)

DATA: VAR_PRDAT LIKE CATW-PRDAT.       " Pr fungsdatum f r Varianten
DATA: VAR_PRKNZ LIKE CATW-PRKNZ.       " Pr fkennzeichen f r Varianten
DATA: VAR_PRSYS LIKE CATW-PRSYS.       " Pr fsystem f r Varianten

DATA: ABLNR_HIDE LIKE CATA-ABLNR.      " f r die Listenverarbeitung

DATA: PRE_UCOMM  LIKE SY-UCOMM.        " Vorg nger-PF-CODE

DATA: COMP_KONTK LIKE CATA-KONTK.      " Vergleich - Kontextkennzeichen

DATA: BEGIN OF SEL_LINES  OCCURS 50.   " PF4-Hilfe-Tabelle
        INCLUDE STRUCTURE RGSE1.
DATA: END OF SEL_LINES.
DATA: BEGIN OF TADIR_INT  OCCURS 0.    "interne tadir
        INCLUDE STRUCTURE TADIR.
DATA: END OF TADIR_INT.
DATA: BEGIN OF DATE2,
      YEAR(4)   TYPE C,
      MONTH(2)  TYPE C,
      DAY(2)    TYPE C,
      END OF DATE2.

DATA: CCH_VALUE(10) TYPE C .           "SPA/GPA Benutzerparameter CCH
                                       "CCH = CATT_CHECK

DATA: CHE_SIGN TYPE C.                 "Pr fkennzeichenvergabe

DATA: BEGIN OF CATT OCCURS 100,
      APPL                 LIKE CATA-APPL,         "Applikation
      SAPPL                LIKE CATA-SAPPL,        "Subapplikation
      THST1                LIKE CATA-THST1,        "Komponente
      ABLNR                LIKE CATA-ABLNR,        "Ablaufnummer
      VARNT(2)                      TYPE C,        "Anzahl aktiver Var.
      KTEXT                LIKE CATG-KTEXT,        "Kurztext
      SUCH1                LIKE CATG-SUCH1,        "Stichwort 1
      MINTIME                       TYPE I,        "Minimale Laufzeit
      AVERAGE                       TYPE I,        "Mittlere Laufzeit
      MAXTIME                       TYPE I,        "Maximale Laufzeit
      CONV_MINTIME         LIKE SY-UZEIT,          "Konv.: Min.  aufzeit
      CONV_AVERAGE         LIKE SY-UZEIT,          "Konv.: Mittl. Laufz.
      CONV_MAXTIME         LIKE SY-UZEIT,          "Konv : Max. Laufzeit
      RC                   LIKE SY-SUBRC,          "RC: Zeiterfassung
      STATUS,                          "X -->  CATT in Korrektur stellen
      ERFAS                LIKE CATA-ERFAS,
      AENDER               LIKE CATA-AENDER,
      RESULT(4)            TYPE C,
      PRDAT                LIKE CATW-PRDAT,
      PRSYS                LIKE CATW-PRSYS,
      KONTK                LIKE CATA-KONTK,
      END OF CATT.


DATA: BEGIN OF SAVE_BL OCCURS 100,
      APPL                 LIKE CATA-APPL,         "Applikation
      SAPPL                LIKE CATA-SAPPL,        "Subapplikation
      THST1                LIKE CATA-THST1,        "Komponente
      ABLNR                LIKE CATA-ABLNR,        "Ablaufnummer
      VARNT(2)                      TYPE C,        "Anzahl aktiver Var.
      KTEXT                LIKE CATG-KTEXT,        "Kurztext
      SUCH1                LIKE CATG-SUCH1,        "Stichwort 1
      MINTIME                       TYPE I,        "Minimale Laufzeit
      AVERAGE                       TYPE I,        "Mittlere Laufzeit
      MAXTIME                       TYPE I,        "Maximale Laufzeit
      CONV_MINTIME         LIKE SY-UZEIT,          "Konv.: Min. Laufzeit
      CONV_AVERAGE         LIKE SY-UZEIT,          "Konv.: Mittl. Laufz.
      CONV_MAXTIME         LIKE SY-UZEIT,          "Konv : Max. Laufzeit
      RC                   LIKE SY-SUBRC,          "RC: Zeiterfassung
      STATUS,                          "X -->  CATT in Korrektur stellen
      ERFAS                LIKE CATA-ERFAS,
      AENDER               LIKE CATA-AENDER,
      RESULT(4)            TYPE C,
      PRDAT                LIKE CATW-PRDAT,
      PRSYS                LIKE CATW-PRSYS,
      KONTK                LIKE CATA-KONTK,
      END OF SAVE_BL.

DATA: PASS_FLAG            LIKE CATW-PRKNZ,         "Beurteilungsflags
      FAIL_FLAG            LIKE CATW-PRKNZ,         "f r Varianten in
      UNCHECKED_FLAG       LIKE CATW-PRKNZ.         "CATW.

DATA: BEGIN OF VAR_CATU OCCURS 100,
      ABLNR LIKE CATA-ABLNR,
      VARNT LIKE CATU-VARNT,
      PRKNZ LIKE CATW-PRKNZ,
      PRDAT LIKE CATW-PRDAT,
      PRSYS LIKE CATW-PRSYS,
      END OF VAR_CATU.


DATA: TOTAL_MINTIME LIKE SY-UZEIT,
      TOTAL_AVERAGE LIKE SY-UZEIT,
      TOTAL_MAXTIME LIKE SY-UZEIT.

DATA: TIME_STRING(10) TYPE C.

DATA: BEGIN OF H_CATL OCCURS 1000.
        INCLUDE STRUCTURE CATL.
DATA: END OF H_CATL.


SELECT-OPTIONS:    LAUF      FOR  CATA-ABLNR.
SELECT-OPTIONS:    APPL      FOR  CATA-APPL .
SELECT-OPTIONS:    SUBA      FOR  CATA-SAPPL.
SELECT-OPTIONS:    KOMP      FOR  CATA-THST1.
SELECT-OPTIONS:    MUSER     FOR  CATA-MUSER.
PARAMETERS:        USER      LIKE CATA-ERFAS.
PARAMETERS:        NUTZB     TYPE C  DEFAULT '*'.    "Nutzbarkeitskennz.
* select a country code, added by G. Yang
PARAMETERS:        COUNTRY LIKE CATA-LANDK.
PARAMETERS:        DEVCLASS LIKE TADIR-DEVCLASS.
SELECTION-SCREEN ULINE.
SELECTION-SCREEN: BEGIN OF LINE.
SELECTION-SCREEN: COMMENT 1(20)  TEXT-324, POSITION 35.
PARAMETERS: SUCH5(4)       TYPE C DEFAULT '*'.    "Pr fkennzeichen
SELECTION-SCREEN: POSITION 48.
PARAMETERS: CHE_VAR        AS CHECKBOX .  "Prknz mit Variant.
SELECTION-SCREEN: COMMENT 50(29) TEXT-210.
SELECTION-SCREEN: END OF LINE.
SELECTION-SCREEN: BEGIN OF LINE.
SELECTION-SCREEN: COMMENT 1(20) TEXT-340, POSITION 35.
PARAMETERS: DATE           LIKE SY-DATUM.            "Seit-Datum
SELECTION-SCREEN: POSITION 48.
PARAMETERS: DATE1          LIKE SY-DATUM.            "Bis-Datum
SELECTION-SCREEN: END OF LINE.


SELECTION-SCREEN ULINE.
SELECTION-SCREEN COMMENT /01(70) TEXT-323.
PARAMETERS: VAR_EXE          AS CHECKBOX. "Varianten mit abspielen

SELECTION-SCREEN: BEGIN OF LINE.
PARAMETERS: VAR_SEL          AS CHECKBOX. "Nur eine Variante abspielen
SELECTION-SCREEN: COMMENT 3(27)  TEXT-328, POSITION 35.
PARAMETERS:       VARNTSEL       LIKE CATU-VARNT.
SELECTION-SCREEN: END OF LINE.

SELECTION-SCREEN ULINE.

SELECTION-SCREEN  COMMENT /01(70) TEXT-001.
PARAMETERS:        VORSP     AS CHECKBOX. "Totalvorspann/Totalnachspann
PARAMETERS:     NO_VORSP     AS CHECKBOX. "Ohne Vorspann/Nachspann
PARAMETERS:     SE_VORSP     AS CHECKBOX. "Nur Vorspann selektieren
PARAMETERS:     SE_NASP      AS CHECKBOX. "Nur Nachspann selektieren
SELECTION-SCREEN ULINE.
SELECTION-SCREEN  COMMENT /01(70) TEXT-311.

PARAMETERS:        LIST      AS CHECKBOX DEFAULT 'X'."Listenverarbeitung
PARAMETERS:        TIME      AS CHECKBOX.             "Laufzeitstatistik

SELECTION-SCREEN SKIP.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN:  COMMENT 1(30)  TEXT-004, POSITION 35.
PARAMETERS:        PPROT        LIKE RSCAT-PPROT DEFAULT 'S'.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN:  COMMENT 1(30)  TEXT-003, POSITION 35.
PARAMETERS:        BDCMODE      LIKE RSCAT-BDCMODE DEFAULT 'N'.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN SKIP.
PARAMETERS:        VORG           LIKE  CATK-VORGA.
PARAMETERS:        KTEXT          LIKE  CATK-KTEXT.
PARAMETERS:        LMAX           LIKE  CATA-ZEITB.

SELECTION-SCREEN ULINE.

SELECTION-SCREEN  COMMENT /01(70) TEXT-312.
PARAMETERS:        &P01(20)       TYPE C,
                   &P02(20)       TYPE C,
                   &P03(20)       TYPE C,
                   &P04(20)       TYPE C,
                   &P05(20)       TYPE C,
                   &P06(20)       TYPE C,
                   &P07(20)       TYPE C,
                   &P08(20)       TYPE C,
                   &P09(20)       TYPE C,
                   &P10(20)       TYPE C,
                   &P11(20)       TYPE C,
                   &P12(20)       TYPE C,
                   &P13(20)       TYPE C,
                   &P14(20)       TYPE C,
                   &P15(20)       TYPE C,
                   &P16(20)       TYPE C,
                   &P17(20)       TYPE C,
                   &P18(20)       TYPE C,
                   &P19(20)       TYPE C,
                   &P20(20)       TYPE C,
                   &P21(20)       TYPE C,
                   &P22(20)       TYPE C,
                   &P23(20)       TYPE C,
                   &P24(20)       TYPE C,
                   &P25(20)       TYPE C,
                   &P26(20)       TYPE C,
                   &P27(20)       TYPE C,
                   &P28(20)       TYPE C,
                   &P29(20)       TYPE C,
                   &P30(20)       TYPE C.


DATA: BEGIN OF KEYTAB OCCURS 50.       "Sammelt ausgew hlte Abl ufe
        INCLUDE STRUCTURE CATFS.
DATA:   LANDK LIKE CATA-LANDK.         "f r die Landselection.
DATA:   DEVCLASS LIKE CATA-EKLAS.      "f r die Entwicklungsklasse
DATA: END OF KEYTAB.

DATA: BEGIN OF KEYTAB1 OCCURS 50,      "Eingegrenzte Kopie der Keytab
        ABLNR LIKE CATFS-ABLNR,
        ERRCD LIKE CATFS-ERRCD,
        LANDK LIKE CATA-LANDK,         " f r die Landselection.
        DEVCLASS LIKE CATA-EKLAS,      " f r die Entwicklungsklasse
        RANG TYPE C,
        END OF KEYTAB1.

DATA: BEGIN OF KEYTAB2 OCCURS 50.      "Sortierte Kopie der Keytab1
        INCLUDE STRUCTURE CATFS.
DATA:   LANDK LIKE CATA-LANDK.         "f r die Landselection.
DATA:   DEVCLASS LIKE CATA-EKLAS.      "f r die Entwicklungsklasse
DATA: END OF KEYTAB2.

DATA:  FLAG(1)        TYPE C.          "Existieren CATTs in der
                                       "ausgew hlten Selektion ?
*----------------------------------------------------------------------*
*        Zeitpunkt: INITIALIZATION
*----------------------------------------------------------------------*
INITIALIZATION.


  FLAG = SPACE.


*----------------------------------------------------------------------*
*        Pruefung der Eingabe
*----------------------------------------------------------------------*

AT SELECTION-SCREEN.

*----------------------------------------------------------------------*
*     Pr fung: Nutzbarkeitskennzeichen                                 *
*----------------------------------------------------------------------*

  CASE NUTZB.
    WHEN '*'.                          "Keine Einschr nkung
    WHEN 'A'.                          "Anwendungstest
    WHEN 'P'.                          "Plattformtest
    WHEN 'I'.                          "Individualtest
    WHEN 'X'.                         "Anwendungstest oder Plattformtest
    WHEN OTHERS.
      SET CURSOR FIELD 'NUTZB'.
      MESSAGE E053 WITH TEXT-300.
  ENDCASE.

*----------------------------------------------------------------------*
*     Pr fung: Pr fkennzeichen                                         *
*----------------------------------------------------------------------*
  CASE SUCH5.

    WHEN 'PASS'.
    WHEN 'FAIL'.
    WHEN 'UNCH'.
    WHEN 'PAFA'.
    WHEN '*'.
    WHEN OTHERS.
      SET CURSOR FIELD 'SUCH5'.
      MESSAGE E053 WITH TEXT-299.
  ENDCASE.


*----------------------------------------------------------------------*
*     Pr fung: Pr fdatum
*----------------------------------------------------------------------*

  IF DATE GT SY-DATUM.
    SET CURSOR FIELD 'DATE'.
    MESSAGE E053 WITH TEXT-314.
  ENDIF.

  IF DATE1 GT SY-DATUM.
    SET CURSOR FIELD 'DATE1'.
    MESSAGE E053 WITH TEXT-314.
  ENDIF.

  IF DATE GT DATE1.
    SET CURSOR FIELD 'DATE'.
    MESSAGE E053 WITH TEXT-341.
  ENDIF.



  IF SUCH5 EQ '*' OR SUCH5 EQ 'UNCH'.
    IF DATE NE '00000000' AND DATE NE SPACE.
      SET CURSOR FIELD 'DATE'.
      MESSAGE E053 WITH TEXT-326.
    ENDIF.
  ENDIF.

  IF SUCH5 EQ '*' OR SUCH5 EQ 'UNCH'.
    IF DATE1 NE '00000000' AND DATE1 NE SPACE.
      SET CURSOR FIELD 'DATE1'.
      MESSAGE E053 WITH TEXT-326.
    ENDIF.
  ENDIF.
*----------------------------------------------------------------------*
*        Pruefung:  Varianten                                          *
*----------------------------------------------------------------------*
  IF VAR_EXE EQ 'X' AND VAR_SEL EQ 'X'.
    SET CURSOR FIELD 'VAR_EXE'.
    MESSAGE E053 WITH TEXT-329.
  ENDIF.

  IF VAR_SEL EQ 'X' AND VARNTSEL EQ SPACE.
    SET CURSOR FIELD 'VARNTSEL'.
    MESSAGE E053 WITH TEXT-330.
  ENDIF.

  IF VAR_SEL NE 'X' AND VARNTSEL NE SPACE.
    SET CURSOR FIELD 'VAR_SEL'.
    MESSAGE E053 WITH TEXT-331.
  ENDIF.

*----------------------------------------------------------------------*
*        Pruefung:  Rangfolgesteuerung                                 *
*        Nur h chstens eine Rangfolgesteuerung ist ausw hlbar         *
*----------------------------------------------------------------------*

  IF VORSP EQ 'X'.
    IF NO_VORSP EQ 'X' OR SE_VORSP EQ 'X' OR SE_NASP EQ 'X'.
      SET CURSOR FIELD 'VORSP'.
      MESSAGE E053 WITH TEXT-315.
    ENDIF.
  ENDIF.

  IF NO_VORSP EQ 'X'.
    IF SE_VORSP EQ 'X' OR SE_NASP EQ 'X'.
      SET CURSOR FIELD 'NO_VORSP'.
      MESSAGE E053 WITH TEXT-315.
    ENDIF.
  ENDIF.

  IF SE_VORSP EQ 'X' AND SE_NASP EQ 'X'.
    SET CURSOR FIELD 'SE_VORSP'.
    MESSAGE E053 WITH TEXT-315.
  ENDIF.

*----------------------------------------------------------------------*
*   Pr fung: Laufzeitstatistik nur in Verbindung mit Listenverarbeitung*
*----------------------------------------------------------------------*

  IF TIME EQ 'X' AND LIST NE 'X'.
    SET CURSOR FIELD 'LIST'.
    MESSAGE E053 WITH TEXT-304.
  ENDIF.

*----------------------------------------------------------------------*
*        Pruefung:  BDC-Abspielmodus
*----------------------------------------------------------------------*
  IF BDCMODE NE 'A' AND
     BDCMODE NE 'N' AND
     BDCMODE NE 'E'.
    SET CURSOR FIELD 'BDCMODE'.
    MESSAGE E157.
  ENDIF.

*----------------------------------------------------------------------*
*        Pruefung:  Protokollart
*----------------------------------------------------------------------*
  IF PPROT NE 'S' AND
     PPROT NE 'L' AND
     PPROT NE SPACE.
    SET CURSOR FIELD 'PPROT'.
    MESSAGE E053 WITH TEXT-313.
  ENDIF.


*----------------------------------------------------------------------*
*   berpr fung, ob die Berechtigung f r CATT-Pr fsiegelvergabe vorliegt*
*----------------------------------------------------------------------*

  GET PARAMETER ID 'CCH' FIELD CCH_VALUE.
  IF CCH_VALUE EQ 'CATT_CHECK'.
    CHE_SIGN = 'X'.
  ENDIF.

*----------------------------------------------------------------------*
*        Pr fsiegelvergabe nur im Mandant 006 oder 026
*----------------------------------------------------------------------*

  IF CHE_SIGN EQ 'X'.
    IF SY-SYSID EQ 'K11' OR SY-SYSID EQ 'S11' OR SY-SYSID EQ 'P22'
      OR SY-SYSID EQ 'P30'.
      IF SY-MANDT NE '006' AND SY-MANDT NE '026'.
        MESSAGE E053 WITH TEXT-270 SY-SYSID.
      ENDIF.
    ENDIF.
  ENDIF.

*.....Eingabehilfen bei diversen Feldern...............................*

AT SELECTION-SCREEN ON VALUE-REQUEST FOR NUTZB.

  RGSEL-DYNP_TITLE = TEXT-327.
  RGSEL-SEL_TITLE1 = TEXT-325.

  SEL_LINES-SEL_LINE       = 'A'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-33A.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = 'I'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-33B.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = 'P'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-33C.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = 'X'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-33D.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = '*'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-32E.
  APPEND SEL_LINES.

  CALL FUNCTION 'G_DISPLAY_SELECTION_DYNPRO'
       EXPORTING
            ALLOW_PRINT       = ' '
            DYNP_TITLE        = RGSEL-DYNP_TITLE
            SEL_TITLE1        = RGSEL-SEL_TITLE1
            SEL_TITLE2        = ' '
            NUMBER_OF_ROWS    = 6
            WIDTH_OF_TITLES   = 1
            START_ROW         = 0
            START_COLUMN      = 0
            WITHOUT_SELECTION = ' '
       IMPORTING
            SEL_INDEX         = SEL_INDEX
       TABLES
            SEL_TABLE         = SEL_LINES
       EXCEPTIONS
            NO_LINE_PICKED    = 004.

  IF SY-SUBRC NE  4.
    CASE SEL_INDEX.

      WHEN  '1'.
        NUTZB = 'A'.
      WHEN  '2'.
        NUTZB = 'I'.
      WHEN  '3'.
        NUTZB = 'P'.
      WHEN '4'.
        NUTZB = 'X'.
      WHEN '5'.
        NUTZB = '*'.
    ENDCASE.
  ENDIF.

  CLEAR SEL_LINES.
  REFRESH SEL_LINES.
  CLEAR SEL_INDEX.
  CLEAR RGSEL.

*......................................................................*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR SUCH5.

  RGSEL-DYNP_TITLE = TEXT-324.
  RGSEL-SEL_TITLE1 = TEXT-325.

  SEL_LINES-SEL_LINE       = 'PASS'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-32A.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = 'FAIL'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-32B.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = 'UNCH'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-32C.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = 'PAFA'.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-32D.
  APPEND SEL_LINES.
  SEL_LINES-SEL_LINE       = '*   '.
  SEL_LINES-SEL_LINE+10(1) = SY-VLINE.
  SEL_LINES-SEL_LINE+11    = TEXT-32E.
  APPEND SEL_LINES.

  CALL FUNCTION 'G_DISPLAY_SELECTION_DYNPRO'
       EXPORTING
            ALLOW_PRINT       = ' '
            DYNP_TITLE        = RGSEL-DYNP_TITLE
            SEL_TITLE1        = RGSEL-SEL_TITLE1
            SEL_TITLE2        = ' '
            NUMBER_OF_ROWS    = 6
            WIDTH_OF_TITLES   = 1
            START_ROW         = 0
            START_COLUMN      = 0
            WITHOUT_SELECTION = ' '
       IMPORTING
            SEL_INDEX         = SEL_INDEX
       TABLES
            SEL_TABLE         = SEL_LINES
       EXCEPTIONS
            NO_LINE_PICKED    = 004.

  IF SY-SUBRC NE  4.
    CASE SEL_INDEX.

      WHEN  '1'.
        SUCH5 = 'PASS'.
      WHEN  '2'.
        SUCH5 = 'FAIL'.
      WHEN  '3'.
        SUCH5 = 'UNCH'.
      WHEN '4'.
        SUCH5 = 'PAFA'.
      WHEN '5'.
        SUCH5 = '*'.
    ENDCASE.
  ENDIF.

  CLEAR SEL_LINES.
  REFRESH SEL_LINES.
  CLEAR SEL_INDEX.
  CLEAR RGSEL.


*----------------------------------------------------------------------*
*        START-OF-SELECTION
*----------------------------------------------------------------------*

START-OF-SELECTION.

  EXPORT APPL  TO MEMORY ID 'APC'.

*  Falls Mandant 000, kein Massentest in nachfolgenden Systemen erlaubt:

  IF SY-MANDT EQ '000'.

    CASE SY-SYSID.

      WHEN 'P21'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

      WHEN 'P22'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

      WHEN 'P30'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

      WHEN 'Q11'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

      WHEN 'Q21'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

      WHEN 'Q30'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

      WHEN 'Q1A'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

      WHEN 'S11'.
        MESSAGE E053 WITH TEXT-302 SY-SYSID TEXT-303 SY-MANDT.

    ENDCASE.

  ENDIF.

*----------------------------------------------------------------------*
*        Aufbau einer internen Tabelle
*----------------------------------------------------------------------*
  CLEAR TOTAL_MINTIME.
  CLEAR TOTAL_MAXTIME.
  CLEAR TOTAL_AVERAGE.

  IF SUCH5 = 'UNCH'.                 "UNCH --> wird ersetzt durch Space
    CLEAR SUCH5.
  ENDIF.

  IF NUTZB = '*'.                    "*    --> wird ersetzt durch Space
    CLEAR NUTZB.
  ENDIF.

  FLAG = SPACE.
  REFRESH KEYTAB.
  CLEAR   KEYTAB.
  IF LAUF-HIGH < LAUF-LOW.
    LAUF-HIGH = LAUF-LOW.
  ENDIF.

  SELECT * FROM CATA
     WHERE ABLNR IN LAUF.

    CASE NUTZB.                        "Nutzbarkeit

      WHEN 'I'.                        "Individualtest

        IF CATA-NUIND EQ 'X'.
          PERFORM ROUGH_SELECTION.
        ENDIF.

      WHEN 'P'.                        "Plattformtest

        IF CATA-NUPLA EQ 'X'.
          PERFORM ROUGH_SELECTION.
        ENDIF.

      WHEN 'A'.                        "Anwendungstest

        IF CATA-NUANW EQ 'X'.
          PERFORM ROUGH_SELECTION.
        ENDIF.

      WHEN 'X'.                        "Anwendungstest u. Plattformtest

        IF CATA-NUANW EQ 'X' OR CATA-NUPLA EQ 'X'.
          PERFORM ROUGH_SELECTION.
        ENDIF.

      WHEN SPACE.
        PERFORM ROUGH_SELECTION.       "Selektion unabh ngig von Nutzb.

    ENDCASE.

  ENDSELECT.

*......................................................................*

  IF FLAG = SPACE.
    MESSAGE S053 WITH TEXT-332.        "Keine Abl ufe selektiert
    LVORN = '00000000'.
    SET PARAMETER ID 'SCV' FIELD LVORN."SCV --> Endmontageverwendung
    CLEAR LVORN.
  ENDIF.
*......................................................................*

  DATE2 = SY-DATUM.

  LOOP AT KEYTAB.
    MOVE-CORRESPONDING KEYTAB TO KEYTAB1.
    APPEND KEYTAB1.
  ENDLOOP.


  LOOP AT KEYTAB1.
    SELECT SINGLE * FROM CATA WHERE ABLNR EQ KEYTAB1-ABLNR.

    CLEAR KEYTAB1-RANG.
    IF CATA-ABKON = 'X'.
      KEYTAB1-RANG = CATA-KONTK.
    ENDIF.
    MODIFY KEYTAB1.
  ENDLOOP.

************************************************************************
*                 Einbau Entwickungsklasse                             *
*               Wolfgang Hei elmann: 28.03.96                          *
************************************************************************

* Da die Entwickluingsklasse nicht in der CATA gespeichert wird, mu  sie
* aus der TADIR gelesen werden.
LOOP AT KEYTAB.
  SELECT SINGLE * FROM  TADIR
         WHERE  PGMID       = 'R3TR'
         AND    OBJECT      = 'SCAT'
         AND    OBJ_NAME    = KEYTAB-ABLNR.
      KEYTAB-DEVCLASS = TADIR-DEVCLASS.
      MODIFY KEYTAB.
ENDLOOP.

* keytab1 auff llen
  LOOP AT KEYTAB1.
    LOOP AT KEYTAB
         WHERE ABLNR = KEYTAB1-ABLNR.
      KEYTAB1-DEVCLASS = KEYTAB-DEVCLASS.
      MODIFY KEYTAB1.
      EXIT.
    ENDLOOP.
  ENDLOOP.

*....Totalvorspannverarbeitung.........................................*
*    Alle CATTs mit Kontextwert 1 oder 2, unabh ngig von der           *
*    Selektion, geh ren zum Totalvorspann                              *
*                                                                      *
*    Alle CATTs mit Kontextwert 8 oder 9, unabh ngig von der           *
*    Selektion, geh ren zum Totalnachspann                             *
*                                                                      *
*......................................................................*

  IF VORSP EQ 'X'.
    SELECT * FROM CATA.
      IF CATA-ABKON = 'X' AND CATA-KONTK LE 2 AND CATA-KONTK GE 1.
        KEYTAB1-ABLNR = CATA-ABLNR.
        KEYTAB1-RANG  = CATA-KONTK.
        COLLECT KEYTAB1.
      ENDIF.
      IF CATA-ABKON = 'X' AND CATA-KONTK GE 8 AND CATA-KONTK LE 9.
        KEYTAB1-ABLNR = CATA-ABLNR.
        KEYTAB1-RANG  = CATA-KONTK.
        COLLECT KEYTAB1.
      ENDIF.
    ENDSELECT.
  ENDIF.

*..........Ende Selektion Vorspannkennzeichen  1 und 2.................*
*.........................Nachspannkennzeichen 8 und 9.................*


*..........Rangfolgedefinition bei ausgew hlten CATTs,.................*
*..........zun chst kommen alle CATTs mit Vorspann 1, dann 2, 3 und 4 .*


  SORT KEYTAB1 BY RANG ABLNR.
  LOOP AT KEYTAB1 WHERE RANG LE 4 AND RANG GE 1.    " Vorspann-CATTs
    MOVE-CORRESPONDING KEYTAB1 TO KEYTAB2.
    COLLECT KEYTAB2.
  ENDLOOP.

  LOOP AT KEYTAB1 WHERE RANG EQ SPACE. " Normale-CATTs
    MOVE-CORRESPONDING KEYTAB1 TO KEYTAB2.
    COLLECT KEYTAB2.
  ENDLOOP.

  LOOP AT KEYTAB1 WHERE RANG GE 6.     " Nachspann-CATTs
    MOVE-CORRESPONDING KEYTAB1 TO KEYTAB2.
    COLLECT KEYTAB2.
  ENDLOOP.

*......................................................................*

  LOOP AT KEYTAB2.
    LOOP AT KEYTAB WHERE ABLNR EQ KEYTAB2-ABLNR.
      MOVE-CORRESPONDING KEYTAB TO KEYTAB2.
      MODIFY KEYTAB2.
    ENDLOOP.
  ENDLOOP.

* If a country code is given, then select the keytab entries
* corresponding to this country, added by G.Yang, 22.03.1996

  IF COUNTRY NE SPACE.
    LOOP AT KEYTAB2.
      IF KEYTAB2-LANDK NE COUNTRY.
        DELETE KEYTAB2.
      ENDIF.
    ENDLOOP.
  ENDIF.

* development class (Wolfgang Hei elmann: 28.03.96)
  IF DEVCLASS NE SPACE.
    LOOP AT KEYTAB2.
      IF KEYTAB2-DEVCLASS NE DEVCLASS.
        DELETE KEYTAB2.
      ENDIF.
    ENDLOOP.
  ENDIF.

*......................................................................*
  IF LIST EQ SPACE.                    "Keine Listenverarbeitung

    IF FLAG = 'X'.

      IF BDCMODE = 'N'.
        INTR = 'X'.
*..INTR = 'X' --> Auch Testbausteine mit 'A' werden dunkel abgespielt!.*

      ELSE.
        INTR = SPACE.
      ENDIF.

      IF VAR_EXE EQ SPACE AND VAR_SEL EQ SPACE. "Nur Defaultparametri.
        LOOP AT KEYTAB2.               "abspielen
          MOVE KEYTAB2-ABLNR TO KEYTAB2-TFNAM.
          KEYTAB2-TFNAM+8(3) = '_00'.
          CLEAR KEYTAB2-ABLNR.
          MODIFY KEYTAB2.
        ENDLOOP.
      ENDIF.

      IF VARNTSEL NE SPACE.            " wird ggf.  berschrieben durch
        LOOP AT KEYTAB2.               " spezielle Variante
          KEYTAB2-VARNT = VARNTSEL.
          MODIFY KEYTAB2.
        ENDLOOP.
      ENDIF.

      CALL FUNCTION 'CAT_START'
           EXPORTING
                INTR   = INTR
                KTXT   = KTEXT
                LMAX   = LMAX
                MODE   = BDCMODE
                PROT   = PPROT
                VORG   = VORG
           IMPORTING
                LVNR   = LVORN
           TABLES
                KEYTAB = KEYTAB2.

      SET PARAMETER ID 'SCV' FIELD LVORN.
      LEAVE.
    ENDIF.

*......................................................................*

  ELSE.                                "Listenverarbeitung
    SET PF-STATUS 'INLI'.

    IF TIME NE 'X'.                    " mit Erfasser,  nderer
                                       " keine Laufzeiten

      FORMAT COLOR 1.
      WRITE:/1 TEXT-280 , 11 TEXT-290, 17 TEXT-291,
             22 TEXT-292, 28 TEXT-293, 39 TEXT-323,
             49 TEXT-294, 100 TEXT-298, 106 TEXT-305, 118 TEXT-301,
             125 TEXT-296, 137 TEXT-297.

      FORMAT COLOR OFF.

    ELSE.                              " ohne Erfasser,  nderer
                                       " mit Laufzeiten

      FORMAT COLOR 1.
      WRITE:/1 TEXT-280 , 11 TEXT-290, 17 TEXT-291,
             22 TEXT-292, 28 TEXT-293, 39 TEXT-323,
             49 TEXT-294, 104 TEXT-298,
             109 TEXT-305, 122 TEXT-301.


      FORMAT COLOR OFF.

      ULINE.

      FORMAT COLOR 7.

      WRITE:/49 TEXT-310, 109 TOTAL_MINTIME, 122 TOTAL_AVERAGE,
             136 TOTAL_MAXTIME.

      FORMAT COLOR OFF.


    ENDIF.

    ULINE.


    IF TIME EQ 'X'.                    "CATL in interne Tabelle
      SELECT * FROM CATL.              "stellen
        MOVE-CORRESPONDING CATL TO H_CATL.
        APPEND H_CATL.
      ENDSELECT.
    ENDIF.

    LOOP AT KEYTAB2.

      SELECT SINGLE * FROM CATA WHERE ABLNR EQ KEYTAB2-ABLNR.

      CLEAR CATG.
      SELECT SINGLE * FROM CATG WHERE ABLNR EQ KEYTAB2-ABLNR
                                AND   SPRAS EQ SY-LANGU.

      ABLNR_HIDE = CATA-ABLNR.


*........Pr fkennzeichen-Handling......................................*

      PERFORM FIND_CHECK_SIGN.

*Ermittelt wurden: VAR_PRKNZ, VAR_PRDAT, VAR_PRSYS
*......................................................................*



      IF VAR_PRKNZ EQ SPACE.
        CLEAR RESULT.
        CLEAR CATT-RESULT.

      ELSEIF VAR_PRKNZ EQ '0'.

        RESULT = 'FAIL'.
        CATT-RESULT = 'FAIL'.

      ELSEIF VAR_PRKNZ EQ '1'.

        RESULT = 'PASS'.
        CATT-RESULT = 'PASS'.

      ENDIF.
*......................................................................*

      IF CATA-ABKON NE 'X'.            "Keine Kontextzahl ohne Kontext
        CLEAR CATA-KONTK.
      ENDIF.

      FORMAT COLOR 2.
      IF VAR_PRDAT EQ SPACE OR VAR_PRDAT EQ '00000000'.
        IF TIME NE 'X'.

          WRITE:/5  'X', 11 CATA-APPL , 17 CATA-SAPPL,
                 22 CATA-THST1,  28 ABLNR_HIDE, 43 CATT-VARNT,
                 49 CATG-KTEXT, 100 KEYTAB2-LANDK, 106 KEYTAB2-DEVCLASS,
                 125 CATA-ERFAS, 137 CATA-AENDER,
                 118 CATA-KONTK.

          HIDE: ABLNR_HIDE.


        ELSE.
          PERFORM TIME_SEARCH  USING ABLNR_HIDE
                                     CATT-MINTIME  CATT-AVERAGE
                                     CATT-MAXTIME  CATT-CONV_MINTIME
                                     CATT-CONV_AVERAGE
                                    CATT-CONV_MAXTIME CATT-RC.

          IF CATT-RC EQ 0.
            WRITE:/5  'X', 11 CATA-APPL , 17 CATA-SAPPL,
                   22 CATA-THST1, 28 ABLNR_HIDE, 43 CATT-VARNT,
                   49 CATG-KTEXT, 100 KEYTAB2-LANDK,
                  106 KEYTAB2-DEVCLASS,
                  109 CATT-CONV_MINTIME,
                  122 CATT-CONV_AVERAGE,
                  136 CATT-CONV_MAXTIME,
                   149 RESULT, 165 VAR_PRSYS,
                   118 CATA-KONTK.

            HIDE: ABLNR_HIDE.

            TOTAL_MINTIME = CATT-CONV_MINTIME + TOTAL_MINTIME.
            TOTAL_AVERAGE = CATT-CONV_AVERAGE + TOTAL_AVERAGE.
            TOTAL_MAXTIME = CATT-CONV_MAXTIME + TOTAL_MAXTIME.

          ELSE.

            WRITE:/5  'X', 11 CATA-APPL , 17 CATA-SAPPL,
                   22 CATA-THST1,  28 ABLNR_HIDE, 43 CATT-VARNT,
                   49 CATG-KTEXT, 90 KEYTAB2-LANDK, 96 KEYTAB2-DEVCLASS,
                   104 CATG-SUCH1(04),
                   109 TEXT-309,
                   122 TEXT-309,
                   136 TEXT-309,
                   149 RESULT, 165 VAR_PRSYS,
                   170 CATA-KONTK.

            HIDE: ABLNR_HIDE.
          ENDIF.

        ENDIF.

      ELSE.

        IF TIME NE 'X'.

          WRITE:/5  'X', 11 CATA-APPL , 17 CATA-SAPPL,
                 22 CATA-THST1,  28 ABLNR_HIDE, 43 CATT-VARNT,
                 49 CATG-KTEXT, 90 KEYTAB2-LANDK, 96 KEYTAB2-DEVCLASS,
                 104 CATG-SUCH1(04),
                 125 CATA-ERFAS, 137 CATA-AENDER,
                 149 RESULT, 154 VAR_PRDAT, 165 VAR_PRSYS,
                 170 CATA-KONTK.

          HIDE: ABLNR_HIDE.
        ELSE.

          PERFORM TIME_SEARCH  USING ABLNR_HIDE
                                     CATT-MINTIME  CATT-AVERAGE
                                    CATT-MAXTIME  CATT-CONV_MINTIME
                                     CATT-CONV_AVERAGE
                                     CATT-CONV_MAXTIME CATT-RC.
          IF CATT-RC EQ 0.
            WRITE:/5  'X', 11 CATA-APPL , 17 CATA-SAPPL,
                   22 CATA-THST1,  28 ABLNR_HIDE, 43 CATT-VARNT,
                   49 CATG-KTEXT, 90 KEYTAB2-LANDK, 96 KEYTAB2-DEVCLASS,
                  104 CATG-SUCH1(04),
                   109 CATT-CONV_MINTIME,
                   122 CATT-CONV_AVERAGE,
                  136 CATT-CONV_MAXTIME,
                   149 RESULT, 154 VAR_PRDAT, 165 VAR_PRSYS,
                   170 CATA-KONTK.

            HIDE: ABLNR_HIDE.

            TOTAL_MINTIME = CATT-CONV_MINTIME + TOTAL_MINTIME.
            TOTAL_AVERAGE = CATT-CONV_AVERAGE + TOTAL_AVERAGE.
            TOTAL_MAXTIME = CATT-CONV_MAXTIME + TOTAL_MAXTIME.


          ELSE.
            WRITE:/5  'X', 11 CATA-APPL , 17 CATA-SAPPL,
                   22 CATA-THST1,  28 ABLNR_HIDE, 43 CATT-VARNT,
                   49 CATG-KTEXT, 90 KEYTAB2-LANDK, 96 KEYTAB2-DEVCLASS,
                   104 CATG-SUCH1(04),
                   109 TEXT-309,
                   122 TEXT-309,
                   136 TEXT-309,
                   149 RESULT, 154 VAR_PRDAT, 165 VAR_PRSYS,
                   170 CATA-KONTK.

            HIDE: ABLNR_HIDE.
          ENDIF.


        ENDIF.

      ENDIF.

      FORMAT COLOR OFF.

      CATT-PRDAT = VAR_PRDAT.
      CATT-PRSYS = VAR_PRSYS.


      MOVE-CORRESPONDING CATG TO CATT.
      CATT-APPL   = CATA-APPL.
      CATT-SAPPL  = CATA-SAPPL.
      CATT-THST1  = CATA-THST1.
      CATT-ABLNR  = CATA-ABLNR.
      CATT-ERFAS  = CATA-ERFAS.
      CATT-AENDER = CATA-AENDER.
      CATT-KONTK  = CATA-KONTK.


      CATT-STATUS = 'X'.
      APPEND CATT.

      CLEAR CATT.
      CLEAR CATG.
      CLEAR CATW.
      CLEAR CATU.
    ENDLOOP.

*......................................................................*

    IF TIME EQ 'X'.

      CLEAR SY-LISEL.
      MOVE TEXT-310 TO SY-LISEL+48.
      CLEAR TIME_STRING.
      PERFORM CONV_TIME USING TOTAL_MINTIME TIME_STRING.
      MOVE TIME_STRING  TO SY-LISEL+108.
      CLEAR TIME_STRING.
      PERFORM CONV_TIME USING TOTAL_AVERAGE TIME_STRING.
      MOVE TIME_STRING  TO SY-LISEL+121.
      CLEAR TIME_STRING.
      PERFORM CONV_TIME USING TOTAL_MAXTIME TIME_STRING.
      MOVE TIME_STRING TO SY-LISEL+135.
      MOVE ' ' TO SY-LISEL+169.
      MODIFY LINE 3 OF PAGE 1.

    ENDIF.
  ENDIF.


*...........PF-Tastenbelegung..........................................*

*...........PF2:  bernahme in Massentest steuern (Ein/Aus).............*
AT PF02.

  CHECK ( SY-STARO NE '1' OR SY-CUROW NE '1' ) AND ( SY-CUROW NE '2' OR
        SY-STARO NE '1' ).
  IF TIME EQ 'X'.
    CHECK ( SY-STARO NE '1' OR SY-CUROW NE '3' ) AND ( SY-CUROW NE '4'
          OR SY-STARO NE '1' ).
  ENDIF.

  IF PRE_UCOMM NE SPACE.
    MESSAGE E053 WITH TEXT-320.
  ENDIF.

  LOOP AT CATT WHERE ABLNR EQ ABLNR_HIDE.
    IF CATT-STATUS EQ 'X'.
      CLEAR CATT-STATUS.               "Entfernen aus Korrektur
      MOVE CATT-STATUS TO SY-LISEL+4(1).
      SUMMARY.
      MODIFY LINE SY-LILLI OF CURRENT PAGE LINE FORMAT COLOR 6.
      FORMAT COLOR OFF.
      MODIFY CATT.

      IF TIME EQ 'X'.
        TOTAL_MINTIME = TOTAL_MINTIME - CATT-MINTIME.
        TOTAL_AVERAGE = TOTAL_AVERAGE - CATT-AVERAGE.
        TOTAL_MAXTIME = TOTAL_MAXTIME - CATT-MAXTIME.

        CLEAR SY-LISEL.
        MOVE TEXT-310 TO SY-LISEL+48.
        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING TOTAL_MINTIME TIME_STRING.
        MOVE TIME_STRING  TO SY-LISEL+108.
        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING TOTAL_AVERAGE TIME_STRING.
        MOVE TIME_STRING  TO SY-LISEL+121.
        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING TOTAL_MAXTIME TIME_STRING.
        MOVE TIME_STRING TO SY-LISEL+135.
        MOVE ' ' TO SY-LISEL+169.
        MODIFY LINE 3 OF PAGE 1.
      ENDIF.

    ELSE.
      CATT-STATUS = 'X'.               "Wiedereintragen in Korr.
      MOVE CATT-STATUS TO SY-LISEL+4(1).
      SUMMARY.
      MODIFY LINE SY-LILLI OF CURRENT PAGE LINE FORMAT COLOR 2.
      FORMAT COLOR OFF.
      MODIFY CATT.



      IF TIME EQ 'X'.
        TOTAL_MINTIME = TOTAL_MINTIME + CATT-CONV_MINTIME.
        TOTAL_AVERAGE = TOTAL_AVERAGE + CATT-CONV_AVERAGE.
        TOTAL_MAXTIME = TOTAL_MAXTIME + CATT-CONV_MAXTIME.

        CLEAR SY-LISEL.
        MOVE TEXT-310 TO SY-LISEL+48.
        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING TOTAL_MINTIME TIME_STRING.
        MOVE TIME_STRING  TO SY-LISEL+108.
        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING TOTAL_AVERAGE TIME_STRING.
        MOVE TIME_STRING  TO SY-LISEL+121.
        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING TOTAL_MAXTIME TIME_STRING.
        MOVE TIME_STRING TO SY-LISEL+135.
        MOVE ' ' TO SY-LISEL+169.
        MODIFY LINE 3 OF PAGE 1.
      ENDIF.

    ENDIF.
  ENDLOOP.

*...........PF8: Gew hlte Eintr ge in den Massentest stellen-> ausf hren

AT PF08.

  IF PRE_UCOMM NE SPACE.
    MESSAGE E053 WITH TEXT-320.
  ENDIF.

  LOOP AT CATT WHERE STATUS EQ 'X'.
    EXIT.
  ENDLOOP.

  IF SY-SUBRC > 0.                     "Keine Eintr ge vorhanden
    MESSAGE E130.
  ENDIF.

  LOOP AT CATT WHERE STATUS NE 'X'.
    LOOP AT KEYTAB2 WHERE ABLNR EQ CATT-ABLNR.
      LOOP AT KEYTAB1 WHERE ABLNR EQ CATT-ABLNR.
        DELETE KEYTAB1.
      ENDLOOP.
      DELETE KEYTAB2.
    ENDLOOP.
  ENDLOOP.

  IF FLAG = 'X'.

    IF BDCMODE = 'N'.
      INTR = 'X'.
    ELSE.
      INTR = SPACE.
    ENDIF.

    IF VAR_EXE EQ SPACE AND VAR_SEL EQ SPACE.  "Nur Defaultparametri.
      LOOP AT KEYTAB2.                 "abspielen
        MOVE KEYTAB2-ABLNR TO KEYTAB2-TFNAM.
        KEYTAB2-TFNAM+8(3) = '_00'.
        CLEAR KEYTAB2-ABLNR.
        MODIFY KEYTAB2.
      ENDLOOP.
    ENDIF.

    IF VARNTSEL NE SPACE.              " wird ggf.  berschrieben durch
      LOOP AT KEYTAB2.                 " spezielle Variante
        KEYTAB2-VARNT = VARNTSEL.
        MODIFY KEYTAB2.
      ENDLOOP.
    ENDIF.

    CALL FUNCTION 'CAT_START'
         EXPORTING
              INTR   = INTR
              KTXT   = KTEXT
              LMAX   = LMAX
              MODE   = BDCMODE
              PROT   = PPROT
              VORG   = VORG
         IMPORTING
              LVNR   = LVORN
         TABLES
              KEYTAB = KEYTAB2.

    SET PARAMETER ID 'SCV' FIELD LVORN.
    LEAVE.
  ENDIF.

*.....Blockanfang markieren.--> PF09...................................*

AT PF09.


  CHECK ( SY-STARO NE '1' OR SY-CUROW NE '1' ) AND ( SY-CUROW NE '2' OR
        SY-STARO NE '1' ).
  IF TIME EQ 'X'.
    CHECK ( SY-STARO NE '1' OR SY-CUROW NE '3' ) AND ( SY-CUROW NE '4'
          OR SY-STARO NE '1' ).
  ENDIF.

  IF PRE_UCOMM NE SPACE.
    MESSAGE E053 WITH TEXT-316.
  ENDIF.

  PRE_UCOMM = 'PF09'.

  LOOP AT CATT WHERE ABLNR EQ ABLNR_HIDE.

    ENTRY_INDEX = SY-TABIX.
    MODIFY LINE SY-LILLI OF CURRENT PAGE LINE FORMAT COLOR 4.
    FORMAT COLOR OFF.
    EXIT.
  ENDLOOP.

*.....Blockende markieren..--> PF06....................................*

AT PF06.

  CHECK ( SY-STARO NE '1' OR SY-CUROW NE '1' ) AND ( SY-CUROW NE '2' OR
        SY-STARO NE '1' ).
  IF TIME EQ 'X'.
    CHECK ( SY-STARO NE '1' OR SY-CUROW NE '3' ) AND ( SY-CUROW NE '4'
          OR SY-STARO NE '1' ).
  ENDIF.

  IF PRE_UCOMM EQ 'PF06'.
    MESSAGE E053 WITH TEXT-318.
  ENDIF.

  IF PRE_UCOMM NE 'PF09'.
    MESSAGE E053 WITH TEXT-317.
  ENDIF.

  PRE_UCOMM = 'PF06'.


  LOOP AT CATT WHERE ABLNR EQ ABLNR_HIDE.

    LEAVE_INDEX = SY-TABIX.
    EXIT.
  ENDLOOP.

  CLEAR CATT.
  CLEAR SY-LISEL.

  IF ENTRY_INDEX GT LEAVE_INDEX.
    DUMMY_INDEX = ENTRY_INDEX.
    ENTRY_INDEX = LEAVE_INDEX.
    LEAVE_INDEX = DUMMY_INDEX.
  ENDIF.

  LOOP AT CATT FROM ENTRY_INDEX TO LEAVE_INDEX.

    IF TIME EQ 'X'.
      SHIFT_TABIX = SY-TABIX + 4.
    ELSE.
      SHIFT_TABIX = SY-TABIX + 2.
    ENDIF.

*......Bearbeitung der Systemvariablen SY-LISEL........................*

    IF TIME NE 'X'.

      CLEAR SY-LISEL.
      SY-LISEL+4   = CATT-STATUS.
      SY-LISEL+10  = CATT-APPL.
      SY-LISEL+16  = CATT-SAPPL.
      SY-LISEL+21  = CATT-THST1.
      SY-LISEL+27  = CATT-ABLNR.
      SY-LISEL+42  = CATT-VARNT.
      SY-LISEL+48  = CATT-KTEXT.
      SY-LISEL+103(04) = CATT-SUCH1.
      SY-LISEL+124 = CATT-ERFAS.
      SY-LISEL+136 = CATT-AENDER.
      SY-LISEL+148 = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164 = CATT-PRSYS.
      SY-LISEL+169 = CATT-KONTK.

    ELSE.
      CLEAR SY-LISEL.

      SY-LISEL+4       = CATT-STATUS.
      SY-LISEL+10      = CATT-APPL.
      SY-LISEL+16      = CATT-SAPPL.
      SY-LISEL+21      = CATT-THST1.
      SY-LISEL+27      = CATT-ABLNR.
      SY-LISEL+42      = CATT-VARNT.
      SY-LISEL+48      = CATT-KTEXT.
      SY-LISEL+103(04)  = CATT-SUCH1.

      IF CATT-RC EQ 0.

        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MINTIME TIME_STRING.
        SY-LISEL+108     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_AVERAGE TIME_STRING.
        SY-LISEL+121     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MAXTIME TIME_STRING.
        SY-LISEL+135     = TIME_STRING.

      ELSE.
        SY-LISEL+108     = TEXT-309.
        SY-LISEL+121     = TEXT-309.
        SY-LISEL+135     = TEXT-309.
      ENDIF.

      SY-LISEL+148     = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164     = CATT-PRSYS.
      SY-LISEL+169     = CATT-KONTK.

    ENDIF.

*.....Block einf rben..................................................*

    MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 4.
    FORMAT COLOR OFF.

  ENDLOOP.

*.....Block  bernehmen...--> PF16......................................*

AT PF16.

  IF PRE_UCOMM NE 'PF06'.
    MESSAGE E053 WITH TEXT-319.
  ENDIF.

  CLEAR PRE_UCOMM.

  LOOP AT CATT FROM ENTRY_INDEX TO LEAVE_INDEX.

    IF TIME EQ 'X'.
      SHIFT_TABIX = SY-TABIX + 4.
    ELSE.
      SHIFT_TABIX = SY-TABIX + 2.
    ENDIF.

    IF TIME EQ 'X' AND CATT-STATUS NE 'X'.
      TOTAL_MINTIME = TOTAL_MINTIME + CATT-MINTIME.
      TOTAL_AVERAGE = TOTAL_AVERAGE + CATT-AVERAGE.
      TOTAL_MAXTIME = TOTAL_MAXTIME + CATT-MAXTIME.
    ENDIF.

    CATT-STATUS = 'X'.
    MODIFY CATT.
    ABLNR_HIDE = CATT-ABLNR.
    HIDE: ABLNR_HIDE.
*......Bearbeitung der Systemvariablen SY-LISEL........................*

    IF TIME NE 'X'.

      CLEAR SY-LISEL.
      SY-LISEL+4   = CATT-STATUS.
      SY-LISEL+10  = CATT-APPL.
      SY-LISEL+16  = CATT-SAPPL.
      SY-LISEL+21  = CATT-THST1.
      SY-LISEL+27  = CATT-ABLNR.
      SY-LISEL+42  = CATT-VARNT.
      SY-LISEL+48  = CATT-KTEXT.
      SY-LISEL+103(04) = CATT-SUCH1.
      SY-LISEL+124 = CATT-ERFAS.
      SY-LISEL+136 = CATT-AENDER.
      SY-LISEL+148 = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164 = CATT-PRSYS.
      SY-LISEL+169 = CATT-KONTK.

    ELSE.
      CLEAR SY-LISEL.

      SY-LISEL+4       = CATT-STATUS.
      SY-LISEL+10      = CATT-APPL.
      SY-LISEL+16      = CATT-SAPPL.
      SY-LISEL+21      = CATT-THST1.
      SY-LISEL+27      = CATT-ABLNR.
      SY-LISEL+42      = CATT-VARNT.
      SY-LISEL+48      = CATT-KTEXT.
      SY-LISEL+103(04) = CATT-SUCH1.

      IF CATT-RC EQ 0.

        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MINTIME TIME_STRING.
        SY-LISEL+108     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_AVERAGE TIME_STRING.
        SY-LISEL+121     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MAXTIME TIME_STRING.
        SY-LISEL+135     = TIME_STRING.

      ELSE.
        SY-LISEL+108     = TEXT-309.
        SY-LISEL+121     = TEXT-309.
        SY-LISEL+135     = TEXT-309.
      ENDIF.

      SY-LISEL+148     = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164     = CATT-PRSYS.
      SY-LISEL+169     = CATT-KONTK.

    ENDIF.

*.....Block einf rben..................................................*

    MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 2.
    FORMAT COLOR OFF.

  ENDLOOP.

  CLEAR DUMMY_INDEX.
  CLEAR ENTRY_INDEX.
  CLEAR LEAVE_INDEX.


  IF TIME EQ 'X'.

    CLEAR SY-LISEL.
    MOVE TEXT-310 TO SY-LISEL+48.
    CLEAR TIME_STRING.
    PERFORM CONV_TIME USING TOTAL_MINTIME TIME_STRING.
    MOVE TIME_STRING  TO SY-LISEL+108.
    CLEAR TIME_STRING.
    PERFORM CONV_TIME USING TOTAL_AVERAGE TIME_STRING.
    MOVE TIME_STRING  TO SY-LISEL+121.
    CLEAR TIME_STRING.
    PERFORM CONV_TIME USING TOTAL_MAXTIME TIME_STRING.
    MOVE TIME_STRING TO SY-LISEL+135.
    MOVE ' ' TO SY-LISEL+169.
    MODIFY LINE 3 OF PAGE 1.

  ENDIF.

*.....Block nicht  bernehmen..--> PF17.................................*

AT PF17.

  IF PRE_UCOMM NE 'PF06'.
    MESSAGE E053 WITH TEXT-319.
  ENDIF.

  CLEAR PRE_UCOMM.

  LOOP AT CATT FROM ENTRY_INDEX TO LEAVE_INDEX.

    IF TIME EQ 'X'.
      SHIFT_TABIX = SY-TABIX + 4.
    ELSE.
      SHIFT_TABIX = SY-TABIX + 2.
    ENDIF.

    IF TIME EQ 'X' AND CATT-STATUS EQ 'X'.
      TOTAL_MINTIME = TOTAL_MINTIME - CATT-MINTIME.
      TOTAL_AVERAGE = TOTAL_AVERAGE - CATT-AVERAGE.
      TOTAL_MAXTIME = TOTAL_MAXTIME - CATT-MAXTIME.
    ENDIF.

    CLEAR CATT-STATUS.
    MODIFY CATT.
    ABLNR_HIDE = CATT-ABLNR.
    HIDE: ABLNR_HIDE.

*......Bearbeitung der Systemvariablen SY-LISEL........................*

    IF TIME NE 'X'.

      CLEAR SY-LISEL.
      SY-LISEL+4   = CATT-STATUS.
      SY-LISEL+10  = CATT-APPL.
      SY-LISEL+16  = CATT-SAPPL.
      SY-LISEL+21  = CATT-THST1.
      SY-LISEL+27  = CATT-ABLNR.
      SY-LISEL+42  = CATT-VARNT.
      SY-LISEL+48  = CATT-KTEXT.
      SY-LISEL+103(04) = CATT-SUCH1.
      SY-LISEL+124 = CATT-ERFAS.
      SY-LISEL+136 = CATT-AENDER.
      SY-LISEL+148 = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164 = CATT-PRSYS.
      SY-LISEL+169 = CATT-KONTK.

    ELSE.
      CLEAR SY-LISEL.

      SY-LISEL+4       = CATT-STATUS.
      SY-LISEL+10      = CATT-APPL.
      SY-LISEL+16      = CATT-SAPPL.
      SY-LISEL+21      = CATT-THST1.
      SY-LISEL+27      = CATT-ABLNR.
      SY-LISEL+42      = CATT-VARNT.
      SY-LISEL+48      = CATT-KTEXT.
      SY-LISEL+103(04) = CATT-SUCH1.

      IF CATT-RC EQ 0.

        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MINTIME TIME_STRING.
        SY-LISEL+108     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_AVERAGE TIME_STRING.
        SY-LISEL+121     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MAXTIME TIME_STRING.
        SY-LISEL+135     = TIME_STRING.

      ELSE.

        SY-LISEL+108     = TEXT-309.
        SY-LISEL+121     = TEXT-309.
        SY-LISEL+135     = TEXT-309.
      ENDIF.

      SY-LISEL+148       = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164     = CATT-PRSYS.
      SY-LISEL+169     = CATT-KONTK.

    ENDIF.

*.....Block einf rben..................................................*

    MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 6.
    FORMAT COLOR OFF.

  ENDLOOP.

  CLEAR DUMMY_INDEX.
  CLEAR ENTRY_INDEX.
  CLEAR LEAVE_INDEX.

  IF TIME EQ 'X'.

    CLEAR SY-LISEL.
    MOVE TEXT-310 TO SY-LISEL+48.
    CLEAR TIME_STRING.
    PERFORM CONV_TIME USING TOTAL_MINTIME TIME_STRING.
    MOVE TIME_STRING  TO SY-LISEL+108.
    CLEAR TIME_STRING.
    PERFORM CONV_TIME USING TOTAL_AVERAGE TIME_STRING.
    MOVE TIME_STRING  TO SY-LISEL+121.
    CLEAR TIME_STRING.
    PERFORM CONV_TIME USING TOTAL_MAXTIME TIME_STRING.
    MOVE TIME_STRING TO SY-LISEL+135.
    MOVE ' ' TO SY-LISEL+169.
    MODIFY LINE 3 OF PAGE 1.

  ENDIF.


*......Blockkommandos r cksetzen..--> PF05.............................*

AT PF05.

*.... 1. Fall: Nur der Blockanfang wurde markiert .....................*
*..............nur der Blockanfang wird zur ckgesetzt..................*

  IF PRE_UCOMM EQ 'PF09'.

    LOOP AT CATT FROM ENTRY_INDEX TO ENTRY_INDEX.

      ABLNR_HIDE = CATT-ABLNR.

      IF TIME NE 'X'.

        CLEAR SY-LISEL.
        SY-LISEL+4   = CATT-STATUS.
        SY-LISEL+10  = CATT-APPL.
        SY-LISEL+16  = CATT-SAPPL.
        SY-LISEL+21  = CATT-THST1.
        SY-LISEL+27  = CATT-ABLNR.
        SY-LISEL+42  = CATT-VARNT.
        SY-LISEL+48  = CATT-KTEXT.
        SY-LISEL+103 = CATT-SUCH1.
        SY-LISEL+124 = CATT-ERFAS.
        SY-LISEL+136 = CATT-AENDER.
        SY-LISEL+148 = CATT-RESULT.
        IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
          WRITE CATT-PRDAT TO SY-LISEL+153.
        ENDIF.
        SY-LISEL+164 = CATT-PRSYS.
        SY-LISEL+169 = CATT-KONTK.

      ELSE.
        CLEAR SY-LISEL.

        SY-LISEL+4       = CATT-STATUS.
        SY-LISEL+10      = CATT-APPL.
        SY-LISEL+16      = CATT-SAPPL.
        SY-LISEL+21      = CATT-THST1.
        SY-LISEL+27      = CATT-ABLNR.
        SY-LISEL+42      = CATT-VARNT.
        SY-LISEL+48      = CATT-KTEXT.
        SY-LISEL+103(04) = CATT-SUCH1.

        IF CATT-RC EQ 0.

          CLEAR TIME_STRING.
          PERFORM CONV_TIME USING CATT-CONV_MINTIME TIME_STRING.
          SY-LISEL+108     = TIME_STRING.
          PERFORM CONV_TIME USING CATT-CONV_AVERAGE TIME_STRING.
          SY-LISEL+121     = TIME_STRING.
          PERFORM CONV_TIME USING CATT-CONV_MAXTIME TIME_STRING.
          SY-LISEL+135     = TIME_STRING.

        ELSE.

          SY-LISEL+108     = TEXT-309.
          SY-LISEL+121     = TEXT-309.
          SY-LISEL+135     = TEXT-309.
        ENDIF.

        SY-LISEL+148     = CATT-RESULT.
        IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
          WRITE CATT-PRDAT TO SY-LISEL+153.
        ENDIF.
        SY-LISEL+164     = CATT-PRSYS.
        SY-LISEL+169     = CATT-KONTK.

      ENDIF.
      EXIT.
    ENDLOOP.

    IF TIME EQ 'X'.

      SHIFT_TABIX = ENTRY_INDEX + 4.

    ELSE.

      SHIFT_TABIX = ENTRY_INDEX + 2.

    ENDIF.

    IF CATT-STATUS EQ 'X'.

      MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 2.
      FORMAT COLOR OFF.
    ELSE.

      MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 6.
      FORMAT COLOR OFF.

    ENDIF.

    CLEAR ENTRY_INDEX.
    CLEAR PRE_UCOMM.

  ENDIF.                               "Nur Blockanfang zur cksetzen

*...2.Fall: Ein Block wurde markiert..................................*
*...........Die Blockmarkierung wird aufgel st........................*


  IF PRE_UCOMM EQ 'PF06'.

    CLEAR PRE_UCOMM.

    LOOP AT CATT FROM ENTRY_INDEX TO LEAVE_INDEX.

      IF TIME EQ 'X'.
        SHIFT_TABIX = SY-TABIX + 4.
      ELSE.
        SHIFT_TABIX = SY-TABIX + 2.
      ENDIF.

      ABLNR_HIDE = CATT-ABLNR.
      HIDE: ABLNR_HIDE.
*......Bearbeitung der Systemvariablen SY-LISEL........................*

      IF TIME NE 'X'.

        CLEAR SY-LISEL.
        SY-LISEL+4   = CATT-STATUS.
        SY-LISEL+10  = CATT-APPL.
        SY-LISEL+16  = CATT-SAPPL.
        SY-LISEL+21  = CATT-THST1.
        SY-LISEL+27  = CATT-ABLNR.
        SY-LISEL+42  = CATT-VARNT.
        SY-LISEL+48  = CATT-KTEXT.
        SY-LISEL+103 = CATT-SUCH1.
        SY-LISEL+124 = CATT-ERFAS.
        SY-LISEL+136 = CATT-AENDER.
        SY-LISEL+148 = CATT-RESULT.
        IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
          WRITE CATT-PRDAT TO SY-LISEL+153.
        ENDIF.
        SY-LISEL+164 = CATT-PRSYS.
        SY-LISEL+169 = CATT-KONTK.

      ELSE.
        CLEAR SY-LISEL.

        SY-LISEL+4       = CATT-STATUS.
        SY-LISEL+10      = CATT-APPL.
        SY-LISEL+16      = CATT-SAPPL.
        SY-LISEL+21      = CATT-THST1.
        SY-LISEL+27      = CATT-ABLNR.
        SY-LISEL+42      = CATT-VARNT.
        SY-LISEL+48      = CATT-KTEXT.
        SY-LISEL+103(04) = CATT-SUCH1.

        IF CATT-RC EQ 0.

          CLEAR TIME_STRING.
          PERFORM CONV_TIME USING CATT-CONV_MINTIME TIME_STRING.
          SY-LISEL+108     = TIME_STRING.
          PERFORM CONV_TIME USING CATT-CONV_AVERAGE TIME_STRING.
          SY-LISEL+121     = TIME_STRING.
          PERFORM CONV_TIME USING CATT-CONV_MAXTIME TIME_STRING.
          SY-LISEL+135     = TIME_STRING.

        ELSE.
          SY-LISEL+108     = TEXT-309.
          SY-LISEL+121     = TEXT-309.
          SY-LISEL+135     = TEXT-309.
        ENDIF.

        SY-LISEL+148     = CATT-RESULT.
        IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
          WRITE CATT-PRDAT TO SY-LISEL+153.
        ENDIF.
        SY-LISEL+164     = CATT-PRSYS.
        SY-LISEL+169     = CATT-KONTK.

      ENDIF.

*.....Farbr cksetzung..................................................*

      IF CATT-STATUS EQ 'X'.

        MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 2.
        FORMAT COLOR OFF.
      ELSE.

        MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 6.
        FORMAT COLOR OFF.

      ENDIF.

    ENDLOOP.

    CLEAR DUMMY_INDEX.
    CLEAR ENTRY_INDEX.
    CLEAR LEAVE_INDEX.
  ENDIF.

*.........Block verschieben vor ...   .................................*

AT PF18.

  IF PRE_UCOMM NE 'PF06'.
    MESSAGE E053 WITH TEXT-319.
  ENDIF.

*........Pr fung: Block mu  in sich  berall das gleiche................*
*................ Kontextkennzeichen haben.............................*

  CLEAR COMP_KONTK.

  LOOP AT CATT FROM ENTRY_INDEX TO LEAVE_INDEX.

    IF SY-TABIX EQ ENTRY_INDEX.
      COMP_KONTK = CATT-KONTK.
    ENDIF.

    IF COMP_KONTK NE CATT-KONTK.
      MESSAGE E053 WITH TEXT-321.
    ENDIF.

  ENDLOOP.

*...Nur Verschiebung innerhalb eines Bereiches mit gleichem Kontextkz..*

  IF TIME EQ 'X'.

    SY-LILLI = SY-LILLI - 4.

  ELSE.

    SY-LILLI = SY-LILLI - 2.

  ENDIF.

*........Pr fung: Keine Verschiebung innerhalb des Blocks..............*


  IF ENTRY_INDEX LE SY-LILLI AND  LEAVE_INDEX GE SY-LILLI.
    MESSAGE E053 WITH TEXT-322.
  ENDIF.

*........Pr fung: Verschiebung nur in einem Bereich mit gleichem.......*
*........Kontextkennzeichen/Rang.......................................*


  IF SY-LILLI LE ENTRY_INDEX.

    LOOP AT CATT FROM SY-LILLI TO SY-LILLI.
      IF CATT-KONTK NE COMP_KONTK.
        MESSAGE E053 WITH TEXT-321.
      ENDIF.
      EXIT.
    ENDLOOP.

  ELSE.

    SY-LILLI = SY-LILLI - 1.
    LOOP AT CATT FROM SY-LILLI TO SY-LILLI.
      IF CATT-KONTK NE COMP_KONTK.
        MESSAGE E053 WITH TEXT-321.
      ENDIF.
      SY-LILLI = SY-LILLI + 1.
      EXIT.
    ENDLOOP.

  ENDIF.

*...1. Fall: Block wird nach vorne verlagert...........................*


  IF SY-LILLI LT LEAVE_INDEX.

    SY-LILLI = SY-LILLI - 1.

    CLEAR CATT.
    LOOP AT CATT TO SY-LILLI.
      MOVE-CORRESPONDING CATT TO SAVE_BL.
      APPEND SAVE_BL.
      CLEAR CATT.
    ENDLOOP.

    LOOP AT CATT FROM ENTRY_INDEX TO LEAVE_INDEX.
*     CATT-STATUS = 'B'.
      MOVE-CORRESPONDING CATT TO SAVE_BL.
      APPEND SAVE_BL.
      CLEAR CATT.
    ENDLOOP.

    SY-LILLI = SY-LILLI + 1.
    ENTRY_INDEX = ENTRY_INDEX - 1.

    LOOP AT CATT FROM SY-LILLI TO ENTRY_INDEX.
      MOVE-CORRESPONDING CATT TO SAVE_BL.
      APPEND SAVE_BL.
      CLEAR CATT.
    ENDLOOP.

    LEAVE_INDEX = LEAVE_INDEX + 1.
    LOOP AT CATT FROM LEAVE_INDEX.
      MOVE-CORRESPONDING CATT TO SAVE_BL.
      APPEND SAVE_BL.
      CLEAR CATT.
    ENDLOOP.

    ENTRY_INDEX = ENTRY_INDEX + 1.
    LEAVE_INDEX = LEAVE_INDEX - 1.

  ELSE.

    ENTRY_INDEX = ENTRY_INDEX - 1.
    LEAVE_INDEX = LEAVE_INDEX + 1.
    SY-LILLI    = SY-LILLI - 1.
    CLEAR CATT.

    LOOP AT CATT TO ENTRY_INDEX.
      MOVE-CORRESPONDING CATT TO SAVE_BL.
      APPEND SAVE_BL.
      CLEAR CATT.
    ENDLOOP.

    IF LEAVE_INDEX LE SY-LILLI.
      LOOP AT CATT FROM LEAVE_INDEX TO SY-LILLI.
        MOVE-CORRESPONDING CATT TO SAVE_BL.
        APPEND SAVE_BL.
        CLEAR CATT.
      ENDLOOP.
    ENDIF.


    ENTRY_INDEX = ENTRY_INDEX + 1.
    LEAVE_INDEX = LEAVE_INDEX - 1.
    SY-LILLI    = SY-LILLI + 1.

    LOOP AT CATT FROM ENTRY_INDEX TO LEAVE_INDEX.
      MOVE-CORRESPONDING CATT TO SAVE_BL.
      APPEND SAVE_BL.
      CLEAR CATT.
    ENDLOOP.

    LOOP AT CATT FROM SY-LILLI.
      MOVE-CORRESPONDING CATT TO SAVE_BL.
      APPEND SAVE_BL.
      CLEAR CATT.
    ENDLOOP.

  ENDIF.
*......................................................................*
  CLEAR CATT.
  REFRESH CATT.

  LOOP AT SAVE_BL.
    MOVE-CORRESPONDING SAVE_BL TO CATT.
    APPEND CATT.

    ABLNR_HIDE = CATT-ABLNR.
    HIDE: ABLNR_HIDE.

    IF TIME EQ 'X'.
      SHIFT_TABIX = SY-TABIX + 4.
    ELSE.
      SHIFT_TABIX = SY-TABIX + 2.
    ENDIF.

*......Bearbeitung der Systemvariablen SY-LISEL........................*

    IF TIME NE 'X'.

      CLEAR SY-LISEL.
      SY-LISEL+4   = CATT-STATUS.
      SY-LISEL+10  = CATT-APPL.
      SY-LISEL+16  = CATT-SAPPL.
      SY-LISEL+21  = CATT-THST1.
      SY-LISEL+27  = CATT-ABLNR.
      SY-LISEL+42  = CATT-VARNT.
      SY-LISEL+48  = CATT-KTEXT.
      SY-LISEL+103 = CATT-SUCH1.
      SY-LISEL+124 = CATT-ERFAS.
      SY-LISEL+136 = CATT-AENDER.
      SY-LISEL+148 = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164 = CATT-PRSYS.
      SY-LISEL+169 = CATT-KONTK.

    ELSE.
      CLEAR SY-LISEL.

      SY-LISEL+4       = CATT-STATUS.
      SY-LISEL+10      = CATT-APPL.
      SY-LISEL+16      = CATT-SAPPL.
      SY-LISEL+21      = CATT-THST1.
      SY-LISEL+27      = CATT-ABLNR.
      SY-LISEL+42      = CATT-VARNT.
      SY-LISEL+48      = CATT-KTEXT.
      SY-LISEL+103(04) = CATT-SUCH1.

      IF CATT-RC EQ 0.

        CLEAR TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MINTIME TIME_STRING.
        SY-LISEL+108     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_AVERAGE TIME_STRING.
        SY-LISEL+121     = TIME_STRING.
        PERFORM CONV_TIME USING CATT-CONV_MAXTIME TIME_STRING.
        SY-LISEL+135     = TIME_STRING.

      ELSE.
        SY-LISEL+108     = TEXT-309.
        SY-LISEL+121     = TEXT-309.
        SY-LISEL+135     = TEXT-309.
      ENDIF.

      SY-LISEL+148     = CATT-RESULT.
      IF CATT-PRDAT NE SPACE AND CATT-PRDAT NE '00000000'.
        WRITE CATT-PRDAT TO SY-LISEL+153.
      ENDIF.
      SY-LISEL+164     = CATT-PRSYS.
      SY-LISEL+169     = CATT-KONTK.

    ENDIF.

*.....Farbr cksetzung..................................................*

    IF CATT-STATUS EQ 'X'.

      MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 2.
      FORMAT COLOR OFF.

    ELSE.

      MODIFY LINE SHIFT_TABIX OF CURRENT PAGE LINE FORMAT COLOR 6.
      FORMAT COLOR OFF.

    ENDIF.

  ENDLOOP.

  CLEAR DUMMY_INDEX.
  CLEAR ENTRY_INDEX.
  CLEAR LEAVE_INDEX.
  CLEAR PRE_UCOMM.


  CLEAR SAVE_BL.
  REFRESH SAVE_BL.
*......................................................................*
*       FORM CHOOSE_CATT                                              *
*---------------------------------------------------------------------*
*       Choose CATT's                                                 *
*---------------------------------------------------------------------*
FORM CHOOSE_CATT.
  CHECK: APPL, SUBA, KOMP, MUSER.
  CHECK CATA-ABLNR+3(5) <> '00000'.
  CHECK CATA-MODEL = SPACE.
  CHECK CATA-INAKT NE 'X'.
  CHECK CATA-ATYP  EQ 'C' OR CATA-ATYP EQ SPACE.

*..Variantenpr fung auf bestimmte Variante.............................*

  IF VARNTSEL NE SPACE.
    SELECT * FROM CATU WHERE ABLNR EQ CATA-ABLNR
                       AND   VARNT EQ VARNTSEL
                       AND   INAKT NE 'X'.
    ENDSELECT.
    CHECK SY-SUBRC EQ 0.
  ENDIF.
*...Rangfolgesteuerung.................................................*

  IF NO_VORSP EQ 'X'.
    CHECK CATA-ABKON NE 'X' AND CATA-KONTK EQ SPACE.
  ENDIF.

  IF SE_VORSP EQ 'X'.
    CHECK CATA-ABKON EQ 'X' AND CATA-KONTK LE 4.
  ENDIF.

  IF SE_NASP  EQ 'X'.
    CHECK CATA-ABKON EQ 'X' AND CATA-KONTK GE 6.
  ENDIF.

  KEYTAB-ABLNR = CATA-ABLNR.
  KEYTAB-LANDK = CATA-LANDK.


  IF FLAG = SPACE.
    FLAG = 'X'.
    KEYTAB-PAR01 = &P01.
    KEYTAB-PAR02 = &P02.
    KEYTAB-PAR03 = &P03.
    KEYTAB-PAR04 = &P04.
    KEYTAB-PAR05 = &P05.
    KEYTAB-PAR06 = &P06.
    KEYTAB-PAR07 = &P07.
    KEYTAB-PAR08 = &P08.
    KEYTAB-PAR09 = &P09.
    KEYTAB-PAR10 = &P10.
    KEYTAB-PAR11 = &P11.
    KEYTAB-PAR12 = &P12.
    KEYTAB-PAR13 = &P13.
    KEYTAB-PAR14 = &P14.
    KEYTAB-PAR15 = &P15.
    KEYTAB-PAR16 = &P16.
    KEYTAB-PAR17 = &P17.
    KEYTAB-PAR18 = &P18.
    KEYTAB-PAR19 = &P19.
    KEYTAB-PAR20 = &P20.
    KEYTAB-PAR21 = &P21.
    KEYTAB-PAR22 = &P22.
    KEYTAB-PAR23 = &P23.
    KEYTAB-PAR24 = &P24.
    KEYTAB-PAR25 = &P25.
    KEYTAB-PAR26 = &P26.
    KEYTAB-PAR27 = &P27.
    KEYTAB-PAR28 = &P28.
    KEYTAB-PAR29 = &P29.
    KEYTAB-PAR30 = &P30.

  ENDIF.

  APPEND KEYTAB.


ENDFORM.



*---------------------------------------------------------------------*
*       FORM FINE_SELECTION                                           *
*---------------------------------------------------------------------*
*       Selektieren der CATA                                          *
*---------------------------------------------------------------------*
FORM FINE_SELECTION.

  CLEAR RESULT.

  PERFORM FIND_CHECK_SIGN.

  CASE VAR_PRKNZ.

    WHEN  '1'.
      RESULT = 'PASS'.

    WHEN  '0'.
      RESULT = 'FAIL'.

    WHEN OTHERS.

      CLEAR RESULT.

  ENDCASE.

  IF ( RESULT EQ SUCH5(4) OR SUCH5(4) EQ '*' )  OR
     ( RESULT NE SPACE AND SUCH5(4) EQ 'PAFA').

    IF ( DATE LE VAR_PRDAT AND DATE1 GE VAR_PRDAT )
       OR SUCH5(4) EQ '*' OR SUCH5(4) EQ 'UNCH'.

      PERFORM CHOOSE_CATT.
    ENDIF.

  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM ROUGH_SELECTION                                          *
*---------------------------------------------------------------------*
*       Grobe Selektion                                               *
*---------------------------------------------------------------------*
FORM ROUGH_SELECTION.

  CASE USER.

    WHEN SPACE.

      PERFORM FINE_SELECTION.

    WHEN OTHERS.

      IF CATA-ERFAS EQ USER OR CATA-AENDER EQ USER.

        PERFORM FINE_SELECTION.

      ENDIF.

  ENDCASE.


ENDFORM.

*----------------------------------------------------------------------*
*        FORM FIND_CHECK_SIGN                                          *
*----------------------------------------------------------------------*
*        Determining Check-sign among variants:                        *
*        VAR_PRKNZ, VAR_PRDAT, VAR_PRSYS                               *
*----------------------------------------------------------------------*
FORM FIND_CHECK_SIGN.

  CLEAR CATW.
  CLEAR PASS_FLAG.
  CLEAR FAIL_FLAG.
  CLEAR UNCHECKED_FLAG.
  CLEAR VAR_CATU.
  REFRESH VAR_CATU.
  CLEAR VAR_PRKNZ.
  CLEAR VAR_PRDAT.
  CLEAR VAR_PRSYS.
  CLEAR CATT-VARNT.

*.........Gibt es aktive Varianten in der CATU?........................*

  VAR_CATU-ABLNR = CATA-ABLNR.
  VAR_CATU-VARNT = '00'.
  APPEND VAR_CATU.

  SELECT * FROM CATU WHERE ABLNR EQ CATA-ABLNR
                     AND   INAKT NE 'X'.

    VAR_CATU-ABLNR = CATU-ABLNR.
    VAR_CATU-VARNT = CATU-VARNT.
    COLLECT VAR_CATU.
  ENDSELECT.

*......................................................................*
  IF SY-SUBRC EQ 0.                    " Aktive Varianten vorhanden"

    DESCRIBE TABLE VAR_CATU LINES ANZAHL_VAR.
    ANZAHL_VAR = ANZAHL_VAR - 1.
    CATT-VARNT = ANZAHL_VAR.

    LOOP AT VAR_CATU.

*.Gibt es zu den aktiven CATU-Varianten Variantenpr fkennzeichen?......*

      SELECT SINGLE * FROM CATW WHERE ABLNR EQ CATA-ABLNR
                                AND   VARNT EQ VAR_CATU-VARNT
                                AND   ASPRA EQ SY-LANGU.

      IF SY-SUBRC EQ 0.

        IF CATW-PRKNZ = '1'.
          PASS_FLAG  = 'X'.
        ELSE.
          FAIL_FLAG  = 'X'.
        ENDIF.

        VAR_CATU-PRKNZ = CATW-PRKNZ.
        VAR_CATU-PRDAT = CATW-PRDAT.
        VAR_CATU-PRSYS = CATW-PRSYS.
        MODIFY VAR_CATU.

      ELSE.
        UNCHECKED_FLAG = 'X'.
      ENDIF.
    ENDLOOP.

*.......Globales Pr fkennzeichen kann nach ENDLOOP vergeben werden.....*
* Existiert eine ungepr fte aktive Variante --> Ungepr ft
* sonst, falls eine Variante fehlerhaft ist --> FAIL
* falls alle Variante erfolgreich sind      --> PASS

    IF UNCHECKED_FLAG = 'X'.
      CLEAR VAR_PRDAT.                 "Kein Pr fkennzeichen
      CLEAR VAR_PRKNZ.                 "Kein Pr fkennzeichendatum
      CLEAR VAR_PRSYS.                 "Kein Pr fsystem

    ELSEIF FAIL_FLAG = 'X'.            "FAIL
      VAR_PRKNZ = '0'.
      VAR_PRDAT = '99999999'.          "Gesucht:  ltestes FAIL-Datum
      LOOP AT VAR_CATU WHERE PRKNZ EQ '0'.
        IF VAR_CATU-PRDAT LE VAR_PRDAT.
          VAR_PRDAT = VAR_CATU-PRDAT.
          VAR_PRSYS = VAR_CATU-PRSYS.
        ENDIF.
      ENDLOOP.

    ELSEIF PASS_FLAG = 'X'.            "PASS
      VAR_PRKNZ = '1'.
      VAR_PRDAT = '99999999'.          "Gesucht:  ltestes PASS-Datum
      LOOP AT VAR_CATU WHERE PRKNZ EQ '1'.
        IF VAR_CATU-PRDAT LE VAR_PRDAT.
          VAR_PRDAT = VAR_CATU-PRDAT.
          VAR_PRSYS = VAR_CATU-PRSYS.
        ENDIF.
      ENDLOOP.
    ENDIF.

*..Falls Varianten vorhanden waren, so ist jetzt PRKNZ und PRDAT ......*
*..und PRSYS bestimmt..................................................*



*......................................................................*

  ELSE.                  "Keine aktiven Varianten vorhanden

    SELECT SINGLE * FROM CATW WHERE ABLNR EQ CATA-ABLNR
                              AND   VARNT EQ '00'
                              AND   ASPRA EQ SY-LANGU.

    IF SY-SUBRC EQ 0.                  "Eintrag in CATW vorhanden

      VAR_PRKNZ = CATW-PRKNZ.
      VAR_PRDAT = CATW-PRDAT.
      VAR_PRSYS = CATW-PRSYS.

    ELSE.                              "Kein Eintrag in CATW vorhanden
      CLEAR VAR_PRKNZ.
      CLEAR VAR_PRDAT.
      CLEAR VAR_PRSYS.
    ENDIF.

  ENDIF.

  IF CHE_VAR NE 'X'.       "Statistik ohne Variantenpr fkennzeichen

    SELECT SINGLE * FROM CATW WHERE ABLNR EQ CATA-ABLNR
                              AND   VARNT EQ '00'
                              AND   ASPRA EQ SY-LANGU.

    IF SY-SUBRC EQ 0.                  "Eintrag in CATW vorhanden

      VAR_PRKNZ = CATW-PRKNZ.
      VAR_PRDAT = CATW-PRDAT.
      VAR_PRSYS = CATW-PRSYS.

    ELSE.                              "Kein Eintrag in CATW vorhanden
      CLEAR VAR_PRKNZ.
      CLEAR VAR_PRDAT.
      CLEAR VAR_PRSYS.
    ENDIF.

  ENDIF.
*Globales Pr fkennzeichen mit Pr fdatum und Pr fsystem ist festgelegt..*

  CLEAR UNCHECKED_FLAG.
  CLEAR FAIL_FLAG.
  CLEAR PASS_FLAG.


ENDFORM.

*---------------------------------------------------------------------*
*       FORM TIME_SEARCH                                              *
*---------------------------------------------------------------------*
*       Determining mintime, average time and maxtime                 *
*---------------------------------------------------------------------*
*  -->  T_CATL                                                        *
*  -->  T_ABLNR                                                       *
*  -->  T_MINTIME                                                     *
*  -->  T_AVERAGE                                                     *
*  -->  T_MAXTIME                                                     *
*  -->  T_CONV_MINTIME                                                *
*  -->  T_CONV_AVERAGE                                                *
*  -->  T_CONV_MAXTIME                                                *
*---------------------------------------------------------------------*
FORM TIME_SEARCH   USING T_ABLNR T_MINTIME T_AVERAGE T_MAXTIME
                         T_CONV_MINTIME T_CONV_AVERAGE
                         T_CONV_MAXTIME T_RC.

  DATA: LEN TYPE I.                    "Anzahl der Laufzeitauswertungen

  DATA: BEGIN OF T_CATT OCCURS 100,
          TIME(8) TYPE C,
          END OF T_CATT.

  DATA: T_CONV_MIN LIKE SY-UZEIT,
        T_CONV_AV  LIKE SY-UZEIT,
        T_CONV_MAX LIKE SY-UZEIT.


  DATA: T_LVORN LIKE CATL-LVORN,
        T_LABLN LIKE CATL-LABLN,
        T_EZEIT LIKE CATL-EZEIT.


  CLEAR T_RC.
  CLEAR T_LVORN.
  CLEAR T_LABLN.
  CLEAR T_EZEIT.
  CLEAR T_CATT.
  REFRESH T_CATT.

  LOOP AT H_CATL WHERE ABLNR EQ T_ABLNR.
    CHECK H_CATL-EZEIT NE '00000000'.

    IF H_CATL-LABLN NE '0001'.

      T_LVORN = H_CATL-LVORN.
      T_LABLN = H_CATL-LABLN - 1.

  SELECT SINGLE * FROM CATL WHERE LVORN EQ T_LVORN AND LABLN EQ T_LABLN.

      CHECK CATL-EZEIT NE '00000000'.
      T_CATT-TIME = H_CATL-EZEIT - CATL-EZEIT.
      APPEND T_CATT.

    ELSE.

      SELECT SINGLE * FROM CATK WHERE LVORN EQ H_CATL-LVORN.

      T_CATT-TIME = H_CATL-EZEIT - CATK-SUHR.
      APPEND T_CATT.

    ENDIF.
  ENDLOOP.

  DESCRIBE TABLE T_CATT LINES LEN.
  IF LEN EQ 0.                         "Keine Eintr ge
    T_RC = 1.
    T_MINTIME = 0 .
    T_AVERAGE = 0 .
    T_MAXTIME = 0 .
    T_CONV_MINTIME = 0 .
    T_CONV_MAXTIME = 0 .
    T_CONV_AVERAGE = 0 .

  ELSE.

    SORT T_CATT BY TIME.

    CLEAR LEN.
    CLEAR: T_MINTIME, T_AVERAGE, T_MAXTIME,
           T_CONV_MINTIME, T_CONV_AVERAGE, T_CONV_MAXTIME.

    LOOP AT T_CATT.
      IF LEN EQ 0.
        T_MINTIME = T_CATT-TIME.
      ENDIF.

      LEN  =  LEN + 1.
      T_AVERAGE = T_CATT-TIME + T_AVERAGE.
    ENDLOOP.

    T_MAXTIME = T_CATT-TIME.
    T_AVERAGE = T_AVERAGE / LEN.

    CONDENSE T_MINTIME.
    CONDENSE T_AVERAGE.
    CONDENSE T_MAXTIME.

    MOVE T_MINTIME TO T_CONV_MIN.
    MOVE T_AVERAGE TO T_CONV_AV.
    MOVE T_MAXTIME TO T_CONV_MAX.

    MOVE T_CONV_MIN TO T_CONV_MINTIME.
    MOVE T_CONV_AV  TO T_CONV_AVERAGE.
    MOVE T_CONV_MAX TO T_CONV_MAXTIME.

  ENDIF.

ENDFORM.


*---------------------------------------------------------------------*
*       FORM CONV_TIME                                             *
*---------------------------------------------------------------------*
*       CONVERTS TIME                                                 *
*---------------------------------------------------------------------*
*  -->  TIME                                                          *
*  -->  CONV_TIME                                                     *
*---------------------------------------------------------------------*
FORM CONV_TIME USING TIME CONV_TIME.

  DATA: BEGIN OF C_TIME,
        HOURS(2) TYPE C,
        CONST1   TYPE C  VALUE ':',
        MIN(2)   TYPE C,
        CONST2   TYPE C  VALUE ':',
        SEC(2)   TYPE C,
        END OF C_TIME.

  DATA: BEGIN OF CC_TIME,
        HOURS(2) TYPE C,
        MIN(2)   TYPE C,
        SEC(2)   TYPE C,
        END OF CC_TIME.


  DATA: C_CONV_TIME(10) TYPE C.

  CLEAR CONV_TIME.
  CLEAR C_TIME-HOURS.
  CLEAR C_TIME-MIN.
  CLEAR C_TIME-SEC.
  CLEAR CC_TIME.

  MOVE TIME TO CC_TIME.

  MOVE-CORRESPONDING CC_TIME TO C_TIME.

  MOVE C_TIME TO CONV_TIME.

ENDFORM.
