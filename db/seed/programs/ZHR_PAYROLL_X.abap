REPORT zhr_payroll_x.

DATA lv_pass TYPE string VALUE 'DUMMY_PASSWORD'.

START-OF-SELECTION.
  CALL FUNCTION 'HR_READ_INFOTYPE'
    EXPORTING
      pernr = '00000001'
      infty = '0008'.
  WRITE: / lv_pass.
