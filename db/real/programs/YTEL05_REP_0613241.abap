*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YTEL05_rep_0613241.

TABLES: YTEL05_cas,
        YTEL05_par, YTEL05_inv, YTEL05_act, YTEL05_rel,
        YTEL05_obj, YTEL05_bdl, YTEL05_lin.

SELECT-OPTIONS: xyear  FOR YTEL05_cas-import_year,
                xcase  FOR YTEL05_cas-case_id.
PARAMETERS:     xpack  TYPE i DEFAULT 1000,
                xtestl AS CHECKBOX DEFAULT 'X',
                xdetl  AS CHECKBOX DEFAULT 'X'.

DATA: case TYPE cursor,           "cursor to read case headers
      BEGIN OF lt_case OCCURS 1000,
         import_year    LIKE YTEL05_cas-import_year,
         case_id        LIKE YTEL05_cas-case_id,
         case_vers      LIKE YTEL05_cas-case_vers,
         status_version LIKE YTEL05_cas-status_version,
         status_work    LIKE YTEL05_cas-status_work,
      END OF lt_case,
      counter   LIKE sy-dbcnt,
      rep_count LIKE sy-dbcnt.
DATA: line_count LIKE sy-dbcnt,
      ls_case    LIKE lt_case.
*FIELD-SYMBOLS: <par_line> LIKE LINE OF p_c_meta_participation

INCLUDE YTEL05_REP_0613241F01.

OPEN CURSOR WITH HOLD case
     FOR SELECT import_year case_id case_vers status_version status_work
                FROM YTEL05_cas
                WHERE    import_year    IN xyear
                     AND case_id        IN xcase and
                         status_version = '1'    and
                        ( status_work    = '1'  or
                          status_work    = '2'  or
                          status_work    = '3'  or
                          status_work    = '6'  or
                          status_work    = '9' ).

DO.
  FETCH NEXT CURSOR case INTO TABLE lt_case
                         PACKAGE SIZE xpack.
  IF sy-subrc = 4.
    EXIT.
  ENDIF.
  counter = sy-dbcnt.

  repair: YTEL05_par,
          YTEL05_inv,
          YTEL05_act,
          YTEL05_rel,
          YTEL05_obj,
          YTEL05_bdl,
          YTEL05_lin.
  CALL FUNCTION 'DB_COMMIT'.

  WRITE rep_count TO sy-msgv2.
  WRITE counter   TO sy-msgv4.
  CALL FUNCTION 'CACS_PROGINDICATOR_SHOW'
    EXPORTING
*     PERCENTAGE          = 0
*     TEXT                = ' '
      messageclass        = 'CACSY'
      messagenumber       = 022
      messagepar1         = 'YTEL05'
      messagepar2         = sy-msgv2
      messagepar3         = text-002
      messagepar4         = sy-msgv4
*     TIMECONDITION       = 0
*     XDIALOG             = 'X'
*     XBATCH              = 'X'
*     XNEWMESSAGE         = ' '
            .

ENDDO.

ULINE.
WRITE:/ text-010, rep_count, text-001.
