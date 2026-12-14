REPORT     ych_ah2_liste_aufbereitung MESSAGE-ID ychmsg.
*          Liste, Aufbereitung
*===========================================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.
PARAMETERS flugnum LIKE aber-connid DEFAULT '400'.

*Arbeitsfelder
CONSTANTS: pos1    TYPE i VALUE 1,
           pos2    TYPE i VALUE 15,
           pos3    TYPE i VALUE 30,
           pos4    TYPE i VALUE 45,
           pos5    TYPE i VALUE 60.

*===========================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges AND connid = flugnum.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges AND connid = flugnum.

*Verarbeitungsteil
  LOOP AT itab INTO aber.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabe
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: aber-carrid,
           aber-connid,
           aber-fldate,
           aber-seatsmax,
           aber-seatsocc,
           aber-prozent.
  ENDLOOP.

*----------------------------------------------------------------
