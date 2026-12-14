REPORT ZCOMMIT_WORK.

UPDATE ZEMPLOYEE1
  SET SALARY = 40000
  WHERE EMP_ID = '10001'.

IF SY-SUBRC = 0.
  COMMIT WORK.
  WRITE: 'Employee salary updated and committed'.
ELSE.
  WRITE: 'Employee not found'.
ENDIF.
