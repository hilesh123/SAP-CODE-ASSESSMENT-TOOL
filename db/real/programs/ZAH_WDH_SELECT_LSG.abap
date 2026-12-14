REPORT  zah_wdh_select_lsg.

DATA:
  BEGIN OF gs_booking,
    carrid TYPE sbook-carrid,
    connid TYPE sbook-connid,
    fldate TYPE sbook-fldate,
    bookid TYPE sbook-bookid,
  END OF gs_booking,

  gt_booking LIKE TABLE OF gs_booking.

DATA:
  gv_line TYPE sy-linno,
  gv_time TYPE i.

PARAMETERS:
  pa_bad   RADIOBUTTON GROUP rad,
  pa_cor   RADIOBUTTON GROUP rad,
  pa_wher  RADIOBUTTON GROUP rad,
  pa_arry  RADIOBUTTON GROUP rad,
  pa_local RADIOBUTTON GROUP rad.
SELECTION-SCREEN SKIP 2.

DATA:
  gt_sbook TYPE TABLE OF sbook,
  gs_sbook LIKE LINE OF gt_sbook.
PARAMETERS:
  pa_car TYPE s_carr_id DEFAULT 'AA'.

GET RUN TIME FIELD gv_time.

CASE 'X'.

* Datenselektion ohne jede Optimierung
  WHEN pa_bad.
    SELECT *
      FROM sbook
      INTO gs_sbook.
      IF gs_sbook-carrid = pa_car.
        WRITE:
          / gs_sbook-carrid,
            gs_sbook-connid,
            gs_sbook-fldate,
            gs_sbook-bookid.
      ENDIF.
    ENDSELECT.

* Datenselektion
*** mit Spaltenauswahl
  WHEN pa_cor.
    SELECT carrid connid fldate bookid
    FROM sbook
    INTO CORRESPONDING FIELDS OF gs_sbook.
      IF gs_sbook-carrid = pa_car.
        WRITE:
          / gs_sbook-carrid,
            gs_sbook-connid,
            gs_sbook-fldate,
            gs_sbook-bookid.
      ENDIF.
    ENDSELECT.

* Datenselektion
*** mit Spaltenauswahl und
*** Ber cksichtigung des Selektionsparameters in der where-Klausel
  WHEN pa_wher.
    SELECT carrid connid fldate bookid
      FROM sbook
      INTO CORRESPONDING FIELDS OF gs_sbook
      WHERE carrid = pa_car.
      WRITE:
        / gs_sbook-carrid,
          gs_sbook-connid,
          gs_sbook-fldate,
          gs_sbook-bookid.
    ENDSELECT.

* Dateneselektion
*** mit Array-Fetch statt select-Schleife
*** mit Spaltenauswahl und
*** Ber cksichtigung des Selektionsparameters in der where-Klausel
  WHEN pa_arry.
    SELECT carrid connid fldate bookid
      FROM sbook
      INTO CORRESPONDING FIELDS OF TABLE gt_sbook
      WHERE carrid = pa_car.
    LOOP AT gt_sbook
      INTO gs_sbook.
      WRITE:
        / gs_sbook-carrid,
          gs_sbook-connid,
          gs_sbook-fldate,
          gs_sbook-bookid.
    ENDLOOP.

* Dateneselektion
*** mit eigens definierter work area und itab
*** mit Array-Fetch statt select-Schleife
*** mit Spaltenauswahl und
*** Ber cksichtigung des Selektionsparameters in der where-Klausel
  WHEN pa_local.
    SELECT carrid connid fldate bookid
      FROM sbook
      INTO TABLE gt_booking
      WHERE carrid = pa_car.
    LOOP AT gt_booking
      INTO gs_booking.
      WRITE:
        / gs_booking-carrid,
          gs_booking-connid,
          gs_booking-fldate,
          gs_booking-bookid.
    ENDLOOP.

ENDCASE.


* Befehle zum Messen und Ausgeben der ben tigten Zeit.
GET RUN TIME FIELD gv_time.
SKIP.
FORMAT COLOR COL_NEGATIVE.
gv_line = sy-linno - sy-srows + 2.
IF gv_line < 0. gv_line = 1. ENDIF.
WRITE: / 'Ben tigte Zeit in Mikrosekunden:'(001), gv_time.
SCROLL LIST TO FIRST PAGE LINE gv_line.
