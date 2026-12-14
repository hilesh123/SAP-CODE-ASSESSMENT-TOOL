REPORT ZH25.
TYPES : BEGIN OF dep,
        dname(20) TYPE c,
        loc TYPE c LENGTH 10,
        dno TYPE i,
        END OF dep.

DATA : t_dep TYPE TABLE OF dep,
       wa_dep TYPE dep,
       wa_dep2 TYPE dep.

wa_dep-dname = 'financial'.
wa_dep-loc = 'mumbai'.
wa_dep-dno = 1.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-loc = 'chennai'.
wa_dep-dno = 3.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'purchase'.
wa_dep-loc = 'nellore'.
wa_dep-dno = 13.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'orders'.
wa_dep-loc = 'hyderabad'.
wa_dep-dno = 1.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'manager'.
wa_dep-loc = 'hyderabad'.
wa_dep-dno = 21.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'manager'.
wa_dep-loc = 'mungapalli'.
wa_dep-dno = 14.
APPEND wa_dep to t_dep.



WRITE :/ wa_dep-dname,
         wa_dep-loc,
         wa_dep-dno.

ULINE.
LOOP AT t_dep INTO wa_dep.
WRITE :/ wa_dep-dname,
         wa_dep-loc,
         wa_dep-dno,
          sy-tabix.

ENDLOOP.

ULINE.

REad TABLE t_dep INTO wa_dep INDEX 3.

if sy-subrc = 0.
  WRITE :/ wa_dep-dname,
         wa_dep-loc,
         wa_dep-dno
         .
else.
  WRITE :/ 'no record is found'.
  ENDIF.

  ULINE.
   FORMAT COLOR 2.

 DATA : v_lin TYPE i.
 v_lin = lines( t_dep ).
 WRITE :/ 'no of lines:,',v_lin LEFT-JUSTIFIED.

 FORMAT COLOR off.

* CLEAR v_lin.
DATA : v_no TYPE i.
 DESCRIBE TABLE t_dep LINES v_no.
 WRITE :/ 'no of records :',v_no COLOR 3.



WRITE :/ 'data in records where manager is' COLOR 5.

 LOOP AT t_dep INTO wa_dep WHERE dname = 'manager'.
WRITE :/ wa_dep-dname,
         wa_dep-loc,
         wa_dep-dno.

 ENDLOOP.

 WRITE :/ ' data from 1 to 3 records' COLOR 2.

 LOOP AT t_dep INTO wa_dep FROM 1 TO 3.
 WRITE :/
wa_dep-dname,
wa_dep-loc,
wa_dep-dno.



 ENDLOOP.
