REPORT YCDATA_TYPE_PRGM.
types:begin of ty_student,
  student_id type i,
  student_name type c length 20,
  end of ty_student.

  data:it_student type table of ty_student,
        wa_student type ty_student.

        wa_student-student_id = 1.
        wa_student-student_name = 'ravi'.
  append wa_student to it_student.

  wa_student-student_id = 2.
  wa_student-student_name = 'sani'.
  append wa_student to it_student.

  write:/  'id:',  'name:'.
  WRITE:/ sy-uline.


  loop at it_student into wa_student.
    write:/ wa_student-student_id, wa_student-student_name.
    endloop.
