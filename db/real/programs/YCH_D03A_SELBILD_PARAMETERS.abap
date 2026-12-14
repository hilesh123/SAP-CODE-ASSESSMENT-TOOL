REPORT  ych_d03a_selbild_parameters  MESSAGE-ID ychmsg.
*       Selektionsbild, Befehl PARAMETERS
*================================================================
*DB-Schnittselle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       iber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS pa_carr LIKE iber-carrid DEFAULT 'LH'.

SELECTION-SCREEN SKIP 1.

PARAMETERS cb_voll  AS CHECKBOX DEFAULT 'X'.         "Auslastung

PARAMETERS rb_low   RADIOBUTTON GROUP 1.                    "unter 50%
PARAMETERS rb_high  RADIOBUTTON GROUP 1 DEFAULT 'X'.        " ber  50%

*================================================================
AT SELECTION-SCREEN.
* Pr fung
  SELECT SINGLE * FROM ychview_fluege
    INTO CORRESPONDING FIELDS OF iber
    WHERE carrid = pa_carr.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine DB-Daten'. ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
* Eingabe
  SELECT * FROM ychview_fluege
    INTO CORRESPONDING FIELDS OF TABLE itab
    WHERE carrid = pa_carr.

*Verarbeitung
  LOOP AT itab INTO iber.
    iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
    MODIFY itab FROM iber.
  ENDLOOP.

* Ausgabe
  LOOP AT itab INTO iber.
    IF cb_voll = 'X'.
      IF rb_low  = 'X'. CHECK iber-prozent LT 50. ENDIF.
      IF rb_high = 'X'. CHECK iber-prozent GE 50. ENDIF.
    ENDIF.

    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-seatsmax, iber-seatsocc, iber-prozent.
  ENDLOOP.
  IF sy-subrc NE 0. MESSAGE i000 WITH 'Auswahl ohne Ergebnis'. ENDIF.
