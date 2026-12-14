REPORT zhr_util.

FORM get_employee_name USING iv_pernr TYPE pernr_d
                       CHANGING cv_name TYPE char40.
  SELECT SINGLE ename FROM pa0001 INTO cv_name
    WHERE pernr = iv_pernr.
ENDFORM.
