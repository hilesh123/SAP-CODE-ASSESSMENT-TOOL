*&---------------------------------------------------------------------*
*& Report  ZBUTEST06                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbutest06                              .

DATA: ls_viradocitem TYPE viradocitem,
      ls_viradoc     TYPE viradoc,
      ld_amount      TYPE reraamount,
      ld_belnr       TYPE bkpf-belnr,
      ld_augbl       TYPE bseg-augbl,
      ld_counter     TYPE i.


SELECT * FROM viradoc INTO ls_viradoc
WHERE refdocid = '00000029200300000011'.

ENDSELECT.
IF sy-subrc = 0.
  WRITE: / 'found'.
*  DELETE FROM viradocitem WHERE docguid = ls_viradoc-docguid.
*  DELETE FROM viradoc WHERE docguid = ls_viradoc-docguid.
ENDIF.
