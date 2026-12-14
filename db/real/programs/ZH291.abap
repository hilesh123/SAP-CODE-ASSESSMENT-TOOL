REPORT ZH291.
TYPES : BEGIN OF TY_DEP,
          DNO   TYPE I,
          DNAME TYPE C LENGTH 10,
          LOC   TYPE STRING,
        END OF TY_DEP.

DATA : T_DEP  TYPE TABLE OF TY_DEP,
       T_DEP2 TYPE TABLE OF TY_DEP WITH KEY DNO,
       WA_DEP TYPE TY_DEP.



WA_DEP-DNO = 1.
WA_DEP-DNAME = 'sales'.
WA_DEP-LOC = 'hyderabad'.
APPEND WA_DEP TO T_DEP.

CLEAR WA_DEP.
WA_DEP-DNO = 3.
WA_DEP-DNAME = 'puechase'.
WA_DEP-LOC = 'chenai'.
APPEND WA_DEP TO T_DEP.

CLEAR WA_DEP.
WA_DEP-DNO = 5.
WA_DEP-DNAME = 'orders'.
WA_DEP-LOC = 'nellore'.
APPEND WA_DEP TO T_DEP.

CLEAR WA_DEP.
WA_DEP-DNO = 16.
WA_DEP-DNAME = 'puechase'.
WA_DEP-LOC = 'chenai'.
APPEND WA_DEP TO T_DEP.

CLEAR WA_DEP.
WA_DEP-DNO = 0.
WA_DEP-DNAME = 'sales'.
WA_DEP-LOC = 'banglore'.
APPEND WA_DEP TO T_DEP.

CLEAR WA_DEP.
WA_DEP-DNO = 3.
WA_DEP-DNAME = 'puechase'.
WA_DEP-LOC = 'chenai'.
APPEND WA_DEP TO T_DEP.


LOOP AT T_DEP INTO WA_DEP.
  WRITE :/ WA_DEP-DNAME,
           WA_DEP-DNO,
           WA_DEP-LOC,
           sy-tabix.
ENDLOOP.

 ULINE.
* SORT t_dep by dname.
 CLEAR wa_dep.
 SORT t_dep by dname.
* READ TABLE t_dep INTO wa_dep WITH KEY dno = 5.linear saerch
  READ TABLE t_dep INTO wa_dep WITH KEY dname = 'orders' BINARY SEARCH TRANSPORTING dno dname.

 if sy-subrc = 0.
   WRITE :/ wa_dep-dname,
            wa_dep-dno,
            wa_dep-loc.
   ELSE.
     WRITE :/ 'NO RECORD FOUND'.
     ENDIF.
