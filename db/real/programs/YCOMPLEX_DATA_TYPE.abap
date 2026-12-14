REPORT YCOMPLEX_DATA_TYPE.

*step1:Define a structure type
TYPES: begin of ty_employee,
       employee_id type i,
       employee_name type c length 20,
       employee_sallary type i,
       employee_distric type c length 20,
       employee_phonenum type i,
       employee_email type string,
       employee_department  type c length 20,
       end of ty_employee.

*step2:declare an internal table & wark area
DATA : it_employee type table of ty_employee,
       wa_employee type ty_employee.


*first apply wark area and append Internal table
*step3:fill the internal table with data

wa_employee-employee_id = 1.
wa_employee-employee_name = 'vishal'.
wa_employee-employee_sallary = 15000.
wa_employee-employee_distric = 'davanagere'.
wa_employee-employee_phonenum = 11223344.
wa_employee-employee_email = 'vishal@123'.
wa_employee-employee_department = 'it'.
append wa_employee to it_employee.

wa_employee-employee_id = 2.
wa_employee-employee_name = 'pavan'.
wa_employee-employee_sallary = 20000.
wa_employee-employee_distric = 'shivsmoggs'.
wa_employee-employee_phonenum = 80732200.
wa_employee-employee_email = 'pavan@22'.
wa_employee-employee_department = 'developer'.
append wa_employee to it_employee.

wa_employee-employee_id = 3.
wa_employee-employee_name = 'vedha'.
wa_employee-employee_sallary = 25000.
wa_employee-employee_distric = 'durga'.
wa_employee-employee_phonenum = 225588.
wa_employee-employee_email = 'vedha@11'.
wa_employee-employee_department = 'inger'.
append wa_employee to it_employee.


*display the data
write:/'id','name','sallary','distric','phonenum','email','department'.
write:/ sy-uline.


loop at it_employee into wa_employee.
write:/ wa_employee-employee_id,  wa_employee-employee_name,  wa_employee-employee_sallary, wa_employee-employee_distric,wa_employee-employee_phonenum,wa_employee-employee_email,wa_employee-employee_department.
endloop.
