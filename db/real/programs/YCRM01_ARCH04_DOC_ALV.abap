*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

************************************************************************
* This ARCHIVING program is part of the archiving object called        *
* YCRM01_DOC. It creates an archive session based on com. documents.   *
************************************************************************
************************************************************************
* Change History of ALV Development                                    *
************************************************************************
* Program Description : Archive Commission Document                    *
* Author:      Siva Sekhar S ( C5069226)                               *
* Date:        11/10/2005                                              *
*                                                                      *
* Short Description :                                                  *
*  1) There is no change in the report logic.All the changes are       *
*     related to the output format. The ALV application Log has been   *
*     used for the output.                                             *
*  2) The changes are marked with : Specified User name                *
*                                   and with Description               *
*  3) New output is shown using the function module                    *
*     REUSE_ALV_LIST_DISPLAY                                           *
************************************************************************

REPORT YCRM01_arch04_doc.

CONSTANTS: this_appl TYPE cacsappl VALUE 'YCRM01'.

INCLUDE cacs_globdef.
* data decleration
* tables to archive
DATA: lt_hd   LIKE YCRM01_dochd   OCCURS 0,
      lt_re   LIKE YCRM01_docre   OCCURS 0,
      lt_se   LIKE YCRM01_docse   OCCURS 0,
      lt_sedt LIKE YCRM01_docsedt OCCURS 0,
      lt_va   LIKE YCRM01_docva   OCCURS 0,
      lt_dt   LIKE YCRM01_docdt   OCCURS 0,
      lt_act  LIKE YCRM01_docact  OCCURS 0,
      lt_fih  LIKE YCRM01_docfi_h OCCURS 0,
      lt_fip  LIKE YCRM01_docfi_p OCCURS 0,
      lt_inv  LIKE YCRM01_docinv  OCCURS 0,
      lt_obj  LIKE YCRM01_docobj  OCCURS 0,
      lt_par  LIKE YCRM01_docpar  OCCURS 0,
      lt_rel  LIKE YCRM01_docrel  OCCURS 0,
      lt_cpd  LIKE cacs_cpd_ref   OCCURS 0,
      lt_fit  LIKE cacs_docfi_t   OCCURS 0.

* customizing data
DATA: lt_arch_doc       LIKE tcacs_arch_doc OCCURS 0 WITH HEADER LINE,
      gv_arch_age       LIKE tcacs_arch_age,
      gv_key_days       LIKE tcacs_arch_age-min_days,
      gv_oldest_kdate   TYPE cacscalcdat,"LIKE YCRM01_dochd-clc_date,
      gv_youngest_kdate TYPE cacscalcdat,"LIKE YCRM01_dochd-clc_date,
      gv_kdate_doc      TYPE cacscalcdat,"LIKE YCRM01_dochd-clc_date,
      gv_kdate_chg      TYPE cacscalcdat."LIKE YCRM01_dochd-clc_date.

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
DATA: gv_doc_cnt   LIKE sy-dbcnt VALUE 0,
      gv_doc_arch  LIKE sy-dbcnt VALUE 0,
      gv_doc_narch LIKE sy-dbcnt VALUE 0.

DATA: gv_handle    LIKE sy-tabix,
      gv_text(100) TYPE c,
      gv_objid     LIKE cacs00_s_dochd_k, "* no generating
      gv_curs      TYPE cursor,
      gv_packet    TYPE i VALUE 1000,
      gv_reason    LIKE cacs_archdeny-reason,
      gv_ix        LIKE sy-tabix.

DATA: lv_db_timestamp TYPE cacstimestamp.

TYPES: BEGIN OF gty_s_add_table,
         tabname     TYPE tabname,
         t_records   TYPE REF TO data,
       END OF gty_s_add_table.

DATA: gt_add_table TYPE STANDARD TABLE OF gty_s_add_table.

PARAMETERS: testrun DEFAULT 'X' AS CHECKBOX,
            create  DEFAULT 'X' AS CHECKBOX,
            detail  DEFAULT 'X' AS CHECKBOX,
            kdate   LIKE sy-datum DEFAULT sy-datum.
PARAMETERS: comments TYPE admi_text LOWER CASE.

*.......Start of ALV Coding by C5069226 on 11/10/2005
TYPE-POOLS: slis,
            abap.
DATA: gt_outtab1 TYPE STANDARD TABLE OF CACS_S_ARCH_DOC_ALV,
      gt_outtab2 TYPE STANDARD TABLE OF CACS_S_ARCH_DOC_ALV,
      gs_outtab  TYPE CACS_S_ARCH_DOC_ALV,
      gv_flag    TYPE c.

TYPES: BEGIN OF ys_outtab,
       color TYPE lvc_t_scol.
INCLUDE TYPE CACS_S_ARCH_DOC_ALV.
TYPES  END OF ys_outtab.
DATA: gt_outtab TYPE STANDARD TABLE OF ys_outtab,
      gs_tab    TYPE ys_outtab.

*.......End of ALV Coding by C5069226 on 11/10/2005


FIELD-SYMBOLS: <hd>  LIKE YCRM01_dochd,
               <den> LIKE lt_arch_deny,
               <sh1> LIKE lt_short1,
               <sh2> LIKE lt_short2.

IF kdate IS INITIAL.

  CALL FUNCTION 'CACS_TIMESTAMP_GET_NOW'
    IMPORTING
      e_timestamp = lv_db_timestamp.

  CALL FUNCTION 'CACS_TIMESTAMP_GET_DATE'
    EXPORTING
      i_timestamp = lv_db_timestamp
    IMPORTING
      e_date      = kdate.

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

  PERFORM refresh_additional_tables.

  CLEAR: sy-subrc.
* BTE: Event CACS2900
  CALL FUNCTION 'YCRM01_OUTBOUND_ITF_2900'
    EXPORTING
      i_doc        = <hd>
      i_detail     = detail
    EXCEPTIONS
      dont_archive = 1
      no_fm        = 0
      OTHERS       = 2.
  IF sy-subrc <> 0.
    PERFORM archiving_denied.
  ELSE.
    SELECT * FROM YCRM01_docre INTO TABLE lt_re
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    IF sy-subrc = 0.
      SELECT * FROM YCRM01_docdt INTO TABLE lt_dt
      FOR ALL ENTRIES IN lt_re
      WHERE  post_year = lt_re-post_year AND
             doc_id    = lt_re-doc_id    AND
             remun_pos = lt_re-remun_pos.
    ENDIF.

    SELECT * FROM YCRM01_docse INTO TABLE lt_se
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YCRM01_docsedt INTO TABLE lt_sedt
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YCRM01_docva INTO TABLE lt_va
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YCRM01_docact INTO TABLE lt_act
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    SELECT * FROM YCRM01_docpar INTO TABLE lt_par
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

    IF sy-subrc = 0.
      SELECT * FROM YCRM01_docinv INTO TABLE lt_inv
      FOR ALL ENTRIES IN lt_par
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-doc_id    AND
             part_pos  = lt_par-part_pos.

      SELECT * FROM YCRM01_docrel INTO TABLE lt_rel
      FOR ALL ENTRIES IN lt_par
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-doc_id    AND
             part_pos  = lt_par-part_pos.
    ENDIF.

    SELECT * FROM YCRM01_docobj INTO TABLE lt_obj
    WHERE  post_year = <hd>-post_year AND
           doc_id    = <hd>-doc_id.

* only necessary for payment documents
    IF <hd>-doc_type = doctype_payment.
      SELECT * FROM YCRM01_docfi_h INTO TABLE lt_fih
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-pay_ref_id.

      SELECT * FROM YCRM01_docfi_p INTO TABLE lt_fip
      WHERE  post_year = <hd>-post_year AND
             doc_id    = <hd>-pay_ref_id.

      IF sy-subrc = 0.
        SELECT * FROM cacs_docfi_t INTO TABLE lt_fit
        FOR ALL ENTRIES IN lt_fip
        WHERE  appl      = 'YCRM01'        AND
               post_year = <hd>-post_year  AND
               doc_id    = <hd>-pay_ref_id AND
               settl_pos = lt_fip-settl_pos.
      ENDIF.

      SELECT * FROM cacs_cpd_ref INTO TABLE lt_cpd
      WHERE  appl      = 'YCRM01'       AND
             post_year = <hd>-post_year AND
             doc_id    = <hd>-pay_ref_id.
    ENDIF.

    PERFORM archive_additional_table
       USING <hd>-post_year <hd>-doc_id.

    CLEAR: sy-subrc.
* BTE: Event CACS2901
    CALL FUNCTION 'YCRM01_OUTBOUND_ITF_2901'
      EXPORTING
        i_doc        = <hd>
        i_detail     = detail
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
          record_structure         = 'YCRM01_DOCHD'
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
            record_structure         = 'YCRM01_DOCRE'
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
            record_structure         = 'YCRM01_DOCDT'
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
            record_structure         = 'YCRM01_DOCSE'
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
            record_structure         = 'YCRM01_DOCSEDT'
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
            record_structure         = 'YCRM01_DOCVA'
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
            record_structure         = 'YCRM01_DOCACT'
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
            record_structure         = 'YCRM01_DOCFI_H'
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
            record_structure         = 'YCRM01_DOCFI_P'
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
            record_structure         = 'YCRM01_DOCINV'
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
            record_structure         = 'YCRM01_DOCOBJ'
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
            record_structure         = 'YCRM01_DOCPAR'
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
            record_structure         = 'YCRM01_DOCREL'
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

      PERFORM put_additional_tables.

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
  WHERE appl = 'YCRM01' AND arch_type = 'DOC'.
  gv_reason = sy-dbcnt.

* read arch_days from customizing
  SELECT * FROM tcacs_arch_doc INTO TABLE lt_arch_doc
  WHERE  appl = 'YCRM01'.
  IF sy-subrc <> 0.
* TODO: Customizingfehler!
    MESSAGE a304(cacs_archive).
*   Customizing: Keine Mindestverweildauer gepflegt!
  ENDIF.
  SELECT SINGLE * FROM tcacs_arch_age INTO gv_arch_age
  WHERE  appl = 'YCRM01' AND arch_type = 'DOC'.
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
  READ TABLE lt_arch_deny WITH KEY appl      = 'YCRM01'
                                   arch_type = 'DOC'
                                   arbgb     = sy-msgid
                                   msgnr     = sy-msgno
                          ASSIGNING <den>.
  IF sy-subrc <> 0.
    ADD 1 TO gv_reason.
    CLEAR lt_arch_deny.
    lt_arch_deny-appl      = 'YCRM01'.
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

*.......Start of ALV Coding by C5069226 on 11/10/2005
  DATA: ls_color TYPE lvc_s_scol,
        lt_color TYPE lvc_t_scol.
*.......End of ALV Coding by C5069226 on 11/10/2005


*** New code for DBC
  DATA: ld_clc_date TYPE cacscalcdat,
        ls_dochd TYPE YCRM01_dochd.
  CONSTANTS: cl_appl TYPE cacsappl VALUE 'YCRM01'.
  IF NOT go_dochd_tstmp_conv IS BOUND.
*  BREAK
    BREAK-POINT ID cacs_dbc.
    CREATE OBJECT go_dochd_tstmp_conv
      EXPORTING
        is_db_struct = ls_dochd
        id_appl = cl_appl.
  ENDIF.
  DATA: ld_wherecond TYPE string,
        ld_chg_timestamp TYPE cacstimestamp.
  CALL METHOD go_dochd_tstmp_conv->create_wherecond_chg
    EXPORTING
      i_compfield_date  = 'GV_KDATE_CHG'
      i_compfield_tstmp = 'LD_CHG_TIMESTAMP'
      id_comparator     = '<'
      id_date           = gv_kdate_chg
    CHANGING
      cd_where          = ld_wherecond
      cd_timestamp      = ld_chg_timestamp.
  TRY.
      OPEN CURSOR WITH HOLD gv_curs
           FOR SELECT * FROM YCRM01_dochd               "#EC CI_NOFIELD
       WHERE (ld_wherecond).
    CATCH cx_sy_dynamic_osql_error.
      MESSAGE x006(cacsdbc).
  ENDTRY.
*** End new code
* select all versions which are not changed since chg_kdate and posted
*** Old code
*  OPEN CURSOR WITH HOLD gv_curs FOR
*    SELECT * FROM YCRM01_dochd                          "#EC CI_NOFIELD
*    WHERE  chg_date < gv_kdate_chg.
*** End old code
  WHILE sy-subrc = 0.
    FETCH NEXT CURSOR gv_curs INTO TABLE lt_hd
    PACKAGE SIZE gv_packet.
    CHECK sy-subrc = 0.
    MOVE sy-dbcnt TO gv_doc_cnt.
    LOOP AT lt_hd ASSIGNING <hd>.
*** New code for DBC
      TRY.
          CALL METHOD go_dochd_tstmp_conv->get_dates
            EXPORTING
              is_structure = <hd>
            CHANGING
              cd_clc_date  = ld_clc_date.
        CATCH cx_cacs_timestamp_convert.
          MESSAGE x006(cacsdbc).
      ENDTRY.
*** End new code
      AT FIRST.
        IF sy-index = 1.
* only at first fetch
* open a new archive run to archive data
          CALL FUNCTION 'ARCHIVE_OPEN_FOR_WRITE'
            EXPORTING
              call_delete_job_in_test_mode = testrun
              comments                     = comments
              create_archive_file          = create
              object                       = 'YCRM01_DOC'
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

          PERFORM register_additional_table
            USING 'CACS42_DOCSHA'.

        ENDIF.
      ENDAT.
      gv_ix = sy-tabix.

      gv_kdate_doc = kdate.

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
        FROM   YCRM01_docre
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
          FROM   YCRM01_docse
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
*** New code for DBC
          ELSEIF ld_clc_date  < gv_oldest_kdate AND
            <hd>-post_date < gv_oldest_kdate.
*** End new code
*** Old code
*          ELSEIF <hd>-clc_date  < gv_oldest_kdate AND
*            <hd>-post_date < gv_oldest_kdate.
*** End old code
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
*** New code for DBC
            IF ld_clc_date  < gv_kdate_doc AND
               <hd>-post_date < gv_kdate_doc.
*** End new code
*** Old code
*            IF <hd>-clc_date  < gv_kdate_doc AND
*               <hd>-post_date < gv_kdate_doc.
*** End old code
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

**.......Start of ALV Commenting by C5069226 on 11/10/2005
** write short protocol
*    WRITE: / 'Belegart'(011), 'Objekttyp'(002), 'PVerg ter'(003),
*             (10) 'gepr ft'(004), (10) 'archiviert'(005),
*             (10) 'n. archiv.'(006), '/', 'Grund'(007),
*             (10) 'Anzahl'(008).
*    ULINE.
*    LOOP AT lt_short1 ASSIGNING <sh1>.
*      gv_ix = sy-tabix.
*      WRITE: / <sh1>-doc_type        UNDER 'Belegart'(011),
*               <sh1>-bus_objtype     UNDER 'Objekttyp'(002),
*               <sh1>-rem_buscas_type UNDER 'PVerg ter'(003),
*               <sh1>-checked         UNDER 'gepr ft'(004),
*               <sh1>-archived        UNDER 'archiviert'(005),
*               <sh1>-not_archived    UNDER 'n. archiv.'(006),
*               '/'                   UNDER '/'.
*      LOOP AT lt_short2 ASSIGNING <sh2>
*      WHERE doc_type         = <sh1>-doc_type     AND
*            bus_objtype     = <sh1>-bus_objtype AND
*            rem_buscas_type = <sh1>-rem_buscas_type.
*        WRITE: <sh2>-reason UNDER 'Grund'(007),
*               <sh2>-cnt    UNDER 'Anzahl'(008), /.
*      ENDLOOP.
*      sy-tabix = gv_ix.
*    ENDLOOP.
** sum lines for short prot.
*    ULINE.
*    WRITE: / gv_doc_cnt   UNDER 'gepr ft'(004),
*             gv_doc_arch  UNDER 'archiviert'(005),
*             gv_doc_narch UNDER 'n. archiv.'(006),
*             '/'          UNDER '/'.
*    LOOP AT lt_arch_deny ASSIGNING <den>
*    WHERE cnt > 0.
*      WRITE: <den>-reason UNDER 'Grund'(007),
*             <den>-cnt    UNDER 'Anzahl'(008), /.
*    ENDLOOP.
**.......End of ALV Commenting by C5069226 on 11/10/2005

*.......Start of ALV Coding by C5069226 on 11/10/2005
* write short protocol
    LOOP AT lt_short1 ASSIGNING <sh1>.
      gv_ix = sy-tabix.
      MOVE:    <sh1>-doc_type        TO gs_tab-doc_type,
               <sh1>-bus_objtype     TO gs_tab-bus_objtype,
               <sh1>-rem_buscas_type TO gs_tab-rem_buscas_type,
               <sh1>-checked         TO gs_tab-checked,
               <sh1>-archived        TO gs_tab-archived,
               <sh1>-not_archived    TO gs_tab-not_archived,
               '/'                   TO gs_tab-slash.

      LOOP AT lt_short2 ASSIGNING <sh2>
      WHERE doc_type         = <sh1>-doc_type     AND
            bus_objtype     = <sh1>-bus_objtype AND
            rem_buscas_type = <sh1>-rem_buscas_type.
        MOVE: <sh2>-reason TO gs_tab-reason,
               <sh2>-cnt   TO gs_tab-cnt.
        APPEND gs_tab TO gt_outtab.
        CLEAR gs_tab.
      ENDLOOP.
      sy-tabix = gv_ix.
      IF lt_short2[] IS INITIAL.
        APPEND gs_tab TO gt_outtab.
        CLEAR gs_tab.
      ENDIF.
    ENDLOOP.
* sum lines for short prot.
    ls_color-color-col = 3.
    ls_color-color-int = 0.
    ls_color-color-inv = 0.
    APPEND ls_color TO lt_color.

    MOVE:    gv_doc_cnt   TO gs_tab-checked,
             gv_doc_arch  TO gs_tab-archived,
             gv_doc_narch TO gs_tab-not_archived,
             '/'          TO gs_tab-slash,
             lt_color     TO gs_tab-color.

    LOOP AT lt_arch_deny ASSIGNING <den>
    WHERE cnt > 0.
      MOVE:  <den>-reason TO gs_tab-reason,
             <den>-cnt    TO gs_tab-cnt,
             lt_color     TO gs_tab-color.
      APPEND gs_tab TO gt_outtab.
      CLEAR  gs_tab.
    ENDLOOP.
    IF lt_arch_deny[] IS INITIAL.
      APPEND gs_tab TO gt_outtab.
      CLEAR gs_tab.
    ENDIF.
*.......End of ALV Coding by C5069226 on 11/10/2005


* write legend
    LOOP AT lt_arch_deny ASSIGNING <den>.
**.......Start of ALV Commenting by C5069226 on 11/10/2005
*      AT FIRST.
*        ULINE.
*        WRITE: / 'Legende der Ablehnungsgr nde:'(001).
*        ULINE.
*      ENDAT.
**.......End of ALV Commenting by C5069226 on 11/10/2005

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
*.......Start of ALV Commenting by C5069226 on 11/10/2005
*      WRITE: / <den>-reason, gv_text.
*.......End of ALV Commenting by C5069226 on 11/10/2005

*.......Start of ALV Coding by C5069226 on 11/10/2005
      MOVE: <den>-reason TO gs_outtab-reason,
            gv_text      TO gs_outtab-text.
      APPEND gs_outtab TO gt_outtab1.
      CLEAR gs_outtab.
*.......End of ALV Coding by C5069226 on 11/10/2005

    ENDLOOP.

*.......Start of ALV Commenting by C5069226 on 11/10/2005
** write detail protocol
*    IF detail = true.
*      ULINE.
*      WRITE: / 'Detailprotokoll:'(009).
*      ULINE.
*      CALL FUNCTION 'CACS_BUFFERLOG_EXPAND'
*        TABLES
*          c_bufferlog = lt_blog.
*      LOOP AT lt_blog.
*        WRITE: / lt_blog-text.
*      ENDLOOP.
*    ENDIF.
*.......End of ALV Commenting by C5069226 on 11/10/2005

*.......Start of ALV Coding by C5069226 on 11/10/2005
* write detail protocol
    IF detail = true.
      CALL FUNCTION 'CACS_BUFFERLOG_EXPAND'
        TABLES
          c_bufferlog = lt_blog.
      LOOP AT lt_blog.
        MOVE:  lt_blog-text TO gs_outtab-text.
        APPEND gs_outtab TO gt_outtab2.
        CLEAR gs_outtab.
      ENDLOOP.
    ENDIF.
*.......End of ALV Coding by C5069226 on 11/10/2005

  ELSE.
*.......Start of ALV Commenting by C5069226 on 11/10/2005
*    WRITE: / 'Keine Daten mit entsprechendem Alter gefunden.'(010).
*.......End of ALV Commenting by C5069226 on 11/10/2005

*.......Start of ALV Coding by C5069226 on 11/10/2005
    CLEAR gs_outtab.
    MOVE text-010 TO gs_tab-text.
    APPEND gs_tab TO gt_outtab.
*.......End of ALV Coding by C5069226 on 11/10/2005

  ENDIF.

*.......Start of ALV Coding by C5069226 on 11/10/2005
  PERFORM display_list_alv.
*.......End of ALV Coding by C5069226 on 11/10/2005

ENDFORM.                    " select_check_archive

*.......Start of ALV Coding by C5069226 on 11/10/2005

*&---------------------------------------------------------------------*
*&      Form  display_list_alv
*&---------------------------------------------------------------------*
*       This Subroutine display the required list
*----------------------------------------------------------------------*
*       This Subroutine has no interface paramters
*----------------------------------------------------------------------*
FORM display_list_alv .

  DATA: lt_fieldcat TYPE slis_t_fieldcat_alv,
        ls_layout TYPE slis_layout_alv,
        lt_events TYPE slis_t_event,
        ls_print TYPE slis_print_alv.

  PERFORM build_fieldcat_alv CHANGING lt_fieldcat.

  ls_layout-list_append = abap_true.
  ls_layout-colwidth_optimize = abap_true.
  ls_layout-coltab_fieldname = 'COLOR'.

  PERFORM set_print CHANGING ls_print.

  IF gv_doc_cnt > 0.
    PERFORM modify_fieldcat_1_alv CHANGING lt_fieldcat.
    PERFORM build_events_alv CHANGING lt_events.
  ELSE.
    PERFORM modify_fieldcat_alv CHANGING lt_fieldcat.
  ENDIF.

  CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
    EXPORTING
      i_callback_program = sy-repid
      is_layout          = ls_layout
      it_fieldcat        = lt_fieldcat
      it_events          = lt_events
      is_print           = ls_print
    TABLES
      t_outtab           = gt_outtab
    EXCEPTIONS
      program_error      = 1
      OTHERS             = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDFORM.                    " display_list_alv

*&---------------------------------------------------------------------*
*&      Form  build_fieldcat_alv
*&---------------------------------------------------------------------*
*       This Subroutine builds the fieldcatalog table
*----------------------------------------------------------------------*
*      <-->XT_FIELDCAT  type slis_t_fieldcat_alv
*----------------------------------------------------------------------*
FORM build_fieldcat_alv  CHANGING xt_fieldcat TYPE slis_t_fieldcat_alv.


  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = sy-repid
      i_structure_name       = 'CACS_S_ARCH_DOC_ALV'
      i_inclname             = sy-repid
    CHANGING
      ct_fieldcat            = xt_fieldcat
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDFORM.                    " build_fieldcat_alv
*&---------------------------------------------------------------------*
*&      Form  modify_fieldcat_alv
*&---------------------------------------------------------------------*
*       This Subroutine is used to modify the fieldcatalog for Detail log
*----------------------------------------------------------------------*
*      <-->XT_FIELDCAT  type slis_t_fieldcat_alv
*----------------------------------------------------------------------*
FORM modify_fieldcat_alv  CHANGING xt_fieldcat TYPE slis_t_fieldcat_alv.

  FIELD-SYMBOLS <fs> TYPE slis_fieldcat_alv.

  LOOP AT xt_fieldcat ASSIGNING <fs>.
    CASE <fs>-fieldname.
      WHEN 'TEXT'.
        <fs>-seltext_s = text-013.
        <fs>-seltext_m = text-013.
        <fs>-seltext_l = text-013.
        <fs>-ddictxt   = 'L'.
      WHEN OTHERS.
        <fs>-tech = abap_true.
    ENDCASE.
  ENDLOOP.

ENDFORM.                    " modify_fieldcat_alv

*&---------------------------------------------------------------------*
*&      Form  modify_fieldcat_1_alv
*&---------------------------------------------------------------------*
*      This Subroutine is used to modify the fieldcatalog
*----------------------------------------------------------------------*
*      <-->XT_FIELDCAT  type slis_t_fieldcat_alv
*----------------------------------------------------------------------*
FORM modify_fieldcat_1_alv  CHANGING xt_fieldcat TYPE slis_t_fieldcat_alv.

  FIELD-SYMBOLS <fs> TYPE slis_fieldcat_alv.

  LOOP AT xt_fieldcat ASSIGNING <fs>.
    CASE <fs>-fieldname.
      WHEN 'DOC_TYPE'.
        <fs>-seltext_s = text-011.
        <fs>-seltext_m = text-011.
        <fs>-seltext_l = text-011.
        <fs>-ddictxt   = 'L'.
      WHEN 'BUS_OBJTYPE'.
        <fs>-seltext_s = text-002.
        <fs>-seltext_m = text-002.
        <fs>-seltext_l = text-002.
        <fs>-ddictxt   = 'L'.
      WHEN 'REM_BUSCAS_TYPE'.
        <fs>-seltext_s = text-003.
        <fs>-seltext_m = text-003.
        <fs>-seltext_l = text-003.
        <fs>-ddictxt   = 'L'.
        <fs>-no_zero     = abap_true.
      WHEN 'CHECKED'.
        <fs>-seltext_s = text-004.
        <fs>-seltext_m = text-004.
        <fs>-seltext_l = text-004.
        <fs>-ddictxt   = 'L'.
      WHEN 'ARCHIVED'.
        <fs>-seltext_s = text-005.
        <fs>-seltext_m = text-005.
        <fs>-seltext_l = text-005.
        <fs>-ddictxt   = 'L'.
      WHEN 'NOT_ARCHIVED'.
        <fs>-seltext_s = text-006.
        <fs>-seltext_m = text-006.
        <fs>-seltext_l = text-006.
        <fs>-ddictxt   = 'L'.
      WHEN 'SLASH'.
        <fs>-seltext_s = text-012.
        <fs>-seltext_m = text-012.
        <fs>-seltext_l = text-012.
        <fs>-ddictxt   = 'L'.
      WHEN 'REASON'.
        <fs>-seltext_s = text-007.
        <fs>-seltext_m = text-007.
        <fs>-seltext_l = text-007.
        <fs>-ddictxt   = 'L'.
      WHEN 'CNT'.
        <fs>-seltext_s = text-008.
        <fs>-seltext_m = text-008.
        <fs>-seltext_l = text-008.
        <fs>-no_zero   = abap_true.
        <fs>-ddictxt   = 'L'.
      WHEN OTHERS.
        <fs>-tech = abap_true.
    ENDCASE.
  ENDLOOP.

ENDFORM.                    " modify_fieldcat_1_alv
*&---------------------------------------------------------------------*
*&      Form  build_events_alv
*&---------------------------------------------------------------------*
*       This Subroutine is used to build the events table
*----------------------------------------------------------------------*
*      <-->XT_EVENTS  type slis_t_event
*----------------------------------------------------------------------*
FORM build_events_alv  CHANGING xt_events TYPE slis_t_event.

  FIELD-SYMBOLS: <fs> TYPE slis_alv_event.
  DATA: ls_event TYPE slis_alv_event.

  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = xt_events
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

*...END_OF_LIST
  IF gv_flag IS INITIAL.

    ls_event-name = slis_ev_end_of_list.

    READ TABLE xt_events FROM ls_event ASSIGNING <fs>.

    <fs>-form = slis_ev_end_of_list.
  ENDIF.

*...TOP_OF_LIST
  IF NOT gv_flag IS INITIAL.
    ls_event-name = slis_ev_top_of_list.

    READ TABLE xt_events FROM ls_event ASSIGNING <fs>.

    <fs>-form = slis_ev_top_of_list.
  ENDIF.

ENDFORM.                    " build_events_alv
*                                                                      *

*&---------------------------------------------------------------------*
*&      Form  END_OF_LIST
*&---------------------------------------------------------------------*
*       This Subroutine handles the END_OF_LIST Event
*----------------------------------------------------------------------*
*       This Subroutine has no interface paramters
*----------------------------------------------------------------------*
FORM end_of_list.

  gv_flag = abap_true.

  IF NOT gt_outtab1[] IS INITIAL.
    PERFORM legend_list_alv.
  ENDIF.

  PERFORM detailed_log_alv.

ENDFORM.                    "END_OF_LIST

*&---------------------------------------------------------------------*
*&      Form  TOP_OF_LIST
*&---------------------------------------------------------------------*
*       This Subroutine handles the TOP_OF_LIST Event
*----------------------------------------------------------------------*
*       This Subroutine has no interface paramters
*----------------------------------------------------------------------*
FORM top_of_list.

  DATA: lr_form TYPE REF TO cl_salv_form_layout_grid,
        lr_display TYPE REF TO cl_salv_form_abap,
        lr_text   TYPE REF TO cl_salv_form_text.            "#EC NEEDED

*... create a form
  CREATE OBJECT lr_form.
  IF ( gv_flag = abap_true ) AND ( NOT gt_outtab1[] IS INITIAL ).
    lr_text = lr_form->create_text( row = 1
                                      column = 1
                                      text = text-001 ).

  ELSEIF  gv_flag = space.
    lr_text = lr_form->create_text( row = 1
                                      column = 1
                                      text = text-009 ).

  ENDIF.

  CREATE OBJECT lr_display.
  lr_display->set_content( lr_form ).
  lr_display->display( ).

ENDFORM.                    "TOP_OF_LIST

*&---------------------------------------------------------------------*
*&      Form  detailed_log_alv
*&---------------------------------------------------------------------*
*       This Subroutine displays the Detail Log
*----------------------------------------------------------------------*
*       This Subroutine handles the END_OF_LIST Event
*----------------------------------------------------------------------*
FORM detailed_log_alv .
  DATA: lt_fieldcat TYPE slis_t_fieldcat_alv,
        lt_events  TYPE slis_t_event,
        ls_print TYPE slis_print_alv,
        ls_layout TYPE slis_layout_alv.

  PERFORM build_fieldcat_alv CHANGING lt_fieldcat.

  ls_layout-list_append = abap_true.
  ls_layout-colwidth_optimize = abap_true.

  PERFORM build_events_alv CHANGING lt_events.

  PERFORM modify_fieldcat_alv CHANGING lt_fieldcat.

  PERFORM set_print CHANGING ls_print.

  CLEAR gv_flag.

  CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
    EXPORTING
      i_callback_program    = sy-repid
      is_layout             = ls_layout
      it_fieldcat           = lt_fieldcat
      it_events             = lt_events
      is_print              = ls_print
      i_suppress_empty_data = abap_true
    TABLES
      t_outtab              = gt_outtab2
    EXCEPTIONS
      program_error         = 1
      OTHERS                = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " detailed_log_alv
*&---------------------------------------------------------------------*
*&      Form  modify_fieldcat_2_alv
*&---------------------------------------------------------------------*
*       This Subroutine is used to modufy the fieldcatalog for Legend List
*----------------------------------------------------------------------*
*      <-->XT_FIELDCAT  type slis_t_fieldcat_alv
*----------------------------------------------------------------------*
FORM modify_fieldcat_2_alv  CHANGING xt_fieldcat TYPE slis_t_fieldcat_alv.

  FIELD-SYMBOLS <fs> TYPE slis_fieldcat_alv.

  LOOP AT xt_fieldcat ASSIGNING <fs>.
    CASE <fs>-fieldname.
      WHEN 'REASON'.
        <fs>-seltext_s = text-007.
        <fs>-seltext_m = text-007.
        <fs>-seltext_l = text-007.
        <fs>-ddictxt   = 'L'.
      WHEN 'TEXT'.
        <fs>-seltext_s = text-013.
        <fs>-seltext_m = text-013.
        <fs>-seltext_l = text-013.
        <fs>-no_zero   = abap_true.
        <fs>-ddictxt   = 'L'.
      WHEN OTHERS.
        <fs>-tech = abap_true.
    ENDCASE.
  ENDLOOP.

ENDFORM.                    " modify_fieldcat_2_alv

*&---------------------------------------------------------------------*
*&      Form  legend_list_alv
*&---------------------------------------------------------------------*
*       This Subroutine displays the Legend list
*----------------------------------------------------------------------*
*       This Subroutine has no interface paramters
*----------------------------------------------------------------------*
FORM legend_list_alv .
  DATA: lt_fieldcat TYPE slis_t_fieldcat_alv,
        lt_events TYPE slis_t_event,
        ls_print TYPE slis_print_alv,
        ls_layout TYPE slis_layout_alv.

  PERFORM build_fieldcat_alv CHANGING lt_fieldcat.

  ls_layout-list_append = abap_true.
  ls_layout-colwidth_optimize = abap_true.

  PERFORM build_events_alv CHANGING lt_events.

  PERFORM modify_fieldcat_2_alv CHANGING lt_fieldcat.

  PERFORM set_print CHANGING ls_print.


  CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
    EXPORTING
      i_callback_program    = sy-repid
      is_layout             = ls_layout
      it_fieldcat           = lt_fieldcat
      it_events             = lt_events
      is_print              = ls_print
      i_suppress_empty_data = abap_true
    TABLES
      t_outtab              = gt_outtab1
    EXCEPTIONS
      program_error         = 1
      OTHERS                = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " legend_list_alv
*&---------------------------------------------------------------------*
*&      Form  set_print
*&---------------------------------------------------------------------*
*       To set the print
*----------------------------------------------------------------------*
*      <-->CS_PRNT  text
*----------------------------------------------------------------------*
FORM set_print  CHANGING cs_print TYPE slis_print_alv.

  cs_print-no_print_listinfos = abap_true.
  cs_print-no_print_selinfos  = abap_true.

  IF ( gv_flag EQ abap_true ).
    cs_print-no_new_page = abap_true.
  ENDIF.
ENDFORM.                    " set_print
*.......End of ALV Coding by C5069226 on 11/10/2005

*&---------------------------------------------------------------------*
*&      Form  archive_additional_table
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IV_POST_YEAR text
*      -->IV_DOC_ID    text
*----------------------------------------------------------------------*
FORM archive_additional_table
  USING
    iv_post_year TYPE cacspstyear
    iv_doc_id    TYPE cacsdocid.

  FIELD-SYMBOLS: <lt_data>      TYPE STANDARD TABLE,
                 <ls_add_table> TYPE gty_s_add_table.

*Process all tables
  LOOP AT gt_add_table ASSIGNING <ls_add_table>.

*...assign data container to field-symbol
    ASSIGN <ls_add_table>-t_records->* TO <lt_data>.

*...Select data from database
    TRY.
        SELECT * FROM (<ls_add_table>-tabname)
          INTO TABLE <lt_data>
          WHERE post_year = iv_post_year
            AND doc_id    = iv_doc_id.
      CATCH cx_sy_open_sql_db
            cx_sy_dynamic_osql_semantics
            cx_sy_dynamic_osql_syntax.
        MESSAGE a893(cacsbas)
          WITH 'SELECT FROM'(013) <ls_add_table>-tabname. "#EC *
        RETURN.
    ENDTRY.
  ENDLOOP.

ENDFORM.                    "archive_additional_table


*&---------------------------------------------------------------------*
*&      Form  put_additional_table
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM put_additional_tables.

 FIELD-SYMBOLS: <lt_data>      TYPE STANDARD TABLE,
                 <ls_add_table> TYPE gty_s_add_table.
*Process all tables
  LOOP AT gt_add_table ASSIGNING <ls_add_table>.

*...assign data container to field-symbol
    ASSIGN <ls_add_table>-t_records->* TO <lt_data>.
*...put data into archive
    IF NOT <lt_data> IS INITIAL.
      CALL FUNCTION 'ARCHIVE_PUT_TABLE'
        EXPORTING
          archive_handle           = gv_handle
          record_flags             = ' '
          record_structure         = <ls_add_table>-tabname
        TABLES
          table                    = <lt_data>
        EXCEPTIONS
          internal_error           = 1
          wrong_access_to_archive  = 2
          invalid_record_structure = 3
          OTHERS                   = 4.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      REFRESH <lt_data>.
    ENDIF.
  ENDLOOP.
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  refresh_additional_table
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM refresh_additional_tables.

  FIELD-SYMBOLS: <lt_data>      TYPE STANDARD TABLE,
                 <ls_add_table> TYPE gty_s_add_table.
*Process all tables
  LOOP AT gt_add_table ASSIGNING <ls_add_table>.

*...assign&refresh data container to field-symbol
    ASSIGN <ls_add_table>-t_records->* TO <lt_data>.
    REFRESH <lt_data>.
  ENDLOOP.

ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  register_additional_table
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IV_TABNAME   text
*----------------------------------------------------------------------*
FORM register_additional_table
  USING
    iv_tabname   TYPE tabname.

  DATA: lv_tabname TYPE tabname,
        lv_package TYPE cacspackage,
        lt_package TYPE cacs_tt_packlist,
        ls_add_struct TYPE ARCH_DDIC,
        lt_add_struct TYPE STANDARD TABLE OF ARCH_DDIC,
        ls_add_table   TYPE gty_s_add_table.


*Determine package and application depending tabname
  SPLIT iv_tabname AT '_' INTO lv_package lv_tabname.
  CONCATENATE this_appl '_' lv_tabname INTO lv_tabname.

*Create application describing object
  IF  go_this_appl IS INITIAL.
    CREATE OBJECT go_this_appl
      EXPORTING
        application                 = this_appl
      EXCEPTIONS
        error_no_packages_installed = 1
        OTHERS                      = 2.
    IF sy-subrc NE 0.
      MESSAGE e010(cacsappl).
    ENDIF.
  ENDIF.

*Check for active package
  lt_package =  go_this_appl->get_appl_packages( ).
  READ TABLE lt_package
    WITH KEY table_line = lv_package
    TRANSPORTING NO FIELDS.
  CHECK sy-subrc EQ 0.


*Register additional table for archive object
  ls_add_struct-name = lv_tabname.
  APPEND ls_add_struct TO lt_add_struct.

  CALL FUNCTION 'ARCHIVE_REGISTER_STRUCTURES'
    EXPORTING
      archive_handle                    = gv_handle
    tables
      record_structures                 = lt_add_struct
   EXCEPTIONS
     NO_NEW_STRUCTURES_PERMITTED       = 1
     WRONG_ACCESS_TO_ARCHIVE           = 2
     OTHERS                            = 3.

  IF sy-subrc <> 0.
  MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

*Create datacontainer
  ls_add_table-tabname = lv_tabname.
  TRY.
      CREATE DATA ls_add_table-t_records TYPE TABLE OF (lv_tabname).
    CATCH cx_sy_create_data_error.
      MESSAGE a893(cacsbas)
        WITH 'CREATE DATA ... TYPE TABLE OF'(012)  lv_tabname. "#EC *
      RETURN.
  ENDTRY.

*Memorize registered tables
  APPEND ls_add_table TO gt_add_table.

ENDFORM.
