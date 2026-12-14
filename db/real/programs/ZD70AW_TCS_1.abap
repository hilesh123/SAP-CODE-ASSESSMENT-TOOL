REPORT  zd70aw_tcs_1.

PARAMETERS dbtab(30).

DATA r_strdescr TYPE REF TO cl_abap_structdescr.
DATA r_tabdescr TYPE REF TO cl_abap_tabledescr.

DATA r_itab   TYPE REF TO data.
FIELD-SYMBOLS <itab> TYPE ANY TABLE.
DATA r_alvtab TYPE REF TO cl_salv_table.


r_strdescr ?= cl_abap_typedescr=>describe_by_name( dbtab ).

r_tabdescr = cl_abap_tabledescr=>create( p_line_type = r_strdescr ).

CREATE DATA r_itab TYPE HANDLE r_tabdescr.

ASSIGN r_itab->* TO <itab>.

SELECT * FROM (dbtab) INTO TABLE <itab>  UP TO 100 ROWS.

CALL METHOD cl_salv_table=>factory
  IMPORTING
    r_salv_table = r_alvtab
  CHANGING
    t_table      = <itab>.

r_alvtab->display( ).
