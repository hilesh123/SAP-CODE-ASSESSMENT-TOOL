REPORT ZCL_PROG.

DATA: lt_emp TYPE TABLE OF ZSTD_TABLE,
      ls_emp TYPE ZSTD_TABLE.

SELECT *
  FROM ZSTD_TABLE
  INTO TABLE lt_emp.

IF sy-subrc = 0.

  LOOP AT lt_emp INTO ls_emp.

    WRITE: / 'Employee ID :', ls_emp-ZSTD_ROLLNO,
           'Name :', ls_emp-ZSTD_FNAME,
           'Salary :', ls_emp-ZSTD_MARKS.

  ENDLOOP.

ELSE.
  WRITE: 'No records found in the table.'.
ENDIF.
