REPORT ZH251.
TYPES : BEGIN OF ty_dep,
        dname(20) TYPE c,
        loc TYPE c LENGTH 10,
        dno TYPE i,
        END OF ty_dep.

DATA : t_dep TYPE TABLE OF ty_dep,
       wa_dep TYPE ty_dep.

wa_dep-dname = 'sales'.
wa_dep-loc = 'mumbai'.
wa_dep-dno = 2.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'finance'.
wa_dep-loc = 'chennai'.
wa_dep-dno = 21.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'finance'.
wa_dep-loc = 'nellore'.
wa_dep-dno = 1.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-loc = 'hyderabad'.
wa_dep-dno = 4.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'finance'.
wa_dep-loc = 'mumbai'.
wa_dep-dno = 17.
APPEND wa_dep to t_dep.


LOOP AT t_dep INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-loc,
           wa_dep-dno,
           sy-tabix.

ENDLOOP.


ULINE.
WRITE :/ 'data using where condition' COLOR 2.

LOOP AT t_dep INTO wa_dep WHERE dname = 'sales'.
  WRITE :/ wa_dep-dname,
           wa_dep-loc,
           wa_dep-dno.

ENDLOOP.

ULINE.
LOOP AT t_dep INTO wa_dep FROM 1 to 3.
  WRITE :/ wa_dep-dname,
           wa_dep-loc,
           wa_dep-dno.

ENDLOOP.
ULINE.

DATA gv_lin TYPE i.
gv_lin = lines( t_dep ).
WRITE :/ 'total no of records:',gv_lin.

ULINE.
CLEAR gv_lin.
DESCRIBE TABLE t_dep LINES gv_lin.
WRITE :/ 'total no of records:',gv_lin.
