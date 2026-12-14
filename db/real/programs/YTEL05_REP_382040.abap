*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_REP_382040                                           *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YTEL05_rep_382040             .

CONSTANTS: pack_size TYPE i VALUE '1000'.
DATA: lt_hd LIKE YTEL05_dochd OCCURS 0 WITH HEADER LINE,
      lt_re LIKE YTEL05_docre OCCURS 0 WITH HEADER LINE,
      l2_re LIKE YTEL05_docre OCCURS 0 WITH HEADER LINE,
      lt_se LIKE YTEL05_docse OCCURS 0 WITH HEADER LINE,
      l2_se LIKE YTEL05_docse OCCURS 0 WITH HEADER LINE,
      ct_se_clea LIKE sy-dbcnt,
      ct_se_nocl LIKE sy-dbcnt,
      ct_re_clea LIKE sy-dbcnt,
      ct_re_nocl LIKE sy-dbcnt,
      c2_re LIKE sy-dbcnt,
      lv_c  TYPE cursor.
FIELD-SYMBOLS: <hd> LIKE YTEL05_dochd,
               <re> LIKE YTEL05_docre,
               <se> LIKE YTEL05_docse.

SELECTION-SCREEN BEGIN OF BLOCK mode
                 WITH FRAME TITLE text-004.
PARAMETERS: productv RADIOBUTTON GROUP mode,
            simulatn RADIOBUTTON GROUP mode DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK mode.
SELECTION-SCREEN BEGIN OF BLOCK select
                 WITH FRAME TITLE text-001.
SELECT-OPTIONS: postyear FOR lt_hd-post_year DEFAULT sy-datum(4),
                docid    FOR lt_hd-doc_id,
                ctrtbuid FOR lt_se-ctrtbu_id.
SELECTION-SCREEN END OF BLOCK select.
SELECTION-SCREEN BEGIN OF BLOCK cleared
                 WITH FRAME TITLE text-002.
PARAMETERS: cleacanc RADIOBUTTON GROUP clea,
            cleapost RADIOBUTTON GROUP clea DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK cleared.
SELECTION-SCREEN BEGIN OF BLOCK rest
                 WITH FRAME TITLE text-003.
PARAMETERS: noclcanc RADIOBUTTON GROUP nocl DEFAULT 'X',
            noclpost RADIOBUTTON GROUP nocl.
SELECTION-SCREEN END OF BLOCK rest.

*DB Conversion get the timestamp for database changes
CALL FUNCTION 'YTEL05_DB_UPDATE_TS_INITIALISE'.

WRITE: / 'Beleg'(005), 'abger. F ll.'(006), 'sonst. F ll.'(007),
         'abger. Verg.'(008), 'sonst. Verg.'(009).
IF simulatn = 'X'.
  OPEN CURSOR lv_c FOR
  SELECT * FROM YTEL05_docse
  WHERE  post_year IN postyear AND
         doc_id    IN docid    AND
         ctrtbu_id IN ctrtbuid AND
         status_pos   = '0'    AND
         status_work  = '9'.
  WHILE sy-subrc = 0.
    FETCH NEXT CURSOR lv_c INTO TABLE lt_se PACKAGE SIZE pack_size.
    CHECK sy-subrc = 0.
    SORT lt_se BY post_year doc_id settle_group settl_pos.
    LOOP AT lt_se ASSIGNING <se>.
      AT NEW doc_id.
        WRITE: / <se>-post_year, <se>-doc_id.
        CLEAR: ct_re_clea, ct_re_nocl, ct_se_clea, ct_se_nocl.
      ENDAT.
      IF <se>-settle_date IS INITIAL.
        ADD 1 TO ct_se_nocl.
      ELSE.
        ADD 1 TO ct_se_clea.
      ENDIF.
      AT END OF settle_group.
        SELECT COUNT(*) INTO c2_re
        FROM   YTEL05_docre
        WHERE  post_year    = <se>-post_year    AND
               doc_id       = <se>-doc_id       AND
               settle_group = <se>-settle_group AND
               status_pos   = '0'               AND
               status_work  = '9'.
        IF <se>-settle_date IS INITIAL.
          ADD c2_re TO ct_re_nocl.
        ELSE.
          ADD c2_re TO ct_re_clea.
        ENDIF.
      ENDAT.
      AT END OF doc_id.
        WRITE: ct_se_clea UNDER 'abger. F ll.'(006),
               ct_se_nocl UNDER 'sonst. F ll.'(007),
               ct_re_clea UNDER 'abger. Verg.'(008),
               ct_re_nocl UNDER 'sonst. Verg.'(009).
      ENDAT.
    ENDLOOP.
  ENDWHILE.
ELSEIF productv = 'X'.
  WHILE sy-subrc = 0.
    SELECT * FROM YTEL05_docse INTO TABLE lt_se
    UP TO pack_size ROWS
    WHERE  post_year IN postyear AND
           doc_id    IN docid    AND
           ctrtbu_id IN ctrtbuid AND
           status_pos   = '0'    AND
           status_work  = '9'.
    CHECK sy-subrc = 0.
    SORT lt_se BY post_year doc_id settle_group settl_pos.
    LOOP AT lt_se ASSIGNING <se>.
      AT NEW doc_id.
        WRITE: / <se>-post_year, <se>-doc_id.
        CLEAR: ct_re_clea, ct_re_nocl, ct_se_clea, ct_se_nocl.
        REFRESH: l2_re, l2_se.
        SELECT SINGLE FOR UPDATE *
        FROM YTEL05_dochd INTO lt_hd
        WHERE  post_year = <se>-post_year AND
               doc_id    = <se>-doc_id.
**** DBC: Commmented out (next 2 lines)
*        lt_hd-chg_date  = sy-datum.
*        lt_hd-chg_time  = sy-uzeit.
**** DBC: End of decomemmented section
        lt_hd-chg_usr   = 'SAP - CORR.'.
        lt_hd-chg_tcode = sy-repid.
*       DBC Start: Setup timestamp before update
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCHD_LINE'
          CHANGING
            cs_line = lt_hd.
*       DBC End
        UPDATE YTEL05_dochd FROM lt_hd. "DBC_OK
      ENDAT.
      IF <se>-settle_date IS INITIAL.
        ADD 1 TO ct_se_nocl.
        IF noclcanc = 'X'.
          <se>-status_work = '3'.
        ELSE.
          <se>-status_pos = '1'.
        ENDIF.
      ELSE.
        ADD 1 TO ct_se_clea.
        IF cleacanc = 'X'.
          <se>-status_work = '3'.
        ELSE.
          <se>-status_pos = '1'.
        ENDIF.
      ENDIF.
      APPEND <se> TO l2_se.
      AT END OF settle_group.
        SELECT * INTO TABLE lt_re
        FROM   YTEL05_docre
        WHERE  post_year    = <se>-post_year    AND
               doc_id       = <se>-doc_id       AND
               settle_group = <se>-settle_group AND
               status_pos   = '0'               AND
               status_work  = '9'.
        IF <se>-settle_date IS INITIAL.
          ADD c2_re TO ct_re_nocl.
          LOOP AT lt_re ASSIGNING <re>.
            IF noclcanc = 'X'.
              <re>-status_work = '3'.
            ELSE.
              <re>-status_pos = '1'.
            ENDIF.
            APPEND <re> TO l2_re.
          ENDLOOP.
        ELSE.
          ADD c2_re TO ct_re_clea.
          LOOP AT lt_re ASSIGNING <re>.
            IF cleacanc = 'X'.
              <re>-status_work = '3'.
            ELSE.
              <re>-status_pos = '1'.
            ENDIF.
            APPEND <re> TO l2_re.
          ENDLOOP.
        ENDIF.
      ENDAT.
      AT END OF doc_id.
*DBC Start: Setup timestamp before update
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCRE_TAB'
          TABLES
            ct_tab = l2_re.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCSE_TAB'
          TABLES
            ct_tab = l2_se.
*DBC End
        UPDATE YTEL05_docre FROM TABLE l2_re. "DBC_OK
        UPDATE YTEL05_docse FROM TABLE l2_se. "DBC_OK
        WRITE: ct_se_clea UNDER 'abger. F ll.'(006),
               ct_se_nocl UNDER 'sonst. F ll.'(007),
               ct_re_clea UNDER 'abger. Verg.'(008),
               ct_re_nocl UNDER 'sonst. Verg.'(009).
        COMMIT WORK.
      ENDAT.
    ENDLOOP.
  ENDWHILE.
ENDIF.
