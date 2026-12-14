REPORT  ych_af2_routinen MESSAGE-ID ychmsg.
*       Bausteintechnik, FORM-Routinen
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.

*Arbeitsfelder
DATA       anzahl  TYPE i.

*VERARBEITUNGSANWEISUNGEN========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges.

*Verarbeitung----------------------------------------------------
  LOOP AT itab INTO aber.

*Anlegen der leeren H llen der Routinen durch Vorw rtsnavigation
*(Cursor drauf und Doppelklick)

*Routine ohne Schnittstelle
    PERFORM rechnen_freie.

*Routine mit Schnittstelle
    PERFORM rechnen_auslastung
      USING    aber-seatsmax
               aber-seatsocc
      CHANGING aber-prozent.

    MODIFY itab FROM aber.
  ENDLOOP.

*Routine mit interner Tabelle in Schnittstelle
  PERFORM zaehlen_zeilen
    USING    itab
    CHANGING anzahl.

*Ausgabe---------------------------------------------------------
  WRITE:/ 'Anzahl Zeilen:', anzahl.
  ULINE.
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: aber-carrid, aber-connid, aber-fldate, aber-prozent,
           aber-seatsmax, aber-seatsocc, aber-seatsfree.
  ENDLOOP.

*FORMROUTINEN====================================================

  INCLUDE ych_af2_routinen_form.
