*&---------------------------------------------------------------------*
*& Report  ZHCM_MIGRATION
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT  zhcm_migration MESSAGE-ID zhcm_translations.
INCLUDE ole2incl.

CONSTANTS: gc_prefix(5)  VALUE 'MAIN_',                         "Suffix for the merged excel file
           gc_suffix(4)  VALUE '.xls',
           gc_report     TYPE syrepid VALUE 'ZRHTRANS0'.

DATA: h_excel TYPE ole2_object,        " Excel object
      h_mapl  TYPE ole2_object,        " list of workbooks
      h_map   TYPE ole2_object,        " workbook
      h_zl    TYPE ole2_object,        " cell
      h_f     TYPE ole2_object,        " font
      lv_source.

PARAMETERS: p_main    TYPE rlgrap-filename DEFAULT 'C:\Users\C5165169\Received After Translation',
            p_log     TYPE filename-fileintern,
            p_vari    TYPE rsvar-variant OBLIGATORY,
            p_lang    TYPE char2.
PARAMETERS: p_work    RADIOBUTTON GROUP w,
            p_apps    RADIOBUTTON GROUP w.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_main.
  DATA: lv_folder TYPE string.
  CALL METHOD cl_gui_frontend_services=>directory_browse
     EXPORTING
       window_title         = 'Select the directory'
*      initial_folder       =
    CHANGING
      selected_folder      = lv_folder
*    EXCEPTIONS
*      cntl_error           = 1
*      error_no_gui         = 2
*      not_supported_by_gui = 3
*      others               = 4
          .
  IF sy-subrc <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ELSE.
    p_main = lv_folder.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_vari.

  CALL FUNCTION 'F4_REPORT_VARIANT'
    EXPORTING
*     OBJECT             = '*'
      program            = 'ZRHTRANS0'
*     SUPPRESS_SELECTION = 'X'
*     DISPLAY_ONLY       =
    IMPORTING
      result             = p_vari
*     PROGRAM            =
    .

START-OF-SELECTION.
leave program.
  IF NOT p_apps IS INITIAL."Convert logical path to the physical one
    CALL FUNCTION 'FILE_GET_NAME'
      EXPORTING
        logical_filename = p_log
        including_dir    = 'X'
      IMPORTING
        file_name        = p_main
      EXCEPTIONS
        file_not_found   = 1
        OTHERS           = 2.
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.
  ENDIF.
  PERFORM read_directory_main USING lv_source.
  LEAVE PROGRAM.
*&---------------------------------------------------------------------*
*&      Form  read_directory_main
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM read_directory_main USING p_source.
  DATA: lt_file_table TYPE STANDARD TABLE OF  file_info,
        ls_file_table LIKE LINE OF lt_file_table,
        lv_count      TYPE i,
        lv_subdir_str TYPE string,
        lv_subdir     TYPE rlgrap-filename,
        lv_filter     TYPE string,
        lv_langu(2).

  CONCATENATE p_lang '*' INTO lv_filter.
  CONDENSE lv_filter NO-GAPS.
  IF p_source IS INITIAL.
    lv_subdir_str = p_main.
    lv_subdir     = p_main.

    CALL METHOD cl_gui_frontend_services=>directory_list_files
      EXPORTING
        directory                   = lv_subdir_str
        filter                      = lv_filter
*       files_only                  =
        directories_only            = 'X'
      CHANGING
        file_table                  = lt_file_table
        count                       = lv_count
      EXCEPTIONS
        cntl_error                  = 1
        directory_list_files_failed = 2
        wrong_parameter             = 3
        error_no_gui                = 4
        not_supported_by_gui        = 5
        OTHERS                      = 6.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ELSE.
  ENDIF.

  LOOP AT lt_file_table INTO ls_file_table WHERE isdir = 1.
    CONCATENATE p_main '\' ls_file_table-filename INTO lv_subdir.
    CONDENSE ls_file_table-filename NO-GAPS.
    lv_langu = ls_file_table-filename+0(2).
    TRANSLATE lv_langu TO UPPER CASE.
    PERFORM process_subrdir USING lv_langu
                                  lv_subdir.
  ENDLOOP.
ENDFORM.                    "read_directory_main
*&---------------------------------------------------------------------*
*&      Form  PROCESS_SUBRDIR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LV_SUBDIR  text
*----------------------------------------------------------------------*
FORM process_subrdir  USING  p_lv_langu
                             p_lv_subdir TYPE rlgrap-filename.
* Process HCM_* files
  DATA: lt_files            TYPE STANDARD TABLE OF file_info,
        lt_files_sotr_edit  TYPE STANDARD TABLE OF file_info,
        lt_files_t77rcf     TYPE  STANDARD TABLE OF file_info,
        ls_files            TYPE file_info,
        lv_count            TYPE i,
        lv_subdir_str       TYPE string,
        lv_filter           TYPE string.

  lv_subdir_str = p_lv_subdir.
  CONCATENATE 'HCM_' p_vari '*' '.xls' INTO lv_filter.
  CALL METHOD cl_gui_frontend_services=>directory_list_files
    EXPORTING
      directory                   = lv_subdir_str
      filter                      = lv_filter
      files_only                  = 'X'
    CHANGING
      file_table                  = lt_files
      count                       = lv_count
    EXCEPTIONS
      cntl_error                  = 1
      directory_list_files_failed = 2
      wrong_parameter             = 3
      error_no_gui                = 4
      not_supported_by_gui        = 5
      OTHERS                      = 6.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ELSE.
* Adjust the data for the processing
    lt_files_sotr_edit[] = lt_files[].
    lt_files_t77rcf[]    = lt_files[].
* 1.
    DELETE lt_files           WHERE filename CS 'SOTR' OR
                                    filename CS 'T77RCF' OR
                                    filename CS 'MAIN'.
* 2
    DELETE lt_files_sotr_edit WHERE NOT filename CS 'SOTR'.
* 3.
    DELETE lt_files_t77rcf WHERE NOT filename CS 'T77RCF'.

  ENDIF.
  PERFORM process_file TABLES lt_files
                        USING p_lv_langu
                              lv_subdir_str.
* Process SOTR_EDIT
  PERFORM process_sotr_edit TABLES lt_files_sotr_edit
                            USING  p_lv_langu
                                   p_lv_subdir.
* Process
  PERFORM process_t77rcf_edit TABLES lt_files_t77rcf
                              USING  p_lv_langu
                                     p_lv_subdir.
ENDFORM.                    " PROCESS_SUBRDIR
*&---------------------------------------------------------------------*
*&      Form  MERGE_FILES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LT_FILES  text
*----------------------------------------------------------------------*
FORM process_file TABLES p_lt_files   STRUCTURE file_info
                  USING  p_langu
                         p_directory   TYPE string.
  DATA:
          lv_filename   TYPE rlgrap-filename,
          lv_main_file  TYPE rlgrap-filename,
          ls_files      TYPE file_info,
          ls_cat        TYPE rsvcat,
          lt_cat        TYPE cat_var_table,
          ls_cat_var    TYPE cat_var,
          lv_variant    TYPE cat_var-variant.

  DATA:
        lv_strlen       TYPE i,
        lv_langu(2).

  CHECK NOT p_lt_files[] IS INITIAL.

  CALL FUNCTION 'RS_ALL_VARIANTS_4_1_REPORT'
    EXPORTING
      program = gc_report
    IMPORTING
      cat     = ls_cat.

  lt_cat = ls_cat-cat.
  IF NOT p_vari IS INITIAL.
    DELETE lt_cat WHERE variant <> p_vari.
  ENDIF.

  LOOP AT lt_cat INTO ls_cat_var.

    CLEAR: lv_variant.

    LOOP AT p_lt_files INTO ls_files WHERE filename CS ls_cat_var-variant.
      lv_variant = ls_cat_var-variant.

      CONCATENATE p_directory '\' ls_files-filename INTO lv_filename.

      PERFORM translate USING p_langu
                              lv_variant
                              lv_filename.
    ENDLOOP.
  ENDLOOP.
ENDFORM.                    " MERGE_FILES

*&---------------------------------------------------------------------*
*&      Form  translate
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_PZLANG        text
*      -->P_LV_VARIANT    text
*      -->P_LV_MAIN_FILE  text
*----------------------------------------------------------------------*
FORM translate  USING    p_pzlang  TYPE char2
                         p_lv_variant TYPE syslset
                         p_lv_main_file TYPE rlgrap-filename.
  DATA: seltab TYPE TABLE OF rsparams,
        seltab_wa   LIKE LINE OF seltab,
        lv_iso      LIKE  t002-laiso,
        lv_laspez   LIKE  t002-laspez.

  lv_iso = p_pzlang.
  CALL FUNCTION 'LANGUAGE_CODE_ISO_TO_SAP'
    EXPORTING
      iso_code        = lv_iso
    IMPORTING
      sap_code        = lv_laspez
* EXCEPTIONS
*   NOT_FOUND       = 1
*   OTHERS          = 2
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  CLEAR seltab_wa.
  seltab_wa-selname = 'PZLANG'.
  seltab_wa-sign    = 'I'.
  seltab_wa-option  = 'EQ'.
  seltab_wa-low     = lv_laspez.
  APPEND seltab_wa TO seltab.

  SUBMIT zrhtrans0 USING SELECTION-SET  p_lv_variant
         WITH p_file = p_lv_main_file
         WITH SELECTION-TABLE seltab
       AND RETURN.
ENDFORM.                    " TRANSLATE
*&---------------------------------------------------------------------*
*&      Form  PROCESS_SOTR_EDIT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LT_FILES_SOTR_EDIT  text
*      -->P_P_LV_LANGU  text
*      -->P_P_LV_SUBDIR  text
*----------------------------------------------------------------------*
FORM process_sotr_edit  TABLES  p_sotr_edit STRUCTURE file_info
                        USING   p_langu TYPE char2
                                p_subdir.
  DATA: ls_files TYPE file_info,
        lv_fname TYPE rlgrap-filename.

  LOOP AT p_sotr_edit INTO ls_files.
    CLEAR lv_fname.
    CONCATENATE p_subdir '\' ls_files-filename INTO lv_fname.
    SUBMIT zhcm_sotr_text WITH p_path  EQ lv_fname
                          WITH p_trgl  EQ p_langu
                          AND RETURN.
  ENDLOOP.
ENDFORM.                    " PROCESS_SOTR_EDIT
*&---------------------------------------------------------------------*
*&      Form  PROCESS_T77RCF_EDIT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LT_FILES_SOTR_EDIT  text
*      -->P_P_LV_LANGU  text
*      -->P_P_LV_SUBDIR  text
*----------------------------------------------------------------------*
FORM process_t77rcf_edit  TABLES   p_files_t77rcf STRUCTURE file_info
                          USING    p_langu TYPE char2
                                   p_subdir.
  DATA: ls_files    TYPE file_info,
        lv_fname    TYPE rlgrap-filename,
        lv_tabname  TYPE vim_name.

  LOOP AT p_files_t77rcf INTO ls_files.
    CLEAR lv_fname.
    CONCATENATE p_subdir '\' ls_files-filename INTO lv_fname.
    IF lv_fname CS 'T77RCF_FUNC'.
      lv_tabname = 'T77RCF_FUNC_T'.
    ELSEIF lv_fname CS 'T77RCF_INDU'.
      lv_tabname = 'T77RCF_INDU_T'.
    ENDIF.

    SUBMIT zhcm_text_tab WITH p_tab     EQ lv_tabname
                         WITH p_langu   EQ p_langu
                         WITH p_file    EQ lv_fname
                         AND RETURN.

  ENDLOOP.
ENDFORM.                    " PROCESS_T77RCF_EDIT
