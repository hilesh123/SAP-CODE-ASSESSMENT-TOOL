REPORT ZHPDEC3.
CLASS LCL_EMP DEFINITION.
  PUBLIC SECTION.
    METHODS : SETEMP IMPORTING I_ENAME TYPE C I_EMPNO TYPE I.


  PRIVATE SECTION.
    DATA : ENAME TYPE C LENGTH 15,
           EMPNO TYPE I.
    methods  DISPLAY.
ENDCLASS.

CLASS LCL_EMP IMPLEMENTATION.
  METHOD SETEMP.
    ename = i_ename.
    empno = i_empno.
call METHOD display( ).
  ENDMETHOD.

  METHOD DISPLAY.
    WRITE :/ 'employee name :',ename,
             'employee no   :',empno.

  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
DATA(ob) = NEW lcl_emp( ).
ob->setemp( i_ename = 'devi' i_empno = 3 ).
