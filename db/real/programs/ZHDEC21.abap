REPORT ZHDEC21.

CLASS LCL_EMP DEFINITION.
  PUBLIC SECTION.
    METHODS : SETEMP.

  PROTECTED SECTION.
    DATA : ENAME TYPE C LENGTH 15,
           EMPNO TYPE I.
    METHODs DISPLAYEMP.
ENDCLASS.

CLASS LCL_EMP IMPLEMENTATION.
  METHOD SETEMP.

    me->ename = 'shiva'.
    empno = 2.
call METHOD displayemp( ).
  ENDMETHOD.

  METHOD DISPLAYEMP.
WRITE :/ 'employee name :',ename,
       / 'employee no   :',empno.
  ENDMETHOD.
ENDCLASS.

DATA ob1 type ref to lcl_emp.
START-OF-SELECTION.

create OBJECT ob1.
ob1->setemp( ).
*ob1->displayemp( ).
