REPORT ZH29.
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
CLEAR wa_dep.
FORMAT COLOR 5.
READ TABLE t_dep INTO wa_dep INDEX 3 TRANSPORTING dname dno.
if sy-subrc = 0.
  WRITE :/ wa_dep-dname,
           wa_dep-dno,
           wa_dep-loc.
  ELSE.
    WRITE :/ 'no record found'.
    ENDIF.
*ULINE.
**t_dep2 = t_dep.
**LOOP AT t_dep2 INTO wa_dep.
**WRITE :/ wa_dep-dno,
**         wa_dep-dname,
**         wa_dep-loc.
**ENDLOOP.
*
*ULINE.
*APPEND LINES OF T_DEP TO T_DEP2.
*LOOP AT T_DEP2 INTO WA_DEP.
*  WRITE :/ WA_DEP-DNO,
*         /  WA_DEP-DNAME,
*         / WA_DEP-LOC.
*
*ENDLOOP.
*ULINE.
*FORMAT COLOR 1.
*
*SORT T_DEP.
*LOOP AT T_DEP INTO WA_DEP.
*  WRITE :/ WA_DEP-DNO,
*          WA_DEP-DNAME,
*          WA_DEP-LOC.
*
*
*ENDLOOP.
*FORMAT COLOR OFF.
*
*ULINE.
*SORT T_DEP2.
*FORMAT COLOR 2.
*LOOP AT T_DEP2 INTO WA_DEP.
*  WRITE :/ WA_DEP-DNO,
*          WA_DEP-DNAME,
*          WA_DEP-LOC.
*
*
*ENDLOOP.
*
*ULINE.
*SORT T_DEP2 BY LOC.
*FORMAT COLOR 2.
*LOOP AT T_DEP2 INTO WA_DEP.
*  WRITE :/ WA_DEP-DNO,
*          WA_DEP-DNAME,
*          WA_DEP-LOC.
*
*
*ENDLOOP.
*
*
*
*
*FORMAT COLOR OFF.
*
*ULINE.
*READ TABLE T_DEP INTO WA_DEP INDEX 1.
*IF SY-SUBRC = 0.
*  WRITE :/ WA_DEP-DNAME,
*           WA_DEP-DNO,
*           WA_DEP-LOC.
*ELSE.
*  WRITE :/ 'no record is fpund'.
*ENDIF.
*
*ULINE.
*
*WRITE :/ 'inside loop chennai'.
*  READ TABLE T_DEP INTO WA_DEP WITH key loc = 'chenai'.
*
*
*    IF sy-subrc = 0.
*
*    WRITE :/ WA_DEP-DNAME,
*           WA_DEP-DNO,
*           WA_DEP-LOC.
*
*ELSE.
*  WRITE :/ 'no record is fpund'.
*ENDif.
*
*ULINE.
*
*CLEAR wa_dep.
*READ TABLE t_dep INTO wa_dep INDEX 3 TRANSPORTING dname dno.
*FORMAT COLOR 3.
*if sy-subrc = 0.
*  WRITE :/ 'inside loop with transporting'.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*  else.
*    WRITE :/ 'no record is found'.
*    ENDIF.
*
*
*    ULINE.
*    ULINE.
*    CLEAR wa_dep.
*READ TABLE t_dep INTO wa_dep INDEX 4 TRANSPORTING dname dno.
*FORMAT COLOR 3.
*if sy-subrc = 0.
*  WRITE :/ 'inside loop with transporting'.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*  else.
*    WRITE :/ 'no record is found'.
*    ENDIF.
