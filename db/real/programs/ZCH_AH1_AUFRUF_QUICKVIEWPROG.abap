REPORT  ych_ah1_rahmenprogramm.
*       Aufruf kopiertes QuickViewer-Programm
*=========================================================
*DB-Schnittstelle
DATA             aber      TYPE  ychstruk_flugauswert.

*GUI-Schnittstelle
SELECT-OPTIONS   flugges   FOR   aber-carrid.
SELECT-OPTIONS   flugnum   FOR   aber-connid.
SELECT-OPTIONS   flugdat   FOR   aber-fldate.

*=========================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid IN flugges
           AND connid IN flugnum
           AND fldate IN flugdat.
  IF sy-subrc NE 0.
    MESSAGE 'Keine Daten' TYPE 'E'.
  ENDIF.

  AUTHORITY-CHECK OBJECT 'S_CARRID'
           ID 'CARRID' FIELD flugges
           ID 'ACTVT'  FIELD '03'.
  IF sy-subrc NE 0.
    MESSAGE 'Keine Berechtigung' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.
*Aufruf QuickView-Programm
  SUBMIT ych_ah1_quickviewprogramm
    WITH sp$00001 IN flugges
    WITH sp$00002 IN flugnum
    WITH sp$00003 IN flugdat
    AND RETURN.
