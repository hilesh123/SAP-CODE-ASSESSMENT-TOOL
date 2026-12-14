REPORT ZHDEC1.
TYPES : BEGIN OF ty_dep,
        dname TYPE c LENGTH 10,
        dno TYPE i,
        loc TYPE c   LENGTH 10,
        END OF ty_dep.

DATA : t_dep TYPE TABLE OF ty_dep,
       t_dep2 TYPE TABLE OF ty_dep,
       wa_dep TYPE ty_dep.

wa_dep-dname = 'sales'.
wa_dep-dno = 2.
wa_dep-loc = 'hyderabad'.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'orders'.
wa_dep-dno = 12.
wa_dep-loc = 'chennai'.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'production'.
wa_dep-dno = 6.
wa_dep-loc = 'chennai'.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 9.
wa_dep-loc = 'nellore'.
APPEND wa_dep to t_dep.

READ TABLE t_dep INTO wa_dep with key loc = 'nellore'.
IF sy-subrc = 0.
  WRITE :/ wa_dep-dname,
           wa_dep-dno,
           wa_dep-loc.
  else.
    WRITE :/ 'no record is found'.

ENDIF.

ULINE.
FORMAT COLOR 1.
APPEND LINES OF t_dep to t_dep2.
DATA : v_cnt TYPE i.
v_cnt = lines( t_dep2 ).
WRITE :/ 'no of records:',v_cnt.
