REPORT  ych_d04y_logdb_loesung_1 LINE-SIZE 83.
*       Logische Datenbank, L sung 1
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight, sbook.

*Arbeitsfelder
DATA    free_seats TYPE sflight-seatsocc.

*Verarbeitungsanweisungen========================================
INITIALIZATION.
  carrid-sign   = 'I'.
  carrid-option = 'EQ'.
  carrid-low    = 'LH'.
  APPEND carrid.

  fldate-sign   = 'I'.
  fldate-option = 'BT'.
  fldate-low    = sy-datum - 30.
  fldate-high   = sy-datum.
  APPEND fldate.

*----------------------------------------------------------------
GET spfli.
  FORMAT COLOR COL_HEADING.
  WRITE:/ sy-vline,
          spfli-carrid,
          spfli-connid,
          spfli-cityfrom,
          spfli-airpfrom,
          spfli-cityto,
          spfli-airpto,
          AT sy-linsz sy-vline.
*----------------------------------------------------------------
GET sflight.
  free_seats = sflight-seatsmax - sflight-seatsocc.
  FORMAT COLOR COL_NORMAL.
  WRITE:/ sy-vline,
          sflight-fldate,
          sflight-price CURRENCY sflight-currency,
          sflight-currency,
          sflight-planetype,
          sflight-seatsmax,
          sflight-seatsocc,
          free_seats,
          AT sy-linsz sy-vline.
*----------------------------------------------------------------
GET sbook.
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
  WRITE:/ sy-vline,
          sbook-bookid,
          sbook-customid,
          sbook-smoker,
          sbook-luggweight UNIT sbook-wunit,
          sbook-wunit,
          AT sy-linsz sy-vline.
