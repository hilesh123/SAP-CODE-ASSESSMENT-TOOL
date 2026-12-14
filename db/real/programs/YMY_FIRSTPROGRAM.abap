REPORT YMY_FIRSTPROGRAM." Niharika

TABLES: vbrp.

data: lv_temp(10) TYPE c VALUE '1234'.

data: lv_vbeln TYPE vbrp-vbeln.

data: lv_invoice TYPE vbeln_vf.

CONSTANTS: lv_tmp(10) TYPE c VALUE '1234'.

TYPES: BEGIN OF ty_vbrp,
       vbeln TYPE vbrp-vbeln,
       posnr TYPE vbrp-posnr,
       fkimg TYPE vbrp-fkimg,
       value TYPE vbrp-netwr,
       matnr TYPE vbrp-matnr,
       END OF   ty_vbrp,
       BEGIN OF ty_vbrk,
               VBELN TYPE VBRK-VBELN,
               ERDAT TYPE VBRK-ERDAT,
               kunrg TYPE vbrk-kunrg,
       END OF   ty_vbrk,
       BEGIN OF ty_mara,
               MATNR TYPE MARA-MATNR,
               ERSDA TYPE MARA-ERSDA,
       END OF ty_mara,
       BEGIN OF ty_kna1,
                KUNNR TYPE KNA1-KUNNR,
                NAME1 TYPE KNA1-NAME1,

       end of ty_kna1,
       BEGIN OF ty_final,
           vbeln TYPE vbrp-vbeln,
       posnr TYPE vbrp-posnr,
       fkimg TYPE vbrp-fkimg,
       value TYPE vbrp-netwr,
       matnr TYPE vbrp-matnr,
        ERDAT TYPE VBRK-ERDAT,
               kunrg TYPE vbrk-kunrg,
           ERSDA TYPE MARA-ERSDA,
         NAME1 TYPE KNA1-NAME1,
         month_num TYPE numc2,
         month_name TYPE t247-ktx,
       END OF   ty_final.
DATA: it_vbrp TYPE TABLE OF ty_vbrp,
      wa_vbrp TYPE ty_vbrp,
      it_vbrk TYPE TABLE OF ty_vbrk,
      wa_vbrk TYPE ty_vbrk,
      it_kna1 TYPE TABLE OF ty_kna1,
      wa_kna1 TYPE ty_kna1,
      it_mara TYPE TABLE OF ty_mara,
      wa_mara TYPE ty_mara,
      it_final TYPE TABLE OF ty_final,
      wa_final TYPE ty_final.
FIELD-SYMBOLS: <fs_vbrp> TYPE ty_vbrp.
DATA:I_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV WITH HEADER LINE.
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-100.
SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-101.
select-OPTIONS: s_vbeln FOR vbrp-vbeln .

PARAMETERS: p_vbeln TYPE vbrp-vbeln.
SELECTION-SCREEN END OF BLOCK b2.
SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE text-102.

PARAMETERS: c1 as CHECKBOX DEFAULT 'X'.

PARAMETERS: a1 RADIOBUTTON GROUP r1,
            a2 RADIOBUTTON GROUP r1 DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK b3.
SELECTION-SCREEN END OF BLOCK b1.
BREAK-POINT.

IF C1 eq 'X'.
select vbeln
       posnr
       fkimg
       netwr
       matnr
       FROM vbrp
       into  TABLE it_vbrp
       WHERE vbeln in s_vbeln.

ENDIF.
IF  it_vbrp IS INITIAL.
*MESSAGE text-010 TYPE 'W'.
*leave TO CURRENT TRANSACTION.
MESSAGE I001(ZMY_TEST).
leave TO CURRENT TRANSACTION.
ENDIF.
IF it_vbrp IS NOT INITIAL.
SELECT vbeln
       erdat
       kunrg
       FROM vbrk
       into TABLE it_Vbrk
       FOR ALL ENTRIES IN it_vbrp
       WHERE vbeln eq it_vbrp-vbeln.

SELECT matnr
       ersda
       FROM mara
       into TABLE it_mara
       FOR ALL ENTRIES IN it_vbrp
       WHERE matnr eq it_vbrp-matnr.
ENDIF.

IF  it_vbrk IS NOT INITIAL.
SELECT kunnr
       name1
       FROM kna1
       into TABLE it_kna1
       FOR ALL ENTRIES IN it_vbrk
       WHERE kunnr = it_vbrk-kunrg.
ENDIF.

*IF A2 eq 'X'.
*REFRESH: it_vbrp[].
*ENDIF.

sort it_vbrp by vbeln  posnr .
SORT it_vbrk by vbeln.
sort it_mara by matnr.
SORT it_kna1 by kunnr.

*DELETE ADJACENT DUPLICATES FROM it_vbrp COMPARING vbeln.
*delete it_vbrp WHERE fkimg = '1.000'.

*LOOP AT it_vbrp INTO wa_vbrp.
*
*wa_vbrp-fkimg = wa_vbrp-fkimg + 10.
*
*MODIFY it_vbrp FROM wa_vbrp TRANSPORTING fkimg.
*CLEAR: wa_vbrp.
*ENDLOOP.
BREAK-POINT.
*LOOP AT it_vbrp ASSIGNING <fs_vbrp>.
*
*<fs_vbrp>-fkimg = <fs_vbrp>-fkimg + 10.
*
*ENDLOOP.
*
*IF <fs_vbrp> IS ASSIGNED.
*UNASSIGN <fs_vbrp>.
*ENDIF.
LOOP AT it_vbrp ASSIGNING <fs_vbrp>.

wa_final-vbeln = <fs_vbrp>-vbeln.
wa_final-fkimg = <fs_vbrp>-fkimg.
wa_final-matnr = <fs_vbrp>-matnr.
wa_final-posnr = <fs_vbrp>-posnr.
wa_final-value = <fs_vbrp>-value.

READ TABLE it_vbrk INTO wa_vbrk WITH KEY vbeln = <fs_vbrp>-vbeln
                                          BINARY SEARCH.
IF sy-subrc = 0.
wa_final-erdat = wa_vbrk-erdat.

READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = wa_vbrk-kunrg
                                         BINARY SEARCH.

IF sy-subrc = 0.
wa_final-kunrg = wa_kna1-kunnr.
wa_final-name1 = wa_kna1-name1.
ENDIF.



ENDIF.

READ TABLE it_mara INTO wa_mara WITH KEY matnr = <fs_vbrp>-matnr
                                         BINARY SEARCH.
IF sy-subrc = 0.
wa_final-ersda = wa_mara-ersda.

ENDIF.
wa_final-month_num = wa_final-erdat+4(2).

IF wa_final-month_num EQ '01'.
wa_final-month_name = 'Jan'.
ELSEIF wa_final-month_num EQ '02'.
wa_final-month_name = 'Feb'.
ENDIF.


APPEND wa_final to it_final.

CLEAR: wa_final,wa_vbrk,wa_kna1.


ENDLOOP.
BREAK-POINT.
"""Display my data.

  I_FIELDCAT-COL_POS = 1.
  I_FIELDCAT-FIELDNAME = 'VBELN'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = '10'.
  I_FIELDCAT-SELTEXT_M = 'Invoice Number'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 2.
  I_FIELDCAT-FIELDNAME = 'POSNR'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 6.
  I_FIELDCAT-SELTEXT_M = 'Invoice Item'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 3.
  I_FIELDCAT-FIELDNAME = 'FKIMG'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 23.
  I_FIELDCAT-SELTEXT_M =  'Quantity'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 4.
  I_FIELDCAT-FIELDNAME = 'MATNR'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Material Number'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 5.
  I_FIELDCAT-FIELDNAME = 'VALUE'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 23.
  I_FIELDCAT-SELTEXT_M = 'Value'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.



  I_FIELDCAT-COL_POS = 6.
  I_FIELDCAT-FIELDNAME = 'ERDAT'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 15.
  I_FIELDCAT-SELTEXT_M = 'Creation Date'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 7.
  I_FIELDCAT-FIELDNAME = 'KUNRG'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Customer Number'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

  I_FIELDCAT-COL_POS = 8.
  I_FIELDCAT-FIELDNAME = 'NAME1'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Customer Name'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

    I_FIELDCAT-COL_POS = 9.
  I_FIELDCAT-FIELDNAME = 'ERSDA'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Material Creation Date'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.


  I_FIELDCAT-COL_POS = 10.
  I_FIELDCAT-FIELDNAME = 'month_num'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Month number'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.

    I_FIELDCAT-COL_POS = 11.
  I_FIELDCAT-FIELDNAME = 'month_name'.
  I_FIELDCAT-TABNAME = 'IT_FINAL'.
*  I_FIELDCAT-KEY = ''.
  I_FIELDCAT-OUTPUTLEN = 20.
  I_FIELDCAT-SELTEXT_M = 'Month Name'.
  APPEND I_FIELDCAT TO I_FIELDCAT.
  CLEAR I_FIELDCAT.
*DISPLAYING REPORT AS ALV GRID
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM = SY-CPROG
      IT_FIELDCAT        = I_FIELDCAT[]
    TABLES
      t_outtab           = IT_FINAL.

  clear i_fieldcat[].





BREAK-POINT.
