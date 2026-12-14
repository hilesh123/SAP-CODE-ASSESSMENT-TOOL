REPORT ZBANK_DETAILS.


INCLUDE zbank2_top.
INCLUDE zbank2_sel.
INCLUDE zbank2_get.
INCLUDE zbank2_fetch.
INCLUDE zbank2_disp.
INCLUDE zbank2_field.

START-OF-SELECTION.
  DATA(go_obj) = NEW zcl_bank_bapi2( ).
  go_obj->execute( ).
