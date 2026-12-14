*&---------------------------------------------------------------------*
*& Report  ZDEMO_CONVERSION
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZDEMO_CONVERSION.
tables: t529a, t588c, t588d, pa0002.

types:
BEGIN OF excl_typ,
plans type bdc_fval,
WERKS type bdc_fval,
BTRTL TYPE BDC_FVAL,
PERSG type bdc_fval,
PERSK type bdc_fval,
ANRDE TYPE BDC_FVAL,
NACHN TYPE BDC_FVAL,
VORNA TYPE BDC_FVAL,
MIDNM TYPE BDC_FVAL,
PERID TYPE BDC_FVAL,
GBDAT TYPE BDC_FVAL,
GESC  TYPE BDC_FVAL,
NATIO TYPE BDC_FVAL,
FAMST TYPE BDC_FVAL,
ABKRS TYPE BDC_FVAL,
END   OF excl_typ,

BEGIN OF rep_type.
INCLUDE TYPE excl_typ.
TYPES:
message(100) type c,
led     TYPE c,
END OF rep_type,

*
excl_lin     TYPE                   excl_typ,
excl_tab     TYPE STANDARD TABLE OF excl_typ,
BEGIN OF arbgb_range_type,
sign(1) TYPE c,
option(2) TYPE c,
low TYPE arbgb,
high TYPE arbgb,
END OF arbgb_range_type,
arbgb_range_table_type TYPE STANDARD TABLE OF arbgb_range_type.

data:
errors            type i,
warnings          type i,
successful        type i,
number_of_records TYPE i,
c_open_path     type string value 'OPEN PATH',
messlin         TYPE  bdcmsgcoll,
messtab         TYPE  tab_bdcmsgcoll,
subrc        TYPE sysubrc,
excl_lin     TYPE                   excl_typ,
excl_tab     TYPE STANDARD TABLE OF excl_typ,
rep_lin      TYPE                   rep_type,
rep_tab      TYPE STANDARD TABLE OF rep_type,
ok_code      TYPE sy-ucomm,
progname     TYPE progname,
excel_reader TYPE REF TO zcl_excel_to_internal_table,
message_processor TYPE REF TO ZCL_HR_MESSAGE_MANAGER_1,
text_string     type string,
arbgb_tab    TYPE arbgb_range_table_type,
*
alv_layout   TYPE lvc_s_layo,
alv_print    TYPE lvc_s_prnt,
control      TYPE REF TO cl_gui_custom_container,
alv_list     TYPE REF TO cl_gui_alv_grid,
alv_cat      TYPE REF TO zcl_hr_alv_fieldcat_manager,
alv_sort     TYPE REF TO zcl_hr_alv_sort_manager,
*
alv_layout2  TYPE lvc_s_layo,
alv_print2   TYPE lvc_s_prnt,
control2     TYPE REF TO cl_gui_custom_container,
alv_list2    TYPE REF TO cl_gui_alv_grid,
alv_cat2     TYPE REF TO zcl_hr_alv_fieldcat_manager,
alv_sort2    TYPE REF TO zcl_hr_alv_sort_manager,
l_file    type file_table,
t_filetab type filetable,
filename  like  rlgrap-filename.
*
*PARAMETERS:
parameters : p_infil type localfile .
parameters : p_effdat type datum default sy-datum obligatory.
SELECTION-SCREEN BEGIN OF BLOCK blk_b1 WITH FRAME TITLE text-002.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 3(15) text-011.
PARAMETERS:
p_begcol TYPE num03 OBLIGATORY.
SELECTION-SCREEN COMMENT 37(12) text-012.
PARAMETERS:
p_endcol TYPE num03 OBLIGATORY.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 3(15) text-021.
PARAMETERS:
p_begrow TYPE num03 OBLIGATORY.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 3(15) text-022.
PARAMETERS:
p_endrow TYPE num03 OBLIGATORY.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK blk_b1.

initialization.
  progname = sy-repid.
  set parameter id 'UGR' field '10' .
  create object message_processor.

at selection-screen.


at selection-screen on value-request for p_infil.
  perform get_file.

start-of-selection.


  PERFORM excel_data.
  perform load_data.
  perform show_report.

*&---------------------------------------------------------------------*
*&      Form  excel_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM excel_data .
  DATA:
  pibegcol TYPE i,
  pibegrow TYPE i,
  piendcol TYPE i,
  piendrow TYPE i.

  progname = sy-repid.
  pibegcol = p_begcol.
  pibegrow = p_begrow.
  piendcol = p_endcol.
  piendrow = p_endrow.


  CREATE OBJECT excel_reader
    EXPORTING
      progname = progname
      ref_structure = 'EXCL_LIN'.
  CALL METHOD excel_reader->get_excel_data
    EXPORTING
      filename    = p_infil
      i_begin_col = pibegcol
      i_begin_row = pibegrow
      i_end_col   = piendcol
      i_end_row   = piendrow
    CHANGING
      line        = excl_lin
      table       = excl_tab.

  SORT   excl_tab BY plans.

  DELETE excl_tab WHERE plans = space.

  DELETE ADJACENT DUPLICATES FROM excl_tab COMPARING plans.

ENDFORM.                    " excel_data




*&---------------------------------------------------------------------*
*&      Form  get_file
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form get_file .
  data: lv_fullpath      type string,
        lv_filename      type string,
        lv_path          type string.
*-->For open Location
  call method cl_gui_frontend_services=>file_open_dialog
    exporting
      window_title     = c_open_path
*        default_filename = p_lpath
*        file_filter      = '(*.xls)|*.xls|'
    changing
      file_table       = t_filetab
      rc               = subrc.

  if subrc <> 1.                "If no selection made
  else.                        "Get the user selected file
    read table t_filetab into l_file index 1.
    p_infil = l_file.
  endif.

endform.                    " get_file
*&---------------------------------------------------------------------*
*&      Form  load_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM load_data .
  data:
  edate_bdc_val type bdc_fval,
  gesc1_bdc_val type bdc_fval,
  gesc2_bdc_val type bdc_fval,
  gesc3_bdc_val type bdc_fval.

  write p_effdat to edate_bdc_val.

  loop at excl_tab into excl_lin.

    IF EXCL_lin-gesc = 'M'.
      gesc1_bdc_val = 'X'.
      gesc2_bdc_val = space.
    else.
      gesc1_bdc_val = space.
      gesc2_bdc_val = 'X'.
    endif.

    CALL FUNCTION 'Z_MASS_UPLOAD'
      EXPORTING
*   CTU            = 'X'
    MODE           = 'A'
*   UPDATE         = 'L'
*   GROUP          =
*   USER           =
*   KEEP           =
*   HOLDDATE       =
*   NODATA         = '/'
*   CHOIC          = '0'
*   SUBTY          = '27'
        BEGDA          = edate_bdc_val
*   ENDDA          = '12/31/9999'
*   MASSN          = '27'
*   MASSG          = '01'
        PLANS          = excl_lin-plans
        ANRDE          = excl_lin-anrde
        NACHN          = excl_lin-nachn
        VORNA          = excl_lin-vorna
        MIDNM          = excl_lin-midnm
        PERID          = excl_lin-perid
        GBDAT          = excl_lin-gbdat
        GESC1          = gesc1_bdc_val
        GESC2          = gesc2_bdc_val
        NATIO          = excl_lin-natio
        FAMST          = excl_lin-famst
        WERKS          = excl_lin-WERKS
        BTRTL          = excl_lin-btrtl
        PERSG          = excl_lin-PERSG
        PERSK          = excl_lin-PERSK
        ABKRS          = excl_lin-abkrs
 IMPORTING
   SUBRC          = subrc
 TABLES
   MESSTAB        = messtab.

    LOOP AT messtab INTO messlin
    WHERE msgtyp = 'E'.
      exit.
    ENDLOOP.
    IF sy-subrc = 0.
      add 1 to errors.
      CALL METHOD message_processor->set_message_bdc
        EXPORTING
          message_bdc  = messlin
        IMPORTING
          message_text = text_string.
      move text_string to rep_lin-message.
      move space to rep_lin-message(24).
      shift rep_lin-message left deleting leading space.
      MOVE '1' TO rep_lin-led.
    ELSE.
      add 1 to successful.
      move 'Hiring Successful' to rep_lin-message.
      MOVE '3' TO rep_lin-led.
    ENDIF.

    move-corresponding excl_lin to rep_lin.
    append rep_lin to rep_tab.

  endloop.
ENDFORM.                    " load_data
*&---------------------------------------------------------------------*
*&      Form  show_report
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM show_report .

  IF NOT control2 IS INITIAL.
    CALL METHOD control2->free.
    CLEAR control2.
  ENDIF.

  CREATE OBJECT control2
   EXPORTING
     container_name = 'CONTROL200'.

  IF NOT alv_cat2 IS INITIAL.
    CLEAR alv_cat2.
  ENDIF.

  CREATE OBJECT alv_cat2
  EXPORTING
  ref_structure = 'REP_LIN'
  ref_prog_name = progname.

  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'WERKS'
      heading          = 'Area'
      long_text        = 'Area'
      medium_text      = 'Area'
      short_text       = 'Area'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'BTRTL'
      heading          = 'SArea'
      long_text        = 'SArea'
      medium_text      = 'SArea'
      short_text       = 'SArea'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'PERSG'
      heading          = 'EEGrp'
      long_text        = 'EEGrp'
      medium_text      = 'EEGrp'
      short_text       = 'EEGrp'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'PERSK'
      heading          = 'EESgp'
      long_text        = 'EESgp'
      medium_text      = 'EESgp'
      short_text       = 'EESgp'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'ANRDE'
      heading          = 'Mr/Ms'
      long_text        = 'Mr/Ms'
      medium_text      = 'Mr/Ms'
      short_text       = 'Mr/Ms'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'MIDNM'
      heading          = 'Midl'
      long_text        = 'Midl'
      medium_text      = 'Midl'
      short_text       = 'Midl'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'PERID'
      heading          = 'SSN'
      long_text        = 'SSN'
      medium_text      = 'SSN'
      short_text       = 'SSN'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'GESC'
      heading          = 'Sex'
      long_text        = 'Sex'
      medium_text      = 'Sex'
      short_text       = 'Sex'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'NATIO'
      heading          = 'Nat'
      long_text        = 'Nat'
      medium_text      = 'Nat'
      short_text       = 'Nat'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'FAMST'
      heading          = 'Fam'
      long_text        = 'Fam'
      medium_text      = 'Fam'
      short_text       = 'Fam'
      use_text_s_m_l_r = 'R'.
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'ABKRS'
      heading          = 'PyAr'
      long_text        = 'PyAr'
      medium_text      = 'PyAr'
      short_text       = 'PyAr'
      use_text_s_m_l_r = 'R'.

*  CALL METHOD alv_cat2->set_field_text_strings
*    EXPORTING
*      field_name       = 'STAT2'
*      heading          = 'Act/In'
*      long_text        = 'Act/In'
*      medium_text      = 'Act/In'
*      short_text       = 'Act/In'
*      use_text_s_m_l_r = 'R'.
*  .

  IF NOT alv_sort2 IS INITIAL.
    CLEAR alv_sort2.
  ENDIF.

  CREATE OBJECT alv_sort2
  EXPORTING
  ref_structure = 'REP_LIN'
  ref_prog_name = progname
  first_n_fields_of_struc = 2.

  IF NOT alv_list2 IS INITIAL.
    CLEAR alv_list2.
  ENDIF.

  CREATE OBJECT alv_list2
  EXPORTING i_parent = control2.


  alv_layout2-grid_title  = 'Upload of Employees'.

  MOVE:
  'X'                     TO alv_layout2-smalltitle,
  ' '                     TO alv_layout2-sel_mode,
  'X'                     to alv_layout2-no_rowmark,
  'X'                     TO alv_layout2-no_merging,
  ' '                     TO alv_layout2-no_toolbar,
  'X'                     TO alv_layout2-no_totline,
  'X'                     TO alv_layout2-cwidth_opt,
  'LED'                   TO alv_layout2-excp_fname,
  'X'                     TO alv_layout2-zebra.

  CALL METHOD alv_list2->set_table_for_first_display
    EXPORTING
      i_save          = 'A'
      is_layout       = alv_layout2
      is_print        = alv_print2
    CHANGING
      it_fieldcatalog = alv_cat2->alv_field_cat
      it_sort         = alv_sort2->alv_sort
      it_outtab       = rep_tab.

*  SET HANDLER handler->handle_hotspot_click FOR alv_list1.
*  SET HANDLER handler->handle_double_click  FOR alv_list1.
*  SET HANDLER handler->handle_top_of_page FOR alv_list1.

  CALL METHOD cl_gui_cfw=>flush.

  call screen 200.

ENDFORM.                    " show_report
*&---------------------------------------------------------------------*
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0200 OUTPUT.
  SET PF-STATUS 'CONVERT'.
  SET TITLEBAR '100'.

ENDMODULE.                 " STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0200 INPUT.

  CASE ok_code.
    WHEN 'EXIT' OR 'BACK' OR 'CANCEL'.
      LEAVE program.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0200  INPUT
