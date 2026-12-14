REPORT  ych_dg4_log_db_selektion MESSAGE-ID ychmsg.
*       Logische Datenbank, zus tzliche Selektion
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME
                                TITLE text-001.    "Flugzeugtyp
SELECT-OPTIONS   so_ptyp  FOR   sflight-planetype.
SELECTION-SCREEN END OF   BLOCK a.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
GET spfli.
  SKIP.
  WRITE:/ '  SPFLI:  ',
          spfli-carrid, spfli-connid,
          spfli-cityfrom, spfli-cityto.

GET sflight.
  CHECK so_ptyp.
  WRITE:/ '    SFLIGHT:',
          sflight-carrid, sflight-connid, sflight-fldate,
          sflight-planetype, sflight-seatsmax, sflight-seatsocc.
