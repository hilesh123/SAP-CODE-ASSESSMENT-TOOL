REPORT  zah_se16_ALV.

PARAMETERS:
  pa_tab TYPE dd02t-tabname VALUE CHECK MEMORY ID dtb,
  pa_cnt TYPE rseumod-tbmaxsel DEFAULT 200.

DATA:
  itab TYPE REF TO data,
  gr_alv TYPE REF TO cl_salv_table.


FIELD-SYMBOLS:
  <tab>  TYPE ANY TABLE.

START-OF-SELECTION.
  CREATE DATA itab TYPE TABLE OF (pa_tab).
  ASSIGN itab->* TO <tab>.

  SELECT * UP TO pa_cnt ROWS
    FROM (pa_tab) INTO TABLE <tab>.

  CALL METHOD CL_SALV_TABLE=>FACTORY
    IMPORTING
      R_SALV_TABLE   = gr_alv
    CHANGING
      T_TABLE        = <tab>.

gr_alv->display( ).
