REPORT     ych_aex_exceptionliste MESSAGE-ID ychmsg.
*          Interne Tabellen,  bung Exceptionliste
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*----------------------------------------------------------------
*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.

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

*----------------------------------------------------------------
*Verarbeitung
  LOOP AT itab INTO aber.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.

*----------------------------------------------------------------
*Ausgabe
  LOOP AT itab INTO aber WHERE prozent > 95.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc, aber-prozent.
  ENDLOOP.
