REPORT ZH27.
CLASS CL_STUDENT DEFINITION.
  PUBLIC SECTION.
  DATA : age TYPE i,
         name TYPE string.
    METHODS : SET_DETAILS,
      GET_DETAILS.

  PRIVATE SECTION.
    DATA : STUDENT_AGE  TYPE i,"VALUE 5,
           STUDENT_NAME TYPE C LENGTH 20."VALUE 'harshitha'.

ENDCLASS.

CLASS CL_STUDENT IMPLEMENTATION.
  METHOD SET_DETAILS.
    IF STUDENT_AGE > 0.
      age = STUDENT_AGE.
      NAMe = STUDENT_NAME.
    ELSE.
      MESSAGE 'invalid age' TYPE 'E'.
    ENDIF.

  ENDMETHOD.

  METHOD GET_DETAILS.
    WRITE :/ 'student age :',AGE,
            'student name :',NAME.

  ENDMETHOD.

ENDCLASS.

DATA ob TYPE REF TO cl_student.
START-OF-SELECTION.
CREATE OBJECT ob.
ob->set_details( ).
ob->get_details( ).
