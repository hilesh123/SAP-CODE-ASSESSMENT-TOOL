REPORT ZEMPLOYEE_REPORT.

TABLES: ZEMPLOYEE_MGMT1.

SELECT-OPTIONS: S_DEPT FOR ZEMPLOYEE_MGMT1-DEPARTMENT,
                S_SAL  FOR ZEMPLOYEE_MGMT1-SALARY.

START-OF-SELECTION.

  SELECT * FROM ZEMPLOYEE_MGMT1
    INTO TABLE @DATA(lt_emp)
    WHERE department IN @S_DEPT
      AND salary     IN @S_SAL.

  LOOP AT lt_emp INTO DATA(ls_emp).
    WRITE: / ls_emp-emp_id,
             ls_emp-emp_name,
             ls_emp-department,
             ls_emp-doj,
             ls_emp-salary.
  ENDLOOP.
