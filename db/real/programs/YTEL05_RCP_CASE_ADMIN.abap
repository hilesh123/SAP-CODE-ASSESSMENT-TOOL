*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_RCP_CASE_ADMIN
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT YTEL05_rcp_case_admin.

CONSTANTS:
  gc_alv_custom          TYPE scrfgtyp        VALUE 'CUSTOM1',
  gc_status_case_ready   TYPE cacsrcpcasestat VALUE '1',
  gc_status_case_success TYPE cacsrcpcasestat VALUE '3',
  gc_status_case_error   TYPE cacsrcpcasestat VALUE '4',
  gc_appl                TYPE cacsappl        VALUE 'YTEL05'.

DATA:
  gr_alv_custom     TYPE REF TO cl_gui_custom_container,
  gr_alv_case       TYPE REF TO cl_gui_alv_grid,
  gt_rcp_cases_disp TYPE STANDARD TABLE OF YTEL05_s_rcp_case_disp,
  gv_worklist_id    TYPE cacsworklistid,
  gv_status         TYPE cacsrcpcasestat,
  gv_chg_user       TYPE cacschusr,
  gv_chg_date       TYPE cacschgdat,
  gv_tool           TYPE cacsrcplostool,
  gv_ok_code_0050   TYPE sy-ucomm,
  gv_ok_code_0300   TYPE sy-ucomm,
  gv_init           TYPE boolean_flg,
  gv_log_handle     TYPE balloghndl,
  gt_selected_rows  TYPE lvc_t_roid,
  gv_refresh        TYPE boolean_flg,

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

*      BEGIN OF gt_d OCCURS 0.
*        INCLUDE STRUCTURE YTEL05_cas.
*DATA:   dummy TYPE i,  " Needed to get an F1-Help on the fields
*      END OF gt_d,

      BEGIN OF icacs_busobj OCCURS 0.
        INCLUDE STRUCTURE YTEL05_cas.
DATA:   dummy TYPE i,  " Needed to get an F1-Help on the fields
      END OF icacs_busobj.
***

* class defintion
CLASS lcl_event_receiver DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      button_click
        FOR EVENT button_click OF cl_gui_alv_grid
          IMPORTING es_row_no,
      hotspot_click
        FOR EVENT hotspot_click OF cl_gui_alv_grid
          IMPORTING e_column_id es_row_no.
  PRIVATE SECTION.
ENDCLASS.                    "lcl_event_receiver DEFINITION


SELECTION-SCREEN BEGIN OF SCREEN 0200 AS SUBSCREEN.
SELECTION-SCREEN BEGIN OF BLOCK block01 WITH FRAME TITLE text-005.
SELECT-OPTIONS: wlid     FOR gv_worklist_id,
                casestat FOR gv_status,
                tool     FOR gv_tool,
                chguser  FOR gv_chg_user,
                chgdate  FOR gv_chg_date.
SELECTION-SCREEN END OF BLOCK block01.
SELECTION-SCREEN END OF SCREEN 0200.


START-OF-SELECTION.
  CALL SCREEN 0300.

  INCLUDE YTEL05_rcp_case_admin_statuo01.
  INCLUDE YTEL05_rcp_case_admin_set_sf01.
  INCLUDE YTEL05_rcp_case_admin_user_i01.
  INCLUDE YTEL05_rcp_case_admin_exit_i01.
  INCLUDE YTEL05_rcp_case_admin_exit_f01.
  INCLUDE YTEL05_rcp_case_admin_pbo_0o01.
  INCLUDE YTEL05_rcp_case_admin_pbo_0f01.
  INCLUDE YTEL05_rcp_case_admin_set_ff01.
  INCLUDE YTEL05_rcp_case_admin_set_if01.
  INCLUDE YTEL05_rcp_case_admin_statuo02.
  INCLUDE YTEL05_rcp_case_admin_set_sf03.
  INCLUDE YTEL05_rcp_case_admin_init_o01.
  INCLUDE YTEL05_rcp_case_admin_init_f01.
  INCLUDE YTEL05_rcp_case_admin_creatf01.
  INCLUDE YTEL05_rcp_case_admin_creatf02.
  INCLUDE YTEL05_rcp_case_admin_set_tf01.
  INCLUDE YTEL05_rcp_case_admin_get_cf01.
  INCLUDE YTEL05_rcp_case_admin_buildf01.
  INCLUDE YTEL05_rcp_case_admin_buildf02.
  INCLUDE YTEL05_rcp_case_admin_get_cf02.
  INCLUDE YTEL05_rcp_case_admin_buttof01.
  INCLUDE YTEL05_rcp_case_admin_call_f01.
  INCLUDE YTEL05_rcp_case_admin_checki01.
  INCLUDE YTEL05_rcp_case_admin_checkf01.
  INCLUDE YTEL05_rcp_case_admin_refref01.
  INCLUDE YTEL05_rcp_case_admin_user_i02.
  INCLUDE YTEL05_rcp_case_admin_user_f01.
  INCLUDE YTEL05_rcp_case_admin_exit_i02.
  INCLUDE YTEL05_rcp_case_admin_exit_f02.
  INCLUDE YTEL05_rcp_case_admin_deletf01.
  INCLUDE YTEL05_rcp_case_admin_startf01.
  INCLUDE YTEL05_rcp_case_admin_get_sf01.
  INCLUDE YTEL05_rcp_case_admin_changf01.
  INCLUDE YTEL05_rcp_case_admin_show_f01.
  INCLUDE YTEL05_rcp_case_admin_alv_go01.
  INCLUDE YTEL05_rcp_case_admin_alv_gf01.
  INCLUDE YTEL05_rcp_case_admin_alv_gf02.
  INCLUDE YTEL05_rcp_case_admin_free_f01.
  INCLUDE YTEL05_rcp_case_admin_on_itf01.
  INCLUDE YTEL05_rcp_case_admin_navigf01.
  INCLUDE YTEL05_rcp_case_admin_navigf02.
  INCLUDE YTEL05_rcp_case_admin_regisf01.
  INCLUDE YTEL05_rcp_case_admin_set_ff02.
  INCLUDE YTEL05_rcp_case_admin_get_uf01.
  INCLUDE YTEL05_rcp_case_admin_selecf01.
  INCLUDE YTEL05_rcp_case_admin_user_f02.
  INCLUDE YTEL05_rcp_case_admin_convef01.
  INCLUDE YTEL05_rcp_case_admin_new_cf01.
  INCLUDE YTEL05_rcp_case_admin_authof01.
  INCLUDE YTEL05_rcp_case_admin_get_af01.

  INCLUDE YTEL05_rcp_case_admin_get_cf03.

INCLUDE YTEL05_RCP_CASE_ADMIN_SHOW_F02.
