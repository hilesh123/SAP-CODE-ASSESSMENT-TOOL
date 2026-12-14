REPORT zat_line_selection1.

INCLUDE zline_top.
INCLUDE zline_sel.
INCLUDE zline_get.

DATA go_obj TYPE REF TO zcl_line.

START-OF-SELECTION.
  CREATE OBJECT go_obj.
  go_obj->execute( ).

AT LINE-SELECTION.
  go_obj->line_selection( ).
