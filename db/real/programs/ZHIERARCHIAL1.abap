REPORT ZHIERARCHIAL1.


INCLUDE zmmn_top.
INCLUDE zmmn_sel.
INCLUDE zmmn_get.
INCLUDE zmmn_fetch.
INCLUDE zmmn_disp.
INCLUDE zmmn_field.

START-OF-SELECTION.
DATA(go_obj) = NEW zcl_mm_hier_new( ).


  go_obj->execute( ).
