*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  CACS_462_DOCRE                                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YHITEC_462_docre                .

DATA: lt_docre LIKE YHITEC_docre OCCURS 0 WITH HEADER LINE,
      lt_rel   LIKE YHITEC_rel OCCURS 0 WITH HEADER LINE,
      lt_dochd   LIKE YHITEC_dochd OCCURS 0 WITH HEADER LINE.

DATA: lt_parm   LIKE YHITEC_s_parm OCCURS 0 WITH HEADER LINE,
      lt_invm   LIKE YHITEC_s_invm OCCURS 0 WITH HEADER LINE,
      lt_relm   LIKE YHITEC_s_relm OCCURS 0 WITH HEADER LINE,
      lt_bupm   LIKE YHITEC_s_bupm OCCURS 0 WITH HEADER LINE,
      lt_cas    LIKE YHITEC_s_casm,
      lv_error  TYPE cacscaseerror,
      lv_post_year LIKE lt_docre-post_year,
      lv_doc_id    LIKE lt_docre-doc_id,
      lv_tabix     LIKE sy-tabix.



*SELECT * FROM YHITEC_BUP INTO CORRESPONDING FIELDS OF LT_PARM.





SELECT * FROM YHITEC_docre "#EC CI_NOFIELD
         INTO TABLE lt_docre
         WHERE claim_objtype = ' ' OR
               claim_objid   = ' '.

IF sy-subrc = 0.
  SELECT * FROM YHITEC_rel "#EC CI_NOWHERE
           INTO CORRESPONDING FIELDS OF TABLE lt_rel.



  LOOP AT lt_docre WHERE claim_objtype = ' ' AND
                         claim_objid   = ' '.
    IF NOT lt_docre-part_pos IS INITIAL AND
       NOT lt_docre-inv_pos IS INITIAL.
      SELECT SINGLE * FROM YHITEC_dochd
                      INTO lt_dochd
                      WHERE post_year = lt_docre-post_year AND
                            doc_id = lt_docre-doc_id.

    SELECT SINGLE * FROM YHITEC_cas "#EC CI_NOFIRST
             INTO CORRESPONDING FIELDS OF lt_cas
             WHERE case_id = lt_docre-rem_case_id .

    SELECT * FROM YHITEC_par INTO CORRESPONDING FIELDS OF TABLE lt_parm
             WHERE           case_id     = lt_cas-case_id AND
                             case_vers   = lt_cas-case_vers AND
                             import_year = lt_cas-import_year.
    SELECT * FROM YHITEC_inv INTO CORRESPONDING FIELDS OF TABLE lt_invm
             WHERE           case_id     = lt_cas-case_id AND
                             case_vers   = lt_cas-case_vers AND
                             import_year = lt_cas-import_year.

    SELECT * FROM YHITEC_rel INTO CORRESPONDING FIELDS OF TABLE lt_relm
             WHERE           case_id     = lt_cas-case_id AND
                             case_vers   = lt_cas-case_vers AND
                             import_year = lt_cas-import_year.

      CONCATENATE lt_cas-clc_date lt_cas-clc_time INTO
        lt_cas-clc_timestamp.
      CONCATENATE lt_cas-knw_date lt_cas-knw_time INTO
        lt_cas-knw_timestamp.


      CALL FUNCTION 'YHITEC_PROCESS_INVESTIGATION'
        EXPORTING
          i_appl               = 'YHITEC'
          i_meta_case          = lt_cas
        TABLES
          c_meta_participation = lt_parm
          c_meta_investigation = lt_invm
          c_meta_relation      = lt_relm
          e_meta_partner       = lt_bupm
        CHANGING
          c_flg_error          = lv_error.


      lv_post_year = lt_docre-post_year.
      lv_doc_id    = lt_docre-doc_id.

      LOOP AT lt_docre WHERE post_year = lv_post_year AND
                             doc_id    = lv_doc_id.

     READ TABLE lt_relm WITH KEY import_year = lt_dochd-tri_imp_date(4)
                                 case_id     = lt_docre-rem_case_id
                                 case_vers   = lt_docre-rem_case_vers
                                 part_pos    = lt_docre-part_pos
                                 inv_pos     = lt_docre-inv_pos.
        IF     sy-subrc               = 0       AND
           NOT lt_relm-claim_objid   IS INITIAL AND
           NOT lt_relm-claim_objtype IS INITIAL.
          MOVE lt_relm-claim_objid   TO lt_docre-claim_objid.
          MOVE lt_relm-claim_objtype TO lt_docre-claim_objtype.
          UPDATE YHITEC_docre FROM lt_docre.
          WRITE: text-002, lt_docre-post_year,
                 lt_docre-doc_id, lt_docre-remun_pos.
          DELETE lt_docre.
        ELSE.
          WRITE: text-003, lt_docre-post_year,
                 lt_docre-doc_id, lt_docre-remun_pos.
        ENDIF.
      ENDLOOP.
    ELSE.
      WRITE: text-003, lt_docre-post_year,
             lt_docre-doc_id, lt_docre-remun_pos.
      DELETE lt_docre.
    ENDIF.
  ENDLOOP.
ELSE.
  WRITE: text-001.
ENDIF.
