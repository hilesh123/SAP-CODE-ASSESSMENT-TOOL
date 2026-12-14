REPORT ZHC1.
CLASS lcl_employee DEFINITION.
   PUBLIC SECTION.
  METHODS : set_employee importing i_empid type i i_ename type c i_salary type p,
         display_employee.

  PRIVATE SECTION.
  DATA : emp_id type i,
         emp_name type c LENGTH 20,
         salary type p DECIMALS 2.

  ENDCLASS.

  class lcl_employee IMPLEMENTATION.
    method set_EMPLOYEE.
      emp_id = i_empid.
      emp_name = i_ename.
      salary = i_salary.

      ENDMETHOD.

      method display_employee.
        WRITE :/ 'employee id     :',emp_id,
               / 'employee name   :',emp_name,
               / 'employee salary :',salary.

        ENDMETHOD.
    ENDCLASS.

    PARAMETERS : p_id TYPE i DEFAULT 101,
                 p_name type c LENGTH 20 DEFAULT 'Harshini',
                 p_salary type p DECIMALS 2 DEFAULT 25000.
    START-OF-SELECTION.
    DATA(ob) = NEW lcl_employee( ).

  ob->set_employee( i_empid = p_id i_ename = p_name i_salary = p_salary ).
  ob->display_employee( ).
