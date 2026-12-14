*&---------------------------------------------------------------------*
*& Report  ZBUTEST01                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbutest01                               .

DATA: ls_viradocitem TYPE viradocitem,
      ld_counter     TYPE i.


SELECT * FROM viradocitem INTO ls_viradocitem
                               WHERE objnr = 'IS10000000000000009'.
ADD 1 TO ld_counter.
WRITE: / ls_viradocitem-objnr,ls_viradocitem-partnerobjnr.
WRITE:   ls_viradocitem-condtype,ls_viradocitem-amount.
WRITE:   ls_viradocitem-refguid,ls_viradocitem-refguidorigin.
ENDSELECT.

WRITE: / ld_counter.
