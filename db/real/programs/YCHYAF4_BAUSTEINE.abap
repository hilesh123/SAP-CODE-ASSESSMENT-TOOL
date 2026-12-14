REPORT  ych_af4_bausteine MESSAGE-ID ychmsg.
*       Bausteintechnik, Funktionsbausteine aufrufen
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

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

*Verarbeitung
  LOOP AT itab INTO aber.

    PERFORM aufruf_funktionsbausteine.

    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabe
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: aber-carrid, aber-connid, aber-fldate, aber-prozent,
           aber-seatsmax, aber-seatsocc, aber-seatsfree.
  ENDLOOP.

*FORMROUTINEN====================================================
FORM aufruf_funktionsbausteine.


ENDFORM.
