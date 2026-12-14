REPORT ZHDEC123.
TYPES : BEGIN OF ty_dep,
        dname TYPE c LENGTH 15,
        dno TYPE i,
        loc TYPE c   LENGTH 15,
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
wa_dep-dname = 'orders'.
wa_dep-dno = 6.
wa_dep-loc = 'chennai'.
APPEND wa_dep to t_dep.

CLEAR wa_dep.
wa_dep-dname = 'sales'.
wa_dep-dno = 9.
wa_dep-loc = 'nellore'.
APPEND wa_dep to t_dep.

*LOOP AT t_dep INTO wa_dep WHERE dname = 'sales'.
*  wa_dep-dname = 'local sales'.
**  MODIFY t_dep FROM wa_dep.
*  MODIFY t_dep FROM wa_dep TRANSPORTING dname.
*
*ENDLOOP.
*
*ULINE.
*FORMAT COLOR 1.
*LOOP AT t_dep INTO wa_dep.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*
*ENDLOOP.
*
*ULINE.
*CLEAR wa_dep.
*wa_dep-dname = 'local orders'.
*MODIFY t_dep FROM wa_dep TRANSPORTING dname WHERE dname = 'orders'.
*FORMAT COLOR 1.
*LOOP AT t_dep INTO wa_dep.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*
*ENDLOOP.
*
*ULINE.
*CLEAR wa_dep.
*wa_dep-dno = 20.
*MODIFY t_dep FROM wa_dep TRANSPORTING dno WHERE dno = 2.
*FORMAT COLOR 1.
*LOOP AT t_dep INTO wa_dep.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*
*ENDLOOP.
*
*ULINE.
*delete t_dep INDEX 4.
*FORMAT COLOR 1.
*LOOP AT t_dep INTO wa_dep.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*
*ENDLOOP.
*
*ULINE.
*DELETE t_dep WHERE dno = 20.
*FORMAT COLOR 1.
*LOOP AT t_dep INTO wa_dep.
*  WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*
*ENDLOOP.
*
*ULINE.
*
*READ TABLE t_dep INTO wa_dep with key dname = 'production'.
*if sy-subrc = 0.
*   WRITE :/ wa_dep-dname,
*           wa_dep-dno,
*           wa_dep-loc.
*   else.
*     WRITE :/ 'no record is found'.
*     ENDIF.

ULINE.
SORT t_dep by dname.
DELETE ADJACENT DUPLICATES FROM t_dep COMPARING dname.
LOOP AT t_dep INTO wa_dep.
  WRITE :/ wa_dep-dname,
           wa_dep-dno,
           wa_dep-loc.

ENDLOOP.
