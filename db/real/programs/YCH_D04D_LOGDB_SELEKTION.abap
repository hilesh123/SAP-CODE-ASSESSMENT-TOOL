REPORT  ych_d04d_logdb_selektion MESSAGE-ID ychmsg.
*       Logische Datenbank, zus tzliche Selektion
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight.

*GUI-Schnittstelle
*eigene Selektionen, unter den Standard-Selektionen
SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME
                                TITLE text-001.    "Flugzeugtyp
SELECT-OPTIONS   so_pltyp FOR   sflight-planetype.
SELECTION-SCREEN END OF   BLOCK a.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
INITIALIZATION.
  REFRESH carrid.
  CLEAR carrid.
  carrid-sign   = 'I'.
  carrid-option = 'EQ'.
  carrid-low    = 'LH'.
  APPEND carrid.

  REFRESH so_pltyp.
  CLEAR so_pltyp.
  so_pltyp-sign   = 'I'.
  so_pltyp-option = 'EQ'.
  so_pltyp-low    = 'A310-300'.
  APPEND so_pltyp.


GET spfli.
  SKIP.
  WRITE:/ '  SPFLI:  ',
          spfli-carrid, spfli-connid,
          spfli-cityfrom, spfli-cityto.

GET sflight.
  CHECK so_pltyp.             "<-- Aufruf einer eigenen Selektion
  WRITE:/ '    SFLIGHT:',
          sflight-carrid, sflight-connid, sflight-fldate,
          sflight-planetype, sflight-seatsmax, sflight-seatsocc.
