npm tREPORT  ych_e02a_ausgangslage_bc410 MESSAGE-ID ychmsg
                                    LINE-SIZE 100
                                    NO STANDARD PAGE HEADING.
*       Ausgangslage f r BC410

*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA             itsflight TYPE    TABLE OF ychstruk_flugauswert.
DATA             wasflight LIKE    LINE OF itsflight.

DATA             itsbook   TYPE    TABLE OF ychstruk_flugbuchung.
DATA             wasbook   LIKE    LINE OF itsbook.

*================================================================
*GUI-Schnittstelle

*Standard-Selektionsbild-----------------------------------------
SELECTION-SCREEN BEGIN OF  BLOCK   1 WITH FRAME TITLE text-010.
PARAMETERS       pacarrid  LIKE    wasflight-carrid.
SELECTION-SCREEN SKIP      1.
SELECT-OPTIONS   soconnid  FOR     wasflight-connid NO-EXTENSION.
SELECTION-SCREEN SKIP      1.
SELECT-OPTIONS   socityto  FOR     wasflight-cityto NO INTERVALS.
SELECT-OPTIONS   socityfr  FOR     wasflight-cityfrom NO INTERVALS.
SELECTION-SCREEN END OF    BLOCK   1.

*
SELECTION-SCREEN BEGIN OF  BLOCK   2 WITH FRAME TITLE text-020.
SELECT-OPTIONS   sofldate  FOR     wasflight-fldate NO-EXTENSION.

SELECTION-SCREEN BEGIN OF  LINE.
SELECTION-SCREEN POSITION  POS_LOW.
PARAMETERS       padauer1  RADIOBUTTON GROUP a.
SELECTION-SCREEN COMMENT   (30)   text-021.
SELECTION-SCREEN END OF    LINE.

SELECTION-SCREEN BEGIN OF  LINE.
SELECTION-SCREEN POSITION  POS_LOW.
PARAMETERS       padauer2  RADIOBUTTON GROUP a DEFAULT 'X'.
SELECTION-SCREEN COMMENT   (30)   text-022.
SELECTION-SCREEN END OF    LINE.

SELECTION-SCREEN BEGIN OF  LINE.
SELECTION-SCREEN POSITION  POS_LOW.
PARAMETERS       padauer3  RADIOBUTTON GROUP a.
SELECTION-SCREEN COMMENT   (30)   text-023.
SELECTION-SCREEN END OF    LINE.

SELECTION-SCREEN ULINE.
SELECT-OPTIONS   soplane   FOR     wasflight-planetype
                                   NO-EXTENSION NO INTERVALS.
SELECTION-SCREEN END OF    BLOCK   2.

*
SELECTION-SCREEN SKIP      2.
SELECTION-SCREEN COMMENT   /01(60) text-051.

*Zusatz-Selektionsbild-------------------------------------
SELECTION-SCREEN BEGIN OF   SCREEN 1200.
SELECTION-SCREEN BEGIN OF   BLOCK  3 WITH FRAME TITLE text-030.
PARAMETERS       pacarr2    LIKE   wasbook-carrid.
PARAMETERS       paconn2    LIKE   wasbook-connid.
PARAMETERS       padate2    LIKE   wasbook-fldate.
SELECTION-SCREEN SKIP       1.
SELECT-OPTIONS   sobookid   FOR    wasbook-bookid.
SELECT-OPTIONS   soordate   FOR    wasbook-order_date.
SELECTION-SCREEN END OF     BLOCK  3.
SELECTION-SCREEN END OF     SCREEN 1200.

*----------------------------------------------------------------
*Textsymbole in Selektionsbildern
*  010 Flugverbindung
*  011 Spezielle F1- und F4-Hilfe
*  020 Flugtermin
*  021 Flugtermin exakt wie angegeben
*  022 auch Fl ge bis 1 Woche sp ter
*  023 auch Fl ge bis 2 Monate sp ter
*  030 Buchungsangaben
*  040 Spezielle Textzeile
*  051 Bitte geben Sie eine Selektion ein!
*================================================================
*Arbeitsfelder & Konstanten
CONSTANTS:       tab01      TYPE i VALUE 01,
                 tab02      TYPE i VALUE 11,
                 tab03      TYPE i VALUE 25,
                 tab04      TYPE i VALUE 40,
                 tab05      TYPE i VALUE 55.

*EREIGNISBL CKE==================================================
LOAD-OF-PROGRAM.
*Einmal, ganz am Anfang des Programms

*----------------------------------------------------------------
INITIALIZATION.
*Einmal, bevor das Standard-Selektionsbild zum ersten Mal
*angezeigt wird.
  REFRESH sofldate.
  sofldate-sign = 'I'.
  sofldate-option = 'EQ'.
  sofldate-low    = sy-datum.
  APPEND sofldate.

*----------------------------------------------------------------
AT SELECTION-SCREEN OUTPUT.
*Jedesmal, bevor das Standard-Selektionsbild oder ein Zusatz-
*Selektionsbild angezeigt wird.
*Beim ersten Mal nach INITIALIZATION und dann bei jedem Zur ck.
*Aber nicht bei Fehlermeldungen.
  CASE sy-dynnr.
    WHEN '1000'.
    WHEN '1200'.
      pacarr2 = wasflight-carrid.
      paconn2 = wasflight-connid.
      padate2 = wasflight-fldate.
  ENDCASE.

*----------------------------------------------------------------
AT SELECTION-SCREEN ON pacarrid.
*Spezielle Eingabepr fung f r ein Selektionsobjekt.
*Bei Fehlermeldung (MESSAGE e...) oder Warnung (MESSAGE w...)
*ist nur dieses Objekt zur Korrektur offen, alle anderen Objekte
*sind nicht eingabebereit.
  IF pacarrid IS INITIAL.
    MESSAGE e000 WITH 'Fluggesellschaft fehlt'.
  ENDIF.
  AUTHORITY-CHECK OBJECT 'S_CARRID'
           ID 'CARRID' FIELD pacarrid
           ID 'ACTVT' FIELD '03'.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Berechtigung f r Fluggesellschaft'.
  ENDIF.

*----------------------------------------------------------------
AT SELECTION-SCREEN ON HELP-REQUEST FOR soplane-low.
*Spezielle F1-Hilfe (Felddoku) f r ein Selektionsobjekt.
  MESSAGE i000 WITH 'Spezielle Feldhilfe (F1)'.

*----------------------------------------------------------------
AT SELECTION-SCREEN ON VALUE-REQUEST FOR soplane-low.
*Spezielle F4-Hilfe (Suchhilfe) f r ein Selektionsobjekt.
  MESSAGE i000 WITH 'Spezielle Suchhilfe (F4)'.

*----------------------------------------------------------------
AT SELECTION-SCREEN ON BLOCK 1.
*Spezielle Eingabepr fung f r die Selektionsobjekte eines Blocks.
*Bei Fehlermeldung (MESSAGE e...) oder Warnung (MESSAGE w...)
*sind nur die Objekte dieses Bocks zur Korrektur offen, alle
*anderen Objekte sind nicht eingabebereit.
  IF soconnid IS INITIAL
    AND socityto IS INITIAL AND socityfr IS INITIAL.
    MESSAGE e000 WITH 'Entweder Flugnr. oder St dte'.
  ENDIF.

*----------------------------------------------------------------
AT SELECTION-SCREEN ON BLOCK 2.
  IF sofldate IS INITIAL.
    MESSAGE e000 WITH 'Flugtermin fehlt'.
  ENDIF.
  IF padauer2 = 'X'..
    LOOP AT sofldate.
      sofldate-option = 'BT'.
      sofldate-high = sofldate-low + 6.
      MODIFY sofldate.
    ENDLOOP.
  ENDIF.
  IF padauer3 = 'X'..
    LOOP AT sofldate.
      sofldate-option = 'BT'.
      sofldate-high = sofldate-low + 60.
      MODIFY sofldate.
    ENDLOOP.
  ENDIF.

*----------------------------------------------------------------
AT SELECTION-SCREEN.
*Allgemeine Eingabepr fung f r alle Selektionsobjekte
*Bei Fehlermeldung sind alle Objekte eingabebereit.
*Eingabe der Rohdaten von DB
  CASE sy-dynnr.
    WHEN 1000.
      SELECT * FROM ychview_flugterm
        INTO CORRESPONDING FIELDS OF TABLE itsflight
        WHERE carrid   EQ pacarrid
          AND connid   IN soconnid
          AND cityto   IN socityto
          AND cityfrom IN socityfr
          AND fldate   IN sofldate.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Flugverbindungen gefunden'.
      ENDIF.

    WHEN 1200.
      SELECT * FROM sbook
      INTO CORRESPONDING FIELDS OF TABLE itsbook
      WHERE carrid     EQ wasflight-carrid
        AND connid     EQ wasflight-connid
        AND fldate     EQ wasflight-fldate
        AND bookid     IN sobookid
        AND order_date IN soordate
        AND cancelled  EQ ' '.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Flugbuchungen gefunden'.
      ENDIF.
  ENDCASE.

*----------------------------------------------------------------
START-OF-SELECTION.
*Verarbeitung der Rohdaten
  LOOP AT itsflight INTO wasflight.
    wasflight-seatsfree = wasflight-seatsmax - wasflight-seatsocc.
    MODIFY itsflight FROM wasflight.
  ENDLOOP.

*----------------------------------------------------------------
END-OF-SELECTION.
*Ausgabe der Grundliste
  LOOP AT itsflight INTO wasflight.
    NEW-LINE.
    WRITE: AT tab01 sy-vline,
                    wasflight-carrid     COLOR COL_KEY NO-GAP,
                    wasflight-connid     COLOR COL_KEY,
           AT tab02 sy-vline,
                    wasflight-fldate     COLOR COL_KEY,
           AT tab03 sy-vline,
                    wasflight-seatsmax   COLOR COL_NORMAL,
           AT tab04 sy-vline,
                    wasflight-seatsfree  COLOR COL_NORMAL,
           AT tab05 sy-vline,
                    wasflight-cityfrom  COLOR COL_NORMAL,
                    wasflight-cityto    COLOR COL_NORMAL,
           AT sy-linsz sy-vline.
    HIDE:  wasflight.
  ENDLOOP.
  CLEAR wasflight.

*----------------------------------------------------------------
AT LINE-SELECTION.
*Ausgabe der Verzweigungsliste
  CASE sy-lsind.
    WHEN 1.
      IF wasflight IS INITIAL.
        MESSAGE e000 WITH 'Cursor falsch'.
      ENDIF.
      CALL SELECTION-SCREEN 1200 STARTING AT 20 05.
*     a) Parameter bergabe f r Suchhilfe "YCHHILFE_CONNID'
*        in Ereignisblock "AT SELECTION-SCREEN OUTPUT".
*     b) Lesen "SBOOK"-Daten in interne Tabelle "ITSBOOK"
*        in Ereignisblock "AT SELECTION-SCREEN":
      LOOP AT itsbook INTO wasbook.
        NEW-LINE.
        WRITE: AT tab01 sy-vline,
                        wasbook-carrid     COLOR COL_KEY NO-GAP,
                        wasbook-connid     COLOR COL_KEY,
               AT tab02 sy-vline,
                        wasbook-fldate     COLOR COL_KEY,
               AT tab03 sy-vline,
                        wasbook-bookid     COLOR COL_KEY,
               AT tab04 sy-vline,
                        wasbook-customid   COLOR COL_NORMAL,
               AT tab05 sy-vline,
                        wasbook-order_date COLOR COL_NORMAL,
               AT sy-linsz sy-vline.
      ENDLOOP.
      CLEAR wasflight.
    WHEN OTHERS.
      MESSAGE e000 WITH 'Keine weitere Aufl sung vorgesehen'.
  ENDCASE.

*----------------------------------------------------------------
TOP-OF-PAGE.
* berschrift der Grundliste
  SET TITLEBAR 'TITEL_GRUNDLISTE'.
  ULINE.
  FORMAT COLOR COL_HEADING.
  WRITE: AT tab01 sy-vline,
                  'Flugnr.'(101),
         AT tab02 sy-vline,
                  'Flugdatum'(102),
         AT tab03 sy-vline,
                  'Sitzkapazit t'(103),
         AT tab04 sy-vline,
                  'freie Pl tze'(104),
         AT tab05 sy-vline,
                  'von - nach'(105),
         AT sy-linsz sy-vline.
  ULINE.

*----------------------------------------------------------------
TOP-OF-PAGE DURING LINE-SELECTION.
* berschrift der verzweigungsliste
  SET TITLEBAR 'TITEL_VERZWEIGUNGSLISTE'.
  ULINE.
  FORMAT COLOR COL_HEADING.
  WRITE: AT tab01 sy-vline,
                  'Flugnum.'(101),
         AT tab02 sy-vline,
                  'Flugdatum'(102),
         AT tab03 sy-vline,
                  'Buchungsnr.'(203),
         AT tab04 sy-vline,
                  'Kundennr.'(204),
         AT tab05 sy-vline,
                  'Buchungsdatum'(205),
         AT sy-linsz sy-vline.
  ULINE.
