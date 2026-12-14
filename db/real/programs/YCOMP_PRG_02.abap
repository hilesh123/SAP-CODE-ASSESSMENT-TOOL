REPORT YCOMP_PRG_02.

TYPES:BEGIN OF ty_Employee,
  Employee_id TYPE i,
  Employee_name TYPE c LENGTH 20,
  Employee_salary TYPE P DECIMALS 2,
  Employee_state TYPE C LENGTH 20,
  END OF ty_Employee.

  DATA:IT_Employee TYPE TABLE OF ty_Employee,
        wa_Employee TYPE ty_Employee.

  wa_Employee-Employee_id = 1.
  wa_Employee-Employee_name = 'Radha'.
  wa_Employee-Employee_salary = 4500.
  wa_Employee-Employee_state = 'Hubli'.
  APPEND wa_Employee TO IT_Employee.

 WRITE:/ 'ID','NAME','SALARY','STATE'.
  WRITE:/ sy-uline.

  LOOP AT IT_Employee INTO wa_Employee.
    WRITE:/ wa_Employee-Employee_id,wa_Employee-Employee_name,wa_Employee-Employee_salary,wa_Employee-Employee_state.
    ENDLOOP.
