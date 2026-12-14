*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YCRM01_REP_393373                                           *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YCRM01_rep_393373             .
DATA: lt_hd    LIKE YCRM01_dochd OCCURS 0 WITH HEADER LINE,
      lt_se    LIKE YCRM01_docse OCCURS 0 WITH HEADER LINE,
      lt_dfies LIKE dfies        OCCURS 0 WITH HEADER LINE,
      lt_sumse TYPE rs38l_fnam   OCCURS 0 WITH HEADER LINE,
      lv_fieldname(40) TYPE c,
      lv_sem   LIKE YCRM01_s_docsem,
      lv_hdm   LIKE YCRM01_s_dochdm,
      lv_maxpos        LIKE YCRM01_docse-settl_pos,
      lv_c  TYPE cursor.

FIELD-SYMBOLS: <hd> LIKE YCRM01_dochd,
               <se> LIKE YCRM01_docse,
               <fn>.

SELECTION-SCREEN BEGIN OF BLOCK mode
                 WITH FRAME TITLE text-004.
PARAMETERS: productv RADIOBUTTON GROUP mode,
            simulatn RADIOBUTTON GROUP mode DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK mode.
SELECTION-SCREEN BEGIN OF BLOCK mode2
                 WITH FRAME TITLE text-005.
PARAMETERS: notclear RADIOBUTTON GROUP mod2 DEFAULT 'X',
            cleared  RADIOBUTTON GROUP mod2.
SELECTION-SCREEN END OF BLOCK mode2.
SELECTION-SCREEN BEGIN OF BLOCK select
                 WITH FRAME TITLE text-001.
SELECT-OPTIONS: postyear FOR lt_hd-post_year DEFAULT sy-datum(4),
                docid    FOR lt_hd-doc_id,
                ctrtbuid FOR lt_se-ctrtbu_id.
SELECTION-SCREEN END OF BLOCK select.
SELECTION-SCREEN BEGIN OF BLOCK package
                 WITH FRAME TITLE text-002.
PARAMETERS: packsize LIKE sy-dbcnt DEFAULT 1000.
SELECTION-SCREEN END OF BLOCK package.

* DB Conversion: Initialise the update timestamp
CALL FUNCTION 'YCRM01_DB_UPDATE_TS_INITIALISE'.

* get numeric fields to reverse the amounts
CALL FUNCTION 'CACS_GET_NUMERIC_TABFIELDS'
  EXPORTING
    i_tabname = 'YCRM01_DOCSE'
  TABLES
    t_dfies   = lt_dfies.

DELETE lt_dfies WHERE sign <> 'X'.

PERFORM read_sum_update_modules.

IF notclear = 'X'.
  PERFORM not_cleared.
ELSE.
  PERFORM cleared.
ENDIF.

*---------------------------------------------------------------------*
*       FORM read_sum_update_modules                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM read_sum_update_modules.
  DATA:   lt_inst TYPE tcacs_genlist,
          wa_inst LIKE scacs_genlist.

  CALL FUNCTION 'CACS_DERIVATIVES'
    EXPORTING
      i_appl    = 'YCRM01'
      i_type    = 'TABL'
      i_modobj  = 'CACS00_SUMSE01'  "* no generating
    IMPORTING
      t_genlist = lt_inst
    EXCEPTIONS
      OTHERS    = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
  LOOP AT lt_inst INTO wa_inst.
*     function-name:  YCRM01_UPDATE_SUMSEnn
    lt_sumse = wa_inst-newobj.
    REPLACE '_' WITH '_SUM_UPDATE_' INTO lt_sumse.
    APPEND lt_sumse.
  ENDLOOP.                           "LT_INST
ENDFORM.                    "read_sum_update_modules

*---------------------------------------------------------------------*
*       FORM post_due_sum                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  i_docsem                                                      *
*  -->  i_dochdm                                                      *
*---------------------------------------------------------------------*
FORM post_due_sum  USING i_docsem  STRUCTURE YCRM01_s_docsem
                         i_dochdm  STRUCTURE YCRM01_s_dochdm.
* update ...SUMSE
  CALL FUNCTION 'YCRM01_SUM_UPDATE_SUMSE'
    EXPORTING
      i_meta   = i_docsem
      i_dochdm = i_dochdm.

* update ...SUMSEnn
  LOOP AT lt_sumse.
*     function names like 'YCRM01_SUM_UPDATE_SUMSEnn' with
*     nn in {01, 02, 03, ..., nn} and n is integer
    IF 1 = 2.
*       this function call will never be executed. it is only for
*       navigation.
      CALL FUNCTION 'YCRM01_SUM_UPDATE_SUMSE01'
        EXPORTING
          i_meta   = i_docsem
          i_dochdm = i_dochdm.
    ENDIF.
*   call function module
    CALL FUNCTION lt_sumse
      EXPORTING
        i_meta   = i_docsem
        i_dochdm = i_dochdm.
  ENDLOOP.                             "GT_SUMSE_FUNCTION
ENDFORM.                    "post_due_sum
*&---------------------------------------------------------------------*
*&      Form  CORRECTION
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM correction.

  LOOP AT lt_hd ASSIGNING <hd>.
    WRITE: / 'YCRM01_DOCHD:', <hd>-post_year, <hd>-doc_id.
    SELECT * INTO TABLE lt_se
    FROM   YCRM01_docse
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id    AND
           settle_doc_id = space      AND
           flg_intsettle = space      AND
           ctrtbu_id     IN ctrtbuid.
    CHECK sy-subrc = 0.
    LOOP AT lt_se ASSIGNING <se>.
      <se>-settle_date      = <hd>-post_date.
      <se>-settle_post_year = <hd>-post_year.
      <se>-settle_doc_id    = <hd>-doc_id.
      WRITE: / '-', <se>-post_year, <se>-doc_id, <se>-settl_pos,
      <se>-settle_date, <se>-settle_post_year, <se>-settle_doc_id,
      <se>-flg_intsettle, <se>-due_conamnt CURRENCY <se>-con_curr,
      <se>-due_ledamnt CURRENCY <se>-led_curr, <se>-due_quan UNIT
      <se>-rem_unit.
*     DBC Start: Setup timestamp before update
      CALL FUNCTION 'YCRM01_DB_UPD_TS_DOCSE_LINE'
        CHANGING
          cs_line = <se>.
*     DBC End
    ENDLOOP.
    SELECT MAX( settl_pos ) INTO lv_maxpos
    FROM   YCRM01_docse
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.
    IF productv = 'X'.
      UPDATE YCRM01_docse FROM TABLE lt_se. "DBC_OK
    ENDIF.
    LOOP AT lt_se ASSIGNING <se>.
      ADD 1 TO lv_maxpos.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = lv_maxpos
        IMPORTING
          output = <se>-settl_pos.
      <se>-flg_intsettle = 'X'.
*     invert values
      LOOP AT lt_dfies.
        CONCATENATE '<SE>-' lt_dfies-fieldname INTO lv_fieldname.
        ASSIGN (lv_fieldname) TO <fn>.
        <fn> = -1 * <fn>.
      ENDLOOP.                           "GT_NUMERIC_FIELD
      WRITE: / '+', <se>-post_year, <se>-doc_id, <se>-settl_pos,
      <se>-settle_date, <se>-settle_post_year, <se>-settle_doc_id,
      <se>-flg_intsettle, <se>-due_conamnt CURRENCY <se>-con_curr,
      <se>-due_ledamnt CURRENCY <se>-led_curr, <se>-due_quan UNIT
      <se>-rem_unit.
      IF productv = 'X'.
        MOVE-CORRESPONDING: <se> TO lv_sem, <hd> TO lv_hdm.
        PERFORM post_due_sum USING lv_sem lv_hdm.
      ENDIF.
*     DBC Start: Setup timestamp before update
      CALL FUNCTION 'YCRM01_DB_UPD_TS_DOCSE_LINE'
        CHANGING
          cs_line = <se>.
*     DBC End
    ENDLOOP.
    IF productv = 'X'.
      INSERT YCRM01_docse FROM TABLE lt_se. "DBC_OK
**** DBC: Commented out (next 2 lines)
*      <hd>-chg_date        = sy-datum.
*      <hd>-chg_time        = sy-uzeit.
**** DBC: End of decommented section
      IF <hd>-chg_usr <> 'SAP-CORR.-V2'.
        <hd>-chg_usr         = 'SAP - CORR.'.
      ENDIF.
      <hd>-chg_tcode       = sy-repid.
*     DBC Start: Setup timestamp before update
      CALL FUNCTION 'YCRM01_DB_UPD_TS_DOCHD_LINE'
        CHANGING
          cs_line = <hd>.
*     DBC End
      UPDATE YCRM01_dochd FROM <hd>. "DBC_OK
      COMMIT WORK.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " CORRECTION

*&---------------------------------------------------------------------*
*&      Form  NOT_CLEARED
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM not_cleared.
  IF productv = 'X'.
    CLEAR sy-subrc.
    WHILE sy-subrc = 0.
      SELECT * INTO TABLE lt_hd UP TO packsize ROWS
      FROM   YCRM01_dochd AS hr
      WHERE  flg_reversor = 'X' AND flg_nosettlement = 'X' AND
             flg_noresettle = space AND
             post_year IN postyear  AND
             doc_id    IN docid     AND
             EXISTS (
               SELECT * FROM YCRM01_dochd AS ho
               WHERE  ho~rev_post_year    = hr~post_year AND
                      ho~rev_doc_id       = hr~doc_id    AND
                      ho~flg_nosettlement = space        AND
                      ho~flg_noresettle   = 'X' )
             AND EXISTS (
               SELECT * FROM YCRM01_docse AS se
               WHERE  se~post_year = hr~post_year AND
                      se~doc_id    = hr~doc_id    AND
                      se~settle_doc_id = space    AND
                      se~flg_intsettle = space    AND
                      se~ctrtbu_id IN ctrtbuid ).
      CHECK sy-subrc = 0.
      PERFORM correction.
      COMMIT WORK.
    ENDWHILE.
  ELSE.
    OPEN CURSOR lv_c FOR
    SELECT *
      FROM   YCRM01_dochd AS hr
      WHERE  flg_reversor = 'X' AND flg_nosettlement = 'X' AND
             flg_noresettle = space AND
             post_year IN postyear  AND
             doc_id    IN docid     AND
             EXISTS (
               SELECT * FROM YCRM01_dochd AS ho
               WHERE  ho~rev_post_year    = hr~post_year AND
                      ho~rev_doc_id       = hr~doc_id    AND
                      ho~flg_nosettlement = space        AND
                      ho~flg_noresettle   = 'X' )
             AND EXISTS (
               SELECT * FROM YCRM01_docse AS se
               WHERE  se~post_year = hr~post_year AND
                      se~doc_id    = hr~doc_id    AND
                      se~settle_doc_id = space    AND
                      se~flg_intsettle = space    AND
                      se~ctrtbu_id IN ctrtbuid ).
    WHILE sy-subrc = 0.
      FETCH NEXT CURSOR lv_c INTO TABLE lt_hd PACKAGE SIZE packsize.
      CHECK sy-subrc = 0.
      PERFORM correction.
    ENDWHILE.
  ENDIF.

ENDFORM.                    " NOT_CLEARED

*&---------------------------------------------------------------------*
*&      Form  CLEARED
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM cleared.
  WRITE: / 'Selektion auf Provisionsvertrag wird ignoriert.'(003).
  IF productv = 'X'.
    CLEAR sy-subrc.
    WHILE sy-subrc = 0.
      SELECT * INTO TABLE lt_hd UP TO packsize ROWS
      FROM   YCRM01_dochd AS hr
      WHERE  flg_reversor = 'X' AND flg_nosettlement = 'X' AND
             flg_noresettle = space      AND
             chg_usr   <> 'SAP-CORR.-V2' AND
             post_year IN postyear       AND
             doc_id    IN docid          AND
             EXISTS (
               SELECT * FROM YCRM01_dochd AS ho
               WHERE  ho~rev_post_year    = hr~post_year AND
                      ho~rev_doc_id       = hr~doc_id    AND
                      ho~flg_nosettlement = space        AND
                      ho~flg_noresettle   = 'X' )
             AND EXISTS (
               SELECT * FROM YCRM01_docse AS se
               WHERE  se~post_year = hr~post_year    AND
                      se~doc_id    = hr~doc_id       AND
                      se~settle_doc_id <> hr~doc_id  AND
                      se~settle_date   <> '00000000' AND
                      se~flg_intsettle = space ).
      CHECK sy-subrc = 0.
      PERFORM correction_cleared.
      COMMIT WORK.
    ENDWHILE.
  ELSE.
    OPEN CURSOR lv_c FOR
    SELECT *
      FROM   YCRM01_dochd AS hr
      WHERE  flg_reversor = 'X' AND flg_nosettlement = 'X' AND
             flg_noresettle = space      AND
             chg_usr   <> 'SAP-CORR.-V2' AND
             post_year IN postyear       AND
             doc_id    IN docid          AND
             EXISTS (
               SELECT * FROM YCRM01_dochd AS ho
               WHERE  ho~rev_post_year    = hr~post_year AND
                      ho~rev_doc_id       = hr~doc_id    AND
                      ho~flg_nosettlement = space        AND
                      ho~flg_noresettle   = 'X' )
             AND EXISTS (
               SELECT * FROM YCRM01_docse AS se
               WHERE  se~post_year = hr~post_year    AND
                      se~doc_id    = hr~doc_id       AND
                      se~settle_doc_id <> hr~doc_id  AND
                      se~flg_intsettle = space       AND
                      se~settle_date   <> '00000000' AND
                      se~ctrtbu_id IN ctrtbuid ).
    WHILE sy-subrc = 0.
      FETCH NEXT CURSOR lv_c INTO TABLE lt_hd PACKAGE SIZE packsize.
      CHECK sy-subrc = 0.
      PERFORM correction_cleared.
    ENDWHILE.
  ENDIF.

ENDFORM.                    " CLEARED

*&---------------------------------------------------------------------*
*&      Form  CORRECTION_CLEARED
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM correction_cleared.

  LOOP AT lt_hd ASSIGNING <hd>.
    WRITE: / 'YCRM01_DOCHD:', <hd>-post_year, <hd>-doc_id.
    SELECT * INTO TABLE lt_se
    FROM   YCRM01_docse
    WHERE  post_year = <hd>-post_year   AND
           doc_id    = <hd>-doc_id      AND
           settle_doc_id <> <hd>-doc_id AND
           settle_date   <> '00000000'  AND
           flg_intsettle =  space.
    CHECK sy-subrc = 0.
    SELECT SINGLE MAX( settl_pos ) INTO lv_maxpos
    FROM   YCRM01_docse
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.
    LOOP AT lt_se ASSIGNING <se>.
      CLEAR: <se>-settle_date, <se>-settle_post_year,
             <se>-settle_doc_id.
      ADD 1 TO lv_maxpos.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = lv_maxpos
        IMPORTING
          output = <se>-settl_pos.
      <se>-flg_intsettle = 'X'.
*     invert values
      LOOP AT lt_dfies.
        CONCATENATE '<SE>-' lt_dfies-fieldname INTO lv_fieldname.
        ASSIGN (lv_fieldname) TO <fn>.
        <fn> = -1 * <fn>.
      ENDLOOP.                           "GT_NUMERIC_FIELD
      WRITE: / '+', <se>-post_year, <se>-doc_id, <se>-settl_pos,
      <se>-flg_intsettle, <se>-due_conamnt CURRENCY <se>-con_curr,
      <se>-due_ledamnt CURRENCY <se>-led_curr, <se>-due_quan UNIT
      <se>-rem_unit.
      IF productv = 'X'.
        MOVE-CORRESPONDING: <se> TO lv_sem, <hd> TO lv_hdm.
        PERFORM post_due_sum USING lv_sem lv_hdm.
      ENDIF.
*     DBC Start: Setup timestamp before update
      CALL FUNCTION 'YCRM01_DB_UPD_TS_DOCSE_LINE'
        CHANGING
          cs_line = <se>.
*     DBC End
    ENDLOOP.
    IF productv = 'X'.
      INSERT YCRM01_docse FROM TABLE lt_se. "DBC_OK
**** DBC: commented out (2 lines)
*      <hd>-chg_date        = sy-datum.
*      <hd>-chg_time        = sy-uzeit.
**** DBC: End of decommented section
      <hd>-chg_usr         = 'SAP-CORR.-V2'.
      <hd>-chg_tcode       = sy-repid.
*     DBC Start: Setup timestamp before update
      CALL FUNCTION 'YCRM01_DB_UPD_TS_DOCHD_LINE'
        CHANGING
          cs_line = <hd>.
*     DBC End
      UPDATE YCRM01_dochd FROM <hd>. "DBC_OK
      COMMIT WORK.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " CORRECTION_CLEARED
