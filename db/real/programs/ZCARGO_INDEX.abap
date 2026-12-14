*&---------------------------------------------------------------------*
*& Report  ZCARGO_INDEX                                                *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zcargo_index                  .

DATA: wa_zcargo LIKE zcargo.

SELECT-OPTIONS so_cus FOR wa_zcargo-customid
               default '00000001' to '00000100'..

SELECT * FROM zcargo INTO wa_zcargo
WHERE customid IN so_cus.
ENDSELECT.
