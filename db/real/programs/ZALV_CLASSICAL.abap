REPORT zalv_classical.

INCLUDE zalv_top.
INCLUDE zalv_sel.
INCLUDE zalv_get.
INCLUDE zalv_fetch.
INCLUDE zalv_disp.
INCLUDE zalv_field.

DATA go_obj TYPE REF TO zcl_alv.

START-OF-SELECTION.
  CREATE OBJECT go_obj.
  go_obj->execute( ).
