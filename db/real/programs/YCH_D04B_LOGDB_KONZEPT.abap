REPORT  ych_d04b_logdb_konzept MESSAGE-ID ychmsg.
*       Logische Datenbank, Konzept
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight, sbook.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
GET spfli.
  WRITE:/ '  SPFLI:  ',
          spfli-carrid, spfli-connid,
          spfli-cityfrom, spfli-cityto.
*----------------------------------------------------------------
GET sflight.
  WRITE:/ '    SFLIGHT:',
          sflight-carrid, sflight-connid, sflight-fldate,
          sflight-seatsmax, sflight-seatsocc.
*----------------------------------------------------------------
GET sbook.
  WRITE:/ '      SBOOK:  ',
          sbook-carrid, sbook-connid, sbook-fldate, sbook-bookid,
          sbook-customid, sbook-order_date, sbook-cancelled.
