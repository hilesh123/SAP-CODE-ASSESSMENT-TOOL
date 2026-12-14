*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

************************************************************************
* This ARCHIVING program is part of the archiving object called        *
* YTEL01_DOC. It creates an archive session based on com. documents.   *
************************************************************************
REPORT YTEL01_arch04_doc.
INCLUDE cacs_globdef.
* data decleration
* tables to archive
DATA: lt_hd   LIKE YTEL01_dochd   OCCURS 0,
      lt_re   LIKE YTEL01_docre   OCCURS 0,
      lt_se   LIKE YTEL01_docse   OCCURS 0,
      lt_sedt LIKE YTEL01_docsedt OCCURS 0,
      lt_va   LIKE YTEL01_docva   OCCURS 0,
      lt_dt   LIKE YTEL01_docdt   OCCURS 0,
      lt_act  LIKE YTEL01_docact  OCCURS 0,
      lt_fih  LIKE YTEL01_docfi_h OCCURS 0,
      lt_fip  LIKE YTEL01_docfi_p OCCURS 0,
      lt_inv  LIKE YTEL01_docinv  OCCURS 0,
      lt_obj  LIKE YTEL01_docobj  OCCURS 0,
      lt_par  LIKE YTEL01_docpar  OCCURS 0,
      lt_rel  LIKE YTEL01_docrel  OCCURS 0,
      lt_cpd  LIKE cacs_cpd_ref   OCCURS 0,
      lt_fit  LIKE cacs_docfi_t   OCCURS 0.

* customizing data
DATA: lt_arch_doc LIKE tcacs_arch_doc OCCURS 0 WITH HEADER LINE,
      gv_arch_age       LIKE tcacs_arch_age,
      gv_key_days       LIKE tcacs_arch_age-min_days,
      gv_oldest_kdate   LIKE YTEL01_dochd-clc_date,
      gv_youngest_kdate LIKE YTEL01_dochd-clc_date,
      gv_kdate_doc      LIKE YTEL01_dochd-clc_date,
      gv_kdate_chg      LIKE YTEL01_dochd-clc_date.

* protocoll tables
DATA: BEGIN OF lt_arch_deny OCCURS 0.
        INCLUDE STRUCTURE cacs_archdeny.
DATA:   cnt LIKE sy-dbcnt,
      END OF lt_arch_deny,
      BEGIN OF lt_short1 OCCURS 0,
        doc_type        TYPE cacsdoctype,
        bus_objtype     TYPE cacsbusobjtyp,
        rem_buscas_type TYPE cacsrembuscastyp,
        checked         LIKE sy-dbcnt,
        archived        LIKE sy-dbcnt,
        not_archived    LIKE sy-dbcnt,
      END OF lt_short1,
      BEGIN OF lt_short2 OCCURS 0,
        doc_type        TYPE cacsdoctype,
        bus_objtype     TYPE cacsbusobjtyp,
        rem_buscas_type TYPE cacsrembuscastyp,
        reason          LIKE cacs_archdeny-reason,
        cnt             LIKE sy-dbcnt,
      END OF lt_short2,
      lt_blog LIKE cacs_s_bufferlog OCCURS 0 WITH HEADER LINE.

* counters
DATA: gv_doc_cnt       LIKE sy-dbcnt VALUE 0,
      gv_doc_arch      LIKE sy-dbcnt VALUE 0,
      gv_doc_narch     LIKE sy-dbcnt VALUE 0.

DATA: gv_handle         LIKE sy-tabix,
      gv_text(100)      TYPE c,
      gv_objid          LIKE cacs00_s_dochd_k, "* no generating
      gv_curs           TYPE cursor,
      gv_packet         TYPE i VALUE 1000,
      gv_reason         LIKE cacs_archdeny-reason,
      gv_ix             LIKE sy-tabix.

PARAMETERS: testrun DEFAULT 'X' AS CHECKBOX,
            create  DEFAULT 'X' AS CHECKBOX,
            detail  DEFAULT 'X' AS CHECKBOX,
            kdate   LIKE sy-datum DEFAULT sy-datum.
PARAMETERS: comments TYPE admi_text LOWER CASE.

FIELD-SYMBOLS: <hd>  LIKE YTEL01_dochd,
               <den> LIKE lt_arch_deny,
               <sh1> LIKE lt_short1,
               <sh2> LIKE lt_short2.

IF kdate IS INITIAL.
  kdate = sy-datum.
ENDIF.

PERFORM get_customizing.

PERFORM select_check_archive.

MODIFY cacs_archdeny FROM TABLE lt_arch_deny.

************************************************************************
* ----------------- FORM ROUTINES -------------------------------------*
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  archive_object
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM archive_object.
  CLEAR: sy-subrc.
* BTE: Event CACS2900
  CALL FUNCTION 'YTEL01_OUTBOUND_ITF_2900'
    EXPORTING
      i_doc        = <hd>
    EXCEPTIONS
      dont_archive = 1
      no_fm        = 0
      OTHERS       = 2.
  IF sy-subrc <> 0.
    PERFORM archiving_denied.
  ELSE.
    SELECT * FROM YTEL01_docre INTO TABLE lt_re
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    IF sy-subrc = 0.
      SELECT * FROM YTEL01_docdt INTO TABLE lt_dt
      FOR ALL ENTRIES IN lt_re
      WHERE  post_year = lt_re-post_year AND
             doc_id    = lt_re-doc_id    AND
             remun_pos = lt_re-remun_pos.
    ENDIF.

    SELECT * FROM YTEL01_docse INTO TABLE lt_se
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YTEL01_docsedt INTO TABLE lt_sedt
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YTEL01_docva INTO TABLE lt_va
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YTEL01_docact INTO TABLE lt_act
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YTEL01_docpar INTO TABLE lt_par
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    IF sy-subrc = 0.
      SELECT * FROM YTEL01_docinv INTO TABLE lt_inv
      FOR ALL ENTRIES IN lt_par
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-doc_id    AND
             part_pos  = lt_par-part_pos.

      SELECT * FROM YTEL01_docrel INTO TABLE lt_rel
      FOR ALL ENTRIES IN lt_par
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-doc_id    AND
             part_pos  = lt_par-part_pos.
    ENDIF.

    SELECT * FROM YTEL01_docobj INTO TABLE lt_obj
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

* only necessary for payment documents
    IF <hd>-doc_type = doctype_payment.
      SELECT * FROM YTEL01_docfi_h INTO TABLE lt_fih
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-pay_ref_id.

      SELECT * FROM YTEL01_docfi_p INTO TABLE lt_fip
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-pay_ref_id.

      IF sy-subrc = 0.
        SELECT * FROM cacs_docfi_t INTO TABLE lt_fit
        FOR ALL ENTRIES IN lt_fip
        WHERE  appl      = 'YTEL01'        AND
               post_year = <hd>-post_year  AND
               doc_id    = <hd>-pay_ref_id AND
               settl_pos = lt_fip-settl_pos.
      ENDIF.

      SELECT * FROM cacs_cpd_ref INTO TABLE lt_cpd
      WHERE  appl      = 'YTEL01'       AND
             post_year = <hd>-post_year AND
             doc_id    = <hd>-pay_ref_id.
    ENDIF.

    CLEAR: sy-subrc.
* BTE: Event CACS2901
    CALL FUNCTION 'YTEL01_OUTBOUND_ITF_2901'
      EXPORTING
        i_doc        = <hd>
      TABLES
        it_docre     = lt_re
        it_docdt     = lt_dt
        it_docse     = lt_se
        it_docsedt   = lt_sedt
        it_docva     = lt_va
        it_docact    = lt_act
        it_docpar    = lt_par
        it_docinv    = lt_inv
        it_docobj    = lt_obj
        it_docrel    = lt_rel
        it_docfi_h   = lt_fih
        it_docfi_p   = lt_fip
        it_docfi_t   = lt_fit
        it_cpd_ref   = lt_cpd
      EXCEPTIONS
        dont_archive = 1
        no_fm        = 0
        OTHERS       = 2.
    IF sy-subrc <> 0.
      PERFORM archiving_denied.
    ELSE.
* initializing a new data object
      MOVE-CORRESPONDING <hd> TO gv_objid.
      CALL FUNCTION 'ARCHIVE_NEW_OBJECT'
        EXPORTING
          archive_handle          = gv_handle
          object_id               = gv_objid
        EXCEPTIONS
          internal_error          = 1
          wrong_access_to_archive = 2
          OTHERS                  = 3.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

* putting data records into the data container
      CALL FUNCTION 'ARCHIVE_PUT_RECORD'
        EXPORTING
          archive_handle           = gv_handle
          record_structure         = 'YTEL01_DOCHD'
          record_flags             = ' '
          record                   = <hd>
        EXCEPTIONS
          internal_error           = 1
          wrong_access_to_archive  = 2
          invalid_record_structure = 3
          OTHERS                   = 4.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

      IF NOT lt_re[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCRE'
          TABLES
            table                    = lt_re
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_dt[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCDT'
          TABLES
            table                    = lt_dt
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_se[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCSE'
          TABLES
            table                    = lt_se
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_sedt[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCSEDT'
          TABLES
            table                    = lt_sedt
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_va[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCVA'
          TABLES
            table                    = lt_va
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_act[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCACT'
          TABLES
            table                    = lt_act
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_fih[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCFI_H'
          TABLES
            table                    = lt_fih
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_fip[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCFI_P'
          TABLES
            table                    = lt_fip
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_inv[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCINV'
          TABLES
            table                    = lt_inv
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_obj[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCOBJ'
          TABLES
            table                    = lt_obj
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_par[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCPAR'
          TABLES
            table                    = lt_par
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_rel[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL01_DOCREL'
          TABLES
            table                    = lt_va
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_fit[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'CACS_DOCFIT'
          TABLES
            table                    = lt_fit
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

      IF NOT lt_cpd[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'CACS_CPD_REF'
          TABLES
            table                    = lt_cpd
          EXCEPTIONS
            internal_error           = 1
            wrong_access_to_archive  = 2
            invalid_record_structure = 3
            OTHERS                   = 4.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.

* writing data object into the archive file
      CALL FUNCTION 'ARCHIVE_SAVE_OBJECT'
        EXPORTING
          archive_handle          = gv_handle
        EXCEPTIONS
          file_io_error           = 1
          internal_error          = 2
          open_error              = 3
          termination_requested   = 4
          wrong_access_to_archive = 5
          OTHERS                  = 6.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      ADD 1 TO: gv_doc_arch, <sh1>-archived.
      REFRESH: lt_re, lt_dt, lt_se, lt_sedt, lt_va, lt_act, lt_fih,
               lt_fip, lt_inv, lt_obj, lt_par, lt_rel, lt_cpd, lt_fit.
    ENDIF.
  ENDIF.
ENDFORM.                    " archive_object
*&---------------------------------------------------------------------*
*&      Form  calc_keydate
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LV_KEY_DAYS  text
*      <--P_LV_OLDEST_KDATE  text
*----------------------------------------------------------------------*
FORM calc_keydate USING    p_key_days LIKE tcacs_arch_age-min_days
                  CHANGING p_kdate LIKE sy-datum.
  p_kdate = p_kdate - p_key_days.
ENDFORM.                    " calc_keydate
*&---------------------------------------------------------------------*
*&      Form  get_customizing
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_customizing.

* get saved arch deny reasons
  SELECT * FROM cacs_archdeny
  INTO CORRESPONDING FIELDS OF TABLE lt_arch_deny
  WHERE appl = 'YTEL01' AND arch_type = 'DOC'.
  gv_reason = sy-dbcnt.

* read arch_days from customizing
  SELECT * FROM tcacs_arch_doc INTO TABLE lt_arch_doc
  WHERE  appl = 'YTEL01'.
  IF sy-subrc <> 0.
* TODO: Customizingfehler!
    MESSAGE a304(cacs_archive).
*   Customizing: Keine Mindestverweildauer gepflegt!
  ENDIF.
  SELECT SINGLE * FROM tcacs_arch_age INTO gv_arch_age
  WHERE  appl = 'YTEL01' AND arch_type = 'DOC'.
  IF sy-subrc <> 0.
* TODO: Customizingfehler!
    MESSAGE a304(cacs_archive).
*   Customizing: Keine Mindestverweildauer gepflegt!
  ENDIF.
  gv_kdate_chg = kdate - gv_arch_age-min_days.

* calculate oldest keydate
  CLEAR gv_key_days.
  LOOP AT lt_arch_doc.
    CHECK lt_arch_doc-min_days > gv_key_days.
    gv_key_days = lt_arch_doc-min_days.
  ENDLOOP.
  gv_oldest_kdate = kdate - gv_key_days.
* calculate youngest keydate
  LOOP AT lt_arch_doc.
    CHECK lt_arch_doc-min_days < gv_key_days.
    gv_key_days = lt_arch_doc-min_days.
  ENDLOOP.
  gv_youngest_kdate = kdate - gv_key_days.

ENDFORM.                    " get_customizing
*&---------------------------------------------------------------------*
*&      Form  detailprot
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM detailprot USING p_arbgb p_msgty p_txtnr p_v1 p_v2 p_v3 p_v4.
  lt_blog-arbgb = p_arbgb.
  lt_blog-msgty = p_msgty.
  lt_blog-msgv1 = p_v1.
  lt_blog-msgv2 = p_v2.
  lt_blog-msgv3 = p_v3.
  lt_blog-msgv4 = p_v4.
  lt_blog-txtnr = p_txtnr.
  APPEND lt_blog.
ENDFORM.                    " detailprot

*&---------------------------------------------------------------------*
*&      Form  archiving_denied
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LV_REASON  text
*----------------------------------------------------------------------*
FORM archiving_denied.
  READ TABLE lt_arch_deny WITH KEY appl      = 'YTEL01'
                                   arch_type = 'DOC'
                                   arbgb     = sy-msgid
                                   msgnr     = sy-msgno
                          ASSIGNING <den>.
  IF sy-subrc <> 0.
    ADD 1 TO gv_reason.
    CLEAR lt_arch_deny.
    lt_arch_deny-appl      = 'YTEL01'.
    lt_arch_deny-arch_type = 'DOC'.
    lt_arch_deny-reason    = gv_reason.
    lt_arch_deny-arbgb     = sy-msgid.
    lt_arch_deny-msgnr     = sy-msgno.
    APPEND lt_arch_deny.
    READ TABLE lt_arch_deny INDEX sy-tabix ASSIGNING <den>.
  ENDIF.
  ADD 1 TO: <den>-cnt, gv_doc_narch, <sh1>-not_archived.
  READ TABLE lt_short2
  WITH KEY doc_type        = <hd>-doc_type
           bus_objtype     = <hd>-busobj_type
           rem_buscas_type = <hd>-rem_buscase_typ
           reason          = <den>-reason
  ASSIGNING <sh2>.
  IF sy-subrc <> 0.
    CLEAR lt_short2.
    lt_short2-doc_type        = <hd>-doc_type.
    lt_short2-bus_objtype     = <hd>-busobj_type.
    lt_short2-rem_buscas_type = <hd>-rem_buscase_typ.
    lt_short2-reason          = <den>-reason.
    APPEND lt_short2.
    READ TABLE lt_short2 INDEX sy-tabix ASSIGNING <sh2>.
  ENDIF.
  ADD 1 TO <sh2>-cnt.
  IF detail = 'X'.
    PERFORM detailprot USING <den>-arbgb 'I' <den>-msgnr
                             sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.                    " archiving_denied
*&---------------------------------------------------------------------*
*&      Form  select_check_archive
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM select_check_archive.
* select all versions which are not changed since chg_kdate and posted
  OPEN CURSOR WITH HOLD gv_curs FOR
    SELECT * FROM YTEL01_dochd                          "#EC CI_NOFIELD
    WHERE  chg_date < gv_kdate_chg.
  WHILE sy-subrc = 0.
    FETCH NEXT CURSOR gv_curs INTO TABLE lt_hd
    PACKAGE SIZE gv_packet.
    CHECK sy-subrc = 0.
    MOVE sy-dbcnt TO gv_doc_cnt.
    LOOP AT lt_hd ASSIGNING <hd>.
      AT FIRST.
        IF sy-index = 1.
* only at first fetch
* open a new archive run to archive data
          CALL FUNCTION 'ARCHIVE_OPEN_FOR_WRITE'
            EXPORTING
              call_delete_job_in_test_mode = testrun
              comments                     = comments
              create_archive_file          = create
              object                       = 'YTEL01_DOC'
            IMPORTING
              archive_handle               = gv_handle
            EXCEPTIONS
              internal_error               = 1
              object_not_found             = 2
              open_error                   = 3
              not_authorized               = 4
              OTHERS                       = 5.
          IF sy-subrc <> 0.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.
        ENDIF.
      ENDAT.
      gv_ix = sy-tabix.
* get right position for short_prot1
      READ TABLE lt_short1
      WITH KEY doc_type        = <hd>-doc_type
               bus_objtype     = <hd>-busobj_type
               rem_buscas_type = <hd>-rem_buscase_typ
      ASSIGNING <sh1>.
      IF sy-subrc <> 0.
        CLEAR lt_short1.
        lt_short1-doc_type        = <hd>-doc_type.
        lt_short1-bus_objtype     = <hd>-busobj_type.
        lt_short1-rem_buscas_type = <hd>-rem_buscase_typ.
        APPEND lt_short1.
        READ TABLE lt_short1 INDEX sy-tabix ASSIGNING <sh1>.
      ENDIF.
      ADD 1 TO <sh1>-checked.
* archive if cancelled
      IF <hd>-flg_reversed = true.
        PERFORM archive_object.
      ELSE.
* don't archive if limit of liability not reached
        SET EXTENDED CHECK OFF.
        SELECT SINGLE mandt INTO <hd>-mandt          "#EC CI_SEL_NESTED
        FROM   YTEL01_docre
        WHERE  post_year      = <hd>-post_year AND
               doc_id         = <hd>-doc_id     AND
               resp_end_date >= kdate.
        IF 1 = 0.
          MESSAGE e301(cacs_archive) WITH '&' '&'.
*   Beleg &1 &2 nicht archiv.: Haftungsende noch nicht erreicht.
        ENDIF.
        SET EXTENDED CHECK ON.
        IF sy-subrc = 0.
          sy-msgid = 'CACS_ARCHIVE'.
          sy-msgno = '301'.
          sy-msgv1 = <hd>-post_year.
          sy-msgv2 = <hd>-doc_id.
          PERFORM archiving_denied.
        ELSE.
* don't archive if settlements not cleared
          SET EXTENDED CHECK OFF.
          SELECT SINGLE mandt INTO <hd>-mandt        "#EC CI_SEL_NESTED
          FROM   YTEL01_docse
          WHERE  post_year     = <hd>-post_year AND
                 doc_id        = <hd>-doc_id     AND
                 settle_doc_id = space.
          IF 1 = 0.
            MESSAGE e302(cacs_archive) WITH '&' '&'.
*   Beleg &1 &2 nicht archiv.: F lligkeitsbelege noch nicht ausgeglichen
          ENDIF.
          SET EXTENDED CHECK ON.
          IF sy-subrc = 0.
            sy-msgid = 'CACS_ARCHIVE'.
            sy-msgno = '302'.
            sy-msgv1 = <hd>-post_year.
            sy-msgv2 = <hd>-doc_id.
            PERFORM archiving_denied.
* archive if older oldest kdate
          ELSEIF <hd>-clc_date  < gv_oldest_kdate AND
            <hd>-post_date < gv_oldest_kdate.
            PERFORM archive_object.
          ELSEIF gv_oldest_kdate <> gv_youngest_kdate.
* archive only if the document is old enough according to custom.
* search doctype and bus_objtype and rem_buscase_type
            READ TABLE lt_arch_doc
            WITH KEY doc_type        = <hd>-doc_type
                     bus_objtype     = <hd>-busobj_type
                     rem_buscas_type = <hd>-rem_buscase_typ.
            IF sy-subrc = 0.
              PERFORM calc_keydate USING lt_arch_doc-min_days
                                   CHANGING gv_kdate_doc.
            ELSE.
* search doctype and bus_objtype
              READ TABLE lt_arch_doc
              WITH KEY doc_type        = <hd>-doc_type
                       bus_objtype     = <hd>-busobj_type
                       rem_buscas_type = space.
              IF sy-subrc = 0.
                PERFORM calc_keydate USING lt_arch_doc-min_days
                                     CHANGING gv_kdate_doc.
              ELSE.
* search doctype and rem_buscas_type
                READ TABLE lt_arch_doc
                WITH KEY doc_type        = <hd>-doc_type
                         bus_objtype     = space
                         rem_buscas_type = <hd>-rem_buscase_typ.
                IF sy-subrc = 0.
                  PERFORM calc_keydate USING lt_arch_doc-min_days
                                       CHANGING gv_kdate_doc.
                ELSE.
* search bus_objtype and rem_buscas_type
                  READ TABLE lt_arch_doc
                  WITH KEY doc_type        = space
                           bus_objtype     = <hd>-busobj_type
                           rem_buscas_type = <hd>-rem_buscase_typ.
                  IF sy-subrc = 0.
                    PERFORM calc_keydate USING lt_arch_doc-min_days
                                         CHANGING gv_kdate_doc.
                  ELSE.
* search doctype
                    READ TABLE lt_arch_doc
                    WITH KEY doc_type        = <hd>-doc_type
                             bus_objtype     = space
                             rem_buscas_type = space.
                    IF sy-subrc = 0.
                      PERFORM calc_keydate USING lt_arch_doc-min_days
                                           CHANGING gv_kdate_doc.
                    ELSE.
* search bus_objtype
                      READ TABLE lt_arch_doc
                      WITH KEY doc_type        = space
                               bus_objtype     = <hd>-busobj_type
                               rem_buscas_type = space.
                      IF sy-subrc = 0.
                        PERFORM calc_keydate USING lt_arch_doc-min_days
                                             CHANGING gv_kdate_doc.
                      ELSE.
* search rem_buscas_type
                        READ TABLE lt_arch_doc
                        WITH KEY doc_type        = space
                                 bus_objtype     = space
                                 rem_buscas_type = <hd>-rem_buscase_typ.
                        IF sy-subrc = 0.
                        PERFORM calc_keydate USING lt_arch_doc-min_days
                                                  CHANGING gv_kdate_doc.
                        ELSE.
* search default
                          READ TABLE lt_arch_doc
                          WITH KEY doc_type        = space
                                   bus_objtype     = space
                                   rem_buscas_type = space.
                          IF sy-subrc = 0.
                        PERFORM calc_keydate USING lt_arch_doc-min_days
                                                  CHANGING gv_kdate_doc.
                          ELSE.
                            gv_kdate_doc = '19000101'.
                            MESSAGE i305(cacs_archive)
                            WITH <hd>-doc_type
                                 <hd>-busobj_type <hd>-rem_buscase_typ.
*   Belegart &1 GeschObjTyp &2 GeschVorFall &3: keine Mindestverweildaue
                          ENDIF.
                        ENDIF.
                      ENDIF.
                    ENDIF.
                  ENDIF.
                ENDIF.
              ENDIF.
            ENDIF.
            IF <hd>-clc_date  < gv_kdate_doc AND
               <hd>-post_date < gv_kdate_doc.
              PERFORM archive_object.
            ELSE.
* PostDate or CLC_DATE too young
              SET EXTENDED CHECK OFF.
              IF 1 = 0.
                MESSAGE e303(cacs_archive) WITH '&' '&'.
*   Beleg &1 &2 nicht archiv.: Buchungs- bzw. Wirksamkeitsdatum zu jung
              ENDIF.
              SET EXTENDED CHECK ON.
              sy-msgid = 'CACS_ARCHIVE'.
              sy-msgno = '303'.
              sy-msgv1 = <hd>-post_year.
              sy-msgv2 = <hd>-doc_id.
              PERFORM archiving_denied.
            ENDIF.
          ELSE.
* PostDate or CLC_DATE too young
            SET EXTENDED CHECK OFF.
            IF 1 = 0.
              MESSAGE e303(cacs_archive) WITH '&' '&'.
*   Beleg &1 &2 nicht archiv.: Buchungs- bzw. Wirksamkeitsdatum zu jung
            ENDIF.
            SET EXTENDED CHECK ON.
            sy-msgid = 'CACS_ARCHIVE'.
            sy-msgno = '303'.
            sy-msgv1 = <hd>-post_year.
            sy-msgv2 = <hd>-doc_id.
            PERFORM archiving_denied.
          ENDIF.
        ENDIF.
      ENDIF.
      sy-tabix = gv_ix.
    ENDLOOP.
    REFRESH lt_hd.
    sy-subrc = 0.
    CALL FUNCTION 'DB_COMMIT'.
  ENDWHILE.
  IF gv_doc_cnt > 0.
* creating a statistic list
    CALL FUNCTION 'ARCHIVE_WRITE_STATISTICS'
      EXPORTING
        archive_handle = gv_handle
      EXCEPTIONS
        internal_error = 1
        OTHERS         = 2.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

* closing the archive run
    CALL FUNCTION 'ARCHIVE_CLOSE_FILE'
      EXPORTING
        archive_handle          = gv_handle
      EXCEPTIONS
        internal_error          = 1
        wrong_access_to_archive = 2
        OTHERS                  = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

* write short protocol
    WRITE: / 'Belegart'(011), 'Objekttyp'(002), 'PVerg ter'(003),
             (10) 'gepr ft'(004), (10) 'archiviert'(005),
             (10) 'n. archiv.'(006), '/', 'Grund'(007),
             (10) 'Anzahl'(008).
    ULINE.
    LOOP AT lt_short1 ASSIGNING <sh1>.
      gv_ix = sy-tabix.
      WRITE: / <sh1>-doc_type        UNDER 'Belegart'(011),
               <sh1>-bus_objtype     UNDER 'Objekttyp'(002),
               <sh1>-rem_buscas_type UNDER 'PVerg ter'(003),
               <sh1>-checked         UNDER 'gepr ft'(004),
               <sh1>-archived        UNDER 'archiviert'(005),
               <sh1>-not_archived    UNDER 'n. archiv.'(006),
               '/'                   UNDER '/'.
      LOOP AT lt_short2 ASSIGNING <sh2>
      WHERE doc_type         = <sh1>-doc_type     AND
            bus_objtype     = <sh1>-bus_objtype AND
            rem_buscas_type = <sh1>-rem_buscas_type.
        WRITE: <sh2>-reason UNDER 'Grund'(007),
               <sh2>-cnt    UNDER 'Anzahl'(008), /.
      ENDLOOP.
      sy-tabix = gv_ix.
    ENDLOOP.
* sum lines for short prot.
    ULINE.
    WRITE: / gv_doc_cnt   UNDER 'gepr ft'(004),
             gv_doc_arch  UNDER 'archiviert'(005),
             gv_doc_narch UNDER 'n. archiv.'(006),
             '/'          UNDER '/'.
    LOOP AT lt_arch_deny ASSIGNING <den>
    WHERE cnt > 0.
      WRITE: <den>-reason UNDER 'Grund'(007),
             <den>-cnt    UNDER 'Anzahl'(008), /.
    ENDLOOP.
* write legend
    LOOP AT lt_arch_deny ASSIGNING <den>.
      AT FIRST.
        ULINE.
        WRITE: / 'Legende der Ablehnungsgr nde:'(001).
        ULINE.
      ENDAT.
      CHECK <den>-cnt > 0.
      CALL FUNCTION 'BAL_DSP_TXT_MSG_READ'
        EXPORTING
          i_msgid        = <den>-arbgb
          i_msgno        = <den>-msgnr
          i_msgv1        = '<Obj>'
          i_msgv2        = '<Obj>'
          i_msgv3        = '<Obj>'
          i_msgv4        = '<Obj>'
        IMPORTING
          e_message_text = gv_text.
      WRITE: / <den>-reason, gv_text.
    ENDLOOP.

* write detail protocol
    IF detail = true.
      ULINE.
      WRITE: / 'Detailprotokoll:'(009).
      ULINE.
      CALL FUNCTION 'CACS_BUFFERLOG_EXPAND'
        TABLES
          c_bufferlog = lt_blog.
      LOOP AT lt_blog.
        WRITE: / lt_blog-text.
      ENDLOOP.
    ENDIF.
  ELSE.
    WRITE: / 'Keine Daten mit entsprechendem Alter gefunden.'(010).
  ENDIF.

ENDFORM.                    " select_check_archive
