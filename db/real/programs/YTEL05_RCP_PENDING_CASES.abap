*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_RCP_PENDING_CASES
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT YTEL05_rcp_pending_cases.

TYPE-POOLS: icon.

TABLES: sscrfields.

PARAMETERS:
  pinit TYPE boolean_flg NO-DISPLAY.

CONSTANTS:
  gc_status_case_ready TYPE cacsrcpcasestat VALUE '1',
  gc_appl              TYPE cacsappl        VALUE 'YTEL05'.

DATA:
  gs_cas          TYPE YTEL05_cas,
  gt_cases        TYPE STANDARD TABLE OF YTEL05_cas,
  gv_date         TYPE cacsduedat,
  gv_post_date    type CACSPSTDAT,
  gv_appl         TYPE cacsappl,
  gr_alv_custom   TYPE REF TO cl_gui_custom_container,
  gr_alv_case     TYPE REF TO cl_gui_alv_grid,
  gr_alv_case_res TYPE REF TO cl_gui_alv_grid,
  gv_ok_code_0100 TYPE sy-ucomm,
  gv_init         TYPE boolean_flg,
  gv_init_res     TYPE boolean_flg,
  gv_functxt_01   TYPE smp_dyntxt,
  gv_log_prep     TYPE balloghndl,
  gv_log_proc     TYPE balloghndl,
  gv_execute      TYPE boolean_flg,
  gv_init_var     TYPE boolean_flg,
  gv_first_call   TYPE boolean_flg VALUE 'X'.

FIELD-SYMBOLS:
  <gt_cases_res> TYPE STANDARD TABLE,
  <gs_cases_res> TYPE ANY.

* class definition
CLASS lcl_event_receiver DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      hotspot_click
        FOR EVENT hotspot_click OF cl_gui_alv_grid
          IMPORTING e_column_id es_row_no.
  PRIVATE SECTION.
ENDCLASS.                    "lcl_event_receiver DEFINITION

* selection screen
SELECTION-SCREEN BEGIN OF BLOCK b10 WITH FRAME TITLE text-001.
SELECT-OPTIONS: xbobjty  FOR gs_cas-busobj_type,
                xbobjid  FOR gs_cas-busobj_id,
                xbodate  FOR gv_date,
                xrcasty  FOR gs_cas-rem_buscase_typ,
                xrcasid  FOR gs_cas-rem_buscase_id,
                xpdate   for gv_post_date.
SELECTION-SCREEN END OF BLOCK b10.

* status selector
INCLUDE cacs_status_selection_var.
INCLUDE cacs_status_selection_sel.
INCLUDE cacs_status_selection_sub.
INCLUDE cacs_alv_data.

* processing mode
SELECTION-SCREEN BEGIN OF BLOCK b11 WITH FRAME TITLE text-002.
PARAMETERS:
  xtool TYPE cacsrcplostool,
  xinit TYPE cacsrcpmode AS CHECKBOX USER-COMMAND mode MODIF ID gr1,
  xprep TYPE cacsrcpmode AS CHECKBOX USER-COMMAND mode MODIF ID gr1,
  xproc TYPE cacsrcpmode AS CHECKBOX USER-COMMAND mode MODIF ID gr1.
SELECTION-SCREEN END OF BLOCK b11.

SELECTION-SCREEN BEGIN OF BLOCK b12 WITH FRAME TITLE text-011.
PARAMETERS: xman  TYPE cacsrcpproc AS CHECKBOX DEFAULT ' '.
SELECTION-SCREEN END OF BLOCK b12.

************************************************************************
* INITIALIZATION
************************************************************************
INITIALIZATION.
  gv_functxt_01-icon_id   = icon_execute_object.
  gv_functxt_01-quickinfo = text-004.
  sscrfields-functxt_01   = gv_functxt_01.

  PERFORM data_input_select_preset
          USING statusclass_case
                statustype_1.

  PERFORM eventtab_build
          USING gt_events[].

  PERFORM variant_init.

************************************************************************
* AT SELECTION-SCREEN OUTPUT
************************************************************************
AT SELECTION-SCREEN OUTPUT.
  PERFORM data_input_screen.

  IF gv_first_call = 'X'.
    IF pinit = 'X'.
      xinit = 'X'.
      gv_init_var = 'X'.
      LOOP AT SCREEN.
        IF screen-group1 = 'GR1'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDLOOP.
    ENDIF.
    CLEAR gv_first_call.
  ELSE.
    IF pinit = 'X' AND gv_init_var = 'X'.
      LOOP AT SCREEN.
        IF screen-group1 = 'GR1'.
          screen-active = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDIF.

************************************************************************
* AT SELECTION-SCREEN
************************************************************************
AT SELECTION-SCREEN.
* no job processing without sudden start
  IF sy-ucomm = 'SJOB' AND xman = ' '.
    MESSAGE e076(cacsrcp).
  ENDIF.

  PERFORM change_datainput.

  CASE sscrfields-ucomm.
    WHEN 'MODE'.
* fill fields
      IF xprep = 'X'.
        xinit = 'X'.
      ELSEIF xproc = 'X'.
        xinit = 'X'.
        xprep = 'X'.
      ENDIF.
    WHEN 'ONLI'.
* tool is obligatory
      IF xtool IS INITIAL.
        MESSAGE e078(cacsrcp).
      ENDIF.

* check processing mode
      IF xinit IS INITIAL AND
         xprep IS INITIAL AND
         xproc IS INITIAL.
        MESSAGE e077(cacsrcp).
      ENDIF.
  ENDCASE.


************************************************************************
* START-OF-SELECTION
************************************************************************
START-OF-SELECTION.

  PERFORM get_selected_status
          TABLES gt_selected_status.

  PERFORM read_data
          TABLES gt_cases.

* show selected cases if xman = ''
  PERFORM show_sel_cases
          TABLES gt_cases.


************************************************************************
* AT SELECTION-SCREEN ON HELP-REQUEST
************************************************************************
AT SELECTION-SCREEN ON HELP-REQUEST FOR xbodate.
  PERFORM f1_for_busobj_versdate.

  INCLUDE YTEL05_rcp_pending_cases_evf01.
  INCLUDE YTEL05_rcp_pending_cases_vaf01.
  INCLUDE YTEL05_rcp_pending_cases_ref01.
  INCLUDE YTEL05_rcp_pending_cases_shf01.
  INCLUDE YTEL05_rcp_pending_cases_adf01.
  INCLUDE YTEL05_rcp_pending_cases_f1f01.
  INCLUDE YTEL05_rcp_pending_cases_gef01.
  INCLUDE YTEL05_rcp_pending_cases_sto01.
  INCLUDE YTEL05_rcp_pending_cases_sef01.
  INCLUDE YTEL05_rcp_pending_cases_usi01.
  INCLUDE YTEL05_rcp_pending_cases_usf01.
  INCLUDE YTEL05_rcp_pending_cases_ino01.
  INCLUDE YTEL05_rcp_pending_cases_inf01.
  INCLUDE YTEL05_rcp_pending_cases_crf01.
  INCLUDE YTEL05_rcp_pending_cases_sef02.
  INCLUDE YTEL05_rcp_pending_cases_ref02.
  INCLUDE YTEL05_rcp_pending_cases_def01.
  INCLUDE YTEL05_rcp_pending_cases_exf01.
  INCLUDE YTEL05_rcp_pending_cases_chf01.
  INCLUDE YTEL05_rcp_pending_cases_prf01.
  INCLUDE YTEL05_rcp_pending_cases_fif01.
  INCLUDE YTEL05_rcp_pending_cases_frf01.
  INCLUDE YTEL05_rcp_pending_cases_hof01.
  INCLUDE YTEL05_rcp_pending_cases_naf01.
  INCLUDE YTEL05_rcp_pending_cases_naf02.
  INCLUDE YTEL05_rcp_pending_cases_auf01.
  INCLUDE YTEL05_rcp_pending_cases_exi01.
  INCLUDE YTEL05_rcp_pending_cases_exf02.
  INCLUDE YTEL05_rcp_pending_cases_shf02.

INCLUDE YTEL05_RCP_PENDING_CASES_GEF02.
