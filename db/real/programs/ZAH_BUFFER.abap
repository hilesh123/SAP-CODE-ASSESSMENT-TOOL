*&---------------------------------------------------------------------*
*& Report  ZAH_BUFFER
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_buffer.

********************************************************************
* table ZCARGO must have been created before this program can be run
********************************************************************

*DATA:
*  wa_zcargo TYPE zcargo.
*PARAMETERS:
*  pa_date TYPE sy-datum DEFAULT sy-datum.
*
*INITIALIZATION.
*  pa_date+6 = 28.
*
*START-OF-SELECTION.
*
*  SELECT SINGLE *
*    FROM zcargo
*    INTO wa_zcargo
*    WHERE carrid = 'LH' AND
*          connid = '400' AND
*          fldate = pa_date.
*  WRITE:
*    / wa_zcargo-carrid,
*      wa_zcargo-connid,
*      wa_zcargo-fldate,
*      wa_zcargo-cargo_id.
