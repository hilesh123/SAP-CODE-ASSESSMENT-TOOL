*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YCRM01_MRU       /SAP Note 669137                           *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YCRM01_mru                      .

TABLES: YCRM01_cas,
        cacs_s_mru.

DATA:
*gv_appl type cacsappl,
       gv_function_name(50),
       lt_status LIKE cacs_s_status OCCURS 0 WITH HEADER LINE,
       lv_begin_timestamp TYPE timestamp,
       lv_char_timestamp(15),
       lv_knw_date TYPE cacsknowdat,"LIKE YCRM01_cas-knw_date,
       lv_knw_time TYPE cacsknowtim, "LIKE YCRM01_cas-knw_time,
       gv_adate TYPE cacsknowdat, "LIKE YCRM01_cas-knw_date,
       gv_atime TYPE cacsknowtim. "LIKE YCRM01_cas-knw_time.

INCLUDE cacs_status_selection_var.   "CACS: Constants and Variables

INCLUDE cacs_status_selection_sel.   "CACS: common data-input parameters

SELECTION-SCREEN BEGIN OF BLOCK 998 WITH FRAME TITLE lv_t1.
PARAMETER gv_appl TYPE cacsappl MODIF ID 900.
SELECT-OPTIONS gt_runid FOR YCRM01_cas-ext_run_id.
SELECT-OPTIONS gt_type FOR YCRM01_cas-busobj_type.
SELECT-OPTIONS gt_id FOR YCRM01_cas-busobj_id.
SELECTION-SCREEN END OF BLOCK 998.

SELECTION-SCREEN BEGIN OF BLOCK 2 WITH FRAME TITLE lv_t2.
PARAMETERS: gv_cont  LIKE cacs_s_mru-flg_continue RADIOBUTTON GROUP a ,
            gv_compl LIKE cacs_s_mru-flg_complete RADIOBUTTON GROUP a.
SELECTION-SCREEN END OF BLOCK 2.

SELECTION-SCREEN BEGIN OF BLOCK 3 WITH FRAME TITLE lv_t3.
PARAMETERS: gv_tl LIKE cacs_s_mru-flg_testrun AS CHECKBOX MODIF ID 900,
            gv_mes LIKE cacs_s_mru-flg_message AS CHECKBOX ,
            gv_dur LIKE cacs_s_mru-duration,
            gv_ident(14) NO-DISPLAY.
SELECTION-SCREEN END OF BLOCK 3.

SELECTION-SCREEN BEGIN OF BLOCK 4 WITH FRAME TITLE lv_t4.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(40) text-601 FOR FIELD gv_rb1.
PARAMETER gv_rb1 TYPE c RADIOBUTTON GROUP butt DEFAULT 'X'.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(40) text-600 FOR FIELD gv_rb2.
PARAMETER gv_rb2 TYPE c RADIOBUTTON GROUP butt.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(40) text-602 FOR FIELD gv_rb3.
PARAMETER gv_rb3 TYPE c RADIOBUTTON GROUP butt.
PARAMETER gv_ndate type CACSKNOWDAT."LIKE YCRM01_cas-knw_date.
PARAMETER gv_ntime type CACSKNOWTIM."LIKE YCRM01_cas-knw_time.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK 4.

SELECTION-SCREEN PUSHBUTTON /1(30) gv_but USER-COMMAND pb.

*----- Event INITIALIZATION --------------------------------------------
INITIALIZATION.

  GET TIME STAMP FIELD lv_begin_timestamp.
  lv_char_timestamp = lv_begin_timestamp.

  gv_adate = gv_ndate    =  lv_char_timestamp(8).
  gv_atime = gv_ntime    =  lv_char_timestamp+8.

  lv_t1  = text-001.
  lv_t2  = text-002.
  lv_t3  = text-003.
  lv_t4  = text-005.
  gv_but = text-004.

* Set call mode
  SET PARAMETER ID 'CACSCASCALL' FIELD 'CACSMD502'.

  PERFORM data_input_select_preset USING statusclass_case
                                         statustype_1.

*----- Event AT SELECTION-SCREEN----------------------------------------
AT SELECTION-SCREEN.
  PERFORM change_datainput.            "CACS (example)

  IF sy-ucomm = 'PB'.
    CALL FUNCTION 'CACS_SHOW_MASSLOG'
      EXPORTING
        i_flg_mn = 'X'
        i_ident  = gv_ident.
    CLEAR sy-ucomm.
  ELSEIF sy-ucomm = 'ONLI' OR sy-ucomm = 'CRET'.

    IF gv_dur IS INITIAL.
      MESSAGE e000(cacsib_mru).
    ELSE.

      CLEAR lt_status.
      REFRESH lt_status.

      PERFORM get_selected_status TABLES gt_selected_status.

      LOOP AT gt_selected_status.
        MOVE-CORRESPONDING gt_selected_status TO lt_status.
        APPEND lt_status.
      ENDLOOP.

      CONCATENATE gv_appl '_MRU_CALL_ITF' INTO gv_function_name.

*     check if knw_date and knw_time should be set
      IF gv_rb1 = true.
        CLEAR: lv_knw_date,
               lv_knw_time.
      ELSEIF gv_rb2 = true.
        lv_knw_date = gv_adate.
        lv_knw_time = gv_atime.
      ELSEIF gv_rb3 = true.
        lv_knw_date = gv_ndate.
        lv_knw_time = gv_ntime.
      ENDIF.

*     Use the following statement to navigate
      IF 1 = 2.
        CALL FUNCTION 'YCRM01_MRU_CALL_ITF'
          EXPORTING
            i_duration     = gv_dur
            i_flg_message  = gv_mes
            i_flg_complete = gv_compl
          TABLES
            i_status       = lt_status.
      ENDIF.

      CALL FUNCTION gv_function_name
        EXPORTING
          i_duration      = gv_dur
          i_flg_message   = gv_mes
          i_flg_complete  = gv_compl
          i_knw_date      = lv_knw_date
          i_knw_time      = lv_knw_time
        IMPORTING
          e_ident         = gv_ident
        TABLES
          i_status        = lt_status
          i_ranges_run_id = gt_runid
          i_ranges_type   = gt_type
          i_ranges_id     = gt_id.

    ENDIF.
  ENDIF.


* PBO of the selection screen
AT SELECTION-SCREEN OUTPUT.

* Get or Set the actual Application
  CALL FUNCTION 'CACS_DETERMINE_CURRENT_APPL'
    IMPORTING
      e_appl  = gv_appl
    EXCEPTIONS
      no_appl = 1
      OTHERS  = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

* Has user Authority ?
  CALL FUNCTION 'CACS_CHECK_QUAL_AUTH'
       EXPORTING
            i_application = gv_appl
            i_object      = 'E_CACS_MAS'
*         I_ACTVT       = '*'
      EXCEPTIONS
           no_authority  = 1
           OTHERS        = 2
            .
  IF sy-subrc <> 0.
    MESSAGE a002(cacsib_mru) WITH gv_appl.
  ENDIF.

  PERFORM data_input_select_preset USING statusclass_case
                                         statustype_1.
  PERFORM data_input_screen.

* Disable Testrun checkbox in this version
  LOOP AT SCREEN.
    IF screen-group1 = '900'.
      screen-input = '0'.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

* Disable Button if no reupdate was processed
  LOOP AT SCREEN.
    IF gv_ident IS INITIAL AND screen-name = 'GV_BUT'.
      screen-input = '0'.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

  INCLUDE cacs_status_selection_sub.   "Encapsulated access/example
