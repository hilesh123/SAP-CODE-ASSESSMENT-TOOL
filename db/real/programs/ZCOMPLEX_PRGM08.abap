REPORT ZCOMPLEX_PRGM08.

TYPES: BEGIN OF ty_student,
         student_id TYPE i,
         student_name TYPE c LENGTH 20,
       END OF ty_student.

" Step 2: Declare an internal table and a work area
DATA: lt_students TYPE TABLE OF ty_student,
      wa_student TYPE ty_student.

" Step 3: Fill the internal table with data
wa_student-student_id = 24.
wa_student-student_name = 'Ravi'.
APPEND wa_student TO lt_students.

wa_student-student_id = 08.
wa_student-student_name = 'sanu'.
APPEND wa_student TO lt_students.

write:/'id','name'.
write:/ sy-uline.

LOOP AT lt_students INTO wa_student.
  WRITE: / wa_student-student_id, wa_student-student_name.
ENDLOOP.
