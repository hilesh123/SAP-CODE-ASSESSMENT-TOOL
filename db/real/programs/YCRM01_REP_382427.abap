*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YCRM01_REP_382427                                           *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YCRM01_rep_382427             .

CONSTANTS: pack_size TYPE i VALUE '1000'.
DATA: lt_hd LIKE YCRM01_dochd OCCURS 0 WITH HEADER LINE,
      lv_hd LIKE YCRM01_dochd ,
      lv_hd_upd  LIKE YCRM01_dochd ,
      last_post_year TYPE cacspstyear,
      last_doc_id    TYPE cacsdocid,
      lt_hd_upd  LIKE YCRM01_dochd OCCURS 0 WITH HEADER LINE,
      ct_hd_read LIKE sy-dbcnt,
      ct_hd_pos  LIKE sy-dbcnt,
      t_hd_pos   LIKE sy-dbcnt,
      t_hd_work  LIKE sy-dbcnt,
      t_hd_vers  LIKE sy-dbcnt,
      c2_re LIKE sy-dbcnt,
      lv_c  TYPE cursor.

*DATA: lv_timestamp TYPE cacstimestamp,
*      lv_date LIKE sy-datum,
*      lv_time LIKE sy-uzeit.

FIELD-SYMBOLS: <hd> LIKE YCRM01_dochd.

SELECTION-SCREEN BEGIN OF BLOCK mode
                 WITH FRAME TITLE text-004.
PARAMETERS: productv RADIOBUTTON GROUP mode,
            simulatn RADIOBUTTON GROUP mode DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK mode.
SELECTION-SCREEN BEGIN OF BLOCK select
                 WITH FRAME TITLE text-001.
SELECT-OPTIONS: postyear FOR lt_hd-post_year, "DEFAULT sy-datum(4),
                docid    FOR lt_hd-doc_id.
SELECTION-SCREEN END OF BLOCK select.
WRITE: / 'Stornobelege'(006), 'org. Beleg'(003), 'pos abweicht.'(007),
         'work abweicht '(008), 'vers abweicht '(009),
         'prov. Fall '(010),'Ge ndert (> 0)'(015).

*DB Conversion get the timestamp for database changes
CALL FUNCTION 'YCRM01_DB_UPDATE_TS_INITIALISE'.

IF simulatn = 'X'.
  OPEN CURSOR lv_c FOR
  SELECT * FROM YCRM01_dochd
*  WHERE  doc_type = 1          AND
*         flg_reversor = 'X'    AND
  WHERE  doc_type = 0          AND
         post_year IN postyear AND
         doc_id    IN docid .
  WHILE sy-subrc = 0.
*  select next packages
    FETCH NEXT CURSOR lv_c INTO TABLE lt_hd PACKAGE SIZE pack_size.

    CHECK sy-subrc = 0.
    SORT lt_hd BY post_year doc_id .

    LOOP AT lt_hd.
*select org. document
      SELECT * FROM YCRM01_dochd INTO lv_hd
      WHERE  post_year = lt_hd-rev_post_year AND
             doc_id    = lt_hd-rev_doc_id    AND
             doc_type  = 1.
      ENDSELECT.
      CHECK sy-subrc = 0.

*STATISTIK
      ADD 1 TO  ct_hd_read.
      CLEAR ct_hd_pos.

      IF lt_hd-status_pos <> lv_hd-status_pos.
        ADD 1 TO ct_hd_pos.
        ADD 1 TO t_hd_pos.
      ENDIF.
      IF lt_hd-status_work <> lv_hd-status_work.
        ADD 1 TO ct_hd_pos.
        ADD 1 TO t_hd_work.
      ENDIF.
      IF lt_hd-tri_meth_target <> lv_hd-tri_meth_target.
        ADD 1 TO ct_hd_pos.
        ADD 1 TO t_hd_vers.
      ENDIF.

      WRITE: /  lt_hd-post_year UNDER 'Stornobelege.'(004),
                lt_hd-doc_id, '/',
                lv_hd-post_year UNDER 'Org. Beleg '(003) ,
                lv_hd-doc_id,
                lt_hd-status_pos UNDER 'pos abweicht '(007) , '/',
                lv_hd-status_pos,
                lt_hd-status_work UNDER 'work abweicht'(008),'/',
                lv_hd-status_work,
                lt_hd-tri_meth_target UNDER 'vers abweicht'(009), '/',
                lv_hd-tri_meth_target,
                lt_hd-tri_case_id UNDER 'Prov. Fall'(010),
                ct_hd_pos UNDER 'Ge ndert (> 0)'(015).
      .
    ENDLOOP.

  ENDWHILE.
  WRITE: /, / 'Anzahl Belege'(011),
           'Anzahl Status_pos abweicht.'(012),
           'Anzahl Status_work abweicht '(013),
           'Anzahl tri_meth_vers abweicht '(014).

  WRITE: / ct_hd_read UNDER 'Anzahl Belege '(011),
          t_hd_pos  UNDER 'Anzahl Status_pos abweicht '(012),
          t_hd_work UNDER 'Anzahl Status_work abweicht'(013),
          t_hd_vers UNDER 'Anzahl tri_meth_vers abweicht'(014).

ELSEIF productv = 'X'.
  WHILE sy-subrc = 0.
*  clear and refresh work tables
    CLEAR lt_hd. REFRESH lt_hd.
    CLEAR lt_hd_upd. REFRESH lt_hd_upd.

*  select next packages
    SELECT * FROM YCRM01_dochd INTO TABLE lt_hd
    UP TO pack_size ROWS
*  WHERE  doc_type = 1          AND
*         flg_reversor = 'X'    AND
  WHERE  doc_type = 0          AND
         post_year IN postyear AND
         doc_id    IN docid    AND
        (   (      post_year = last_post_year
              AND  doc_id    >  last_doc_id )
            OR ( post_year > last_post_year ) )
    ORDER BY PRIMARY KEY .

    CHECK sy-subrc = 0.
    SORT lt_hd BY post_year doc_id .

    LOOP AT lt_hd.
*select org. document
      SELECT * FROM YCRM01_dochd INTO lv_hd
      WHERE  post_year = lt_hd-rev_post_year  AND
             doc_id    = lt_hd-rev_doc_id     AND
             doc_type  = 1.
      ENDSELECT.

      CHECK sy-subrc = 0.

*STATISTIK
      CLEAR ct_hd_pos.

      ADD 1 TO  ct_hd_read.

      IF lt_hd-status_pos <> lv_hd-status_pos.
        ADD 1 TO ct_hd_pos.
        ADD 1 TO t_hd_pos.
      ENDIF.
      IF lt_hd-status_work <> lv_hd-status_work.
        ADD 1 TO ct_hd_pos.
        ADD 1 TO t_hd_work.
      ENDIF.
      IF lt_hd-tri_meth_target <> lv_hd-tri_meth_target.
        ADD 1 TO ct_hd_pos.
        ADD 1 TO t_hd_vers.
      ENDIF.

      WRITE: /  lt_hd-post_year UNDER 'Stornobelege.'(004),
                lt_hd-doc_id, '/',
                lv_hd-post_year UNDER 'Org. Beleg '(003) ,
                lv_hd-doc_id,
                lt_hd-status_pos UNDER 'pos abweicht '(007) , '/',
                lv_hd-status_pos,
                lt_hd-status_work UNDER 'work abweicht'(008),'/',
                lv_hd-status_work,
                lt_hd-tri_meth_target UNDER 'vers abweicht'(009), '/',
                lv_hd-tri_meth_target,
                lt_hd-tri_case_id UNDER 'Prov. Fall'(010),
                ct_hd_pos UNDER 'Ge ndert (> 0)'(015).
      .

*change record
      IF ct_hd_pos > 0.
*        SELECT SINGLE FOR UPDATE *
*        FROM YCRM01_dochd INTO lv_hd_upd
*        WHERE  post_year = lt_hd-post_year AND
*               doc_id    = lt_hd-doc_id.
*
*        CALL FUNCTION 'CACS_TIMESTAMP_GET_NOW'     "DBC
*          IMPORTING                                "DBC
*            e_timestamp = lv_timestamp.            "DBC
*        CALL FUNCTION 'CACS_TIMESTAMP_GET_DATE'    "DBC
*          EXPORTING                                "DBC
*            i_timestamp = lv_timestamp             "DBC
*          IMPORTING                                "DBC
*            e_date      = lv_date                  "DBC
*            e_time      = lv_time.                 "DBC

        MOVE-CORRESPONDING lt_hd TO lv_hd_upd.
**        lv_hd_upd-chg_date        = sy-datum.     "DBC
*        lv_hd_upd-chg_date        = lv_date.       "DBC
**        lv_hd_upd-chg_time        = sy-uzeit.     "DBC
*        lv_hd_upd-chg_time        = lv_time.       "DBC
*        lv_hd_upd-chg_usr         = 'SAP - CORR.'. "DBC
*        lv_hd_upd-chg_tcode       = sy-repid.
        lv_hd_upd-status_pos      = lv_hd-status_pos.
        lv_hd_upd-status_work     = lv_hd-status_work.
        lv_hd_upd-tri_meth_target = lv_hd-tri_meth_target.
*DBC Start: Setup timestamp before update
        CALL FUNCTION 'YCRM01_DB_UPD_TS_DOCHD_LINE'
          CHANGING
            cs_line = lv_hd.
*DBC End
        APPEND lv_hd_upd TO lt_hd_upd.
*        UPDATE YCRM01_dochd FROM lv_hd_upd.
      ENDIF.
    ENDLOOP.


*update records
    UPDATE YCRM01_dochd FROM TABLE lt_hd_upd. "DBC_OK
    COMMIT WORK.

*   -- prepare next package
    last_post_year = lt_hd-post_year.
    last_doc_id    = lt_hd-doc_id.

  ENDWHILE.
  WRITE: /, / 'Anzahl Belege'(011),
           'Anzahl Status_pos abweicht.'(012),
           'Anzahl Status_work abweicht '(013),
           'Anzahl tri_meth_vers abweicht '(014).

  WRITE: / ct_hd_read UNDER 'Anzahl Belege '(011),
          t_hd_pos  UNDER 'Anzahl Status_pos abweicht '(012),
          t_hd_work UNDER 'Anzahl Status_work abweicht'(013),
          t_hd_vers UNDER 'Anzahl tri_meth_vers abweicht'(014).

ENDIF.
