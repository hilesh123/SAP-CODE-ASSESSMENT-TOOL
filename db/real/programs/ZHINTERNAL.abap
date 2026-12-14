REPORT ZHINTERNAL.
DATA : BEGIN OF dep OCCURS 0,
       dname(20) TYPE c,
       salary TYPE i,
      END OF dep.

dep-dname = 'Sales'.
dep-salary = 30000.
APPEND dep.

CLEAR dep.
dep-dname = 'MARKETING'.
dep-salary = 40000.
APPEND dep.

CLEAR dep.
dep-dname = 'FINACIAL'.
dep-salary = 50000.
APPEND dep.

WRITE :/ DEP-DNAME,
         DEP-SALARY.
ULINE.
LOOP AT DEP.
WRITE :/ DEP-DNAME,
         DEP-SALARY.


  ENDLOOP.
