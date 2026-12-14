REPORT  ych_b13a_db_zugriff.

*=======================================================================
PARAMETERS flugges     TYPE sflight-carrid DEFAULT 'LH'.
PARAMETERS flugnum     TYPE sflight-connid DEFAULT '400'.

DATA       aber        TYPE spfli.

*-----------------------------------------------------------------------
DATA       ragent      TYPE REF TO ychcl_b13a_agent.

*=======================================================================
LOAD-OF-PROGRAM.
  CREATE OBJECT ragent.

AT SELECTION-SCREEN.
  CALL METHOD ragent->lesen_flugverbindung
    EXPORTING
      xcarrid = flugges
      xconnid = flugnum
    IMPORTING
      xaber   = aber
    EXCEPTIONS
      fehler  = 1.
  IF sy-subrc NE 0.
    MESSAGE 'Daten nicht gefunden' TYPE 'E'.
  ENDIF.

END-OF-SELECTION.
  WRITE: / aber-carrid, aber-connid, aber-cityfrom, aber-cityto.
