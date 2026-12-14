
REPORT zbank_details1.



INCLUDE zbank_details_top.
INCLUDE zbank_details_field.
INCLUDE zbank_details_sel.
INCLUDE zbank_details_def.
INCLUDE zbank_details_imp.

*--- MAIN : START-OF-SELECTION - Main Report lone ---
START-OF-SELECTION.
  DATA(go_obj) = NEW lcl_bank( ).
  go_obj->execute( ).
