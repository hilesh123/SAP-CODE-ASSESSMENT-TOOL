REPORT ZDEMO_INTERNALTABLES3_2027.

TYPES : BEGIN OF ty_t001,
      bukrs type bukrs,
      butxt type butxt,
      ort01 type ort01,
      land1 type land1,
      end of ty_t001.


 data : it_t001 TYPE TABLE OF ty_t001.
 DATA : WA_T001 TYPE TY_T001.
 DATA  V_COUNT TYPE I.



SELECT BUKRS BUTXT ORT01 LAND1 FROM T001 INTO TABLE IT_T001 UP TO 10 ROWS.

IF sy-subrc EQ 0.

  DESCRIBE TABLE IT_T001 LINES V_COUNT .

  write :  'THE NO OF ENTRIES IN INTERNAL TABLE', V_COUNT.


ENDIF.

ULINE.
*
SORT IT_T001 ASCENDING by bukrs.


  LOOP AT IT_T001 INTO WA_T001.

    WRITE : / wa_t001-bukrs,wa_t001-butxt,wa_t001-ort01,wa_t001-land1.
   ENDLOOP.
   uline.

* reading single record

**SORT it_t001.
**
** READ TABLE it_t001 INTO wa_t001 INDEX 5.
**
** WRITE : / wa_t001-bukrs,wa_t001-butxt,wa_t001-ort01,wa_t001-land1.
**
** uline.
**
**
**READ TABLE it_t001 INTO wa_t001 WITH  KEY bukrs = '1000' BINARY SEARCH.
**
**WRITE : / wa_t001-bukrs,wa_t001-butxt,wa_t001-ort01,wa_t001-land1.

* ranges from

**LOOP AT IT_T001 INTO WA_T001 FROM 4 TO 7.
**
**    WRITE : / wa_t001-bukrs,wa_t001-butxt,wa_t001-ort01,wa_t001-land1.
**
**   ENDLOOP.
**
**   uline.
**
** LOOP AT IT_T001 INTO WA_T001  where   bukrs = '1000'.
**
**    WRITE : / wa_t001-bukrs,wa_t001-butxt,wa_t001-ort01,wa_t001-land1.
**
**   ENDLOOP.

*delete

*delete it_t001 index 5.
*
*LOOP AT IT_T001 INTO WA_T001.
*
*    WRITE : / wa_t001-bukrs,wa_t001-butxt,wa_t001-ort01,wa_t001-land1.
*
*   ENDLOOP.











*
