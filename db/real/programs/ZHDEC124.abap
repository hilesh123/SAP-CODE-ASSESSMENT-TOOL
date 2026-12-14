REPORT ZHDEC124.
TYPES : BEGIN OF ty_dep,
        dname TYPE c LENGTH 15,
        dno TYPE i,
        loc TYPE c   LENGTH 15,
        END OF ty_dep.

DATA : t_dep TYPE STANDARD TABLE OF ty_dep WITH NON-UNIQUE KEY dno,
       t_dep2 TYPE SORTED TABLE OF ty_dep WITH NON-UNIQUE key dno,
       t_dep3 TYPE SORTED TABLE OF ty_dep WITH UNIQUE key dno,
        t_dep4 TYPE HASHED TABLE OF ty_dep WITH UNIQUE key dno,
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
wa_dep-dname = 'orders'.
wa_dep-dno = 6.
wa_dep-loc = 'chennai'.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 9.
wa_dep-loc = 'nellore'.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 9.
wa_dep-loc = 'nellore'.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 19.
wa_dep-loc = 'nellore'.
insert wa_dep into t_dep index 2.


ULINE.

LOOP AT t_dep INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-dno,
           wa_dep-loc.

ENDLOOP.

sort t_dep.
ULINE.

LOOP AT t_dep INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-dno,
           wa_dep-loc.

ENDLOOP.

ULINE.
FORMAT COLOR 2.
WRITE :/ 'sort table with unique key '.
wa_dep-dname = 'sales'.
wa_dep-dno = 2.
wa_dep-loc = 'hyderabad'.
APPEND wa_dep to t_dep3.

CLEAR wa_dep.
wa_dep-dname = 'orders'.
wa_dep-dno = 4.
wa_dep-loc = 'chennai'.
APPEND wa_dep to t_dep3.

CLEAR wa_dep.
wa_dep-dname = 'orders'.
wa_dep-dno = 6.
wa_dep-loc = 'chennai'.
APPEND wa_dep to t_dep3.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 9.
wa_dep-loc = 'nellore'.
APPEND wa_dep to t_dep3.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 11.
wa_dep-loc = 'nellore'.
APPEND wa_dep to t_dep3.

CLEAR wa_dep.
wa_dep-dname = 'orders'.
wa_dep-dno = 11.
wa_dep-loc = 'nellore'.
*APPEND wa_dep to t_dep3.
INSERT wa_dep INTO TABLE t_dep3.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 1.
wa_dep-loc = 'nellore'.
insert wa_dep into TABLE t_dep3.
*APPEND wa_dep to t_dep3. syntax error

ULINE.

LOOP AT t_dep3 INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-dno,
           wa_dep-loc.

ENDLOOP.

*sort t_dep.
*ULINE.
*
*LOOP AT t_dep INTO wa_dep.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*
*ENDLOOP.

ULINE.
FORMAT COLOR 2.
WRITE :/ 'hashed table with unique key '.
wa_dep-dname = 'sales'.
wa_dep-dno = 2.
wa_dep-loc = 'hyderabad'.
*APPEND wa_dep to t_dep4.syntax error
INSERT wa_dep INTO TABLE t_dep4.


CLEAR wa_dep.
wa_dep-dname = 'orders'.
wa_dep-dno = 4.
wa_dep-loc = 'chennai'.
INSERT wa_dep INTO TABLE t_dep4.

CLEAR wa_dep.
wa_dep-dname = 'orders'.
wa_dep-dno = 6.
wa_dep-loc = 'chennai'.
INSERT wa_dep INTO TABLE t_dep4.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 9.
wa_dep-loc = 'nellore'.
INSERT wa_dep INTO TABLE t_dep4.
SORT t_dep4 by dname.

LOOP AT t_dep4 INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-dno,
           wa_dep-loc.

ENDLOOP.
