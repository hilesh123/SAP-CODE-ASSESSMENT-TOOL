*&---------------------------------------------------------------------*
*& Report  ZAH_BADI_NEW
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zah_badi_new.

DATA:
  gr_badi TYPE REF TO zah_badi_vat.

PARAMETERS:
pa_price TYPE s_price DEFAULT '1000',
pa_cntry TYPE country DEFAULT 'D'.

START-OF-SELECTION.

  WRITE: / 'Old price:'(old), pa_price.

  TRY.
      GET BADI gr_badi
        FILTERS
          country = pa_cntry.

      CALL BADI gr_badi->calc_new_price
        EXPORTING
          im_price = pa_price
        RECEIVING
          re_price = pa_price.
    CATCH cx_badi.
  ENDTRY.

  WRITE: / 'New price:'(new), pa_price CURRENCY 'EUR'.
