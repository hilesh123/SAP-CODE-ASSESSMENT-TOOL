REPORT ZHDEC212.
CLASS lcl_emp DEFINITION.
  PUBLIC SECTION.
  METHODS : setemp IMPORTING i_ename TYPE c i_empno TYPE i,
            display.
  PROTECTED SECTION.
  DATA : ename TYPE c LENGTH 15,
         empno type i.
  ENDCLASS.

  CLASS lcl_emp IMPLEMENTATION.
    method setemp.
      ename = i_ename.
      empno = i_empno.

      ENDMETHOD.

      METHOD DISPLAy.
        WRITE :/ 'employee name :',ename,
                  'employee no  :',empno.

        ENDMETHOD.
    ENDCLASS.


    START-OF-SELECTION.
    DATA(ob1) = new lcl_emp( ).
    ob1->setemp( i_ename = 'devi' i_empno = 2 ).
    ob1->display( ).
