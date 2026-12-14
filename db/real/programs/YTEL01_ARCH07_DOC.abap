*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*----------------------------------------------------------------------*
* This program reads existing archiv files to reload some data to the  *
* database.                                                            *
*----------------------------------------------------------------------*
REPORT  YTEL01_arch07_doc.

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
field-symbols: <re>  LIKE YTEL01_docre,
               <hd>   LIKE YTEL01_dochd,
               <se>   LIKE YTEL01_docse,
               <sedt> LIKE YTEL01_docsedt,
               <va>   LIKE YTEL01_docva,
               <dt>   LIKE YTEL01_docdt,
               <act>  LIKE YTEL01_docact,
               <fih>  LIKE YTEL01_docfi_h,
               <fip>  LIKE YTEL01_docfi_p,
               <inv>  LIKE YTEL01_docinv,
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

* open existing archive files for read
CALL FUNCTION 'ARCHIVE_OPEN_FOR_MOVE'
  EXPORTING
    object               = 'YTEL01_DOC'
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

* use the read handle to get the next object
DO.
  REFRESH lt_stat.
  CLEAR: lt_stat, c_hd, c_re, c_se, c_sedt, c_va, c_dt, c_act, c_fih,
         c_fip, c_inv, c_obj, c_par, c_rel, c_fit, c_cpd.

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
        ASSIGN arc_buffer-segment TO <hd> CASTING.
        APPEND <hd> TO lt_hd.              "remembering data set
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
        APPEND <sedt> TO lt_sedt.          "remembering data set
        ADD 1 TO: sedt_lin, c_sedt.
      WHEN 'YTEL01_DOCVA'.
        assign arc_buffer-segment TO <va> casting.
        APPEND <va> to lt_va.              "remembering data set
        ADD 1 TO: va_lin, c_va.
      WHEN 'YTEL01_DOCDT'.
        assign arc_buffer-segment TO <dt> casting.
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
        assign arc_buffer-segment TO <fip> casting.
        APPEND <fip> to lt_fip.              "remembering data set
        ADD 1 TO: fip_lin, c_fip.
      WHEN 'YTEL01_DOCINV'.
        assign arc_buffer-segment TO <inv> casting.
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
    PERFORM insert_from_table.         "reload "objcnt" records
    objcnt = 0.
  ENDIF.

  CALL FUNCTION 'ARCHIVE_SAVE_OBJECT'
    EXPORTING
      archive_handle = write.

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
    INSERT YTEL01_dochd   FROM TABLE lt_hd.
    INSERT YTEL01_docre   FROM TABLE lt_re.
    INSERT YTEL01_docse   FROM TABLE lt_se.
    INSERT YTEL01_docsedt FROM TABLE lt_sedt.
    INSERT YTEL01_docva   FROM TABLE lt_va.
    INSERT YTEL01_docdt   FROM TABLE lt_dt.
    INSERT YTEL01_docact  FROM TABLE lt_act.
    INSERT YTEL01_docfi_h FROM TABLE lt_fih.
    INSERT YTEL01_docfi_p FROM TABLE lt_fip.
    INSERT YTEL01_docinv  FROM TABLE lt_inv.
    INSERT YTEL01_docobj  FROM TABLE lt_obj.
    INSERT YTEL01_docpar  FROM TABLE lt_par.
    INSERT YTEL01_docrel  FROM TABLE lt_rel.
    INSERT cacs_docfi_t   FROM TABLE lt_fit.
    INSERT cacs_cpd_ref   FROM TABLE lt_cpd.
    COMMIT WORK.
  ENDIF.
  REFRESH: lt_hd, lt_re, lt_se, lt_sedt, lt_va, lt_dt, lt_act, lt_fih,
           lt_fip, lt_inv, lt_obj, lt_par, lt_rel, lt_fit, lt_cpd.
ENDFORM.                    " insert_from_table
