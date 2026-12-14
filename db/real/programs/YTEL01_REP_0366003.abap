*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YTEL01_rep_0366003 LINE-SIZE 136.

CONSTANTS: worksize LIKE sy-tabix VALUE '100'.

TABLES: YTEL01_cas.
DATA:  lv_worksize  LIKE sy-tabix,
       lt_cas       LIKE YTEL01_cas OCCURS 1 WITH HEADER LINE,
       max_version  LIKE YTEL01_cas-case_vers,
       lv_check     LIKE sy-tabix,
       lv_dbcnt     LIKE sy-tabix,
       lv_dbcnt2    LIKE sy-tabix.
DATA:  lv_case TYPE cursor.

PARAMETERS: max_size TYPE i DEFAULT '10' OBLIGATORY,
            xtest    AS   CHECKBOX DEFAULT 'X',
            xdeta    AS   CHECKBOX DEFAULT 'X'.

************************************************************************
************************************************************************

FORMAT RESET.

IF worksize > max_size.
  lv_worksize = max_size.
ELSE.
  lv_worksize = worksize.
ENDIF.

OPEN CURSOR WITH HOLD lv_case
     FOR SELECT * FROM YTEL01_cas "#EC CI_NOFIELD
                  WHERE    flg_cancel_vers =  space.    "not cancelled

DO.
  FETCH NEXT CURSOR lv_case
             INTO TABLE lt_cas
             PACKAGE SIZE lv_worksize.
  IF sy-subrc > 0.
    EXIT.
  ELSE.
    lv_dbcnt = sy-dbcnt.
  ENDIF.

  LOOP AT lt_cas.
    SELECT MAX( case_vers ) FROM YTEL01_cas
           INTO max_version
           WHERE    import_year = lt_cas-import_year
                AND case_id     = lt_cas-case_id.
    IF max_version = lt_cas-case_vers.
      DELETE lt_cas.
    ENDIF.
  ENDLOOP.

  LOOP AT lt_cas.
    IF lt_cas-flg_cancel_obj = space.
      IF xdeta = 'X'.
        FORMAT COLOR COL_NEGATIVE.
        WRITE:/ text-005, lt_cas-import_year,  '/',  lt_cas-case_id,
                                               '/',  lt_cas-case_vers,
                        '(', lt_cas-chg_usr, ', ', lt_cas-chg_date, ')',
                          lt_cas-busobj_versdate.
      ENDIF.
      FORMAT RESET.
      ADD 1 TO lv_check.
      DELETE lt_cas.
    ELSE.
      IF xdeta = 'X'.
        IF xtest = 'X'.
          WRITE:/ lt_cas-import_year,     '/',  lt_cas-case_id,
                                          '/',  lt_cas-case_vers,
                  '(', lt_cas-chg_usr,   ', ', lt_cas-chg_date, ')',
                  lt_cas-busobj_versdate, text-001.
        ELSE.
          WRITE:/ lt_cas-import_year,     '/',  lt_cas-case_id,
                                          '/',  lt_cas-case_vers,
                  '(', lt_cas-chg_usr,   ', ', lt_cas-chg_date, ')',
                  lt_cas-busobj_versdate, text-002.
        ENDIF.
      ENDIF.
      lt_cas-flg_cancel_vers = 'X'.
      MODIFY lt_cas.
    ENDIF.
  ENDLOOP.

  IF xtest = 'X'.
    DESCRIBE TABLE lt_cas LINES sy-dbcnt.
    ADD sy-dbcnt TO lv_dbcnt2.
  ELSE.
    UPDATE YTEL01_cas FROM TABLE lt_cas.
    ADD sy-dbcnt TO lv_dbcnt2.
    WRITE: / sy-dbcnt, text-004.
  ENDIF.
  CALL FUNCTION 'DB_COMMIT'.

  WRITE lv_dbcnt TO sy-msgv1.
  CALL FUNCTION 'CACS_PROGINDICATOR_SHOW'
       EXPORTING
            percentage    = 0
*           TEXT          = ' '
            messageclass  = 'CACSBAS'
            messagenumber = 895
            messagepar1   = sy-msgv1.
*           MESSAGEPAR2   = ' '
*           MESSAGEPAR3   = ' '
*           MESSAGEPAR4   = ' '
*           TIMECONDITION = 0
*           XDIALOG       = 'X'
*           XBATCH        = 'X'
*           XNEWMESSAGE   = ' '

  IF lv_dbcnt >= max_size.
    EXIT.
  ENDIF.
ENDDO.

FORMAT COLOR COL_POSITIVE.
WRITE: / lv_dbcnt, text-007.
WRITE: / lv_dbcnt2, text-008.
IF lv_check > 0.
  FORMAT COLOR COL_NEGATIVE.
ENDIF.
WRITE: / text-006, lv_check, text-005.
FORMAT RESET.
