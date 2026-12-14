
REPORT zday29_oop_call.

DATA: obj1     TYPE REF TO zcl_day29_calc,
      gv_total TYPE i.

START-OF-SELECTION.

  CREATE OBJECT obj1.

  CALL METHOD obj1->add_numbers
    EXPORTING
      iv_num1 = 30
      iv_num2 = 32
    IMPORTING
      ev_total = gv_total.

  WRITE: / 'First Number  : 30'.
  WRITE: / 'Second Number : 32'.
  WRITE: / 'Total         :', gv_total.
