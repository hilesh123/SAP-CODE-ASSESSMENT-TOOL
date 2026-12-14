*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*----------------------------------------------------------------------*
* This program reads existing archiv files to reload some data to the  *
* database.                                                            *
*----------------------------------------------------------------------*
REPORT  YTEL05_arch07_doc.

* parameters
PARAMETERS: testrun AS CHECKBOX DEFAULT 'X'.
TABLES: arc_buffer.
DATA: offset LIKE admi_skip-arc_offset.                     "#EC NEEDED
DATA: arkey LIKE admi_skip-archiv_key.                      "#EC NEEDED
* the handles for the archiv operations
DATA: read   LIKE sy-tabix.
DATA: write  LIKE sy-tabix.
DATA: commcnt LIKE arch_usr-arch_comit.
DATA: objcnt LIKE arch_usr-arch_comit,
      sel_files_itab   TYPE TABLE OF arch_files.
DATA: lt_stat LIKE arch_stat      OCCURS 0 WITH HEADER LINE,
      lt_hd   LIKE YTEL05_dochd   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_re   LIKE YTEL05_docre   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_se   LIKE YTEL05_docse   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_sedt LIKE YTEL05_docsedt OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_va   LIKE YTEL05_docva   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_dt   LIKE YTEL05_docdt   OCCURS 0 WITH HEADER LINE,"#EC NEEDED
      lt_act  LIKE YTEL05_docact  OCCURS 0 WITH HEADER LINE,
      lt_fih  LIKE YTEL05_docfi_h OCCURS 0 WITH HEADER LINE,
      lt_fip  LIKE YTEL05_docfi_p OCCURS 0 WITH HEADER LINE,
      lt_inv  LIKE YTEL05_docinv  OCCURS 0 WITH HEADER LINE,
      lt_obj  LIKE YTEL05_docobj  OCCURS 0 WITH HEADER LINE,
      lt_par  LIKE YTEL05_docpar  OCCURS 0 WITH HEADER LINE,
      lt_rel  LIKE YTEL05_docrel  OCCURS 0 WITH HEADER LINE,
      lt_cpd  LIKE cacs_cpd_ref   OCCURS 0 WITH HEADER LINE,
      lt_fit  LIKE cacs_docfi_t   OCCURS 0 WITH HEADER LINE.
FIELD-SYMBOLS: <re>  LIKE YTEL05_docre,
               <hd>   LIKE YTEL05_dochd,
               <se>   LIKE YTEL05_docse,
               <sedt> LIKE YTEL05_docsedt,
               <va>   LIKE YTEL05_docva,
               <dt>   LIKE YTEL05_docdt,
               <act>  LIKE YTEL05_docact,
               <fih>  LIKE YTEL05_docfi_h,
               <fip>  LIKE YTEL05_docfi_p,
               <inv>  LIKE YTEL05_docinv,
               <obj>  LIKE YTEL05_docobj,
               <par>  LIKE YTEL05_docpar,
               <rel>  LIKE YTEL05_docrel,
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

CONSTANTS this_appl TYPE cacsappl VALUE 'YTEL05'.

* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
* START-OF-SELECTION                                                *
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
START-OF-SELECTION.

* open existing archive files for read
CALL FUNCTION 'ARCHIVE_OPEN_FOR_MOVE'
  EXPORTING
    object               = 'YTEL05_DOC'
    test_mode            = testrun
  IMPORTING
    archive_read_handle  = read
    archive_write_handle = write
  EXCEPTIONS
    OTHERS               = 01.
IF sy-subrc <> 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  EXIT.
ENDIF.

* register additional tables that have to be reloaded
* beside the table of package YTEL05
  PERFORM register_additional_table USING 'CACS42_DOCSHA'.

* use the read handle to get the next object
DO.
  REFRESH lt_stat.
  CLEAR: lt_stat, c_hd, c_re, c_se, c_sedt, c_va, c_dt, c_act, c_fih,
         c_fip, c_inv, c_obj, c_par, c_rel, c_fit, c_cpd.

* initialize dataareas for additional tables
  PERFORM initialize_additional_tables.

  lt_stat-count = 1.
  APPEND lt_stat.
  ADD 1 TO objcnt.
  CALL FUNCTION 'ARCHIVE_GET_NEXT_OBJECT'
    EXPORTING
      archive_handle = read
    IMPORTING
      object_offset  = offset
      archive_name   = arkey
    EXCEPTIONS
      end_of_file    = 01.
  IF sy-subrc NE 0.
    EXIT.
  ENDIF.
* getting data records from the data container
  DO.
    CALL FUNCTION 'ARCHIVE_GET_NEXT_RECORD'    "builds up index
         EXPORTING
              archive_handle          = read
              automatic_conversion    = 'X'    "align data to structure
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
      WHEN 'YTEL05_DOCHD'.
        ASSIGN lr_record->* TO <hd> CASTING.
        APPEND <hd> TO lt_hd.              "remembering data set
        ADD 1 TO: hd_lin, c_hd.
      WHEN 'YTEL05_DOCRE'.
        ASSIGN lr_record->* TO <re> CASTING.
        APPEND <re> TO lt_re.              "remembering data set
        ADD 1 TO: re_lin, c_re.
      WHEN 'YTEL05_DOCSE'.
        ASSIGN lr_record->* TO <se> CASTING.
        APPEND <se> TO lt_se.              "remembering data set
        ADD 1 TO: se_lin, c_se.
      WHEN 'YTEL05_DOCSEDT'.
        ASSIGN lr_record->* TO <sedt> CASTING.
        APPEND <sedt> TO lt_sedt.          "remembering data set
        ADD 1 TO: sedt_lin, c_sedt.
      WHEN 'YTEL05_DOCVA'.
        ASSIGN lr_record->* TO <va> CASTING.
        APPEND <va> TO lt_va.              "remembering data set
        ADD 1 TO: va_lin, c_va.
      WHEN 'YTEL05_DOCDT'.
        ASSIGN lr_record->* TO <dt> CASTING.
        APPEND <dt> TO lt_dt.              "remembering data set
        ADD 1 TO: dt_lin, c_dt.
      WHEN 'YTEL05_DOCACT'.
        ASSIGN lr_record->* TO <act> CASTING.
        APPEND <act> TO lt_act.              "remembering data set
        ADD 1 TO: act_lin, c_act.
      WHEN 'YTEL05_DOCFI_H'.
        ASSIGN lr_record->* TO <fih> CASTING.
        APPEND <fih> TO lt_fih.              "remembering data set
        ADD 1 TO: fih_lin, c_fih.
      WHEN 'YTEL05_DOCFI_P'.
        ASSIGN lr_record->* TO <fip> CASTING.
        APPEND <fip> TO lt_fip.              "remembering data set
        ADD 1 TO: fip_lin, c_fip.
      WHEN 'YTEL05_DOCINV'.
        ASSIGN lr_record->* TO <inv> CASTING.
        APPEND <inv> TO lt_inv.              "remembering data set
        ADD 1 TO: inv_lin, c_inv.
      WHEN 'YTEL05_DOCOBJ'.
        ASSIGN lr_record->* TO <obj> CASTING.
        APPEND <obj> TO lt_obj.              "remembering data set
        ADD 1 TO: obj_lin, c_obj.
      WHEN 'YTEL05_DOCPAR'.
        ASSIGN lr_record->* TO <par> CASTING.
        APPEND <par> TO lt_par.              "remembering data set
        ADD 1 TO: par_lin, c_par.
      WHEN 'YTEL05_DOCREL'.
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
    PERFORM insert_from_table.         "reload "objcnt" records
    PERFORM insert_additional_tables.
    objcnt = 0.
  ENDIF.

  CALL FUNCTION 'ARCHIVE_SAVE_OBJECT'
    EXPORTING
      archive_handle = write.

* prepare statistics
  lt_stat-tabname = 'YTEL05_DOCHD'.
  lt_stat-count   = c_hd.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCRE'.
  lt_stat-count   = c_re.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCSE'.
  lt_stat-count   = c_se.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCSEDT'.
  lt_stat-count   = c_sedt.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCVA'.
  lt_stat-count   = c_va.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCDT'.
  lt_stat-count   = c_dt.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCACT'.
  lt_stat-count   = c_act.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCFI_H'.
  lt_stat-count   = c_fih.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCFI_P'.
  lt_stat-count   = c_fip.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCINV'.
  lt_stat-count   = c_inv.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCOBJ'.
  lt_stat-count   = c_obj.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCPAR'.
  lt_stat-count   = c_par.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_DOCREL'.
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
      archive_handle = read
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

IF objcnt > 0.
  PERFORM insert_from_table.           " reloading records of last file
  PERFORM insert_additional_tables.
  IF testrun = space.
    COMMIT WORK.
  ENDIF.
ENDIF.

* get all processed files for update of index status
CALL FUNCTION 'ARCHIVE_GET_ARCHIVE_FILES'
  EXPORTING
    archive_handle = read
  TABLES
    archive_files  = sel_files_itab.

CALL FUNCTION 'ARCHIVE_WRITE_STATISTICS'
  EXPORTING
    archive_handle = read
  EXCEPTIONS
    internal_error = 1
    OTHERS         = 2.
IF sy-subrc <> 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDIF.

* close all archiv files
CALL FUNCTION 'ARCHIVE_CLOSE_FILE'
  EXPORTING
    archive_handle = read.

* set status "index deleted" in SARA administration
IF testrun IS INITIAL.
  CALL FUNCTION 'ARCHIVE_ADMIN_SET_STATUS'
    EXPORTING
      files_are_converted = ' '
      index_deleted       = 'X'
    TABLES
      archive_files       = sel_files_itab.
ENDIF.
*&---------------------------------------------------------------------*
*&      Form  insert_from_table
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM insert_from_table.

*Local declarations
  DATA: lv_idx TYPE i.

  IF testrun EQ space.
*Sort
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


*DB Conversion get the timestamp for database changes
    CALL FUNCTION 'YTEL05_DB_UPDATE_TS_INITIALISE'.

*DBC Start: Setup timestamp before update
    LOOP AT lt_hd.
      lv_idx = sy-tabix.
      IF lt_hd-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCHD_LINE'
          CHANGING
            cs_line = lt_hd.
        MODIFY lt_hd INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_re.
      lv_idx = sy-tabix.
      IF lt_re-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCRE_LINE'
          CHANGING
            cs_line = lt_re.
        MODIFY lt_re INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_se.
      lv_idx = sy-tabix.
      IF lt_se-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCSE_LINE'
          CHANGING
            cs_line = lt_se.
        MODIFY lt_se INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_sedt.
      lv_idx = sy-tabix.
      IF lt_sedt-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCSEDT_LINE'
          CHANGING
            cs_line = lt_sedt.
        MODIFY lt_sedt INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_va.
      lv_idx = sy-tabix.
      IF lt_va-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCVA_LINE'
          CHANGING
            cs_line = lt_va.
        MODIFY lt_va INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_dt.
      lv_idx = sy-tabix.
      IF lt_dt-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCDT_LINE'
          CHANGING
            cs_line = lt_dt.
        MODIFY lt_dt INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_act.
      lv_idx = sy-tabix.
      IF lt_act-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCACT_LINE'
          CHANGING
            cs_line = lt_act.
        MODIFY lt_act INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_inv.
      lv_idx = sy-tabix.
      IF lt_inv-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCINV_LINE'
          CHANGING
            cs_line = lt_inv.
        MODIFY lt_inv INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_obj.
      lv_idx = sy-tabix.
      IF lt_obj-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCOBJ_LINE'
          CHANGING
            cs_line = lt_obj.
        MODIFY lt_obj INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_par.
      lv_idx = sy-tabix.
      IF lt_par-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCPAR_LINE'
          CHANGING
            cs_line = lt_par.
        MODIFY lt_par INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_rel.
      lv_idx = sy-tabix.
      IF lt_rel-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCREL_LINE'
          CHANGING
            cs_line = lt_rel.
        MODIFY lt_rel INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_cpd.
      lv_idx = sy-tabix.
      IF lt_cpd-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_CPDREF_LINE'
          CHANGING
            cs_line = lt_cpd.
        MODIFY lt_cpd INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_fih.
      lv_idx = sy-tabix.
      IF lt_fih-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCFIH_LINE'
          CHANGING
            cs_line = lt_fih.
        MODIFY lt_fih INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
    LOOP AT lt_fip.
      lv_idx = sy-tabix.
      IF lt_fip-upd_timestamp IS INITIAL.
        CALL FUNCTION 'YTEL05_DB_UPD_TS_DOCFIP_LINE'
          CHANGING
            cs_line = lt_fip.
        MODIFY lt_fip INDEX lv_idx TRANSPORTING upd_timestamp.
      ENDIF.
    ENDLOOP.
*DBC End

* Insert
    INSERT YTEL05_dochd   FROM TABLE lt_hd. "DBC_OK
    INSERT YTEL05_docre   FROM TABLE lt_re. "DBC_OK
    INSERT YTEL05_docse   FROM TABLE lt_se. "DBC_OK
    INSERT YTEL05_docsedt FROM TABLE lt_sedt. "DBC_OK
    INSERT YTEL05_docva   FROM TABLE lt_va. "DBC_OK
    INSERT YTEL05_docdt   FROM TABLE lt_dt. "DBC_OK
    INSERT YTEL05_docact  FROM TABLE lt_act. "DBC_OK
    INSERT YTEL05_docfi_h FROM TABLE lt_fih. "DBC_OK
    INSERT YTEL05_docfi_p FROM TABLE lt_fip. "DBC_OK
    INSERT YTEL05_docinv  FROM TABLE lt_inv. "DBC_OK
    INSERT YTEL05_docobj  FROM TABLE lt_obj. "DBC_OK
    INSERT YTEL05_docpar  FROM TABLE lt_par. "DBC_OK
    INSERT YTEL05_docrel  FROM TABLE lt_rel. "DBC_OK
    INSERT cacs_docfi_t   FROM TABLE lt_fit. "DBC_NR
    INSERT cacs_cpd_ref   FROM TABLE lt_cpd. "DBC_OK
* COMMIT WORK.
  ENDIF.
  REFRESH: lt_hd, lt_re, lt_se, lt_sedt, lt_va, lt_dt, lt_act, lt_fih,
           lt_fip, lt_inv, lt_obj, lt_par, lt_rel, lt_fit, lt_cpd.
ENDFORM.                    " insert_from_table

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
        WITH 'CREATE DATA ... TYPE TABLE OF' (lv_tabname). "#EC *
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
*&      Form  insert_additional_tables
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM insert_additional_tables.

  FIELD-SYMBOLS: <ls_add_table> TYPE gty_s_add_table,
                 <lt_rec_cont>  TYPE STANDARD TABLE,
                 <ls_rec_cont>  TYPE ANY,
                 <lv_upd_timestamp> TYPE cacsupdtstmp.

  LOOP AT gt_add_table ASSIGNING <ls_add_table>.
    ASSIGN <ls_add_table>-t_records->* TO <lt_rec_cont>.

    IF testrun EQ space AND <lt_rec_cont> IS NOT INITIAL.

      SORT <lt_rec_cont>.

      LOOP AT <lt_rec_cont> ASSIGNING <ls_rec_cont>.
        UNASSIGN <lv_upd_timestamp>.
        ASSIGN COMPONENT 'UPD_TIMESTAMP'
          OF STRUCTURE <ls_rec_cont>
          TO <lv_upd_timestamp>.
        IF sy-subrc NE 0 OR <lv_upd_timestamp> IS NOT ASSIGNED.
          EXIT.
        ENDIF.

        CHECK <lv_upd_timestamp> IS INITIAL.

        CALL FUNCTION 'YTEL05_DB_UPDATE_TS_GET'
          IMPORTING
            ev_timestamp = <lv_upd_timestamp>.
      ENDLOOP.


      TRY.
          INSERT (<ls_add_table>-tabname) FROM TABLE <lt_rec_cont>.
        CATCH cx_sy_open_sql_db
        cx_sy_dynamic_osql_semantics
        cx_sy_dynamic_osql_syntax.
          MESSAGE a893(cacsbas)
            WITH 'INSERT'(001) (<ls_add_table>-tabname). "#EC *
          RETURN.
      ENDTRY.
    ENDIF.

    REFRESH <lt_rec_cont>.

  ENDLOOP.
ENDFORM.                    "insert_additional_tables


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
