*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*----------------------------------------------------------------------*
* This program deletes table entries from data base tables of          *
* commission document.                                                 *
*----------------------------------------------------------------------*
REPORT YTEL01_arch06_doc.

* data declaration
TABLES: arc_buffer, admi_examp.
DATA: BEGIN OF examp_tab OCCURS 0.
        INCLUDE STRUCTURE admi_examp.
DATA: END OF examp_tab.
DATA: BEGIN OF select_files OCCURS 0.
        INCLUDE STRUCTURE admi_files.
DATA: END OF select_files.
PARAMETERS: testrun DEFAULT 'X' AS CHECKBOX.                " test flag
DATA: handle LIKE sy-tabix.
DATA: commcnt LIKE arch_usr-arch_comit.
DATA: objcnt LIKE arch_usr-arch_comit.
DATA: index LIKE arch_usr-arch_index.
DATA: object_id LIKE arch_idx-object_id.
DATA: arkey LIKE arch_idx-archivekey.
DATA: offset TYPE i.
FIELD-SYMBOLS: <hd> LIKE YTEL01_dochd.
DATA: lt_log_handle TYPE bal_t_logh. "463 protocol
DATA: lt_stat LIKE arch_stat      OCCURS 0 WITH HEADER LINE,
      lt_hd   LIKE YTEL01_dochd   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_re   LIKE YTEL01_docre   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_se   LIKE YTEL01_docse   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_sedt LIKE YTEL01_docsedt OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_va   LIKE YTEL01_docva   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_dt   LIKE YTEL01_docdt   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_act  LIKE YTEL01_docact  OCCURS 0 WITH HEADER LINE,
      lt_fih  LIKE YTEL01_docfi_h OCCURS 0 WITH HEADER LINE,
      lt_fip  LIKE YTEL01_docfi_p OCCURS 0 WITH HEADER LINE,
      lt_inv  LIKE YTEL01_docinv  OCCURS 0 WITH HEADER LINE,
      lt_obj  LIKE YTEL01_docobj  OCCURS 0 WITH HEADER LINE,
      lt_par  LIKE YTEL01_docpar  OCCURS 0 WITH HEADER LINE,
      lt_rel  LIKE YTEL01_docrel  OCCURS 0 WITH HEADER LINE,
      lt_cpd  LIKE cacs_cpd_ref   OCCURS 0 WITH HEADER LINE,
      lt_fit  LIKE cacs_docfi_t   OCCURS 0 WITH HEADER LINE.
field-symbols: <re>   LIKE YTEL01_docre,
               <se>   LIKE YTEL01_docse,
               <sedt> LIKE YTEL01_docsedt,
               <va>   LIKE YTEL01_docva,
               <dt>   LIKE YTEL01_docdt,
               <fip>  LIKE YTEL01_docfi_p,
               <inv>  LIKE YTEL01_docinv,
               <act>  LIKE YTEL01_docact,
               <fih>  LIKE YTEL01_docfi_h,
               <obj>  LIKE YTEL01_docobj,
               <par>  LIKE YTEL01_docpar,
               <rel>  LIKE YTEL01_docrel,
               <cpd>  LIKE cacs_cpd_ref,
               <fit>  LIKE cacs_docfi_t.
DATA: hd_lin   TYPE i VALUE 0,
      re_lin   TYPE i VALUE 0,
      se_lin   TYPE i VALUE 0,
      sedt_lin TYPE i VALUE 0,
      va_lin   TYPE i VALUE 0,
      dt_lin   TYPE i VALUE 0,
      act_lin  TYPE i VALUE 0,
      fih_lin  TYPE i VALUE 0,
      fip_lin  TYPE i VALUE 0,
      inv_lin  TYPE i VALUE 0,
      obj_lin  TYPE i VALUE 0,
      par_lin  TYPE i VALUE 0,
      rel_lin  TYPE i VALUE 0,
      cpd_lin  TYPE i VALUE 0,
      fit_lin  TYPE i VALUE 0.
DATA: c_hd   TYPE i VALUE 0,
      c_re   TYPE i VALUE 0,
      c_se   TYPE i VALUE 0,
      c_sedt TYPE i VALUE 0,
      c_va   TYPE i VALUE 0,
      c_dt   TYPE i VALUE 0,
      c_act  TYPE i VALUE 0,
      c_fih  TYPE i VALUE 0,
      c_fip  TYPE i VALUE 0,
      c_inv  TYPE i VALUE 0,
      c_obj  TYPE i VALUE 0,
      c_par  TYPE i VALUE 0,
      c_rel  TYPE i VALUE 0,
      c_cpd  TYPE i VALUE 0,
      c_fit  TYPE i VALUE 0.
DATA: con(4).

* open a new archive run to delete data
CALL FUNCTION 'ARCHIVE_OPEN_FOR_DELETE'
  EXPORTING
    object             = 'YTEL01_DOC'
    test_mode          = testrun
  IMPORTING
    archive_handle     = handle
  TABLES
    selected_files     = select_files
  EXCEPTIONS
    file_already_open  = 01
    file_io_error      = 02
    no_files_available = 04
    object_not_found   = 05
    open_error         = 06.
IF sy-subrc NE 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  EXIT.
ENDIF.

* getting customizing data from the archive object
CALL FUNCTION 'ARCHIVE_GET_CUSTOMIZING_DATA'
  EXPORTING
    object                      = 'YTEL01_DOC'
  IMPORTING
    commit_count_for_delete_prg = commcnt
    maintain_index              = index
  EXCEPTIONS
    object_not_found            = 01.
IF sy-subrc NE 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  EXIT.
ENDIF.

* loop to get the next object from the archive files
objcnt = 0.
DO.
  REFRESH lt_stat.
  CLEAR: lt_stat, c_hd, c_re, c_se, c_sedt, c_va, c_dt, c_act, c_fih,
         c_fip, c_inv, c_obj, c_par, c_rel, c_fit, c_cpd.
  lt_stat-count = 1.
  APPEND lt_stat.
  objcnt = objcnt + 1.
  CALL FUNCTION 'ARCHIVE_GET_NEXT_OBJECT'
    EXPORTING
      archive_handle = handle
    IMPORTING
      object_id      = object_id
      object_offset  = offset
      archive_name   = arkey
    EXCEPTIONS
      end_of_file    = 01.
  IF sy-subrc EQ 1.
    EXIT.
  ENDIF.

* building up a database index to get an access on single data objects
* in general use your own index table to create an index
* please don't use the field object in your database table to
* minimize allocated table space of your index table !!!!!!!!!!!!!!!

  IF index NE space.                   "building up index ?
    CALL FUNCTION 'ARCHIVE_ADMIN_SAVE_INDEX'
      EXPORTING
        object        = 'YTEL01_DOC'
        object_id     = object_id
        archivekey    = arkey
        object_offset = offset.
  ENDIF.

* getting data records from the data container
  DO.
    CALL FUNCTION 'ARCHIVE_GET_NEXT_RECORD'    "builds up index
         EXPORTING
              archive_handle          = handle
         IMPORTING
              record                  = arc_buffer-segment
              record_structure        = arc_buffer-rname
         EXCEPTIONS
              end_of_object           = 01.
    IF sy-subrc EQ 1.
      EXIT.
    ENDIF.

* sampling data records
    CASE arc_buffer-rname.
      WHEN 'YTEL01_DOCHD'.
        MOVE arc_buffer-segment TO lt_hd.
        APPEND lt_hd.              "remembering data set
        ADD 1 TO: hd_lin, c_hd.
      WHEN 'YTEL01_DOCRE'.
        assign arc_buffer-segment TO <re> casting.
        APPEND <re> to lt_re.              "remembering data set
        ADD 1 TO: re_lin, c_re.
      WHEN 'YTEL01_DOCSE'.
        assign arc_buffer-segment TO <se> casting.
        APPEND <se> to lt_se.              "remembering data set
        ADD 1 TO: se_lin, c_se.
      WHEN 'YTEL01_DOCSEDT'.
        ASSIGN arc_buffer-segment TO <sedt> CASTING.
        APPEND <sedt> TO lt_sedt.           "remembering data set
        ADD 1 TO: se_lin, c_sedt.
      WHEN 'YTEL01_DOCVA'.
        assign arc_buffer-segment TO <va> casting.
        APPEND <va> to lt_va.              "remembering data set
        ADD 1 TO: va_lin, c_va.
      WHEN 'YTEL01_DOCDT'.
        ASSIGN arc_buffer-segment TO <dt> casting.
        APPEND <dt> to lt_dt.              "remembering data set
        ADD 1 TO: dt_lin, c_dt.
      WHEN 'YTEL01_DOCACT'.
        ASSIGN arc_buffer-segment TO <act> CASTING.
        APPEND <act> TO lt_act.              "remembering data set
        ADD 1 TO: act_lin, c_act.
      WHEN 'YTEL01_DOCFI_H'.
        ASSIGN arc_buffer-segment TO <fih> CASTING.
        APPEND <fih> TO lt_fih.              "remembering data set
        ADD 1 TO: fih_lin, c_fih.
      WHEN 'YTEL01_DOCFI_P'.
        ASSIGN arc_buffer-segment TO <fip> casting.
        APPEND <fip> to lt_fip.              "remembering data set
        ADD 1 TO: fip_lin, c_fip.
      WHEN 'YTEL01_DOCINV'.
        ASSIGN arc_buffer-segment TO <inv> casting.
        APPEND <inv> to lt_inv.              "remembering data set
        ADD 1 TO: inv_lin, c_inv.
      WHEN 'YTEL01_DOCOBJ'.
        ASSIGN arc_buffer-segment TO <obj> CASTING.
        APPEND <obj> TO lt_obj.              "remembering data set
        ADD 1 TO: obj_lin, c_obj.
      WHEN 'YTEL01_DOCPAR'.
        ASSIGN arc_buffer-segment TO <par> CASTING.
        APPEND <par> TO lt_par.              "remembering data set
        ADD 1 TO: par_lin, c_par.
      WHEN 'YTEL01_DOREL'.
        ASSIGN arc_buffer-segment TO <rel> CASTING.
        APPEND <rel> TO lt_rel.              "remembering data set
        ADD 1 TO: rel_lin, c_rel.
      WHEN 'CACS_DOCFI_T'.
        assign arc_buffer-segment TO <fit> casting.
        APPEND <fit> to lt_fit.              "remembering data set
        ADD 1 TO: fit_lin, c_fit.
      WHEN 'CACS_CPD_REF'.
        ASSIGN arc_buffer-segment TO <cpd> CASTING.
        APPEND <cpd> TO lt_cpd.              "remembering data set
        ADD 1 TO: cpd_lin, c_cpd.
    ENDCASE.
  ENDDO.

  IF objcnt GT commcnt AND testrun EQ space.
    PERFORM delete_from_table.         "deleting "objcnt" records
    objcnt = 0.
  ENDIF.

* prepare statistics
  lt_stat-tabname = 'YTEL01_DOCHD'.
  lt_stat-count   = c_hd.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCRE'.
  lt_stat-count   = c_re.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCSE'.
  lt_stat-count   = c_se.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCSEDT'.
  lt_stat-count   = c_sedt.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCVA'.
  lt_stat-count   = c_va.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCDT'.
  lt_stat-count   = c_dt.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCACT'.
  lt_stat-count   = c_act.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCFI_H'.
  lt_stat-count   = c_fih.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCFI_P'.
  lt_stat-count   = c_fip.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCINV'.
  lt_stat-count   = c_inv.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCOBJ'.
  lt_stat-count   = c_obj.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCPAR'.
  lt_stat-count   = c_par.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL01_DOCREL'.
  lt_stat-count   = c_rel.
  APPEND lt_stat.
  lt_stat-tabname = 'CACS_DOCFI_T'.
  lt_stat-count   = c_fit.
  APPEND lt_stat.
  lt_stat-tabname = 'CACS_CPD_REF'.
  lt_stat-count   = c_cpd.
  APPEND lt_stat.
  CALL FUNCTION 'ARCHIVE_GIVE_STATISTICS'
    EXPORTING
      archive_handle = handle
    TABLES
      table          = lt_stat
    EXCEPTIONS
      internal_error = 1
      OTHERS         = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDDO.
IF testrun EQ space.
  PERFORM delete_from_table.           "deleting records
ENDIF.

* writing archiving file-information into table admi_examp
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-003.
MOVE hd_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-004.
MOVE re_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-005.
MOVE se_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-006.
MOVE sedt_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-017.
MOVE va_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-007.
MOVE dt_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-008.
MOVE act_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-009.
MOVE fih_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-010.
MOVE fip_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-011.
MOVE inv_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-012.
MOVE obj_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-013.
MOVE par_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-014.
MOVE rel_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-015.
MOVE fit_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-text = text-016.
MOVE cpd_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
INSERT admi_examp CLIENT SPECIFIED FROM TABLE examp_tab
             ACCEPTING DUPLICATE KEYS.


CALL FUNCTION 'ARCHIVE_WRITE_STATISTICS'
  EXPORTING
    archive_handle = handle
  EXCEPTIONS
    internal_error = 1
    OTHERS         = 2.
IF sy-subrc <> 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDIF.

* close the archive run
CALL FUNCTION 'ARCHIVE_CLOSE_FILE'
  EXPORTING
    archive_handle = handle.

IF index NE space.                     "building up an index ?
  DATA: BEGIN OF archive_files OCCURS 0.
          INCLUDE STRUCTURE arch_files.
  DATA: END OF archive_files.
  LOOP AT select_files.
    MOVE-CORRESPONDING select_files TO archive_files.
    APPEND archive_files.
  ENDLOOP.

  CALL FUNCTION 'ARCHIVE_ADMIN_SET_STATUS'
    EXPORTING
      files_are_converted  = ' '
      index_created        = 'X'
    TABLES
      archive_files        = archive_files
    EXCEPTIONS
      cannot_change_status = 1
      OTHERS               = 2.
  IF sy-subrc NE 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    EXIT.
  ENDIF.
ENDIF.

*---------------------------------------------------------------------*
*       FORM DELETE_FROM_TABLE                                        *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM delete_from_table.
  data: lv_doc_id like cacs_bufflog-buffer_id,
        lv_cas_id like cacs_bufflog-buffer_id.

  IF testrun EQ space.
    SORT lt_hd   BY mandt post_year doc_id.
    SORT lt_re   BY mandt post_year doc_id remun_pos.
    SORT lt_se   BY mandt post_year doc_id settl_pos.
    SORT lt_sedt BY mandt post_year doc_id settl_pos detail_pos.
    SORT lt_va   BY mandt post_year doc_id value_pos.
    SORT lt_dt   BY mandt post_year doc_id detail_pos.
    SORT lt_act  BY mandt post_year doc_id act_pos.
    SORT lt_fih  BY mandt post_year doc_id.
    SORT lt_fip  BY mandt post_year doc_id settl_pos.
    SORT lt_inv  BY mandt post_year doc_id part_pos inv_pos.
    SORT lt_obj  BY mandt post_year doc_id tri_obj_type tri_obj_id_ext.
    SORT lt_par  BY mandt post_year doc_id part_pos.
    SORT lt_rel  BY mandt post_year doc_id part_pos roletype
                    claim_objtype claim_objid inv_pos.
    SORT lt_fit  BY mandt appl post_year doc_id settl_pos settl_tax_pos.
    DELETE YTEL01_dochd   FROM TABLE lt_hd.
    DELETE YTEL01_docre   FROM TABLE lt_re.
    DELETE YTEL01_docse   FROM TABLE lt_se.
    DELETE YTEL01_docsedt FROM TABLE lt_sedt.
    DELETE YTEL01_docva   FROM TABLE lt_va.
    DELETE YTEL01_docdt   FROM TABLE lt_dt.
    DELETE YTEL01_docact  FROM TABLE lt_act.
    DELETE YTEL01_docfi_h FROM TABLE lt_fih.
    DELETE YTEL01_docfi_p FROM TABLE lt_fip.
    DELETE YTEL01_docinv  FROM TABLE lt_inv.
    DELETE YTEL01_docobj  FROM TABLE lt_obj.
    DELETE YTEL01_docpar  FROM TABLE lt_par.
    DELETE YTEL01_docrel  FROM TABLE lt_rel.
    DELETE cacs_docfi_t   FROM TABLE lt_fit.
    DELETE cacs_cpd_ref   FROM TABLE lt_cpd.
    LOOP AT lt_hd ASSIGNING <hd>.
      IF NOT <hd>-log_handle IS INITIAL.
*     463 protocol
        INSERT <hd>-log_handle INTO TABLE lt_log_handle.
      ELSE.
*     451 protocol
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
          EXPORTING
            input  = <hd>-doc_id
          IMPORTING
            OUTPUT = lv_doc_id.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
          EXPORTING
            input  = <hd>-tri_case_id
          IMPORTING
            OUTPUT = lv_cas_id.

        DELETE FROM cacs_bufflog
        WHERE appl = 'YTEL01' AND (
              ( buff_objtype = '03'           AND
                import_year  = <hd>-post_year AND
                buffer_id    = lv_doc_id
              ) OR (
                buff_objtype = '01'           AND
                import_year  = <hd>-post_year AND
                buffer_id    = lv_cas_id      AND
                version      = <hd>-tri_case_vers
              ) ).
      ENDIF.
    ENDLOOP.
    IF NOT lt_log_handle[] IS INITIAL.
*     463 protocol
      CALL FUNCTION 'BAL_DB_DELETE'
        EXPORTING
          i_t_log_handle     = lt_log_handle
          i_in_update_task   = ' '
          i_with_commit_work = ' '
        EXCEPTIONS
          no_logs_specified  = 1
          OTHERS             = 2.
      IF sy-subrc > 1.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
    ENDIF.
    COMMIT WORK.
  ENDIF.
  REFRESH: lt_hd, lt_re, lt_se, lt_sedt, lt_va, lt_dt, lt_log_handle,
           lt_act, lt_fih, lt_fip, lt_inv, lt_obj, lt_par, lt_rel,
           lt_fit, lt_cpd.
ENDFORM.                               " DELETE_FROM_TABLE
