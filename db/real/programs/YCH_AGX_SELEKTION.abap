REPORT  ych_agx_selektion.
*        bung: Liste mit Selektionsm glichkeit
*=========================================================
*DB-Schnittstelle
DATA    itab  TYPE TABLE OF ychstruk_flugauswert.
DATA    aber  LIKE LINE OF itab.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF  BLOCK 1 WITH FRAME TITLE text-001.
PARAMETERS       flugges   LIKE  aber-carrid.
SELECTION-SCREEN END OF    BLOCK 1.

SELECTION-SCREEN BEGIN OF  BLOCK 2 WITH FRAME TITLE text-002.
SELECT-OPTIONS   flugnum   FOR   aber-connid NO INTERVALS.
SELECTION-SCREEN END OF    BLOCK 2.

SELECTION-SCREEN BEGIN OF  BLOCK 3 WITH FRAME TITLE text-003.
SELECT-OPTIONS   flugdat   FOR   aber-fldate.
SELECTION-SCREEN END OF    BLOCK 3.

*=========================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid =  flugges
           AND connid IN flugnum
           AND fldate IN flugdat.
  IF sy-subrc NE 0.
    MESSAGE 'Keine Daten' TYPE 'E'.
  ENDIF.

  IF flugges = 'AZ'.
    MESSAGE 'Fluggesellschaft AZ nicht selektieren' TYPE 'E'.
  ENDIF.

  AUTHORITY-CHECK OBJECT 'S_CARRID'
           ID 'CARRID' FIELD flugges
           ID 'ACTVT' FIELD '03'.
  IF sy-subrc NE 0.
    MESSAGE 'Keine Berechtigung' TYPE 'E'.
  ENDIF.



START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax cityfrom cityto carrname
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid =  flugges
           AND connid IN flugnum
           AND fldate IN flugdat.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate, aber-seatsmax,
            aber-cityfrom, aber-cityto, aber-carrname.
  ENDLOOP.
