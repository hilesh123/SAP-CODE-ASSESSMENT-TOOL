REPORT  ych_af1_ereignisbloecke MESSAGE-ID ychmsg.
*       Bausteintechnik, Ereignisbl cke
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.

*VERARBEITUNGSANWEISUNGEN========================================
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY prozent DESCENDING.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc,
            aber-prozent, aber-seatsfree.
  ENDLOOP.
  ULINE.

*----------------------------------------------------------------
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

*----------------------------------------------------------------
*Weitere Ereignisbl cke
INITIALIZATION.
  MOVE 'AZ' TO flugges.
  MOVE 'AZ' TO flugges. "wg Debugger, h lt bei ltz. Befehl nicht an

*----------------------------------------------------------------
TOP-OF-PAGE.
  WRITE:/ 'Fluggesellschaft:', flugges.
  ULINE.
