REPORT  ych_d04y_logdb_loesung_2 LINE-SIZE 83.
*       Logische Datenbank, L sung 2
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES:  spfli, sflight, sbook.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME.
SELECT-OPTIONS   so_ordat FOR sbook-order_date.
SELECTION-SCREEN END OF   BLOCK a.

SELECTION-SCREEN BEGIN OF BLOCK b WITH FRAME.
PARAMETERS       rb_linie RADIOBUTTON GROUP b.
PARAMETERS       rb_chart RADIOBUTTON GROUP b.
SELECTION-SCREEN END OF   BLOCK b.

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

  so_ordat-sign   = 'I'.
  so_ordat-option = 'BT'.
  so_ordat-low    = sy-datum - 30.
  so_ordat-high   = sy-datum.
  APPEND so_ordat.


GET spfli.
  CASE 'X'.
    WHEN rb_linie. CHECK spfli-fltype = ' '.
    WHEN rb_chart. CHECK spfli-fltype = 'X'.
  ENDCASE.
  FORMAT COLOR COL_HEADING INTENSIFIED OFF.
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
  CHECK so_ordat.
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
  WRITE:/ sy-vline,
          sbook-bookid,
          sbook-order_date,
          sbook-customid,
          sbook-smoker,
          sbook-luggweight UNIT sbook-wunit,
          sbook-wunit,
          AT sy-linsz sy-vline.

*----------------------------------------------------------------
GET sflight LATE.
  ULINE.

*----------------------------------------------------------------
GET spfli LATE.
  ULINE.
  NEW-PAGE.
