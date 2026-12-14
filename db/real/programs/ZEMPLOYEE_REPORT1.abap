REPORT ZEMPLOYEE_REPORT1.


TABLES: ZEMPLOYEE_MGMT1.

SELECT-OPTIONS: S_DEPT FOR ZEMPLOYEE_MGMT1-DEPARTMENT,
                S_SAL  FOR ZEMPLOYEE_MGMT1-SALARY.

DATA: lt_emp TYPE TABLE OF ZEMPLOYEE_MGMT1.

START-OF-SELECTION.
  PERFORM validate_inputs.
  PERFORM fetch_employees.
  PERFORM display_alv.

FORM validate_inputs.
  IF s_sal-low > s_sal-high AND s_sal-high <> 0.
    MESSAGE 'Salary From > To - Wrong!' TYPE 'E'.
  ENDIF.
ENDFORM.

FORM fetch_employees.
  SELECT * FROM ZEMPLOYEE_MGMT1
    INTO TABLE @lt_emp
    WHERE department IN @S_DEPT
      AND salary IN @S_SAL.
ENDFORM.

FORM display_alv.
  LOOP AT lt_emp INTO DATA(ls_emp).
    WRITE: / ls_emp-emp_id, ls_emp-emp_name,
             ls_emp-department, ls_emp-doj, ls_emp-salary.
  ENDLOOP.
ENDFORM.
