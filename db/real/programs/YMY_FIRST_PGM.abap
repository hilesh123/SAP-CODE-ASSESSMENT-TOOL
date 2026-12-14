REPORT YMY_FIRST_PGM.
TABLES: vbrp.

data: inv_num(10) TYPE c,
      invnum TYPE numc3.
data: lv_vbeln TYPE vbrp-vbeln,
      lv_inv TYPE vbrp-vbeln VALUE '123456',
      ketan TYPE vbrp-fkimg.

******************************************
" my code is here
" please dont change.
******************************************
CONSTANTS: lv_invoice TYPE vbrp-vbeln VALUE '123456'.

TYPES: BEGIN OF ty_vbrp,
       vbeln TYPE vbrp-vbeln,
       posnr TYPE vbrp-posnr,
       quan  TYPE vbrp-fkimg,
       value TYPE vbrp-netwr,
       unit TYPE vbrp-meins,
       matnr TYPE vbrp-matnr,
       END OF    ty_vbrp,
       BEGIN OF ty_mara,
       MATNR TYPE MARA-MATNR,
       ERSDA TYPE MARA-ERSDA,
       ERNAM TYPE MARA-ERNAM,
       END OF    ty_mara,
       BEGIN OF ty_vbrk,
       vbeln TYPE vbrk-vbeln,
       kunrg TYPE vbrk-kunrg,
       erdat TYPE vbrk-erdat,
       END OF   ty_vbrk,
       BEGIN OF ty_kna1,
       kunnr TYPE kna1-kunnr,
       name1 TYPE kna1-name1,
       END OF   ty_kna1,
       BEGIN OF ty_student,
               ROLL_NO TYPE ZSTUDENTTAB-ROLL_NO,
               DIVISION TYPE ZSTUDENTTAB-DIVISION,
               STD TYPE ZSTUDENTTAB-STD,
               GENDER TYPE ZSTUDENTTAB-GENDER,
       END OF   ty_student,
       BEGIN OF ty_final,
       vbeln TYPE vbrp-vbeln,
       posnr TYPE vbrp-posnr,
       quan  TYPE vbrp-fkimg,
       value TYPE vbrp-netwr,
       unit TYPE vbrp-meins,
       matnr TYPE vbrp-matnr,
       ERSDA TYPE MARA-ERSDA,
       ERNAM TYPE MARA-ERNAM,
       kunrg TYPE vbrk-kunrg,
       erdat TYPE vbrk-erdat,
       name1 TYPE kna1-name1,
       END OF   ty_final.

DATA: it_vbrp TYPE TABLE OF ty_vbrp,
      wa_vbrp TYPE ty_vbrp,
      it_mara TYPE TABLE OF ty_mara,
      wa_mara TYPE ty_mara,
      it_invoice TYPE TABLE OF ty_mara,
      wa_invoice TYPE ty_mara,
      it_vbrk TYPE TABLE OF ty_vbrk,
      wa_vbrk TYPE ty_vbrk,
      it_kna1 TYPE TABLE OF ty_kna1,
      wa_kna1 TYPE ty_kna1,
      it_final TYPE TABLE OF ty_final,
      wa_final TYPE ty_final.
DATA:I_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV WITH HEADER LINE.
FIELD-SYMBOLS: <fs_vbrp> TYPE ty_Vbrp.
"Input screen"
SELECTION-SCREEN BEGIN OF BLOCK b4 WITH FRAME TITLE text-001.
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-002.
SELECT-OPTIONS : s_vbeln for vbrp-vbeln.

PARAMETERS: p_vbeln TYPE vbrp-vbeln .
SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-003.
PARAMETERS: p1 AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK b2.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE text-004.
PARAMETERS: a1 RADIOBUTTON GROUP r1,
            a2 RADIOBUTTON GROUP r1 DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK b3.

SELECTION-SCREEN END OF BLOCK b4.


"conditional statement IF IF ESLE"

*IF P1 IS INITIAL.


*ENDIF.
SELECT vbeln
       posnr
       fkimg
       netwr
       meins
       matnr
       FROM vbrp
       into TABLE it_Vbrp
       WHERE vbeln in s_Vbeln.
IF it_vbrp is INITIAL.
*MESSAGE text-100 TYPE 'I'.
MESSAGE i002(ZMY_MSG_CLASS).
LEAVE to CURRENT TRANSACTION.
ENDIF.
IF it_vbrp IS NOT INITIAL.
SELECT vbeln
       kunrg
       erdat
       FROM vbrk
       INTO TABLE it_vbrk
       FOR ALL ENTRIES IN it_vbrp
       WHERE vbeln = it_vbrp-vbeln.



SELECT matnr
       ersda
       ernam
       FROM mara
      INTO TABLE it_mara
      FOR ALL ENTRIES IN it_vbrp
      WHERE matnr = it_vbrp-matnr.

ENDIF.
IF it_vbrk IS NOT INITIAL .
SELECT kunnr
       name1
       FROM kna1
       into TABLE it_kna1
       FOR ALL ENTRIES IN it_vbrk
       WHERE kunnr = it_vbrk-kunrg.
ENDIF.
"Data manipulation arrangement"
"report req"
""
sort it_vbrp by vbeln  posnr .
SORT it_vbrk by vbeln.
sort it_mara by matnr.
SORT it_kna1 by kunnr.

LOOP AT it_vbrp INTO wa_vbrp.

wa_final-vbeln = wa_vbrp-vbeln.
wa_final-posnr = wa_vbrp-posnr.
IF wa_final-posnr EQ 10.
wa_final-quan = wa_final-quan + 20.
ENDIF.
wa_final-quan  = wa_vbrp-quan.
wa_final-value = wa_vbrp-value.
wa_final-unit = wa_vbrp-unit.
wa_final-matnr = wa_vbrp-matnr.

READ TABLE it_mara INTO wa_mara WITH KEY matnr = wa_vbrp-matnr
                                         BINARY SEARCH.

IF sy-subrc = 0.

wa_final-ERSDA = wa_MARA-ERSDA.
wa_final-ERNAM = wa_MARA-ERNAM.

ENDIF.

READ TABLE it_vbrk INTO wa_vbrk WITH KEY vbeln = wa_vbrp-vbeln
                                         BINARY SEARCH.
IF sy-subrc = 0.
 wa_final-kunrg = wa_vbrk-kunrg.
 wa_final-erdat = wa_vbrk-erdat.

READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = wa_vbrk-kunrg
                                         BINARY SEARCH.

IF sy-subrc = 0.

wa_final-name1 = wa_kna1-name1.
ENDIF.

ENDIF.

APPEND wa_final to it_final.


CLEAR: wa_vbrp.


ENDLOOP.
BREAK 92USER16.
"display result/ final table/output table"
  I_FIELDCAT-COL_POS = 1.
  I_FIELDCAT-FIELDNAME = 'VBELN'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 10.
  I_FIELDCAT-SELTEXT_M = 'Billing Document Number'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 2.
  I_FIELDCAT-FIELDNAME = 'POSNR'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 6.
  I_FIELDCAT-SELTEXT_M = 'Item Number'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 3.
  I_FIELDCAT-FIELDNAME = 'MATNR'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 18.
  I_FIELDCAT-SELTEXT_M =  text-010.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 4.
  I_FIELDCAT-FIELDNAME = 'QUAN'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Billed Quantity'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 5.
  I_FIELDCAT-FIELDNAME = 'VALUE'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Billing Value'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.



  I_FIELDCAT-COL_POS = 6.
  I_FIELDCAT-FIELDNAME = 'UNIT'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 3.
  I_FIELDCAT-SELTEXT_M = 'Unit'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 7.
  I_FIELDCAT-FIELDNAME = 'ERSDA'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 10.
  I_FIELDCAT-SELTEXT_M = 'Material Creation Date'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

    I_FIELDCAT-COL_POS = 8.
  I_FIELDCAT-FIELDNAME = 'ERNAM'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 30.
  I_FIELDCAT-SELTEXT_M = 'Material creator'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

    I_FIELDCAT-COL_POS = 9.
  I_FIELDCAT-FIELDNAME = 'KUNRG'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Customer Number'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

    I_FIELDCAT-COL_POS = 10.
  I_FIELDCAT-FIELDNAME = 'NAME1'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 30.
  I_FIELDCAT-SELTEXT_M = 'Customer Name'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

   I_FIELDCAT-COL_POS = 11.
  I_FIELDCAT-FIELDNAME = 'ERDAT'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-OUTPUTLEN = 10.
  I_FIELDCAT-SELTEXT_M = 'Invoice Creation Date'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

 CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM = SY-CPROG
      IT_FIELDCAT        = I_FIELDCAT[]
    TABLES
      t_outtab           = it_final.

  clear i_fieldcat[].
