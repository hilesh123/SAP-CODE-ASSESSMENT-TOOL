REPORT  ych_ag1_selektion_grundlagen MESSAGE-ID ychmsg.
*       Selektionsbild, Grundlagen
*=========================================================
*DB-Schnittstelle
DATA    itab  TYPE TABLE OF ychstruk_flugauswert.
DATA    aber  LIKE LINE OF itab.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF  BLOCK 1 WITH FRAME TITLE text-001.
PARAMETERS       flugges   LIKE  aber-carrid.
SELECT-OPTIONS   flugnum   FOR   aber-connid.
SELECTION-SCREEN END OF    BLOCK 1.

SELECTION-SCREEN BEGIN OF  BLOCK 2 WITH FRAME TITLE text-002.
SELECT-OPTIONS   flugdat   FOR   aber-fldate.
SELECTION-SCREEN END OF    BLOCK 2.

*=========================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM sflight
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid =  flugges
           AND connid IN flugnum
           AND fldate IN flugdat.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM sflight
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid =  flugges
           AND connid IN flugnum
           AND fldate IN flugdat.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc.
  ENDLOOP.
