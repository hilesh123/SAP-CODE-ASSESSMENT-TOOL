*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YTEL01_rep_0358578 LINE-SIZE 136.

CONSTANTS: worksize LIKE sy-tabix VALUE '100'.

TABLES: YTEL01_cas, YTEL01_objhist.
DATA:  lt_objhist   LIKE YTEL01_objhist OCCURS 1 WITH HEADER LINE,
       lt_cas       LIKE YTEL01_cas     OCCURS 1 WITH HEADER LINE,
       busi_begin   LIKE YTEL01_objhist-busi_begin,
       lv_check     LIKE sy-tabix,
       lv_check2    LIKE sy-tabix,
       lv_dbcnt     LIKE sy-tabix,
       lv_dbcnt2    LIKE sy-tabix,
       lv_worksize  LIKE sy-tabix.
DATA:  lv_case TYPE cursor.

PARAMETERS: gotyp  TYPE cacsbusobjtyp    OBLIGATORY.
SELECT-OPTIONS: xgoid  FOR YTEL01_cas-busobj_id.
PARAMETERS: max_size TYPE i DEFAULT '10' OBLIGATORY,
            xtest    AS   CHECKBOX DEFAULT 'X',
            xdeta    AS   CHECKBOX DEFAULT 'X',
            xchg     AS   CHECKBOX DEFAULT ' '.

************************************************************************
************************************************************************

FORMAT RESET.

IF worksize > max_size.
  lv_worksize = max_size.
ELSE.
  lv_worksize = worksize.
ENDIF.

OPEN CURSOR WITH HOLD lv_case
     FOR SELECT * FROM YTEL01_cas
                  WHERE    busobj_type     =  gotyp
                       AND busobj_id       IN xgoid
                       AND flg_cancel_vers =  space.   "not canceled
*                       AND status_work     =  '9'.    "released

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
    CONCATENATE lt_cas-clc_date lt_cas-clc_time INTO busi_begin.
    IF busi_begin = lt_cas-busobj_versdate.
      DELETE lt_cas.
    ENDIF.
  ENDLOOP.

  IF NOT lt_cas[] IS INITIAL.
    SELECT * FROM YTEL01_objhist
             INTO TABLE lt_objhist
                  FOR ALL ENTRIES IN lt_cas  " => Index CAS <=
                  WHERE    import_year     = lt_cas-import_year
                       AND case_id         = lt_cas-case_id
                       AND busobj_type     = lt_cas-busobj_type
                       AND busobj_id       = lt_cas-busobj_id
                       AND flg_cancel_vers = space.
    LOOP AT lt_cas.
      LOOP AT lt_objhist
           WHERE    busobj_type = lt_cas-busobj_type
                AND busobj_id   = lt_cas-busobj_id
                AND import_year = lt_cas-import_year
                AND case_id     = lt_cas-case_id.
        CONCATENATE lt_cas-clc_date lt_cas-clc_time INTO busi_begin.
        IF lt_cas-busobj_versdate = lt_objhist-busi_begin.
          DELETE lt_objhist.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
  ENDIF.

  LOOP AT lt_cas.
    CONCATENATE lt_cas-clc_date lt_cas-clc_time INTO busi_begin.
    LOOP AT lt_objhist
         WHERE    busobj_type = lt_cas-busobj_type
              AND busobj_id   = lt_cas-busobj_id
              AND import_year = lt_cas-import_year
              AND case_id     = lt_cas-case_id.
    ENDLOOP.
    IF xdeta = 'X' AND ( sy-subrc = 0 OR xchg = ' ' ).
      WRITE:/ lt_cas-import_year,     '/',  lt_cas-case_id,
               '(', lt_cas-chg_usr,   ', ', lt_cas-chg_date, ')',
              lt_cas-busobj_versdate, '&',  busi_begin.
      WRITE:/ lt_cas-busobj_type,     '/',
              lt_cas-busobj_id,       '/',  lt_cas-busobj_vers,
               '(', lt_cas-rem_buscase_typ,   '/',
                    lt_cas-rem_buscase_id,     '/',
                    lt_cas-rem_buscase_vers,   ')'.
    ENDIF.

    LOOP AT lt_objhist
         WHERE    busobj_type = lt_cas-busobj_type
              AND busobj_id   = lt_cas-busobj_id
              AND import_year = lt_cas-import_year
              AND case_id     = lt_cas-case_id.
      IF xdeta = 'X'.
        IF xtest = 'X'.
          WRITE:/ '....', lt_objhist-busobj_type,
                  '/', lt_objhist-tri_obj_id_ext, ':',
                  lt_objhist-busi_begin,
                  text-001,
                  lt_cas-busobj_versdate.
        ELSE.
          WRITE:/ '....', lt_objhist-busobj_type,
                  '/', lt_objhist-tri_obj_id_ext, ':',
                  lt_objhist-busi_begin,
                  text-002,
                  lt_cas-busobj_versdate.
        ENDIF.
      ENDIF.
      SELECT COUNT( * ) FROM YTEL01_objhist
             INTO lv_check2              " => Prim Index <=
             WHERE    tri_obj_id      =  lt_objhist-tri_obj_id
                  AND version         <> lt_objhist-version
                  AND (   (    busi_begin <= lt_objhist-busi_begin
                           AND busi_end   >= lt_objhist-busi_begin )
                       OR (    busi_begin <= lt_objhist-busi_end
                           AND busi_end   >= lt_objhist-busi_end )
                       OR (    busi_begin <= lt_cas-busobj_versdate
                          AND busi_end   >= lt_cas-busobj_versdate ) )
                  AND flg_cancel_vers = space.
      IF lv_check2 > 0.
        IF xdeta = 'X'.
          FORMAT COLOR COL_NEGATIVE.
          WRITE: / '     => ', lv_check2, text-005.
          FORMAT RESET.
        ENDIF.
        ADD lv_check2 TO lv_check.
      ENDIF.

      lt_objhist-busi_begin = lt_cas-busobj_versdate.
      MODIFY lt_objhist.
    ENDLOOP.
    IF xdeta = 'X'.
      IF sy-subrc = 0.
        WRITE: / sy-uline.
      ELSEIF xchg = ' '.
        WRITE: / '....', text-003.
        WRITE: / sy-uline.
      ENDIF.
    ENDIF.
  ENDLOOP.

  IF xtest = 'X'.
    DESCRIBE TABLE lt_objhist LINES sy-dbcnt.
    ADD sy-dbcnt TO lv_dbcnt2.
  ELSE.
    UPDATE YTEL01_objhist FROM TABLE lt_objhist.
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
