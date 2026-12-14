REPORT ZH241.

TYPES : BEGIN OF dep,
        dname(20) TYPE c,
        loc TYPE string,
        END OF dep.

DATA : t_dep TYPE TABLE OF dep WITH HEADER LINE,
      t_dep2 TYPE TABLE OF dep WITH HEADER LINE.

t_dep-dname = 'finacial'.
t_dep-loc = 'mumbai'.
APPEND t_dep.

CLEAR t_dep.
t_dep-dname = 'sales'.
t_dep-loc = 'chennai'.
append t_dep.

CLEAR t_dep.
t_dep-dname = 'director'.
t_dep-loc = 'dubai'.
append t_dep.

LOOP AT t_dep.
  WRITE :/ t_dep-dname,
           t_dep-loc.

ENDLOOP.

ULINE.

DATA v_lin TYPE i.
 v_lin = lines( t_dep ).
 WRITE :/ 'total records in internal table:',v_lin.

 ULINE.
 CLEAR v_lin.
 v_lin = lines( t_dep2 ).
 WRITE :/ 'total records in internal table:',v_lin.

 t_dep2[] = t_dep[].
 CLEAR v_lin.
 v_lin = lines( t_dep2 ).
 WRITE :/ 'total records in internal table:',v_lin.

 CLEAR t_dep2[]. "it clears body
 CLEAR v_lin.
 v_lin = lines( t_dep2 ).
 WRITE :/ 'total records in internal table:',v_lin.

 APPEND LINES OF t_dep TO t_dep2.
  CLEAR v_lin.
 v_lin = lines( t_dep2 ).
 WRITE :/ 'total records in internal table using append:',v_lin.

 refresh t_dep2.
 CLEAR v_lin.
 v_lin = lines( t_dep2 ).
 WRITE :/ 'total records in internal table after refresh:',v_lin.


 APPEND LINES OF t_dep FROM 2 TO 3 to t_dep2.
 LOOP AT t_dep2.
  WRITE :/ t_dep2-dname,
           t_dep2-loc.

ENDLOOP.

CLEAR v_lin.
v_lin = lines( t_dep2 ).
WRITE :/ 'total records in internal table using append lines from 2 to 3:',v_lin.
