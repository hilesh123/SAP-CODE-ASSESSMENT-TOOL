REPORT  zd70aw_tis_1.

DATA: wa_scarr   TYPE scarr,
      wa_spfli   TYPE spfli.


START-OF-SELECTION.

  PERFORM display_struct_fieldnames  USING wa_scarr.

  SKIP.

  PERFORM display_struct_fieldnames  USING wa_spfli.


*------------------------------------------------------------*

FORM display_struct_fieldnames
  USING  f_str TYPE any.

  DATA: lr_strdescr TYPE REF TO cl_abap_structdescr,
        lwa_comp    TYPE abap_compdescr.

  lr_strdescr ?= cl_abap_typedescr=>describe_by_data( f_str ).

  LOOP AT lr_strdescr->components INTO lwa_comp.
    WRITE lwa_comp-name.
  ENDLOOP.

ENDFORM.
