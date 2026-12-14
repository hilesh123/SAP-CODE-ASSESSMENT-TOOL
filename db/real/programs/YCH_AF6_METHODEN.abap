REPORT  YCH_AF6_METHODEN MESSAGE-ID ychmsg.
*       Bausteintechnik, Methoden aufrufen
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE OF itab.

*----------------------------------------------------------------
*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.

*----------------------------------------------------------------
*ABAP Objekts, Objekt-Definition
DATA       aufgabe TYPE REF TO ychclass_flugauswertung.


*VERARBEITUNGSANWEISUNGEN========================================
*ABAP Objects, Objekt-Initialisierung
LOAD-OF-PROGRAM.
  CREATE OBJECT aufgabe.

*----------------------------------------------------------------
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges.

*Verarbeitung
  LOOP AT itab INTO aber.

    PERFORM aufruf_methoden.

    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabe
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: aber-carrid, aber-connid, aber-fldate,
           aber-seatsmax, aber-seatsocc,
           aber-prozent, aber-seatsfree.
  ENDLOOP.

*FORMROUTINEN====================================================
*ABAP Objects, Methoden-Aufrufe
FORM aufruf_methoden.

  CALL METHOD aufgabe->eingeben_daten
    EXPORTING
      xkapazitaet         = aber-seatsmax
      xbelegung           = aber-seatsocc
    EXCEPTIONS
      division_durch_null = 1
      ueberbelegung       = 2
      OTHERS              = 3.
  CASE sy-subrc.
    WHEN 1. MESSAGE a000 WITH 'Kapazit t = Null'.
    WHEN 2. MESSAGE a000 WITH 'Belegung > Kapazit t'.
    WHEN 3. MESSAGE a000 WITH 'Systemfehler'.
  ENDCASE.

  CALL METHOD aufgabe->rechnen_freie
    IMPORTING
      xfreie = aber-seatsfree.

  CALL METHOD aufgabe->rechnen_auslastung
    IMPORTING
      xprozent = aber-prozent.

ENDFORM.
