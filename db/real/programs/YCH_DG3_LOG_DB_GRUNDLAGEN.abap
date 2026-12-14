REPORT  ych_dg3_log_db_grundlagen MESSAGE-ID ychmsg.
*       Logische Datenbank, Grundlagen
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight, sbook.

*GUI-Schnittstelle

*Arbeitsfelder
DATA:   zwisum1  TYPE sflight-seatsocc,
        zwisum2  TYPE sflight-seatsocc,
        endsum   TYPE sflight-seatsocc.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
START-OF-SELECTION.
  WRITE:/ 'Listenanfang'.
  endsum = 0.

GET spfli.
  WRITE:/ '  SPFLI:  ',
          spfli-carrid, spfli-connid,
          spfli-cityfrom, spfli-cityto.
  zwisum2 = 0.

GET sflight.
  WRITE:/ '    SFLIGHT:',
          sflight-carrid, sflight-connid, sflight-fldate,
          sflight-seatsmax, sflight-seatsocc.
  zwisum1 = 0.

GET sbook.
  WRITE:/ '      SBOOK:  ',
          sbook-carrid, sbook-connid, sbook-fldate, sbook-bookid,
          sbook-customid, sbook-order_date, sbook-cancelled.
  ADD 1 TO zwisum1.

GET sflight LATE.
  WRITE:/ '    Zwischensumme 1:',
          zwisum1 UNDER sflight-seatsocc.
  SKIP.
  ADD zwisum1 TO zwisum2.

GET spfli LATE.
  WRITE:/ '  Zwischensumme 2:',
          zwisum2 UNDER sflight-seatsocc.
  SKIP.
  ADD zwisum2 TO endsum.

END-OF-SELECTION.
  WRITE:/ 'Endsumme:',
          endsum UNDER sflight-seatsocc.
