REPORT  ych_d04e_laufzeit1_logdb MESSAGE-ID ychmsg.
*       Laufzeit Logische Datenbank
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight, sbook.

*Verarbeitungsanweisungen========================================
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
