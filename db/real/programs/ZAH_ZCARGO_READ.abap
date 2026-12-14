*&---------------------------------------------------------------------*
*& Report  ZAH_ZCARGO_READ
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_zcargo_read.

********************************************************************
* table ZCARGO must have been created before this program can be run
********************************************************************

*DATA:
*  wa_zcargo TYPE zcargo,
*  t1 TYPE i,
*  t2 LIKE t1,
*  t3 LIKE t1.
*SELECT-OPTIONS: so_id FOR wa_zcargo-customid DEFAULT 1 TO 200.
*
*START-OF-SELECTION.
*skip 3.
*GET RUN TIME FIELD t1.
*SELECT carrid connid fldate cargo_id customid
*  FROM zcargo
*  INTO CORRESPONDING FIELDS OF wa_zcargo
*  WHERE customid IN so_id.
*  WRITE:
*    / wa_zcargo-carrid,
*      wa_zcargo-connid,
*      wa_zcargo-fldate,
*      wa_zcargo-cargo_id,
*      wa_zcargo-customid.
*ENDSELECT.
*
*GET RUN TIME FIELD t2.
*t3 = t2 - t1.
*
*BACK.
*WRITE: / t3, 'micro seconds'(l01).
