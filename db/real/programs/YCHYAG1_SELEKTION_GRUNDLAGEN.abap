REPORT  ych_ag1_selektion_grundlagen MESSAGE-ID ychmsg.
*       Selektionsbild, Grundlagen
*=========================================================
*DB-Schnittstelle
DATA    itab  TYPE TABLE OF ychstruk_flugauswert.
DATA    aber  LIKE LINE OF itab.

*GUI-Schnittstelle
PARAMETERS       flugges   LIKE aber-carrid.
PARAMETERS       flugnum   LIKE aber-connid.

*=========================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM sflight
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges
           AND connid = flugnum.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.


START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM sflight
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges
           AND connid = flugnum.

*Ausgabe
END-OF-SELECTION.
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc.
  ENDLOOP.
