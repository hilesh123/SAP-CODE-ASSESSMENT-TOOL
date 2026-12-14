*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*----------------------------------------------------------------------*
* This program deletes table entries from data base tables of          *
* commission document.                                                 *
*----------------------------------------------------------------------*
REPORT YCRM01_arch06_doc.

* data declaration
TABLES: arc_buffer, admi_examp.
DATA: BEGIN OF examp_tab OCCURS 0.
        INCLUDE STRUCTURE admi_examp.
DATA: END OF examp_tab.
DATA: BEGIN OF select_files OCCURS 0.
        INCLUDE STRUCTURE admi_files.
DATA: END OF select_files.
PARAMETERS: testrun DEFAULT 'X' AS CHECKBOX.
DATA: handle LIKE sy-tabix.
DATA: commcnt LIKE arch_usr-arch_comit.
DATA: objcnt LIKE arch_usr-arch_comit.
DATA: index LIKE arch_usr-arch_index.
DATA: object_id LIKE arch_idx-object_id.
DATA: arkey LIKE arch_idx-archivekey.
DATA: offset TYPE i.
FIELD-SYMBOLS: <hd> LIKE YCRM01_dochd.
DATA: lt_log_handle TYPE bal_t_logh.
DATA: lt_stat LIKE arch_stat      OCCURS 0 WITH HEADER LINE,
      lt_hd   LIKE YCRM01_dochd   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_re   LIKE YCRM01_docre   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_se   LIKE YCRM01_docse   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_sedt LIKE YCRM01_docsedt OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_va   LIKE YCRM01_docva   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_dt   LIKE YCRM01_docdt   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_act  LIKE YCRM01_docact  OCCURS 0 WITH HEADER LINE,
      lt_fih  LIKE YCRM01_docfi_h OCCURS 0 WITH HEADER LINE,
      lt_fip  LIKE YCRM01_docfi_p OCCURS 0 WITH HEADER LINE,
      lt_inv  LIKE YCRM01_docinv  OCCURS 0 WITH HEADER LINE,
      lt_obj  LIKE YCRM01_docobj  OCCURS 0 WITH HEADER LINE,
      lt_par  LIKE YCRM01_docpar  OCCURS 0 WITH HEADER LINE,
      lt_rel  LIKE YCRM01_docrel  OCCURS 0 WITH HEADER LINE,
      lt_cpd  LIKE cacs_cpd_ref   OCCURS 0 WITH HEADER LINE,
      lt_fit  LIKE cacs_docfi_t   OCCURS 0 WITH HEADER LINE.
FIELD-SYMBOLS: <re>   LIKE YCRM01_docre,
               <se>   LIKE YCRM01_docse,
               <sedt> LIKE YCRM01_docsedt,
               <va>   LIKE YCRM01_docva,
               <dt>   LIKE YCRM01_docdt,
               <fip>  LIKE YCRM01_docfi_p,
               <inv>  LIKE YCRM01_docinv,
               <act>  LIKE YCRM01_docact,
               <fih>  LIKE YCRM01_docfi_h,
               <obj>  LIKE YCRM01_docobj,
               <par>  LIKE YCRM01_docpar,
               <rel>  LIKE YCRM01_docrel,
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

DATA: lr_record TYPE REF TO data.

TYPES: BEGIN OF gty_s_add_table,
         tabname     TYPE tabname,
         count_obj   TYPE i,
         count_tot   TYPE i,
         t_records   TYPE REF TO data,
       END OF gty_s_add_table.

TYPES: gty_t_admi_examp TYPE STANDARD TABLE OF admi_examp.

DATA: gt_add_table TYPE STANDARD TABLE OF gty_s_add_table.

DATA: go_this_appl TYPE REF TO cl_cacs_application.         "#EC NEEDED

CONSTANTS this_appl TYPE cacsappl VALUE 'YCRM01'.

* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
*  START-OF-SELECTION                                               *
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
START-OF-SELECTION.

* open a new archive run to delete data
CALL FUNCTION 'ARCHIVE_OPEN_FOR_DELETE'
  EXPORTING
    object             = 'YCRM01_DOC'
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
    object                      = 'YCRM01_DOC'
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

* register additional tables that have to be deleted
* beside the table of package YCRM01
PERFORM register_additional_table USING 'CACS42_DOCSHA'.

* loop to get the next object from the archive files
objcnt = 0.
DO.
  REFRESH lt_stat.
  CLEAR: lt_stat, c_hd, c_re, c_se, c_sedt, c_va, c_dt, c_act, c_fih,
         c_fip, c_inv, c_obj, c_par, c_rel, c_fit, c_cpd.

*initialize dataareas for additional tables
  PERFORM initialize_additional_tables.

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
* minimize allocated table space of your index table.

  IF index NE space.                   "building up index ?
    CALL FUNCTION 'ARCHIVE_ADMIN_SAVE_INDEX'
      EXPORTING
        object        = 'YCRM01_DOC'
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
              record_structure        = arc_buffer-rname
              record_ref              = lr_record
         EXCEPTIONS
              end_of_object           = 01.
    IF sy-subrc EQ 1.
      EXIT.
    ENDIF.

* sampling data records
    CASE arc_buffer-rname.
      WHEN 'YCRM01_DOCHD'.
        ASSIGN lr_record->* TO <hd> CASTING.
        APPEND <hd> TO lt_hd.              "remembering data set
        ADD 1 TO: hd_lin, c_hd.
      WHEN 'YCRM01_DOCRE'.
        ASSIGN lr_record->* TO <re> CASTING.
        APPEND <re> TO lt_re.              "remembering data set
        ADD 1 TO: re_lin, c_re.
      WHEN 'YCRM01_DOCSE'.
        ASSIGN lr_record->* TO <se> CASTING.
        APPEND <se> TO lt_se.              "remembering data set
        ADD 1 TO: se_lin, c_se.
      WHEN 'YCRM01_DOCSEDT'.
        ASSIGN lr_record->* TO <sedt> CASTING.
        APPEND <sedt> TO lt_sedt.           "remembering data set
        ADD 1 TO: sedt_lin, c_sedt.
      WHEN 'YCRM01_DOCVA'.
        ASSIGN lr_record->* TO <va> CASTING.
        APPEND <va> TO lt_va.              "remembering data set
        ADD 1 TO: va_lin, c_va.
      WHEN 'YCRM01_DOCDT'.
        ASSIGN lr_record->* TO <dt> CASTING.
        APPEND <dt> TO lt_dt.              "remembering data set
        ADD 1 TO: dt_lin, c_dt.
      WHEN 'YCRM01_DOCACT'.
        ASSIGN lr_record->* TO <act> CASTING.
        APPEND <act> TO lt_act.              "remembering data set
        ADD 1 TO: act_lin, c_act.
      WHEN 'YCRM01_DOCFI_H'.
        ASSIGN lr_record->* TO <fih> CASTING.
        APPEND <fih> TO lt_fih.              "remembering data set
        ADD 1 TO: fih_lin, c_fih.
      WHEN 'YCRM01_DOCFI_P'.
        ASSIGN lr_record->* TO <fip> CASTING.
        APPEND <fip> TO lt_fip.              "remembering data set
        ADD 1 TO: fip_lin, c_fip.
      WHEN 'YCRM01_DOCINV'.
        ASSIGN lr_record->* TO <inv> CASTING.
        APPEND <inv> TO lt_inv.              "remembering data set
        ADD 1 TO: inv_lin, c_inv.
      WHEN 'YCRM01_DOCOBJ'.
        ASSIGN lr_record->* TO <obj> CASTING.
        APPEND <obj> TO lt_obj.              "remembering data set
        ADD 1 TO: obj_lin, c_obj.
      WHEN 'YCRM01_DOCPAR'.
        ASSIGN lr_record->* TO <par> CASTING.
        APPEND <par> TO lt_par.              "remembering data set
        ADD 1 TO: par_lin, c_par.
      WHEN 'YCRM01_DOCREL'.
        ASSIGN lr_record->* TO <rel> CASTING.
        APPEND <rel> TO lt_rel.              "remembering data set
        ADD 1 TO: rel_lin, c_rel.
      WHEN 'CACS_DOCFI_T'.
        ASSIGN lr_record->* TO <fit> CASTING.
        APPEND <fit> TO lt_fit.              "remembering data set
        ADD 1 TO: fit_lin, c_fit.
      WHEN 'CACS_CPD_REF'.
        ASSIGN lr_record->* TO <cpd> CASTING.
        APPEND <cpd> TO lt_cpd.              "remembering data set
        ADD 1 TO: cpd_lin, c_cpd.
      WHEN OTHERS.                           "remembering data set
        PERFORM memorize_additional_record
          USING
            arc_buffer-rname
            lr_record.
    ENDCASE.
  ENDDO.

  IF objcnt GT commcnt AND testrun EQ space.
    PERFORM delete_from_table.         "deleting "objcnt" records
    PERFORM delete_additional_tables.  "delete addional tables
    objcnt = 0.
  ENDIF.

* prepare statistics
  lt_stat-tabname = 'YCRM01_DOCHD'.
  lt_stat-count   = c_hd.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCRE'.
  lt_stat-count   = c_re.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCSE'.
  lt_stat-count   = c_se.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCSEDT'.
  lt_stat-count   = c_sedt.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCVA'.
  lt_stat-count   = c_va.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCDT'.
  lt_stat-count   = c_dt.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCACT'.
  lt_stat-count   = c_act.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCFI_H'.
  lt_stat-count   = c_fih.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCFI_P'.
  lt_stat-count   = c_fip.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCINV'.
  lt_stat-count   = c_inv.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCOBJ'.
  lt_stat-count   = c_obj.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCPAR'.
  lt_stat-count   = c_par.
  APPEND lt_stat.
  lt_stat-tabname = 'YCRM01_DOCREL'.
  lt_stat-count   = c_rel.
  APPEND lt_stat.
  lt_stat-tabname = 'CACS_DOCFI_T'.
  lt_stat-count   = c_fit.
  APPEND lt_stat.
  lt_stat-tabname = 'CACS_CPD_REF'.
  lt_stat-count   = c_cpd.
  APPEND lt_stat.

  PERFORM log_obj_additional_tables CHANGING lt_stat[].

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
  PERFORM delete_additional_tables.    "deleting records(add. tables)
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

PERFORM log_tot_additional_tables
  USING
    arkey
  CHANGING
    examp_tab[].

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
  DATA: lv_doc_id LIKE cacs_bufflog-buffer_id,
        lv_cas_id LIKE cacs_bufflog-buffer_id.

  IF testrun EQ space.
* Sort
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
* Delete
    DELETE YCRM01_dochd   FROM TABLE lt_hd.
    DELETE YCRM01_docre   FROM TABLE lt_re.
    DELETE YCRM01_docse   FROM TABLE lt_se.
    DELETE YCRM01_docsedt FROM TABLE lt_sedt.
    DELETE YCRM01_docva   FROM TABLE lt_va.
    DELETE YCRM01_docdt   FROM TABLE lt_dt.
    DELETE YCRM01_docact  FROM TABLE lt_act.
    DELETE YCRM01_docfi_h FROM TABLE lt_fih.
    DELETE YCRM01_docfi_p FROM TABLE lt_fip.
    DELETE YCRM01_docinv  FROM TABLE lt_inv.
    DELETE YCRM01_docobj  FROM TABLE lt_obj.
    DELETE YCRM01_docpar  FROM TABLE lt_par.
    DELETE YCRM01_docrel  FROM TABLE lt_rel.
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
            output = lv_doc_id.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
          EXPORTING
            input  = <hd>-tri_case_id
          IMPORTING
            output = lv_cas_id.

        DELETE FROM cacs_bufflog
        WHERE appl = 'YCRM01' AND (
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


*&---------------------------------------------------------------------*
*&      Form  register_additional_table
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IV_TABNAME text
*----------------------------------------------------------------------*
FORM register_additional_table
  USING
    iv_tabname TYPE tabname.

  DATA: lv_tabname   TYPE tabname,
        lv_package   TYPE cacspackage,
        lt_package   TYPE cacs_tt_packlist,
        ls_add_table TYPE gty_s_add_table.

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

*Register additional table

*...set tablename
  ls_add_table-tabname = lv_tabname.

*...create container for records
  TRY.
      CREATE DATA ls_add_table-t_records TYPE TABLE OF (lv_tabname).
    CATCH cx_sy_create_data_error.
      MESSAGE a893(cacsbas)
        WITH 'CREATE DATA ... TYPE TABLE OF'(001) lv_tabname. "#EC *
      RETURN.
  ENDTRY.

*...memorize additional table
  APPEND ls_add_table TO gt_add_table.

ENDFORM.                    "register_additional_table

*&---------------------------------------------------------------------*
*&      Form  initialize_additional_tables
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM initialize_additional_tables.

  FIELD-SYMBOLS: <ls_add_table> TYPE gty_s_add_table.

  LOOP AT gt_add_table ASSIGNING <ls_add_table>.
    CLEAR <ls_add_table>-count_obj.
  ENDLOOP.

ENDFORM.                    "initialize_additional_tables



*&---------------------------------------------------------------------*
*&      Form  memorize_additional_record
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IV_TABNAME      text
*      -->IRS_RECORD      text
*      -->FIELD-SYMBOLS   text
*      -->:               text
*      --><LS_ADD_TABLE>  text
*      -->,               text
*      --><LS_REC_ARCH>   text
*      -->,               text
*      --><LT_REC_CONT>   text
*----------------------------------------------------------------------*
FORM memorize_additional_record
  USING
    iv_tabname TYPE tabname
    irs_record TYPE REF TO data.


  FIELD-SYMBOLS: <ls_add_table> TYPE gty_s_add_table,
                 <ls_rec_arch>  TYPE ANY,
                 <lt_rec_cont>  TYPE STANDARD TABLE.



  READ TABLE gt_add_table
    ASSIGNING <ls_add_table>
    WITH KEY tabname = iv_tabname.
  CHECK sy-subrc EQ 0.


  ASSIGN irs_record->* TO <ls_rec_arch>.
  ASSIGN <ls_add_table>-t_records->* TO <lt_rec_cont>.

  APPEND <ls_rec_arch> TO <lt_rec_cont>.

  ADD 1 TO <ls_add_table>-count_obj.
  ADD 1 TO <ls_add_table>-count_tot.


ENDFORM.                    "memorize_additional_record



*&---------------------------------------------------------------------*
*&      Form  delete_additional_tables
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM delete_additional_tables.

  FIELD-SYMBOLS: <ls_add_table> TYPE gty_s_add_table,
                 <lt_rec_cont>  TYPE STANDARD TABLE.

  LOOP AT gt_add_table ASSIGNING <ls_add_table>.
    ASSIGN <ls_add_table>-t_records->* TO <lt_rec_cont>.

    IF testrun EQ space AND <lt_rec_cont> IS NOT INITIAL.
      TRY.
          DELETE (<ls_add_table>-tabname) FROM TABLE <lt_rec_cont>.
        CATCH cx_sy_open_sql_db
        cx_sy_dynamic_osql_semantics
        cx_sy_dynamic_osql_syntax.
          MESSAGE a893(cacsbas)
      WITH 'DELETE ... FROM TABLE'(002) <ls_add_table>-tabname. "#EC *
            RETURN.
      ENDTRY.
    ENDIF.

    REFRESH <lt_rec_cont>.

  ENDLOOP.
ENDFORM.                    "delete_additional_tables


*&---------------------------------------------------------------------*
*&      Form  log_obj_additional_tables
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->CT_STAT    text
*----------------------------------------------------------------------*
FORM log_obj_additional_tables
  CHANGING
    ct_stat TYPE arch_t_sta.

  DATA: ls_stat TYPE arch_stat.

  FIELD-SYMBOLS: <ls_add_table> TYPE gty_s_add_table.

  LOOP AT gt_add_table ASSIGNING <ls_add_table>.
    CLEAR ls_stat.

    ls_stat-tabname = <ls_add_table>-tabname.
    ls_stat-count   = <ls_add_table>-count_obj.
    APPEND ls_stat TO  ct_stat.
  ENDLOOP.

ENDFORM.                    "log_obj_additional_tables



*&---------------------------------------------------------------------*
*&      Form  log_tot_additional_tables
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IV_ARCHIV_KEY  text
*      -->CT_ADMI_EXAMP  text
*----------------------------------------------------------------------*
FORM log_tot_additional_tables
  USING
    iv_archiv_key TYPE arkey
  CHANGING
    ct_admi_examp TYPE gty_t_admi_examp.

  DATA: ls_admi_examp TYPE admi_examp,
        lv_count_str(4).

  FIELD-SYMBOLS: <ls_add_table> TYPE gty_s_add_table.

  LOOP AT gt_add_table ASSIGNING <ls_add_table>.

    ls_admi_examp-mandt      = sy-mandt.
    ls_admi_examp-archiv_key = iv_archiv_key.
    CONCATENATE 'Gel schte'(018) <ls_add_table>-tabname 'S tze'(019)
      INTO ls_admi_examp-text SEPARATED BY space.

    MOVE <ls_add_table>-count_tot TO lv_count_str.
    ls_admi_examp-text+30 = lv_count_str.

    APPEND ls_admi_examp TO ct_admi_examp.


  ENDLOOP.

ENDFORM.                    "log_obj_additional_tables
