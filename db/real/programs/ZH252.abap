REPORT ZH252.
TYPES : BEGIN OF ty_dep,
        dname(20) TYPE c,
        loc TYPE c LENGTH 10,
        dno TYPE i,
        END OF ty_dep.

DATA : t_dep TYPE TABLE OF ty_dep,
       t_dep2 TYPE TABLE OF ty_dep WITH KEY dno,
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
APPEND LINES OF t_dep TO t_dep2.
LOOP AT t_dep INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-loc,
           wa_dep-dno.


ENDLOOP.

DESCRIBE TABLE t_dep2.
WRITE :/ 'no of records in table2:,',sy-tfill COLOR 1.

t_dep2 = t_dep.
DESCRIBE TABLE t_dep2.
WRITE :/ 'no of records in table2:,',sy-tfill COLOR 1.

ULINE.
FORMAT COLOR 2.
SORT t_dep by dno.
WRITE :/ 'after sorting the table'.
LOOP AT t_dep INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-loc,
           wa_dep-dno.

ENDLOOP.

ULINE.
SORT t_dep2.
WRITE :/ 'after sorting the table2'.
LOOP AT t_dep2 INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-loc,
           wa_dep-dno.

ENDLOOP.
