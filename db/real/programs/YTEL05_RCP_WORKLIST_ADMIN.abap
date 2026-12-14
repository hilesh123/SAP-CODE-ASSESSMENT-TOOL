*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_RCP_WORKLIST_ADMIN
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT YTEL05_rcp_worklist_admin.

TYPE-POOLS: icon.

CONSTANTS:
  gc_status_wl_creation   TYPE cacsrcpwlstatus VALUE '1',
  gc_status_wl_ready      TYPE cacsrcpwlstatus VALUE '2',
  gc_status_wl_processing TYPE cacsrcpwlstatus VALUE '3',
  gc_status_wl_success    TYPE cacsrcpwlstatus VALUE '4',
  gc_status_wl_invalid    TYPE cacsrcpwlstatus VALUE '5',
  gc_status_wl_manually   TYPE cacsrcpwlstatus VALUE '6',
  gc_status_wl_new_try    TYPE cacsrcpwlstatus VALUE '7',
  gc_status_wl_error      TYPE cacsrcpwlstatus VALUE '8',
  gc_status_task_ready    TYPE cacsrcptaskstat VALUE '1',
  gc_status_task_success  TYPE cacsrcptaskstat VALUE '3',
  gc_status_task_error    TYPE cacsrcptaskstat VALUE '5',
  gc_appl                 TYPE cacsappl        VALUE 'YTEL05'.

PARAMETERS:
  pwlid TYPE cacsworklistid NO-DISPLAY.

DATA:
  gv_worklist_id     TYPE cacsworklistid,
  gv_worklist_status TYPE cacsrcpwlstatus,
  gv_chg_user        TYPE cacschusr,
  gv_chg_date        TYPE cacschgdat,
  gv_ok_code_0050    TYPE sy-ucomm,
  gv_ok_code_0300    TYPE sy-ucomm,
  gr_custom          TYPE REF TO cl_gui_custom_container,
  gr_tree            TYPE REF TO cl_gui_alv_tree,
  gt_worklist_disp   TYPE STANDARD TABLE OF YTEL05_s_rcp_wl_disp,
  gt_worklist_info   TYPE STANDARD TABLE OF YTEL05_rcp_wl_in,
  gv_select          TYPE boolean_flg,
  gv_log_handle      TYPE balloghndl,
  gv_no_refresh      TYPE boolean_flg,
  gv_from_case       TYPE boolean_flg,
  gt_expanded_nodes  TYPE lvc_t_nkey,
****
gv_pressed_cb,
BEGIN OF gt_grp_disable OCCURS 0,
  grp,
END OF gt_grp_disable,
gv_frame_title1(80),
gv_frame_title2(80),
gv_frame_title3(80),
gv_frame_title4(80),
gv_cb_1,
gv_cb_2,
gv_cb_3,
gv_cb_4,
gv_alv_prog LIKE sy-repid,                                  "#EC NEEDED
gv_alv_dynnr LIKE sy-dynnr,                                 "#EC NEEDED
gv_action(02),
gr_alv_grid  TYPE REF TO cl_gui_alv_grid,
gr_custom_container TYPE REF TO cl_gui_custom_container,
gt_rech_data TYPE STANDARD TABLE OF cacs_s_domtab,
gs_rech_data TYPE cacs_s_domtab,

BEGIN OF icacs_save_case OCCURS 0.
        INCLUDE STRUCTURE YTEL05_cas.
DATA:   dummy,         " Needed to get an F1-Help on the fields
      END OF icacs_save_case,

      BEGIN OF icacs_buscase OCCURS 0.
        INCLUDE STRUCTURE YTEL05_cas.
DATA:   dummy TYPE i,  " Needed to get an F1-Help on the fields
      END OF icacs_buscase,

      BEGIN OF gt_d OCCURS 0.                               "#EC NEEDED
        INCLUDE STRUCTURE YTEL05_cas.
DATA:   dummy TYPE i,  " Needed to get an F1-Help on the fields
      END OF gt_d,

      BEGIN OF icacs_busobj OCCURS 0.
        INCLUDE STRUCTURE YTEL05_cas.
DATA:   dummy TYPE i,  " Needed to get an F1-Help on the fields
      END OF icacs_busobj.
***

*---------------------------------------------------------------------*
*       CLASS lcl_event_receiver DEFINITION
*---------------------------------------------------------------------*
CLASS lcl_event_receiver DEFINITION.

  PUBLIC SECTION.

    CLASS-METHODS:

    button_click
      FOR EVENT button_click OF cl_gui_alv_grid
        IMPORTING es_row_no,

    on_function_selected
      FOR EVENT function_selected OF cl_gui_toolbar
        IMPORTING fcode,

    on_link_click
      FOR EVENT link_click OF cl_gui_alv_tree
        IMPORTING fieldname,

    on_item_context_menu_request
      FOR EVENT item_context_menu_request OF cl_gui_alv_tree
        IMPORTING menu node_key,

    item_context_menu_select
      FOR EVENT item_context_menu_selected OF cl_gui_alv_tree
        IMPORTING fcode node_key.

  PRIVATE SECTION.

ENDCLASS.                    "lcl_event_receiver DEFINITION
*---------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF SCREEN 0200 AS SUBSCREEN.
SELECTION-SCREEN BEGIN OF BLOCK block01 WITH FRAME TITLE text-005.
SELECT-OPTIONS: wlid    FOR gv_worklist_id,
                wlstat  FOR gv_worklist_status,
                chguser FOR gv_chg_user,
                chgdate FOR gv_chg_date.
SELECTION-SCREEN END OF BLOCK block01.
SELECTION-SCREEN END OF SCREEN 0200.

START-OF-SELECTION.
  CALL SCREEN 0300.

AT USER-COMMAND.
  LEAVE LIST-PROCESSING.

  INCLUDE YTEL05_rcp_worklist_admin_sf01.
  INCLUDE YTEL05_rcp_worklist_admin_ui01.
  INCLUDE YTEL05_rcp_worklist_admin_uf01.
  INCLUDE YTEL05_rcp_worklist_admin_gf01.
  INCLUDE YTEL05_rcp_worklist_admin_so02.
  INCLUDE YTEL05_rcp_worklist_admin_sf02.
  INCLUDE YTEL05_rcp_worklist_admin_ei02.
  INCLUDE YTEL05_rcp_worklist_admin_ef02.
  INCLUDE YTEL05_rcp_worklist_admin_io01.
  INCLUDE YTEL05_rcp_worklist_admin_if01.
  INCLUDE YTEL05_rcp_worklist_admin_cf01.
  INCLUDE YTEL05_rcp_worklist_admin_cf02.
  INCLUDE YTEL05_rcp_worklist_admin_rf01.
  INCLUDE YTEL05_rcp_worklist_admin_bf01.
  INCLUDE YTEL05_rcp_worklist_admin_po01.
  INCLUDE YTEL05_rcp_worklist_admin_sf03.
  INCLUDE YTEL05_rcp_worklist_admin_sf04.
  INCLUDE YTEL05_rcp_worklist_admin_so04.
  INCLUDE YTEL05_rcp_worklist_admin_ei03.
  INCLUDE YTEL05_rcp_worklist_admin_ef03.
  INCLUDE YTEL05_rcp_worklist_admin_ci01.
  INCLUDE YTEL05_rcp_worklist_admin_cf03.
  INCLUDE YTEL05_rcp_worklist_admin_ao01.
  INCLUDE YTEL05_rcp_worklist_admin_af01.
  INCLUDE YTEL05_rcp_worklist_admin_af02.
  INCLUDE YTEL05_rcp_worklist_admin_ci02.
  INCLUDE YTEL05_rcp_worklist_admin_cf04.
  INCLUDE YTEL05_rcp_worklist_admin_gf02.
  INCLUDE YTEL05_rcp_worklist_admin_sf05.
  INCLUDE YTEL05_rcp_worklist_admin_pf01.
  INCLUDE YTEL05_rcp_worklist_admin_sf06.
  INCLUDE YTEL05_rcp_worklist_admin_cf05.
  INCLUDE YTEL05_rcp_worklist_admin_bf02.
  INCLUDE YTEL05_rcp_worklist_admin_af03.
  INCLUDE YTEL05_rcp_worklist_admin_af04.
  INCLUDE YTEL05_rcp_worklist_admin_bf03.
  INCLUDE YTEL05_rcp_worklist_admin_ff01.
  INCLUDE YTEL05_rcp_worklist_admin_sf07.
  INCLUDE YTEL05_rcp_worklist_admin_gf03.
  INCLUDE YTEL05_rcp_worklist_admin_ui02.
  INCLUDE YTEL05_rcp_worklist_admin_df01.
  INCLUDE YTEL05_rcp_worklist_admin_gf04.
  INCLUDE YTEL05_rcp_worklist_admin_df02.
  INCLUDE YTEL05_rcp_worklist_admin_rf02.
  INCLUDE YTEL05_rcp_worklist_admin_wf01.
  INCLUDE YTEL05_rcp_worklist_admin_sf08.
  INCLUDE YTEL05_rcp_worklist_admin_cf06.
  INCLUDE YTEL05_rcp_worklist_admin_nf01.
  INCLUDE YTEL05_rcp_worklist_admin_bf04.
  INCLUDE YTEL05_rcp_worklist_admin_pf02.
  INCLUDE YTEL05_rcp_worklist_admin_cf07.
  INCLUDE YTEL05_rcp_worklist_admin_cf08.
  INCLUDE YTEL05_rcp_worklist_admin_bf05.
  INCLUDE YTEL05_rcp_worklist_admin_sf09.
  INCLUDE YTEL05_rcp_worklist_admin_af05.
  INCLUDE YTEL05_rcp_worklist_admin_co01.
  INCLUDE YTEL05_rcp_worklist_admin_cf09.
  INCLUDE YTEL05_rcp_worklist_admin_gf05.
  INCLUDE YTEL05_rcp_worklist_admin_sf10.
  INCLUDE YTEL05_rcp_worklist_admin_df03.
  INCLUDE YTEL05_rcp_worklist_admin_gf06.
  INCLUDE YTEL05_rcp_worklist_admin_cf10.
  INCLUDE YTEL05_rcp_worklist_admin_rf03.
  INCLUDE YTEL05_rcp_worklist_admin_sf11.
  INCLUDE YTEL05_rcp_worklist_admin_cf11.
  INCLUDE YTEL05_rcp_worklist_admin_cf12.
  INCLUDE YTEL05_rcp_worklist_admin_of01.
  INCLUDE YTEL05_rcp_worklist_admin_cf13.
  INCLUDE YTEL05_rcp_worklist_admin_sf12.
  INCLUDE YTEL05_rcp_worklist_admin_af06.
  INCLUDE YTEL05_rcp_worklist_admin_rf04.
  INCLUDE YTEL05_rcp_worklist_admin_sf13.
  INCLUDE YTEL05_rcp_worklist_admin_jf01.

  INCLUDE YTEL05_rcp_worklist_admin_if02.

  INCLUDE YTEL05_rcp_worklist_admin_so01.
