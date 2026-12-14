REPORT YELEM_01.

DATA:lv_name TYPE c LENGTH 20,
      lv_age TYPE i,
      lv_salary TYPE P DECIMALS 2,
      lv_doj TYPE d.

lv_name = 'Radha'.
lv_age = 30.
lv_salary = 4500.
lv_doj = '20250101'.

WRITE:/'Employee Details:'.
ULINE.
WRITE:/'NAME :',lv_name.
WRITE:/'AGE :',lv_age.
WRITE:/'SALARY :',lv_salary.
WRITE:/'JOIN DATE :',lv_doj.
