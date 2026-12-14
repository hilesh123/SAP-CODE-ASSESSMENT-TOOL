*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*----------------------------------------------------------------------*
* This program deletes table entries from data base tables of          *
* commission case.                                                     *
*----------------------------------------------------------------------*
REPORT YHITEC_arch06_cas.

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
DATA: lt_stat LIKE arch_stat OCCURS 0 WITH HEADER LINE,
      lt_cas LIKE YHITEC_cas OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_par LIKE YHITEC_par OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_inv LIKE YHITEC_inv OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_act LIKE YHITEC_act OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_obj LIKE YHITEC_obj OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_lin LIKE YHITEC_lin OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_rel LIKE YHITEC_rel OCCURS 0 WITH HEADER LINE,     "#EC NEEDED
      lt_bdl LIKE YHITEC_bdl OCCURS 0 WITH HEADER LINE.     "#EC NEEDED
field-symbols: <cas> LIKE YHITEC_cas,
               <par> LIKE YHITEC_par,
               <inv> LIKE YHITEC_inv,
               <act> LIKE YHITEC_act,
               <obj> LIKE YHITEC_obj,
               <lin> LIKE YHITEC_lin,
               <rel> LIKE YHITEC_rel,
               <bdl> LIKE YHITEC_bdl.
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
DATA: con(4).

FIELD-SYMBOLS: <fs1> TYPE X,
               <fs2> TYPE X.

* open a new archive run to delete data
CALL FUNCTION 'ARCHIVE_OPEN_FOR_DELETE'
     EXPORTING
          object             = 'YHITEC_CAS'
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
          object                      = 'YHITEC_CAS'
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
  CLEAR: lt_stat, c_cas, c_par, c_inv, c_act,
                  c_obj, c_lin, c_rel, c_bdl.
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
              object        = 'YHITEC_CAS'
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
      WHEN 'YHITEC_CAS'.
        MOVE arc_buffer-segment TO lt_cas.
        APPEND lt_cas.              "remembering data set
        ADD 1 TO: cas_lin, c_cas.
      WHEN 'YHITEC_PAR'.
        MOVE arc_buffer-segment TO lt_par.
        APPEND lt_par.              "remembering data set
        ADD 1 TO: par_lin, c_par.
      WHEN 'YHITEC_INV'.
        assign arc_buffer-segment to <inv> casting.
        APPEND <inv> to lt_inv.              "remembering data set
        ADD 1 TO: inv_lin, c_inv.
      WHEN 'YHITEC_ACT'.
        MOVE arc_buffer-segment TO lt_act.
        APPEND lt_act.              "remembering data set
        ADD 1 TO: act_lin, c_act.
      WHEN 'YHITEC_OBJ'.
        ASSIGN arc_buffer-segment TO <fs1> CASTING.
        ASSIGN lt_obj TO <fs2> CASTING.
        <fs2> = <fs1>.
*        MOVE arc_buffer-segment TO lt_obj.
        APPEND lt_obj.              "remembering data set
        ADD 1 TO: obj_lin, c_obj.
      WHEN 'YHITEC_LIN'.
        assign arc_buffer-segment TO <lin> casting.
        APPEND <lin> to lt_lin.              "remembering data set
        ADD 1 TO: lin_lin, c_lin.
      WHEN 'YHITEC_REL'.
        MOVE arc_buffer-segment TO lt_rel.
        APPEND lt_rel.              "remembering data set
        ADD 1 TO: rel_lin, c_rel.
      WHEN 'YHITEC_BDL'.
        MOVE arc_buffer-segment TO lt_bdl.
        APPEND lt_bdl.              "remembering data set
        ADD 1 TO: bdl_lin, c_bdl.
    ENDCASE.
  ENDDO.

  IF objcnt GT commcnt AND testrun EQ space.
    PERFORM delete_from_table.         "deleting "objcnt" records
    objcnt = 0.
  ENDIF.

* prepare statistics
  lt_stat-tabname = 'YHITEC_CAS'.
  lt_stat-count   = c_cas.
  APPEND lt_stat.
  lt_stat-tabname = 'YHITEC_PAR'.
  lt_stat-count   = c_par.
  APPEND lt_stat.
  lt_stat-tabname = 'YHITEC_INV'.
  lt_stat-count   = c_inv.
  APPEND lt_stat.
  lt_stat-tabname = 'YHITEC_ACT'.
  lt_stat-count   = c_act.
  APPEND lt_stat.
  lt_stat-tabname = 'YHITEC_OBJ'.
  lt_stat-count   = c_obj.
  APPEND lt_stat.
  lt_stat-tabname = 'YHITEC_LIN'.
  lt_stat-count   = c_lin.
  APPEND lt_stat.
  lt_stat-tabname = 'YHITEC_REL'.
  lt_stat-count   = c_rel.
  APPEND lt_stat.
  lt_stat-tabname = 'YHITEC_BDL'.
  lt_stat-count   = c_bdl.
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
MOVE cas_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-004.
MOVE par_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-005.
MOVE inv_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-006.
MOVE act_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-007.
MOVE obj_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-008.
MOVE lin_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-009.
MOVE rel_lin TO con.
examp_tab-text+30 = con.
APPEND examp_tab.
examp_tab-mandt = sy-mandt.
examp_tab-archiv_key = arkey.
examp_tab-text = text-010.
MOVE bdl_lin TO con.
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
    DELETE YHITEC_cas FROM TABLE lt_cas.
    DELETE YHITEC_par FROM TABLE lt_par.
    DELETE YHITEC_inv FROM TABLE lt_inv.
    DELETE YHITEC_act FROM TABLE lt_act.
    DELETE YHITEC_obj FROM TABLE lt_obj.
    DELETE YHITEC_lin FROM TABLE lt_lin.
    DELETE YHITEC_rel FROM TABLE lt_rel.
    DELETE YHITEC_bdl FROM TABLE lt_bdl.
    COMMIT WORK.
  ENDIF.
  REFRESH: lt_cas, lt_par, lt_inv, lt_act,
           lt_obj, lt_lin, lt_rel, lt_bdl.
ENDFORM.                               " DELETE_FROM_TABLE
