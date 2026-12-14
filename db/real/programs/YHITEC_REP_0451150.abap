*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YHITEC_REP_0451150                                          *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YHITEC_rep_0451150            .

CONSTANTS: pack_size TYPE i VALUE '100',
           comm_size TYPE i VALUE '10000'.

TYPES: BEGIN OF type_ctrtbu,
         ctrtbu_id LIKE cacs_ctrtbu-ctrtbu_id,
         gpart     LIKE cacs_ctrtbu-gpart,
       END OF type_ctrtbu.

DATA: BEGIN OF t_se OCCURS 0,
        post_year LIKE YHITEC_docse-post_year,
        doc_id    LIKE YHITEC_docse-doc_id,
        ctrtbu_id LIKE YHITEC_docse-ctrtbu_id,
      END OF t_se,
      t_ctrtbu TYPE HASHED TABLE OF type_ctrtbu WITH UNIQUE KEY
                                                     ctrtbu_id,
      wa_ctrtbu LIKE LINE OF t_ctrtbu,
      lv_c  TYPE cursor,
      lv_dbcnt LIKE sy-dbcnt,
      lv_com   LIKE sy-dbcnt.

SELECT-OPTIONS: o_ctrt FOR wa_ctrtbu-ctrtbu_id.

CLEAR lv_dbcnt.
lv_com = comm_size.
SELECT ctrtbu_id gpart INTO TABLE t_ctrtbu
FROM   cacs_ctrtbu                                      "#EC CI_GENBUFF
WHERE  appl = 'YHITEC' AND version = '000001' AND ctrtbu_id IN o_ctrt.

OPEN CURSOR WITH HOLD lv_c FOR
SELECT DISTINCT s~post_year s~doc_id s~ctrtbu_id
FROM   YHITEC_docse AS s
WHERE  s~ctrtbu_id IN o_ctrt AND
       s~gpart = space       AND
       EXISTS ( select * FROM YHITEC_dochd
                WHERE post_year = s~post_year AND
                      doc_id    = s~doc_id    AND
                      doc_type <> '8' ).
WHILE sy-subrc = 0.
  FETCH NEXT CURSOR lv_c INTO TABLE t_se PACKAGE SIZE pack_size.
  CHECK sy-subrc = 0.
  LOOP AT t_se.
    READ TABLE t_ctrtbu INTO wa_ctrtbu
         WITH TABLE KEY ctrtbu_id = t_se-ctrtbu_id.
    IF sy-subrc <> 0 OR wa_ctrtbu-gpart IS INITIAL.
      WRITE: / 'WARNUNG: Vertrag'(001), t_se-ctrtbu_id,
               'Kein Gesch ftspartner gefunden.'(002).
      CONTINUE.
    ENDIF.
    UPDATE YHITEC_docse                             "#EC CI_IMUD_NESTED
    SET    gpart = wa_ctrtbu-gpart
    WHERE  post_year = t_se-post_year AND
           doc_id    = t_se-doc_id    AND
           ctrtbu_id = t_se-ctrtbu_id AND
           gpart     = space.
    ADD sy-dbcnt TO lv_dbcnt.

    IF lv_dbcnt >= lv_com.
      CALL FUNCTION 'DB_COMMIT'.
      lv_com = lv_dbcnt + comm_size.
    ENDIF.
  ENDLOOP.
  CLEAR: sy-subrc, t_se, t_se[].
ENDWHILE.
CLOSE CURSOR lv_c.
WRITE: / lv_dbcnt, 'SETTL_POS updated'.                     "#EC NOTEXT
