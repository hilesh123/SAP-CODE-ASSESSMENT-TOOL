REPORT ZH24.
DATA : BEGIN OF dep OCCURS 0,
       dname type char20,
       loc type char20,
       END OF dep.

dep-dname = 'sales'.
dep-loc = 'chennai'.
APPEND dep.

CLEAR dep.
dep-dname = 'finacial'.
dep-loc = 'bnglr'.
APPEND dep.

CLEAR dep.
dep-dname = 'director'.
dep-loc = 'mumbai'.
APPEND dep.

WRITE :/ dep-dname,
         dep-loc.

ULINE.
LOOP AT dep.
  WRITE :/ dep-dname,
         dep-loc.


ENDLOOP.
