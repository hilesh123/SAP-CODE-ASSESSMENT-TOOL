REPORT Z0000002 MESSAGE-ID SD LINE-SIZE 255.
***********************************************************************
* version 04.11.94                                                    *
INCLUDE RDDID001.
*-------------   Tabellen   ------------------------------------------*
TABLES: DOKIL,                         "Dokuklasse und DNAME SAPscript
        DOKHL,                         "Dokuklasse und DNAME SAPscript
        DD02V,
        DD02L,
        DD03V,
        DD03P,
        DD07V,
        DD08V,
        RSDCU,
        TLINE.
*-------------   Interne Tabellen   ----------------------------------*
DATA: BEGIN OF TABLES OCCURS 10,
        TABNAME LIKE DD02V-TABNAME,
      END OF TABLES.

DATA: BEGIN OF DD03P_TAB OCCURS 100.
        INCLUDE STRUCTURE DD03P.
DATA: END OF DD03P_TAB.

DATA: BEGIN OF DD07V_TAB OCCURS 100.
        INCLUDE STRUCTURE DD07V.
DATA: END OF DD07V_TAB.

DATA: BEGIN OF DOCU,
        ID(2),
        OBJNAME(40),
      END OF DOCU.

DATA: BEGIN OF DDERR.
        INCLUDE STRUCTURE DDERR.
DATA: END OF DDERR.

DATA: BEGIN OF SDOC.
        INCLUDE STRUCTURE TSDOC.
DATA: END OF SDOC.

* Struktur Options Druckeranforderungsbild-Werte f r SAPscript
DATA: BEGIN OF I_ITCPO.
        INCLUDE STRUCTURE ITCPO.
DATA: END OF I_ITCPO.
* Strukturen f r Dokumentation
DATA: BEGIN OF PHEAD.
        INCLUDE STRUCTURE THEAD.
DATA: END OF PHEAD.

DATA: BEGIN OF PITCPP.
        INCLUDE STRUCTURE ITCPP.
DATA: END OF PITCPP.

DATA: BEGIN OF PLINE OCCURS 200.
        INCLUDE STRUCTURE TLINE.
DATA: END OF PLINE.

DATA: BEGIN OF TEMPLINE OCCURS 200.
        INCLUDE STRUCTURE TLINE.
DATA: END OF TEMPLINE.

DATA: BEGIN OF SAVELINE.               "Rettung Template
        INCLUDE STRUCTURE TLINE.
DATA: END OF SAVELINE.

DATA: BEGIN OF TEXTTAB OCCURS 20,
        LINE LIKE TLINE-TDLINE,
      END OF TEXTTAB.
DATA: LAST_FORMAT LIKE TLINE-TDFORMAT.

*
DATA: BEGIN OF ITAB OCCURS 200,
        LINE(256) TYPE C,
      END OF ITAB.

DATA: LINE(256) TYPE C,
      CR(1)      TYPE X VALUE '0A',
      FF_FF01(6) TYPE C VALUE '##FF01',
      FF_TAB1(6) TYPE C VALUE '##TAB1',
      FF_ABS1(6) TYPE C VALUE '##ABS1',
      FF_ST01(6) TYPE C VALUE '##ST01',
      FF_ST02(6) TYPE C VALUE '##ST02',
      FF_ST03(6) TYPE C VALUE '##ST03',
      FF_ST04(6) TYPE C VALUE '##ST04',
      FF_ST05(6) TYPE C VALUE '##ST05',
      FF_GL01(6) TYPE C VALUE '##GL01',
      FF_GL02(6) TYPE C VALUE '##GL02',
      FF_GL03(6) TYPE C VALUE '##GL03',
      FF_GL04(6) TYPE C VALUE '##GL04',
      FF_GL05(6) TYPE C VALUE '##GL05',
      FF_GL06(6) TYPE C VALUE '##GL06',
      FF_GL07(6) TYPE C VALUE '##GL07',
      FF_GL08(6) TYPE C VALUE '##GL08',
      FF_GL09(6) TYPE C VALUE '##GL09',
      FF_NP01(6) TYPE C VALUE '##NP01'.

*-------------   Variablen   -----------------------------------------*
DATA: CHECKED,                         "Flag f r Maskenselektion
      TABLEN     TYPE P VALUE 10,      "L nge Tabellenname
      RE_FLAG,                         "Flag Beziehungsausgabe
      FLG_PROTECT,                     "Flag Protect gesetzt
      LOOP_CNT   LIKE SYST-TABIX,
      OBJEKT     LIKE DOKHL-OBJECT,
      MY_TABIX   LIKE SY-TABIX,        "Tabellenz hler
      MY_TFILL   LIKE SY-TFILL.        "Max Anzahl Tabellen

*
DATA: TRUE(1)           VALUE '1',
      FALSE(1)          VALUE ' ',
      LEN1(3)           TYPE N,
      I1                TYPE I,
      I2                TYPE I,
      LAST_CHAR(1)      TYPE C,
      LANGU             LIKE DOKIL-LANGU,
      TABNAME           LIKE DD02L-TABNAME,
      ABSATZ_FLAG       LIKE FALSE,
      TEXTTAB_FLAG      LIKE FALSE.

FIELD-SYMBOLS: <F>.

DATA: SETALL(2) TYPE X VALUE 'FFFF'.   "Setze alle Bits in ERRLIST
DATA: DSN(60)   TYPE C VALUE '\usr\sap\trans\ftp\data\temptab.tmp'.

*-------------   Parameters  -----------------------------------------*
PARAMETERS: GERMAN(1)     TYPE C          DEFAULT 'X',
            ENGLISH(1)    TYPE C          DEFAULT ' ',
            TABELLEN(50)  TYPE C          DEFAULT 'T134',
            AUSGABE(2)    TYPE C          DEFAULT 'SC',
            SORT    LIKE RSDC9-DOKU_KZSRT DEFAULT 'S',
            PATHNAME(60)  TYPE C DEFAULT 'C:\winword\TAB.TXT'.

* SORT: A(lphabetisch) , S(truktur)-Reihenfolge der Feldbeschreibungen

*---------------------------------------------------------------------*
*       HAUPTSTEUERUNG                                                *
*---------------------------------------------------------------------*

IF AUSGABE = 'DN'.
  OPEN DATASET DSN FOR OUTPUT IN BINARY MODE.
ENDIF.

* alle tabellen aus eingabestring abarbeiten:
LEN1 = STRLEN( TABELLEN ).
WHILE LEN1 > 0.

* reststring ohne teilstring -> TABELLEN
* teilestring vor komma      -> TABNAME
  PERFORM EXTRACT USING ',' TABELLEN TABNAME.

* Sammle alle Tabellen zu TABNAME in TABLES mit Maskenselektion
  REFRESH TABLES.
  CLEAR TABLES.
  PERFORM TABLE_COLLECT USING TABNAME.
  IF GERMAN = 'X'.
    LANGU = 'D'.
    PERFORM AUSGABE USING LANGU.
  ENDIF.
  IF ENGLISH = 'X'.
    LANGU = 'E'.
    PERFORM AUSGABE USING LANGU.
  ENDIF.
  LEN1 = STRLEN( TABELLEN ).
ENDWHILE.
*
* file einlesen und download
IF AUSGABE = 'DN'.
  REFRESH ITAB.
  CLEAR ITAB.
  OPEN DATASET DSN FOR INPUT IN TEXT MODE ENCODING DEFAULT.
  DO.
    READ DATASET DSN INTO ITAB-LINE.
    IF SY-SUBRC NE 0.
      EXIT.
    ENDIF.
    APPEND ITAB.
  ENDDO.
  OPEN DATASET DSN FOR OUTPUT IN BINARY MODE.
  TRANSFER 'Text' TO DSN.
  PERFORM DOWNLOAD.
ENDIF.

*---------------------------------------------------------------------*
*       FORM ##AUSGABE                                                *
*---------------------------------------------------------------------*
FORM AUSGABE USING LANGU.

  REFRESH ITAB.
  CLEAR   ITAB.

* verarbeitung
  IF SY-SUBRC EQ 0.
    PERFORM DATEN_HOLEN.
*---------------------------------------------------------------------*
    CASE AUSGABE.

* screen
      WHEN 'SC'.
        LOOP AT ITAB.
          IF ITAB-LINE(2) = '##'.
            LEN1 = STRLEN( ITAB-LINE ).
            DO LEN1 TIMES.
              I1 = SY-INDEX - 1.
              ASSIGN ITAB-LINE+I1(1) TO <F>.
              IF SY-INDEX = 1.
                WRITE: / <F> NO-GAP.
              ENDIF.
              WRITE: <F> NO-GAP.
            ENDDO.
            LEN1 = STRLEN( ITAB-LINE ) - 1.
            ASSIGN ITAB-LINE+LEN1(1) TO <F>.
            MOVE <F> TO LAST_CHAR.
          ELSE.
            IF LAST_CHAR NE SPACE.
              WRITE: '' NO-GAP.
            ENDIF.
            LEN1 = STRLEN( ITAB-LINE ).
            DO LEN1 TIMES.
              I1 = SY-INDEX - 1.
              ASSIGN ITAB-LINE+I1(1) TO <F>.
              WRITE: <F> NO-GAP.
            ENDDO.
          ENDIF.
        ENDLOOP.

* download
      WHEN 'DN'.
        LOOP AT ITAB.
          IF ITAB-LINE(2) = '##'.
            LEN1 = STRLEN( ITAB-LINE ).
            DO LEN1 TIMES.
              I1 = SY-INDEX - 1.
              ASSIGN ITAB-LINE+I1(1) TO <F>.
              IF SY-INDEX = 1.
                TRANSFER CR TO DSN.
              ENDIF.
              TRANSFER <F> TO DSN.
            ENDDO.
            LEN1 = STRLEN( ITAB-LINE ) - 1.
            ASSIGN ITAB-LINE+LEN1(1) TO <F>.
            MOVE <F> TO LAST_CHAR.
          ELSE.
            IF LAST_CHAR NE SPACE.
              TRANSFER ' ' TO DSN.
            ENDIF.
            LEN1 = STRLEN( ITAB-LINE ).
            DO LEN1 TIMES.
              I1 = SY-INDEX - 1.
              ASSIGN ITAB-LINE+I1(1) TO <F>.
              TRANSFER <F> TO DSN.
            ENDDO.
          ENDIF.
        ENDLOOP.
      WHEN OTHERS.
    ENDCASE.
  ENDIF.
  REFRESH ITAB.
  CLEAR   ITAB.
ENDFORM.                               " AUSGABE

*---------------------------------------------------------------------*
*       FORM DATEN_HOLEN                                              *
*---------------------------------------------------------------------*
FORM DATEN_HOLEN.
  DATA l_str TYPE STRING.

* Uebersicht
  MOVE FF_GL01                   TO LINE.
  MOVE 'ASTRDTB1              '  TO LINE+6.
  APPEND ITAB.

  LOOP AT TABLES.
* Lies Tabellenkopf aus DD
    PERFORM GETDD02V(RDD02DAT) USING 'A' LANGU TABLES-TABNAME DDERR.
    IF DDERR-SEVERITY NE 'N'.
*      MESSAGE I999 WITH DDERR.
      CONCATENATE DDERR-ROUTNAME
                  DDERR-ERRNUM
                  DDERR-SEVERITY
                  DDERR-MESSID
                  DDERR-MESSNR
                  DDERR-PROTNAME
                  DDERR-FIELDNAME
             INTO l_str.

      MESSAGE I999 WITH l_str.
    ENDIF.

* liste der tabellen
*   MOVE FF_GL04       TO LINE.
*   MOVE DD02V-TABNAME TO LINE+6.
*   MOVE DD02V-DDTEXT  TO LINE+16.
*   MOVE LINE          TO ITAB-LINE.
*   APPEND ITAB.
  ENDLOOP.

  DD02V-TABNAME = 'Index'(001).        "Ausgeben Index

* Ausdruck der Tabelleninformationen
  DESCRIBE TABLE TABLES LINES MY_TFILL.

  LOOP AT TABLES.
    MY_TABIX = SY-TABIX.
* Lies Tabellenkopf aus DD
    PERFORM GETDD02V(RDD02DAT) USING 'A' LANGU TABLES-TABNAME DDERR.
    IF DDERR-SEVERITY NE 'N'.
*      MESSAGE I999 WITH DDERR.
       CONCATENATE DDERR-ROUTNAME
                  DDERR-ERRNUM
                  DDERR-SEVERITY
                  DDERR-MESSID
                  DDERR-MESSNR
                  DDERR-PROTNAME
                  DDERR-FIELDNAME
             INTO l_str.

      MESSAGE I999 WITH l_str.

    ENDIF.

* Ausgabe der Tabellendoku
    PERFORM TABLE_DOCU.

* Lies Felder aus DD
    DDERR-PROTNAME = '$LISTE'.
    DDERR-ERRLIST  = SETALL.
    PERFORM GETDD03P(RDD02KON) USING 'A' LANGU TABLES-TABNAME DDERR.
    IF DDERR-SEVERITY NE 'N'.
*      MESSAGE I999 WITH DDERR.
       CONCATENATE DDERR-ROUTNAME
                  DDERR-ERRNUM
                  DDERR-SEVERITY
                  DDERR-MESSID
                  DDERR-MESSNR
                  DDERR-PROTNAME
                  DDERR-FIELDNAME
             INTO l_str.

      MESSAGE I999 WITH l_str.

    ENDIF.
    IMPORT DD03P_TAB FROM MEMORY.
* Jetzt sind alle Felder in der DD03P_TAB

* Struktur
    PERFORM TABLE_STRUCT.

* Struktur beziehungen
    PERFORM TABLE_RELATIONS.

* Feld-Details, geordnet nach Feldnamen (A) oder Struktur (S)
    IF SORT NE 'S'.
      SORT DD03P_TAB BY FIELDNAME.
    ENDIF.
    LOOP AT DD03P_TAB.
      IF DD03P_TAB-FIELDNAME(1) NE '.'.".INCL-Kennzeichen unterdr.
        PERFORM OUTPUTFIELD.
      ENDIF.
    ENDLOOP.
  ENDLOOP.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM ##TABLE_COLLECT                                          *
*---------------------------------------------------------------------*
FORM TABLE_COLLECT USING TABNAME.
  DATA: TABNAMEL LIKE DD02V-TABNAME.
  DATA: TABNAMEH LIKE DD02V-TABNAME.

* Uebernahme von evtl. CALL-Parametern
  IMPORT
         EXPOID
         EXPO
  FROM MEMORY.
  IF EXPOID NE SPACE.
    LOOP AT EXPO.
      MOVE EXPO-NAME TO TABLES-TABNAME.
      APPEND TABLES.
    ENDLOOP.
  ELSE.
    PERFORM LIKE_GRENZEN(RDDIU001) USING
            TABNAME TABLEN TABNAMEL TABNAMEH.
    SELECT * FROM DD02L
           WHERE TABNAME BETWEEN TABNAMEL AND TABNAMEH
           AND AS4LOCAL = 'A'.
      MOVE DD02L-TABNAME TO TABLES-TABNAME.
      PERFORM LIKE_CHECK(RDDIU001) USING TABLES-TABNAME TABNAME CHECKED.
      CHECK CHECKED EQ 'T'.
      APPEND TABLES.
    ENDSELECT.
  ENDIF.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM ##TABLE_DOCU                                             *
*---------------------------------------------------------------------*
*  Ausgabe Tabellendoku und der wichtigen Tabellenattribute           *
*---------------------------------------------------------------------*
*                   INPUT                                             *
*  TABLES-TABNAME (implizit): Tabellenname                            *
*  DD02V (implizit)                                                   *
*---------------------------------------------------------------------*
FORM TABLE_DOCU.

* neuen abschnitt anfangen
  MOVE FF_ABS1                   TO LINE.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.

* Ausgabe Tabellenkurztext und Attribute
  MOVE FF_GL04                   TO LINE.
  MOVE DD02V-TABNAME             TO LINE+6.
  MOVE DD02V-DDTEXT              TO LINE+16.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.

  MOVE FF_ST01                   TO LINE.
  MOVE '- application class = '  TO LINE+6.
  MOVE DD02V-APPLCLASS           TO LINE+30.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.
  MOVE FF_ST01                   TO LINE.
  MOVE '- table class       = '  TO LINE+6.
  MOVE DD02V-TABCLASS            TO LINE+30.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.
  MOVE FF_ST01                   TO LINE.
  MOVE '- SQL-tab           = ' TO LINE+10.
  MOVE DD02V-SQLTAB              TO LINE+10.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.

  MOVE 'TB' TO DOCU-ID.
  MOVE TABLES-TABNAME TO DOCU-OBJNAME.
* Bereitstellen Tabellendokumentation und Ausgabe
  PERFORM OUTPUT_DOCU USING DOCU-ID DOCU-OBJNAME.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM TABLE_STRUCT                                             *
*---------------------------------------------------------------------*
*  Ausgabe der Tabellenstruktur                                       *
*---------------------------------------------------------------------*
*                   INPUT                                             *
*  TABLES-TABNAME (implizit): Tabellenname                            *
*  DD03P_TAB (implizit): Interne Tabelle mit den Feldern              *
*---------------------------------------------------------------------*
FORM TABLE_STRUCT.
*
  MOVE FF_GL09                   TO LINE.
  MOVE 'table structure       '  TO LINE+6.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.
*
  MOVE FF_NP01                   TO LINE.
  MOVE 'Fieldname   K type len    rollname   domainname text' TO LINE+6.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.

  LOOP AT DD03P_TAB.

    IF DD03P_TAB-FIELDNAME(1) NE '.'.  ".INCL-Kennzeichen unterdr.
      MOVE-CORRESPONDING DD03P_TAB TO DD03P.
*     table structure line
      MOVE FF_NP01                   TO LINE.
      MOVE DD03P-FIELDNAME           TO LINE+6.
      MOVE DD03P-KEYFLAG             TO LINE+18.
      MOVE DD03P-DATATYPE            TO LINE+20.
      MOVE DD03P-LENG                TO LINE+25.
      MOVE DD03P-ROLLNAME            TO LINE+32.
      MOVE DD03P-DOMNAME             TO LINE+43.
      MOVE DD03P-DDTEXT              TO LINE+54.
      MOVE LINE TO ITAB-LINE.
      APPEND ITAB.
    ENDIF.
  ENDLOOP.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM TABLE_RELATIONS                                          *
*---------------------------------------------------------------------*
*       Ausgabe der Tabellenbeziehungen                               *
*---------------------------------------------------------------------*
*                   INPUT                                             *
*  TABLES-TABNAME (implizit): Tabellenname                            *
*  DD03P_TAB (implizit): Interne Tabelle mit den Feldern              *
*---------------------------------------------------------------------*
FORM TABLE_RELATIONS.
  DATA: RE_EXI.

* Anzeige fuer HEADER, dass Beziehungsausgabe
  RE_FLAG = 'X'.
  RE_EXI = SPACE.
  LOOP AT DD03P_TAB.
    IF DD03P_TAB-CHECKTABLE NE SPACE.
      RE_EXI = 'X'.
      EXIT.
    ENDIF.
  ENDLOOP.

  IF RE_EXI EQ 'X'.
* Ausgeben Zusammenhalten Tabelle
*   PERFORM PROTECT.

* out
    MOVE FF_GL09                   TO LINE.
    MOVE 'relations'               TO LINE+6.
    MOVE LINE TO ITAB-LINE.
    APPEND ITAB.
*
    MOVE FF_ST01                   TO LINE.
    MOVE 'fieldname  checktab  grade cardinality text' TO LINE+6.
    MOVE LINE TO ITAB-LINE.
    APPEND ITAB.

    LOOP AT DD03P_TAB.
      IF DD03P_TAB-FIELDNAME(1) NE '.'.".INCL-Kennzeichen unterdr
        CHECK DD03P_TAB-CHECKTABLE NE SPACE.
        PERFORM GETDD08V(RDD08DAT) USING 'A' SYST-LANGU
                DD03P_TAB-TABNAME DD03P_TAB-FIELDNAME DDERR.
        CHECK DDERR-SEVERITY EQ 'N'.

        RE_EXI = 'X'.
* out
        MOVE FF_NP01                   TO LINE.
        MOVE DD08V-FIELDNAME           TO LINE+6.
        MOVE DD08V-CHECKTABLE          TO LINE+17.
        MOVE DD08V-FRKART              TO LINE+28.
        MOVE DD08V-CARD                TO LINE+33.
        MOVE DD08V-DDTEXT              TO LINE+50.
        MOVE LINE TO ITAB-LINE.
        APPEND ITAB.
        LOOP_CNT = SYST-TABIX.
      ENDIF.
    ENDLOOP.
  ELSE.
* out
    MOVE FF_ST01                   TO LINE.
    MOVE '- no relations'          TO LINE+6.
    MOVE LINE TO ITAB-LINE.
    APPEND ITAB.
  ENDIF.
* Keine Beziehungen mehr
  CLEAR RE_FLAG.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM OUTPUTFIELD                                              *
*       Ausgabe der Felddokumentation                                 *
*---------------------------------------------------------------------*
FORM OUTPUTFIELD.
* Ausgeben Zusammenhalten Beginn
* CALL FUNCTION 'WRITE_FORM' EXPORTING  ELEMENT = 'PROTECT'.

* Ausgeben Kopfzeile Feldelement-, Datenelement-, und Dom nenname
  MOVE-CORRESPONDING DD03P_TAB TO DD03P.
* out
  MOVE FF_GL09                   TO LINE.
  MOVE DD03P-DDTEXT              TO LINE+6.
  MOVE '/'                       TO LINE+67.
  MOVE DD03P-FIELDNAME           TO LINE+70.
  MOVE '/'                       TO LINE+90.
  MOVE DD03P-ROLLNAME            TO LINE+92.
  MOVE '/'                       TO LINE+105.
  MOVE DD03P-DOMNAME             TO LINE+108.
  CONDENSE LINE.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.

* Auslesen der Datenelementdoku
  MOVE: 'DE' TO DOCU-ID.
  MOVE: DD03P_TAB-ROLLNAME TO DOCU-OBJNAME.

* Bereitstellen und Ausgabe Datenelementdoku
  PERFORM OUTPUT_DOCU USING DOCU-ID DOCU-OBJNAME.

* Ausgabe des Fremdschluessels
  PERFORM OUTPUT_FORKEY.

* Ausgabe der Werte
  PERFORM OUTPUT_VALUES.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM OUTPUT_VALUES                                            *
*---------------------------------------------------------------------*
*       Ausgabe der Werte eines Feldes                                *
*---------------------------------------------------------------------*
FORM OUTPUT_VALUES.
  DATA l_str TYPE STRING.
* Flag fuer Werte an?
  CHECK DD03P_TAB-VALEXI NE SPACE.
  PERFORM GETDD07V(RDD07DAT) USING 'A' LANGU DD03P_TAB-DOMNAME DDERR.
  IF DDERR-SEVERITY NE 'N'.
   CONCATENATE DDERR-ROUTNAME
                  DDERR-ERRNUM
                  DDERR-SEVERITY
                  DDERR-MESSID
                  DDERR-MESSNR
                  DDERR-PROTNAME
                  DDERR-FIELDNAME
             INTO l_str.

      MESSAGE I999 WITH l_str.
*     MESSAGE I999 WITH DDERR.
  ENDIF.
  IMPORT DD07V_TAB FROM MEMORY.

* Ausgeben Tabelle mit Festwerten
* out
  MOVE FF_GL09                   TO LINE.
  MOVE 'check'                   TO LINE+6.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.

  LOOP AT DD07V_TAB.
    MOVE-CORRESPONDING DD07V_TAB TO DD07V.
* out
    IF DD07V-DOMVALUE_H NE SPACE.
      MOVE FF_ST01                   TO LINE.
      IF DD07V-DOMVALUE_L = SPACE.
        MOVE '_' TO DD07V-DOMVALUE_L.
      ENDIF.
      MOVE DD07V-DOMVALUE_L          TO LINE+6.
      MOVE '/'                       TO LINE+20.
      MOVE DD07V-DOMVALUE_H          TO LINE+22.
      MOVE '/'                       TO LINE+44.
      MOVE DD07V-DDTEXT              TO LINE+46.
      CONDENSE LINE.
      MOVE LINE TO ITAB-LINE.
      APPEND ITAB.
    ELSE.
      MOVE FF_ST01                   TO LINE.
      IF DD07V-DOMVALUE_L = SPACE.
        MOVE '_' TO DD07V-DOMVALUE_L.
      ENDIF.
      MOVE DD07V-DOMVALUE_L          TO LINE+6.
      MOVE FF_TAB1                   TO LINE+20.
      MOVE DD07V-DDTEXT              TO LINE+27.
      CONDENSE LINE.
      MOVE LINE TO ITAB-LINE.
      APPEND ITAB.
    ENDIF.
  ENDLOOP.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM OUTPUT_FORKEY                                            *
*---------------------------------------------------------------------*
*       Ausgabe der Pr ftabelle                                       *
*---------------------------------------------------------------------*
FORM OUTPUT_FORKEY.
  CHECK DD03P_TAB-CHECKTABLE NE SPACE.
  MOVE FF_ST01                       TO LINE.
  MOVE 'item checked against table'  TO LINE+6.
  MOVE DD03P-CHECKTABLE              TO LINE+50.
  CONDENSE LINE.
  MOVE LINE TO ITAB-LINE.
  APPEND ITAB.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM OUTPUT_DOCU                                              *
*---------------------------------------------------------------------*
*       Ausgabe der Dokumentation eines bestimmten Objektes           *
*---------------------------------------------------------------------*
FORM OUTPUT_DOCU USING O_ID O_OBJ.
* Bereitstellen der Dokumentation in Tabelle PLINE
  CLEAR   TEMPLINE.
  REFRESH TEMPLINE.
  MOVE O_OBJ TO OBJEKT.
  CALL FUNCTION 'DOCU_GET'
       EXPORTING
            ID      = O_ID
            LANGU   = LANGU
            OBJECT  = OBJEKT
            TYP     = 'E'
       IMPORTING
            HEAD    = PHEAD
       TABLES
            LINE    = PLINE
       EXCEPTIONS
            RET_CODE.
  IF SY-SUBRC NE 0.
    CLEAR TEMPLINE.
    APPEND TEMPLINE.
  ELSE.
    CLEAR SAVELINE.
    LOOP AT PLINE.
      IF SYST-TABIX     GT 4      AND
         PLINE-TDFORMAT NE SPACE.
        CLEAR TEMPLINE.
        APPEND TEMPLINE.
      ENDIF.
      IF PLINE-TDLINE(1) = '&'.        "Entfernen nicht belegter
        MOVE PLINE TO SAVELINE.        "Templates
      ELSE.
        IF PLINE-TDLINE NE SPACE.
          IF SAVELINE NE SPACE.
            MOVE SAVELINE TO TEMPLINE.
            APPEND TEMPLINE.
            CLEAR SAVELINE.
          ENDIF.
          MOVE PLINE TO TEMPLINE.
          APPEND TEMPLINE.
        ENDIF.
      ENDIF.
      LOOP_CNT = SYST-TABIX.
    ENDLOOP.
  ENDIF.

* aufbereiten
  PERFORM AUFBEREITEN.

* Ausgabe Tabellendokumentation
  LOOP AT TEMPLINE.
    MOVE TEMPLINE-TDLINE             TO LINE.
    MOVE LINE TO ITAB-LINE.
    APPEND ITAB.
  ENDLOOP.

ENDFORM.
*---------------------------------------------------------------------*
*       FORM AUFBEREITEN                                              *
*---------------------------------------------------------------------*
FORM AUFBEREITEN.
  DATA: STRING256(256) TYPE C,
        TAKE_HIM LIKE TRUE.

  TEXTTAB_FLAG = FALSE.
  LOOP AT TEMPLINE.
    TAKE_HIM = TRUE.
    ABSATZ_FLAG = FALSE.

    IF TEMPLINE-TDFORMAT = 'U1'.
      IF TEMPLINE-TDLINE = '&DEFINITION&' OR
         TEMPLINE-TDLINE = '&USE&'.
        TAKE_HIM = FALSE.
      ENDIF.
      IF TEMPLINE-TDLINE = '&ABHAENGIGKEITEN&'.
        TEMPLINE-TDLINE = 'Abh ngigkeiten'.
      ENDIF.
      IF TEMPLINE-TDLINE = '&VORGEHEN&'.
        TEMPLINE-TDLINE = 'Vorgehen'.
      ENDIF.
      IF TEMPLINE-TDLINE = '&BEISPIEL&'.
        TEMPLINE-TDLINE = 'Beispiel'.
      ENDIF.
      IF TEMPLINE-TDLINE = '&PRUEFUNG&'.
        TEMPLINE-TDLINE = 'Pr fung'.
      ENDIF.
      IF TEMPLINE-TDLINE = '&Verwendung&'.
        TEMPLINE-TDLINE = 'Verwendung'.
      ENDIF.
      IF TEMPLINE-TDLINE = '&DEPENDENCIES&'.
        TEMPLINE-TDLINE = 'Dependencies'.
      ENDIF.
      IF TEMPLINE-TDLINE = '&WHAT_TO_DO&'.
        TEMPLINE-TDLINE = 'What to do'.
      ENDIF.
      IF TEMPLINE-TDLINE = '&EXAMPLES&'.
        TEMPLINE-TDLINE = 'Examples'.
      ENDIF.
      MOVE '##ST01'         TO STRING256.
      MOVE TEMPLINE-TDLINE  TO STRING256+6.
      MOVE STRING256 TO TEMPLINE-TDLINE.
      LAST_FORMAT = TEMPLINE-TDFORMAT.
      MOVE 'TD' TO TEMPLINE-TDFORMAT.
      LAST_FORMAT = TEMPLINE-TDFORMAT.
      ABSATZ_FLAG = TRUE.
    ENDIF.

    IF TEMPLINE-TDFORMAT = 'B1'.
      LAST_FORMAT = TEMPLINE-TDFORMAT.
      ABSATZ_FLAG = TRUE.
      TAKE_HIM = TRUE.
      MOVE 'TD' TO TEMPLINE-TDFORMAT.
      MOVE '##ST01-'        TO STRING256.
      MOVE TEMPLINE-TDLINE  TO STRING256+7.
      MOVE STRING256 TO TEMPLINE-TDLINE.
    ENDIF.

    IF TEMPLINE-TDFORMAT = 'AS' AND TEMPLINE-TDLINE NE SPACE.
      TAKE_HIM = TRUE.
      MOVE '##ST01'         TO STRING256.
      MOVE TEMPLINE-TDLINE  TO STRING256+6.
      MOVE STRING256 TO TEMPLINE-TDLINE.
      LAST_FORMAT = TEMPLINE-TDFORMAT.
      ABSATZ_FLAG = TRUE.
      MOVE 'TD' TO TEMPLINE-TDFORMAT.
    ENDIF.

    IF TEMPLINE-TDFORMAT = '/:'.
      IF TEMPLINE-TDLINE = 'ENDPROTECT'.
        TAKE_HIM = FALSE.
      ENDIF.
    ENDIF.

    IF TEMPLINE-TDLINE = SPACE.
      TAKE_HIM = FALSE.
    ENDIF.

    IF TAKE_HIM = FALSE.
      DELETE TEMPLINE.
    ELSE.
*     hypertext commando l schen
      PERFORM COMMAND_REPLACE USING TEMPLINE-TDLINE.
      MODIFY TEMPLINE.
      IF ABSATZ_FLAG = TRUE AND TEXTTAB_FLAG = TRUE.
*        ausgabe texttab
        TEXTTAB_FLAG = FALSE.
      ENDIF.
      IF LAST_FORMAT = 'B1' OR
         LAST_FORMAT = 'AS'.
        REFRESH TEXTTAB.
        MOVE TEMPLINE-TDLINE TO TEXTTAB-LINE.
        APPEND TEXTTAB.
        TEXTTAB_FLAG = TRUE.
      ENDIF.
      IF TEMPLINE-TDFORMAT = '/ '.
        MOVE TEMPLINE-TDLINE TO TEXTTAB-LINE.
        APPEND TEXTTAB.
      ENDIF.
    ENDIF.
  ENDLOOP.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM COMMAND_REPLACE                                          *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  STRING1                                                       *
*---------------------------------------------------------------------*
FORM COMMAND_REPLACE USING STRING1.
  DATA: STRING2(256) TYPE C.
*
  IF STRING1 CS '<GL:'.
    STRING2 = STRING1.
    PERFORM DEL_VON_BIS USING '<GL:' '>' STRING1.
    PERFORM DEL_AUS     USING '</>' STRING1.
  ENDIF.
*
  IF STRING1 CS '<DS:'.
    STRING2 = STRING1.
*  PERFORM DEL_VON_BIS USING '<GL:' '</>' STRING1.
    PERFORM DEL_AUS     USING '<DS:' STRING1.
    PERFORM DEL_AUS     USING '</>' STRING1.
  ENDIF.
  IF STRING1 CS '<ZH>'.
    PERFORM DEL_AUS     USING '<ZH>' STRING1.
    PERFORM DEL_AUS     USING '</>' STRING1.
  ENDIF.
ENDFORM.
*----------------------------------------------------------------------
* -> string1   suchstring1
* -> string2   suchstring2
* -> string3   datenstring
* <- string3
*
* l scht alle zeichen zwischen <string1> und <string2> in <string3>
FORM DEL_VON_BIS USING STRING1 STRING2 STRING3.
  DATA: STR1(256)    TYPE C,
        STR2(256)    TYPE C,
        STR3(256)    TYPE C,
        LEN1         TYPE P,
        LEN2         TYPE P,
        I1           TYPE P.

  FIELD-SYMBOLS: <STR1>, <STR2>.
  IF STRING3 CS STRING1.
    MOVE SY-FDPOS TO I1.
    IF I1 > 1.
      ASSIGN STRING3(I1) TO <STR1>.
      MOVE <STR1> TO STR1.
    ENDIF.
    IF STRING3 CS  STRING2.
      LEN2 = STRLEN( STRING2 ).
      I1 = SY-FDPOS + LEN2.
      SHIFT STRING3 BY I1 PLACES.
      LEN1 = STRLEN( STR1 ).
      I1 = LEN1 + 1.
      ASSIGN STR1+I1(*) TO <STR1>.
      MOVE STRING3 TO <STR1>.
      MOVE STR1 TO STRING3.
    ENDIF.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------------
* -> string1   suchstring1
* -> string2   datenstring
* -> string2
*
* l scht teilstring <string1> aus datenstring <string2>
FORM DEL_AUS USING STRING1 STRING2.
  DATA: STR1(256)    TYPE C,
        STR2(256)    TYPE C,
        STR3(256)    TYPE C,
        LEN1         TYPE P,
        LEN2         TYPE P,
        I1           TYPE P.
  FIELD-SYMBOLS: <STR>.
  IF STRING2 CS STRING1.
    I1 = SY-FDPOS.
    IF I1 > 1.
      ASSIGN STRING2(I1) TO <STR>.
      MOVE <STR> TO STR1.
    ENDIF.
    LEN1 = STRLEN( STRING1 ).
    I1 = I1 + LEN1.
    SHIFT STRING2 BY I1 PLACES.
    LEN1 = STRLEN( STR1 ).
    I1 = LEN1 + 1.
    ASSIGN STR1+I1(*) TO <STR>.
    MOVE STRING2 TO <STR>.
    MOVE STR1 TO STRING2.
  ENDIF.
ENDFORM.
*----------------------------------------------------------------------
* -> string1   suchstring1
* -> string2   datenstring1
* -> string3   datenstring2
* <- string3
*
* liefert Teilstring aus <datenstring1> vom Anfang bis <suchtring> excl.
FORM EXTRACT USING STRING1 STRING2 STRING3.
  DATA: STR1(256)    TYPE C,
        STR2(256)    TYPE C,
        STR3(256)    TYPE C,
        LEN1         TYPE P,
        LEN2         TYPE P,
        I1           TYPE P.

  FIELD-SYMBOLS: <STR1>.
  CONDENSE STRING2 NO-GAPS.
  IF STRING2 CS STRING1.
    MOVE SY-FDPOS TO I1.
    IF I1 > 1.
      ASSIGN STRING2(I1) TO <STR1>.
      MOVE <STR1> TO STRING3.
      I2 = I1 + 1.
      SHIFT STRING2 BY I2 PLACES.
    ENDIF.
  ELSE.
    MOVE STRING2 TO STRING3.
    MOVE SPACE   TO STRING2.
  ENDIF.
  CONDENSE STRING2 NO-GAPS.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM DOWNLOAD                                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM DOWNLOAD.
  DATA l_fname TYPE STRING.
  l_fname = pathname.

  CALL METHOD cl_gui_frontend_services=>gui_download
         EXPORTING
           FILENAME = l_fname
           FILETYPE = 'ASC'
         CHANGING
           DATA_TAB = itab[]
         EXCEPTIONS
           OTHERS = 4.

* download text to PC
*  CALL FUNCTION 'WS_DOWNLOAD'
*       EXPORTING
**         BIN_FILESIZE = E01
*            FILENAME     = PATHNAME
*            FILETYPE     = 'ASC'
**         WK1_N_FORMAT = E04
**         WK1_N_SIZE   = E05
**         WK1_T_FORMAT = E06
**         WK1_T_SIZE   = E07
**    IMPORTING
**         RBUFF        = I01
*       TABLES
*            DATA_TAB     = ITAB
*       EXCEPTIONS
*            FILE_OPEN_ERROR  = 01
*            FILE_WRITE_ERROR = 02
*            INVALID_TYPE     = 03
*            UNKNOWN_ERROR    = 04.

  CASE SY-SUBRC.
    WHEN 1.
      WRITE / 'FILE_OPEN_ERROR'.
    WHEN 2.
      WRITE / 'FILE_WRITE_ERROR'.
    WHEN 3.
      WRITE / 'INVALID_TYPE'.
    WHEN 4.
      WRITE / 'UNKNOWN_ERROR'.
  ENDCASE.

ENDFORM.
