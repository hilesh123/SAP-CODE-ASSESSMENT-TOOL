REPORT ZALL_ENTRIES1.

INCLUDE zmm_mat_top.
INCLUDE zmm_mat_sel.
INCLUDE zmm_mat_fetch.
INCLUDE zmm_mat_get.
INCLUDE zmm_mat_disp.

START-OF-SELECTION.
  DATA(go_report) = NEW lcl_mat_report( ).
  go_report->execute( ).
