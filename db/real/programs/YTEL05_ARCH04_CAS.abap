*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

************************************************************************
* This ARCHIVING program is part of the archiving object called        *
* YTEL05_CAS. It creates an archive session based on comission cases.  *
************************************************************************
REPORT YTEL05_arch04_cas.
INCLUDE cacs_globdef.
* data decleration
* tables to archive
DATA: lt_cas LIKE YTEL05_cas OCCURS 0,
      lt_par LIKE YTEL05_par OCCURS 0,
      lt_inv LIKE YTEL05_inv OCCURS 0,
      lt_act LIKE YTEL05_act OCCURS 0,
      lt_obj LIKE YTEL05_obj OCCURS 0,
      lt_lin LIKE YTEL05_lin OCCURS 0,
      lt_rel LIKE YTEL05_rel OCCURS 0,
      lt_bdl LIKE YTEL05_bdl OCCURS 0.

* customizing data
DATA: lt_arch_cas LIKE tcacs_arch_cas OCCURS 0 WITH HEADER LINE,
      gv_arch_age       LIKE tcacs_arch_age,
      gv_key_days       LIKE tcacs_arch_age-min_days,
      gv_oldest_kdate   TYPE cacscalcdat, "LIKE YTEL05_cas-clc_date,
      gv_youngest_kdate TYPE cacscalcdat, "LIKE YTEL05_cas-clc_date,
      gv_kdate_chg      TYPE cacscalcdat, "LIKE YTEL05_cas-clc_date,
      gv_kdate_cas      TYPE cacscalcdat. "LIKE YTEL05_cas-clc_date.

* protocoll tables
DATA: BEGIN OF lt_arch_deny OCCURS 0.
        INCLUDE STRUCTURE cacs_archdeny.
DATA:   cnt LIKE sy-dbcnt,
      END OF lt_arch_deny,
      BEGIN OF lt_short1 OCCURS 0,
        bus_objtype     TYPE cacsbusobjtyp,
        rem_buscas_type TYPE cacsrembuscastyp,
        checked         LIKE sy-dbcnt,
        archived        LIKE sy-dbcnt,
        not_archived    LIKE sy-dbcnt,
      END OF lt_short1,
      BEGIN OF lt_short2 OCCURS 0,
        bus_objtype     TYPE cacsbusobjtyp,
        rem_buscas_type TYPE cacsrembuscastyp,
        reason          LIKE cacs_archdeny-reason,
        cnt             LIKE sy-dbcnt,
      END OF lt_short2,
      lt_blog LIKE cacs_s_bufferlog OCCURS 0 WITH HEADER LINE.

* counters
DATA: gv_case_cnt       LIKE sy-dbcnt VALUE 0,
      gv_case_arch      LIKE sy-dbcnt VALUE 0,
      gv_case_narch     LIKE sy-dbcnt VALUE 0.

DATA: gv_handle         LIKE sy-tabix,
      gv_text(100)      TYPE c,
      gv_objid          LIKE cacs00_s_cas_k, "* no generating
      gv_curs           TYPE cursor,
      gv_packet         TYPE i VALUE 1000,
      gv_reason         LIKE cacs_archdeny-reason,
      gv_ix             LIKE sy-tabix.

DATA: lv_db_timestamp TYPE cacstimestamp.

PARAMETERS: testrun DEFAULT 'X' AS CHECKBOX,
            create  DEFAULT 'X' AS CHECKBOX,
            detail  DEFAULT 'X' AS CHECKBOX,
            kdate   LIKE sy-datum DEFAULT sy-datum.
PARAMETERS: comments TYPE admi_text LOWER CASE.

FIELD-SYMBOLS: <cas> LIKE YTEL05_cas,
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
  CLEAR: sy-subrc.
* BTE: Event CACS1900
  CALL FUNCTION 'YTEL05_OUTBOUND_ITF_1900'
    EXPORTING
      i_case       = <cas>
      i_detail     = detail
    EXCEPTIONS
      dont_archive = 1
      no_fm        = 0
      OTHERS       = 2.
  IF sy-subrc <> 0.
    PERFORM archiving_denied.
  ELSE.
    SELECT * FROM YTEL05_par INTO TABLE lt_par
    WHERE  import_year = <cas>-import_year AND
           case_id     = <cas>-case_id     AND
           case_vers   = <cas>-case_vers.

    IF sy-subrc = 0.
      SELECT * FROM YTEL05_inv INTO TABLE lt_inv
      FOR ALL ENTRIES IN lt_par
      WHERE  import_year = lt_par-import_year AND
             case_id     = lt_par-case_id     AND
             case_vers   = lt_par-case_vers   AND
             part_pos    = lt_par-part_pos.

      SELECT * FROM YTEL05_rel INTO TABLE lt_rel
      FOR ALL ENTRIES IN lt_par
      WHERE  import_year = lt_par-import_year AND
             case_id     = lt_par-case_id     AND
             case_vers   = lt_par-case_vers   AND
             part_pos    = lt_par-part_pos.
    ENDIF.

    SELECT * FROM YTEL05_act INTO TABLE lt_act
    WHERE  import_year = <cas>-import_year AND
           case_id     = <cas>-case_id     AND
           case_vers   = <cas>-case_vers.

    SELECT * FROM YTEL05_obj INTO TABLE lt_obj
    WHERE  import_year = <cas>-import_year AND
           case_id     = <cas>-case_id     AND
           case_vers   = <cas>-case_vers.

    SELECT * FROM YTEL05_lin INTO TABLE lt_lin
    WHERE  import_year = <cas>-import_year AND
           case_id     = <cas>-case_id     AND
           case_vers   = <cas>-case_vers.

    SELECT * FROM YTEL05_bdl INTO TABLE lt_bdl
    WHERE  import_year = <cas>-import_year AND
           case_id     = <cas>-case_id     AND
           case_vers   = <cas>-case_vers.

    CLEAR: sy-subrc.
* BTE: Event CACS1901
    CALL FUNCTION 'YTEL05_OUTBOUND_ITF_1901'
      EXPORTING
        i_case       = <cas>
        i_detail     = detail
      TABLES
        it_par       = lt_par
        it_inv       = lt_inv
        it_rel       = lt_rel
        it_act       = lt_act
        it_obj       = lt_obj
        it_lin       = lt_lin
        it_bdl       = lt_bdl
      EXCEPTIONS
        dont_archive = 1
        no_fm        = 0
        OTHERS       = 2.
    IF sy-subrc <> 0.
      PERFORM archiving_denied.
    ELSE.
* initializing a new data object
      MOVE-CORRESPONDING <cas> TO gv_objid.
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
          record_structure         = 'YTEL05_CAS'
          record_flags             = ' '
          record                   = <cas>
        EXCEPTIONS
          internal_error           = 1
          wrong_access_to_archive  = 2
          invalid_record_structure = 3
          OTHERS                   = 4.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

      IF NOT lt_par[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL05_PAR'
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

      IF NOT lt_inv[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL05_INV'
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

      IF NOT lt_rel[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL05_REL'
          TABLES
            table                    = lt_rel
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
            record_structure         = 'YTEL05_ACT'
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

      IF NOT lt_obj[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL05_OBJ'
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

      IF NOT lt_lin[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL05_LIN'
          TABLES
            table                    = lt_lin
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

      IF NOT lt_bdl[] IS INITIAL.
        CALL FUNCTION 'ARCHIVE_PUT_TABLE'
          EXPORTING
            archive_handle           = gv_handle
            record_flags             = ' '
            record_structure         = 'YTEL05_BDL'
          TABLES
            table                    = lt_bdl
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
      ADD 1 TO: gv_case_arch, <sh1>-archived.
      REFRESH: lt_act, lt_bdl, lt_inv, lt_lin, lt_obj, lt_par, lt_rel.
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
  WHERE appl = 'YTEL05' AND arch_type = 'CAS'.
  gv_reason = sy-dbcnt.

* read arch_days from customizing
  SELECT * FROM tcacs_arch_cas INTO TABLE lt_arch_cas
  WHERE  appl = 'YTEL05'.
  IF sy-subrc <> 0.
* TODO: Customizingfehler!
    MESSAGE a201(cacs_archive).
*   Customizing: Keine Mindestverweildauer gepflegt!
  ENDIF.
  SELECT SINGLE * FROM tcacs_arch_age INTO gv_arch_age
  WHERE  appl = 'YTEL05' AND arch_type = 'CAS'.
  IF sy-subrc <> 0.
* TODO: Customizingfehler!
    MESSAGE a201(cacs_archive).
*   Customizing: Keine Mindestverweildauer gepflegt!
  ENDIF.
  gv_kdate_chg = kdate - gv_arch_age-min_days.

* calculate oldest keydate
  CLEAR gv_key_days.
  LOOP AT lt_arch_cas.
    CHECK lt_arch_cas-min_days > gv_key_days.
    gv_key_days = lt_arch_cas-min_days.
  ENDLOOP.
  gv_oldest_kdate = kdate - gv_key_days.
* calculate youngest keydate
  LOOP AT lt_arch_cas.
    CHECK lt_arch_cas-min_days < gv_key_days.
    gv_key_days = lt_arch_cas-min_days.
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
*&      Form  check_documents
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM check_documents.
* check if there exist documents to the case
  CLEAR sy-subrc.
  IF <cas>-status_work = statuswork_posted.
    SET EXTENDED CHECK OFF.
    SELECT SINGLE mandt INTO lt_arch_cas-mandt
    FROM YTEL05_dochd
    WHERE  post_year     = <cas>-import_year AND
           tri_case_id   = <cas>-case_id     AND
           tri_case_vers = <cas>-case_vers.
    SET EXTENDED CHECK ON.
  ENDIF.
  IF sy-subrc <> 0.
* in this case the com-case is posted but there are no doc's
    PERFORM archive_object.
  ELSE.
* not archived: post_date or clc_date too young
    SET EXTENDED CHECK OFF.
    IF 1 = 0.
      MESSAGE e204(cacs_archive) WITH '&' '&'.
*   PFall &1 Vs &2 nicht archiviert: Buchungs- bzw. Wirksamkeitsdatum zu
    ENDIF.
    SET EXTENDED CHECK ON.
    sy-msgid = 'CACS_ARCHIVE'.
    sy-msgno = '204'.
    sy-msgv1 = <cas>-case_id.
    sy-msgv2 = <cas>-case_vers.
    PERFORM archiving_denied.
  ENDIF.
ENDFORM.                    " check_documents
*&---------------------------------------------------------------------*
*&      Form  archiving_denied
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LV_REASON  text
*----------------------------------------------------------------------*
FORM archiving_denied.
  READ TABLE lt_arch_deny WITH KEY appl      = 'YTEL05'
                                   arch_type = 'CAS'
                                   arbgb     = sy-msgid
                                   msgnr     = sy-msgno
                          ASSIGNING <den>.
  IF sy-subrc <> 0.
    ADD 1 TO gv_reason.
    CLEAR lt_arch_deny.
    lt_arch_deny-appl      = 'YTEL05'.
    lt_arch_deny-arch_type = 'CAS'.
    lt_arch_deny-reason    = gv_reason.
    lt_arch_deny-arbgb     = sy-msgid.
    lt_arch_deny-msgnr     = sy-msgno.
    APPEND lt_arch_deny.
    READ TABLE lt_arch_deny INDEX sy-tabix ASSIGNING <den>.
  ENDIF.
  ADD 1 TO: <den>-cnt, gv_case_narch, <sh1>-not_archived.
  READ TABLE lt_short2
  WITH KEY bus_objtype     = <cas>-busobj_type
           rem_buscas_type = <cas>-rem_buscase_typ
           reason          = <den>-reason
  ASSIGNING <sh2>.
  IF sy-subrc <> 0.
    CLEAR lt_short2.
    lt_short2-bus_objtype     = <cas>-busobj_type.
    lt_short2-rem_buscas_type = <cas>-rem_buscase_typ.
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
*** New code for DBC
  DATA: ld_clc_date TYPE cacscalcdat.
  CONSTANTS: cl_appl TYPE cacsappl VALUE 'YTEL05'.
  IF NOT go_case_tstmp_conv IS BOUND.
    DATA: ls_case TYPE YTEL05_cas.                          "#EC NEEDED
*  BREAK
    BREAK-POINT ID cacs_dbc.
    CREATE OBJECT go_case_tstmp_conv
      EXPORTING
        is_db_struct = ls_case
        id_appl = cl_appl.
  ENDIF.
  DATA: ld_wherecond TYPE string,
        ld_chg_timestamp TYPE cacstimestamp.
  CALL METHOD go_case_tstmp_conv->create_wherecond_chg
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
           FOR SELECT * FROM YTEL05_cas                 "#EC CI_NOFIELD
       WHERE (ld_wherecond).
    CATCH cx_sy_dynamic_osql_error.
      MESSAGE x006(cacsdbc).
  ENDTRY.
*** End new Code
*** Old code
* select all versions which are not changed since chg_kdate
*  OPEN CURSOR WITH HOLD gv_curs FOR
*    SELECT * FROM YTEL05_cas                            "#EC CI_NOFIELD
*    WHERE  chg_date < gv_kdate_chg.
*** End old code
  WHILE sy-subrc = 0.
    FETCH NEXT CURSOR gv_curs INTO TABLE lt_cas
    PACKAGE SIZE gv_packet.
    CHECK sy-subrc = 0.
    MOVE sy-dbcnt TO gv_case_cnt.
    LOOP AT lt_cas ASSIGNING <cas>.
*** New code for DBC
      TRY.
          CALL METHOD go_case_tstmp_conv->get_dates
            EXPORTING
              is_structure = <cas>
            CHANGING
              cd_clc_date  = ld_clc_date.
        CATCH cx_cacs_timestamp_convert .
          MESSAGE x006(cacsdbc).
      ENDTRY.
*** End New code
      AT FIRST.
        IF sy-index = 1.
* only at first fetch
* open a new archive run to archive data
          CALL FUNCTION 'ARCHIVE_OPEN_FOR_WRITE'
            EXPORTING
              call_delete_job_in_test_mode = testrun
              comments                     = comments
              create_archive_file          = create
              object                       = 'YTEL05_CAS'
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

      gv_kdate_cas = kdate.

* get right position for short_prot1
      READ TABLE lt_short1
      WITH KEY bus_objtype    = <cas>-busobj_type
               rem_buscas_type = <cas>-rem_buscase_typ
      ASSIGNING <sh1>.
      IF sy-subrc <> 0.
        CLEAR lt_short1.
        lt_short1-bus_objtype    = <cas>-busobj_type.
        lt_short1-rem_buscas_type = <cas>-rem_buscase_typ.
        APPEND lt_short1.
        READ TABLE lt_short1 INDEX sy-tabix ASSIGNING <sh1>.
      ENDIF.
      ADD 1 TO <sh1>-checked.
* archive if cancelled
      IF <cas>-flg_cancel_vers = true.
        PERFORM archive_object.
* don't archive if flg_futurecheck is set
      ELSEIF <cas>-flg_futurecheck = true.
        SET EXTENDED CHECK OFF.
        IF 1 = 0.
          MESSAGE e203(cacs_archive) WITH '&' '&'.
*   PFall &1 Vs &2 nicht archiviert: Nachfolgende PF lle gehen in Schweb
        ENDIF.
        SET EXTENDED CHECK ON.
        sy-msgid = 'CACS_ARCHIVE'.
        sy-msgno = '203'.
        sy-msgv1 = <cas>-case_id.
        sy-msgv2 = <cas>-case_vers.
        PERFORM archiving_denied.
* archive if older oldest kdate
*** New code for DBC
      ELSEIF ld_clc_date  < gv_oldest_kdate AND
        <cas>-post_date < gv_oldest_kdate.
*** End New code
*** Old code
*      ELSEIF <cas>-clc_date  < gv_oldest_kdate AND
*        <cas>-post_date < gv_oldest_kdate.
*** End odl code
        PERFORM archive_object.
      ELSEIF gv_oldest_kdate <> gv_youngest_kdate.
* archive only if the case is old enough according to custom.
* search bus_objtype and rem_buscase_type
        READ TABLE lt_arch_cas
        WITH KEY bus_objtype     = <cas>-busobj_type
                 rem_buscas_type = <cas>-rem_buscase_typ.
        IF sy-subrc = 0.
          PERFORM calc_keydate USING lt_arch_cas-min_days
                               CHANGING gv_kdate_cas.
        ELSE.
* search bus_objtype
          READ TABLE lt_arch_cas
          WITH KEY bus_objtype     = <cas>-busobj_type
                   rem_buscas_type = space.
          IF sy-subrc = 0.
            PERFORM calc_keydate USING lt_arch_cas-min_days
                                 CHANGING gv_kdate_cas.
          ELSE.
* search rem_buscas_type
            READ TABLE lt_arch_cas
            WITH KEY bus_objtype     = space
                     rem_buscas_type = <cas>-rem_buscase_typ.
            IF sy-subrc = 0.
              PERFORM calc_keydate USING lt_arch_cas-min_days
                                   CHANGING gv_kdate_cas.
            ELSE.
* search default
              READ TABLE lt_arch_cas
              WITH KEY bus_objtype     = space
                       rem_buscas_type = space.
              IF sy-subrc = 0.
                PERFORM calc_keydate USING lt_arch_cas-min_days
                                     CHANGING gv_kdate_cas.
              ELSE.
                gv_kdate_cas = '19000101'.
                MESSAGE i202(cacs_archive)
                WITH <cas>-busobj_type <cas>-rem_buscase_typ.
*   Gesch ftsobjekttyp &1, Gesch ftsvorfall &2: keine Mindestverweildaue
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
*** New code for DBC
        IF ld_clc_date  < gv_kdate_cas AND
           <cas>-post_date < gv_kdate_cas.
*** End new code
*** Old code
*          IF <cas>-clc_date  < gv_kdate_cas AND
*             <cas>-post_date < gv_kdate_cas.
*** End old code
          PERFORM archive_object.
        ELSE.
          PERFORM check_documents.
        ENDIF.
      ELSE.
        PERFORM check_documents.
      ENDIF.
      sy-tabix = gv_ix.
    ENDLOOP.
    REFRESH lt_cas.
    sy-subrc = 0.
    CALL FUNCTION 'DB_COMMIT'.
  ENDWHILE.
  IF gv_case_cnt > 0.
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
    WRITE: / 'Objekttyp'(002), 'PVerg ter'(003), (10) 'gepr ft'(004),
             (10) 'archiviert'(005), (10) 'n. archiv.'(006),
             '/', 'Grund'(007), (10) 'Anzahl'(008).
    ULINE.
    LOOP AT lt_short1 ASSIGNING <sh1>.
      gv_ix = sy-tabix.
      WRITE: / <sh1>-bus_objtype     UNDER 'Objekttyp'(002),
               <sh1>-rem_buscas_type UNDER 'PVerg ter'(003),
               <sh1>-checked         UNDER 'gepr ft'(004),
               <sh1>-archived        UNDER 'archiviert'(005),
               <sh1>-not_archived    UNDER 'n. archiv.'(006),
               '/'                   UNDER '/'.
      LOOP AT lt_short2 ASSIGNING <sh2>
      WHERE bus_objtype     = <sh1>-bus_objtype AND
            rem_buscas_type = <sh1>-rem_buscas_type.
        WRITE: <sh2>-reason UNDER 'Grund'(007),
               <sh2>-cnt    UNDER 'Anzahl'(008), /.
      ENDLOOP.
      sy-tabix = gv_ix.
    ENDLOOP.
* sum lines for short prot.
    ULINE.
    WRITE: / gv_case_cnt   UNDER 'gepr ft'(004),
             gv_case_arch  UNDER 'archiviert'(005),
             gv_case_narch UNDER 'n. archiv.'(006),
             '/'           UNDER '/'.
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
*      CALL FUNCTION 'MESSAGE_TEXT_BUILD'
*        EXPORTING
*          msgid               = <den>-arbgb
*          msgnr               = <den>-msgnr
*          msgv1               = '<Obj>'
*          msgv2               = '<Obj>'
*          msgv3               = '<Obj>'
*          msgv4               = '<Obj>'
*        IMPORTING
*          message_text_output = gv_text.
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
