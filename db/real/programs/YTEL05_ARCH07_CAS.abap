*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*----------------------------------------------------------------------*
* This program reads existing archiv files to reload some data to the  *
* database.                                                            *
*----------------------------------------------------------------------*
REPORT  YTEL05_arch07_cas.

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
DATA: lt_stat LIKE arch_stat OCCURS 0 WITH HEADER LINE,
      lt_cas LIKE YTEL05_cas OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_par LIKE YTEL05_par OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_inv LIKE YTEL05_inv OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_act LIKE YTEL05_act OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_obj LIKE YTEL05_obj OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_lin LIKE YTEL05_lin OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_rel LIKE YTEL05_rel OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_bdl LIKE YTEL05_bdl OCCURS 0 WITH HEADER LINE.     "#EC NEEDED
field-symbols: <inv> like YTEL05_inv,
               <cas> LIKE YTEL05_cas,
               <par> LIKE YTEL05_par,
               <act> LIKE YTEL05_act,
               <obj> LIKE YTEL05_obj,
               <rel> LIKE YTEL05_rel,
               <bdl> LIKE YTEL05_bdl,
               <lin> LIKE YTEL05_lin.
DATA: cas_lin TYPE i VALUE 0,
      par_lin TYPE i VALUE 0,
      inv_lin TYPE i VALUE 0,
      act_lin TYPE i VALUE 0,
      obj_lin TYPE i VALUE 0,
      lin_lin TYPE i VALUE 0,
      rel_lin TYPE i VALUE 0,
      bdl_lin TYPE i VALUE 0.
DATA: c_cas TYPE i VALUE 0,
      c_par TYPE i VALUE 0,
      c_inv TYPE i VALUE 0,
      c_act TYPE i VALUE 0,
      c_obj TYPE i VALUE 0,
      c_lin TYPE i VALUE 0,
      c_rel TYPE i VALUE 0,
      c_bdl TYPE i VALUE 0.

DATA: lr_record TYPE REF TO data.

* open existing archive files for read
CALL FUNCTION 'ARCHIVE_OPEN_FOR_MOVE'
  EXPORTING
    object               = 'YTEL05_CAS'
    test_mode            = testrun
  IMPORTING
    archive_read_handle  = read
    archive_write_handle = write
  EXCEPTIONS
    OTHERS               = 01.
IF sy-subrc NE 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  EXIT.
ENDIF.

* use the read handle to get the next object
DO.
  REFRESH lt_stat.
  CLEAR: lt_stat, c_cas, c_par, c_inv, c_act,
                  c_obj, c_lin, c_rel, c_bdl.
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
      WHEN 'YTEL05_CAS'.
        ASSIGN lr_record->* TO <cas> CASTING.
        APPEND <cas> TO lt_cas.              "remembering data set
        ADD 1 TO: cas_lin, c_cas.
      WHEN 'YTEL05_PAR'.
        ASSIGN lr_record->* TO <par> CASTING.
        APPEND <par> TO lt_par.              "remembering data set
        ADD 1 TO: par_lin, c_par.
      WHEN 'YTEL05_INV'.
        ASSIGN lr_record->* TO <inv> casting.
        APPEND <inv> to lt_inv.              "remembering data set
        ADD 1 TO: inv_lin, c_inv.
      WHEN 'YTEL05_ACT'.
        ASSIGN lr_record->* TO <act> CASTING.
        APPEND <act> TO lt_act.              "remembering data set
        ADD 1 TO: act_lin, c_act.
      WHEN 'YTEL05_OBJ'.
        ASSIGN lr_record->* TO <obj> CASTING.
        APPEND <obj> TO lt_obj.              "remembering data set
        ADD 1 TO: obj_lin, c_obj.
      WHEN 'YTEL05_LIN'.
        assign lr_record->* TO <lin> casting.
        APPEND <lin> to lt_lin.              "remembering data set
        ADD 1 TO: lin_lin, c_lin.
      WHEN 'YTEL05_REL'.
        ASSIGN lr_record->* TO <rel> CASTING.
        APPEND <rel> TO lt_rel.              "remembering data set
        ADD 1 TO: rel_lin, c_rel.
      WHEN 'YTEL05_BDL'.
        ASSIGN lr_record->* TO <bdl> CASTING.
        APPEND <bdl> TO lt_bdl.              "remembering data set
        ADD 1 TO: bdl_lin, c_bdl.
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
  lt_stat-tabname = 'YTEL05_CAS'.
  lt_stat-count   = c_cas.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_PAR'.
  lt_stat-count   = c_par.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_INV'.
  lt_stat-count   = c_inv.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_ACT'.
  lt_stat-count   = c_act.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_OBJ'.
  lt_stat-count   = c_obj.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_LIN'.
  lt_stat-count   = c_lin.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_REL'.
  lt_stat-count   = c_rel.
  APPEND lt_stat.
  lt_stat-tabname = 'YTEL05_BDL'.
  lt_stat-count   = c_bdl.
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

IF objcnt > 1.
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
    SORT lt_cas BY import_year case_id case_vers.
    SORT lt_par BY import_year case_id case_vers part_pos.
    SORT lt_inv BY import_year case_id case_vers part_pos inv_pos.
    SORT lt_act BY import_year case_id case_vers act_pos.
    SORT lt_obj BY import_year case_id case_vers tri_obj_type
                                                 tri_obj_id_ext.
    SORT lt_lin BY import_year case_id case_vers lin_pos.
    SORT lt_rel BY import_year case_id case_vers part_pos roletype
                   claim_objtype claim_objid inv_pos.
    SORT lt_bdl BY import_year case_id case_vers bdl_pos.
    INSERT YTEL05_cas FROM TABLE lt_cas.
    INSERT YTEL05_par FROM TABLE lt_par.
    INSERT YTEL05_inv FROM TABLE lt_inv.
    INSERT YTEL05_act FROM TABLE lt_act.
    INSERT YTEL05_obj FROM TABLE lt_obj.
    INSERT YTEL05_lin FROM TABLE lt_lin.
    INSERT YTEL05_rel FROM TABLE lt_rel.
    INSERT YTEL05_bdl FROM TABLE lt_bdl.
    COMMIT WORK.
  ENDIF.
  REFRESH: lt_cas, lt_par, lt_inv, lt_act,
           lt_obj, lt_lin, lt_rel, lt_bdl.
ENDFORM.                    " insert_from_table
