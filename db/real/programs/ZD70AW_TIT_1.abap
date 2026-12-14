REPORT  zd70aw_tit_1.

DATA: wa_scarr   TYPE scarr,
      wa_spfli   TYPE spfli.


START-OF-SELECTION.

  PERFORM display_struct_fieldnames  USING wa_scarr.

  SKIP.

  PERFORM display_struct_fieldnames  USING wa_spfli.


*------------------------------------------------------------*

FORM display_struct_fieldnames
  USING  f_str TYPE any.

* Ermitteln Sie per RTTI die Namen der Strukturfelder in f_str
* und geben Sie sie aus.

ENDFORM.
