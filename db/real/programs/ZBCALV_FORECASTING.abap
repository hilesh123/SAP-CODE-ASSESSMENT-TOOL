*&---------------------------------------------------------------------*
*& Report  Forecasting Report                                          *
*&                                                                     *
*&---------------------------------------------------------------------*
*&
**&
*
*&---------------------------------------------------------------------*
report  zbcalv_forecasting
          MESSAGE-ID 5a.

TABLES: PRPS,
        CSLA,
        PROJ,
        PRHI,
        ZBILL_RATE,
        zforecast,
*        zbill_hrs,
        KONV,
        AFRU,
        AFVV,
        AFVC,
        SETLEAF,
        AD01C_MATA,
        AD01C_MAT,
        VBAP,
        VBKD,
        coep.

class cl_gui_column_tree definition load.
class cl_gui_cfw definition load.

data tree1      type ref to cl_gui_alv_tree.
data mr_toolbar type ref to cl_gui_toolbar.

data: wa_prhi    type zforecast,
      t_prhi     type zforecast occurs 0 with header line,
      t_prhi_new type zforecast occurs 0.

include <icon>.
include Zbcalv_toolbar_event_receiver.
include Zbcalv_tree_event_receiver.

data: toolbar_event_receiver type ref to lcl_toolbar_event_receiver.

data: gt_fieldcatalog type lvc_t_fcat,
      ok_code         like sy-ucomm,
      w_ffprf         like zbill_rate-ffprf,
      w_proj          like proj-pspid,
      w_lines         type i.

DATA: BEGIN OF T_SETS OCCURS 0,
          VKSTA    LIKE CSLA-VKSTA,
          SETNAME  LIKE SETLEAF-SETNAME,
          LINENR   LIKE AD01C_MATA-LINENR,
          INV_MAT  LIKE AD01C_MAT-INV_MAT,
      END OF T_SETS.

DATA: BEGIN OF T_BILL OCCURS 0,
       VBELN      LIKE ZBILL_RATE-VBELN,
       POSNR      LIKE ZBILL_RATE-POSNR,
       KNUMV      LIKE ZBILL_RATE-KNUMV,
       MATWA      LIKE ZBILL_RATE-MATWA,
       KBETR1     LIKE KONV-KBETR,
       KBETR2     LIKE KONV-KBETR,
       KBETR3     LIKE KONV-KBETR,
       KBETR4     LIKE KONV-KBETR,
       KBETR5     LIKE KONV-KBETR,
       value1     type P decimals 2,
       value2     type P decimals 2,
       FFPRF      LIKE VBKD-FFPRF,
       VKSTA      LIKE CSLA-VKSTA,
       Pspnr      like ZBILL_RATE-Pspnr,
       netwr      like zbill_rate-netwr,
       kschl      like KONV-KSCHL,
      END OF T_BILL.

* Selection screen and parameter declaration

SELECTION-SCREEN BEGIN OF BLOCK BL1 WITH FRAME TITLE TEXT-BL1.

PARAMETERS: P_PSPHI LIKE PRPS-PSPHI,
            P_PSPNR LIKE PRPS-PSPNR DEFAULT '00001631'.

SELECTION-SCREEN SKIP 1.

PARAMETERS: P_kokrs like RKB1X-kokrs DEFAULT '2000'.

SELECTION-SCREEN SKIP 2.

SELECTION-SCREEN COMMENT  10(20) TEXT-001.

PARAMETERS:
    RA_STAND RADIOBUTTON GROUP OPT1 DEFAULT 'X',
    RA_BILL  RADIOBUTTON GROUP OPT1,
    RA_PLAN  RADIOBUTTON GROUP OPT1.

SELECTION-SCREEN SKIP 2.

SELECTION-SCREEN COMMENT  10(20) TEXT-002.

PARAMETERS:
    RB_STAND RADIOBUTTON GROUP OPT2,
    RB_BILL  RADIOBUTTON GROUP OPT2 DEFAULT 'X',
    RB_PLAN  RADIOBUTTON GROUP OPT2.

SELECTION-SCREEN SKIP 2.

PARAMETERS:
   P_DEBUG AS CHECKBOX DEFAULT '',
   P_EXP   AS CHECKBOX DEFAULT 'X'.

SELECTION-SCREEN END OF BLOCK BL1.


************************
* AT SELECTION-SCREEN.
************************
AT SELECTION-SCREEN.

  IF ( RA_STAND = 'X' AND RB_STAND = 'X' ) OR
     ( RA_BILL  = 'X' AND RB_BILL  = 'X' ) OR
     ( RA_PLAN  = 'X' AND RB_PLAN  = 'X' ).

    SET CURSOR FIELD 'RB_STAND'.
    MESSAGE E398(00) WITH 'Please choose different versions'.

  ENDIF.


start-of-selection.

* get project data
   perform get_wbs_data.

* get the budget data
  perform get_budget_data.

* get actual expenses
  perform get_expenses.

* get activity and hours
   PERFORM GET_ACTIVITY_HRS.

* get billing information
   PERFORM GET_BILLING_DOCUMENTS.

* CALCULATE REVENUE, ETC.
  PERFORM CALCULATE_REVENUE.

* Get remaining buget data - actuals, estimate, commitments
  perform get_actuals.


end-of-selection.

* update percentage for main categories
  perform calculate_percentage.

  check p_debug is initial.

  describe table t_prhi lines w_lines.
  check not w_lines is initial.

  call screen 100.

*&---------------------------------------------------------------------*
*&      Module  PBO  OUTPUT
*&---------------------------------------------------------------------*
*       process before output
*----------------------------------------------------------------------*
module pbo output.

  set pf-status 'MAIN100'.

  if tree1 is initial.
    perform init_tree.
  endif.

  call method cl_gui_cfw=>flush.

endmodule.                             " PBO  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  PAI  INPUT
*&---------------------------------------------------------------------*
*       process after input
*----------------------------------------------------------------------*
module pai input.

  case ok_code.
    when 'EXIT' or 'BACK' or 'CANC'.
      perform exit_program.

    when others.
      call method cl_gui_cfw=>dispatch.
  endcase.

  clear ok_code.
  call method cl_gui_cfw=>flush.

endmodule.                             " PAI  INPUT

*&---------------------------------------------------------------------*
*&      Form  build_fieldcatalog
*&---------------------------------------------------------------------*
*       build fieldcatalog for structure sflight
*----------------------------------------------------------------------*
form build_fieldcatalog.

  data: ls_fieldcatalog type lvc_s_fcat.

* get fieldcatalog
  call function 'LVC_FIELDCATALOG_MERGE'
       exporting
            i_structure_name = 'zforecast'
       changing
            ct_fieldcat      = gt_fieldcatalog.

* change and/or modify field catalog
  loop at gt_fieldcatalog into ls_fieldcatalog.
    case ls_fieldcatalog-fieldname.
      when 'VERSION1'.
         IF RA_STAND = 'X'.
           ls_fieldcatalog-coltext = 'Revenue-StdRt'.
           ls_fieldcatalog-tooltip = 'Version 1'.
         elseif RA_BILL = 'X'.
            ls_fieldcatalog-coltext = 'Revenue-CntctRt'.
            ls_fieldcatalog-tooltip = 'Version 1'.
         elseif RA_PLAN = 'X'.
            ls_fieldcatalog-coltext = 'Original Rev'.
            ls_fieldcatalog-tooltip = 'Version 1'.
         endif.

         ls_fieldcatalog-do_sum  = 'X'.

      when 'VERSION2'.
         IF RB_STAND = 'X'.
           ls_fieldcatalog-coltext = 'Revenue-StdRt'.
           ls_fieldcatalog-tooltip = 'Version 2'.
         elseif RB_BILL = 'X'.
            ls_fieldcatalog-coltext = 'Revenue-CntctRt'.
            ls_fieldcatalog-tooltip = 'Version 2'.
         elseif RB_PLAN = 'X'.
            ls_fieldcatalog-coltext = 'Original Rev'.
            ls_fieldcatalog-tooltip = 'Version 2'.
         endif.

         ls_fieldcatalog-do_sum  = 'X'.

      when 'WTGBTR'.
        ls_fieldcatalog-coltext = 'Act Rev to Date'.
        ls_fieldcatalog-tooltip = 'Act Rev to Date'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'UNBILLED_REVENUE'.
        ls_fieldcatalog-coltext = 'Unbilled Revenue'.
        ls_fieldcatalog-tooltip = 'Unbilled Revenue'.
        ls_fieldcatalog-do_sum  = 'X'.

        if RA_PLAN <> 'X' and RB_PLAN <> 'X'.
          ls_fieldcatalog-no_out = 'X'.
          ls_fieldcatalog-key    = ''.
        endif.

      when 'BUDGETED'.
        ls_fieldcatalog-coltext = 'Budgtd Cost'.
        ls_fieldcatalog-tooltip = 'Total Budget'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'ACTUAL'.
        ls_fieldcatalog-coltext = 'Act Cost to Date'.
        ls_fieldcatalog-tooltip = 'Actual'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'COMMITMENTS'.
        ls_fieldcatalog-coltext = 'Commitment'.
        ls_fieldcatalog-tooltip = 'Commitment'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'ESTIMATE'.
        ls_fieldcatalog-coltext = 'Est to Compl'.
        ls_fieldcatalog-tooltip = 'Estimate to Completion'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'COMPLETION'.
        ls_fieldcatalog-coltext = 'Est at Compl'.
        ls_fieldcatalog-tooltip = 'Estimate @ Completion'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'MARGIN1'.
         IF RA_STAND = 'X'.
           ls_fieldcatalog-coltext = 'StdRt Margin'.
         elseif RA_BILL = 'X'.
            ls_fieldcatalog-coltext = 'CntrtRt Margin'.
         elseif RA_PLAN = 'X'.
            ls_fieldcatalog-coltext = 'Original Margin'.
         endif.
        ls_fieldcatalog-tooltip = 'Contribution Margin 1'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'MARGIN_PCT1'.
         IF RA_STAND = 'X'.
           ls_fieldcatalog-coltext = 'Std %'.
         elseif RA_BILL = 'X'.
            ls_fieldcatalog-coltext = 'CntrtRt %'.
         elseif RA_PLAN = 'X'.
            ls_fieldcatalog-coltext = 'Original Margin %'.
         endif.
        ls_fieldcatalog-tooltip = 'Margin Pct 1'.

      when 'MARGIN2'.
         IF RB_STAND = 'X'.
           ls_fieldcatalog-coltext = 'StdRt Margin'.
         elseif RB_BILL = 'X'.
            ls_fieldcatalog-coltext = 'CntrtRt Margin'.
         elseif RB_PLAN = 'X'.
            ls_fieldcatalog-coltext = 'Original Margin'.
         endif.

        ls_fieldcatalog-tooltip = 'Contribution Margin 2'.
        ls_fieldcatalog-do_sum  = 'X'.

      when 'MARGIN_PCT2'.
         IF RB_STAND = 'X'.
           ls_fieldcatalog-coltext = 'Std %'.
         elseif RB_BILL = 'X'.
            ls_fieldcatalog-coltext = 'CntrtRt %'.
         elseif RB_PLAN = 'X'.
            ls_fieldcatalog-coltext = 'Original Margin %'.
         endif.

        ls_fieldcatalog-tooltip = 'Margin Pct 2'.

      when 'STUFE' or 'UP' or   'DOWN' or 'PSPNR'  or 'PSPHI'   or
           'LEFT_NODE' or 'RIGHT_NODE' or 'FFPRF'  or 'POSNR'   or
           'VBELN'     or 'INV_MAT'    or 'LINENR' or 'SETNAME' or
           'VKSTA'     or 'POST1'      or 'TOTAL'  or
           'AUFPL'     or 'APLZL'      or 'LARNT'  or 'ISMNW'   or
           'OFMNW'     or 'ARBEI'      or 'STANDARD_REVENUE'    or
           'CONTRACT_REVENUE'          or 'ORIGINAL_REVENUE'.

        ls_fieldcatalog-no_out = 'X'.
        ls_fieldcatalog-key    = ''.
    endcase.
    ls_fieldcatalog-no_zero  = 'X'.
    modify gt_fieldcatalog from ls_fieldcatalog.
  endloop.
endform.                               " build_fieldcatalog

*&---------------------------------------------------------------------*
*&      Form  build_hierarchy_header
*&---------------------------------------------------------------------*
*       build hierarchy-header-information
*----------------------------------------------------------------------*
*      -->P_L_HIERARCHY_HEADER  strucxture for hierarchy-header
*----------------------------------------------------------------------*
form build_hierarchy_header changing
                               p_hierarchy_header type treev_hhdr.

  p_hierarchy_header-heading = 'Project Hierarchy'.         "#EC NOTEXT
  p_hierarchy_header-tooltip =
                         'Project Hierarchy'. "#EC NOTEXT
  p_hierarchy_header-width = 30.
  p_hierarchy_header-width_pix = ''.

endform.                               " build_hierarchy_header

*&---------------------------------------------------------------------*
*&      Form  exit_program
*&---------------------------------------------------------------------*
*       free object and leave program
*----------------------------------------------------------------------*
form exit_program.

  call method tree1->free.
  leave program.

endform.                               " exit_program

*&---------------------------------------------------------------------*
*&      Form  build_header
*&---------------------------------------------------------------------*
*       build table for html_header
*----------------------------------------------------------------------*
form build_comment using
      pt_list_commentary type slis_t_listheader
      p_logo             type sdydo_value.

  data: ls_line type slis_listheader.
*
* LIST HEADING LINE: TYPE H
  clear ls_line.

  ls_line-typ  = 'H'.
  ls_line-info = 'Forecasting Margins Report'.
  append ls_line to pt_list_commentary.

* STATUS LINE: TYPE S
  clear ls_line.
  ls_line-typ  = 'S'.
  ls_line-key  = '    Executed By:'.
  ls_line-info = sy-uname.
  append ls_line to pt_list_commentary.

  ls_line-key  = 'Date Executed:'.
  write sy-datum to ls_line-info.
  append ls_line to pt_list_commentary.

** ACTION LINE: TYPE A
*  clear ls_line.
*  ls_line-typ  = 'A'.
*  ls_line-info = 'Action Line: Info'.
*  append ls_line to pt_list_commentary.

  p_logo = 'ENJOYSAP_LOGO'.
endform.

*&---------------------------------------------------------------------*
*&      Form  create_hierarchy
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form create_hierarchy.

* add data to tree
 data: l_last_key  type lvc_nkey,
       l_level_key type lvc_nkey.

 data: begin of t_node occurs 0,
            pspnr  like zforecast-pspnr,
            nodeid type lvc_nkey,
       end of t_node.

  loop at t_prhi into wa_prhi.

     read table t_node with key pspnr = wa_prhi-up.

     if not sy-subrc is initial.
         perform add_level1_line using    wa_prhi
                                          ''
                                 changing l_level_key.
         l_last_key = l_level_key.
     else.
         perform add_level2_line using    wa_prhi
                                          t_node-nodeid
                                 changing l_level_key.
         l_last_key = l_level_key.
     endif.

    move wa_prhi-pspnr to t_node-pspnr.
    move l_last_key    to t_node-nodeid.
    append t_node.

  endloop.


* calculate totals
  call method tree1->update_calculations.

* this method must be called to send the data to the frontend
  call method tree1->frontend_update.

endform.                               " create_hierarchy

*&---------------------------------------------------------------------*
*&      Form  register_events
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form register_events.
* define the events which will be passed to the backend
  data: lt_events type cntl_simple_events,
        l_event type cntl_simple_event.

* define the events which will be passed to the backend
  l_event-eventid = cl_gui_column_tree=>eventid_expand_no_children.
  append l_event to lt_events.
  l_event-eventid = cl_gui_column_tree=>eventid_checkbox_change.
  append l_event to lt_events.
  l_event-eventid = cl_gui_column_tree=>eventid_header_context_men_req.
  append l_event to lt_events.
  l_event-eventid = cl_gui_column_tree=>eventid_node_context_menu_req.
  append l_event to lt_events.
  l_event-eventid = cl_gui_column_tree=>eventid_item_context_menu_req.
  append l_event to lt_events.
  l_event-eventid = cl_gui_column_tree=>eventid_header_click.
  append L_EVENT to lt_events.
  l_event-eventid = cl_gui_column_tree=>eventid_item_keypress.
  append L_EVENT to lt_events.

  call method tree1->set_registered_events
    exporting
      events = lt_events
    exceptions
      cntl_error                = 1
      cntl_system_error         = 2
      illegal_event_combination = 3.
  if sy-subrc <> 0.
    message x208(00) with 'ERROR'.                       "#EC NOTEXT
  endif.



* set Handler
  data: l_event_receiver type ref to lcl_tree_event_receiver.
  create object l_event_receiver.
  set handler l_event_receiver->handle_node_ctmenu_request
                                                        for tree1.
  set handler l_event_receiver->handle_node_ctmenu_selected
                                                        for tree1.
  set handler l_event_receiver->handle_item_ctmenu_request
                                                        for tree1.
  set handler l_event_receiver->handle_item_ctmenu_selected
                                                        for tree1.
endform.                               " register_events
*&---------------------------------------------------------------------*
*&      Form  change_toolbar
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form change_toolbar.

* get toolbar control
  call method tree1->get_toolbar_object
          importing
              er_toolbar = mr_toolbar.

  check not mr_toolbar is initial.

* add seperator to toolbar
  call method mr_toolbar->add_button
          exporting
              fcode     = ''
              icon      = ''
              butn_type = cntb_btype_sep
              text      = ''
              quickinfo = 'This is a Seperator'.

* add Standard Button to toolbar (for Delete Subtree)
  call method mr_toolbar->add_button
          exporting
              fcode     = 'DELETE'
              icon      = '@18@'
              butn_type = cntb_btype_button
              text      = ''
              quickinfo = 'Delete subtree'.              "#EC NOTEXT

* add Dropdown Button to toolbar (for Insert Line)
  call method mr_toolbar->add_button
          exporting
              fcode     = 'INSERT_LC'
              icon      = '@17@'
              butn_type = cntb_btype_dropdown
              text      = ''
              quickinfo = 'Insert Line'.           "#EC NOTEXT

* set event-handler for toolbar-control
  create object toolbar_event_receiver.
  set handler toolbar_event_receiver->on_function_selected
                                                      for mr_toolbar.
  set handler toolbar_event_receiver->on_toolbar_dropdown
                                                      for mr_toolbar.

endform.                               " change_toolbar
*&---------------------------------------------------------------------*
*&      Form  init_tree
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM init_tree.

* create fieldcatalog for structure sflight
  perform build_fieldcatalog.

* create container for alv-tree
  data: l_tree_container_name(30) type c,
        l_custom_container type ref to cl_gui_custom_container.
  l_tree_container_name = 'TREE1'.

  create object l_custom_container
      exporting
            container_name = l_tree_container_name
      exceptions
            cntl_error                  = 1
            cntl_system_error           = 2
            create_error                = 3
            lifetime_error              = 4
            lifetime_dynpro_dynpro_link = 5.
  if sy-subrc <> 0.
    message x208(00) with 'ERROR'.                       "#EC NOTEXT
  endif.

* create tree control
  create object tree1
    exporting
        parent              = l_custom_container
        node_selection_mode = cl_gui_column_tree=>node_sel_mode_single
        item_selection      = 'X'
        no_html_header      = ''
        no_toolbar          = ''
    exceptions
        cntl_error                   = 1
        cntl_system_error            = 2
        create_error                 = 3
        lifetime_error               = 4
        illegal_node_selection_mode  = 5
        failed                       = 6
        illegal_column_name          = 7.
  if sy-subrc <> 0.
    message x208(00) with 'ERROR'.                       "#EC NOTEXT
  endif.

* create Hierarchy-header
  data l_hierarchy_header type treev_hhdr.
  perform build_hierarchy_header changing l_hierarchy_header.

* create info-table for html-header
  data: lt_list_commentary type slis_t_listheader,
        l_logo             type sdydo_value.

  perform build_comment using
                 lt_list_commentary
                 l_logo.

* repid for saving variants
  data: ls_variant type disvariant.
  ls_variant-report = sy-repid.

* create emty tree-control
  call method tree1->set_table_for_first_display
     exporting
               is_hierarchy_header  = l_hierarchy_header
               it_list_commentary   = lt_list_commentary
               i_logo               = l_logo
               i_background_id      = 'ALV_BACKGROUND'
               i_save               = 'A'
               is_variant            = ls_variant
     changing
               it_outtab            = t_prhi_new
               it_fieldcatalog      = gt_fieldcatalog.

* create hierarchy
  perform create_hierarchy.

* add own functioncodes to the toolbar
  perform change_toolbar.

* register events
  perform register_events.

ENDFORM.                    " init_tree

*&---------------------------------------------------------------------*
*&      Form  GET_WBS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_WBS_DATA.

  data:  t_prhi_tmp  type zforecast occurs 0 with header line.

  data:  l_pspid  like proj-pspid.

  data: begin of t_temp2 occurs 0,
            pspnr   like zforecast-pspnr,
            right   like zforecast-pspnr,
       end of t_temp2.

* get main node
  clear t_prhi[].

  if p_pspnr is initial.
    select single * from proj where pspnr = p_psphi.
    if sy-subrc is initial.

      w_proj = proj-pspid.  " save project header

      CALL FUNCTION 'CONVERSION_EXIT_KONPD_INPUT'
           EXPORTING
                INPUT  = proj-pspid
           IMPORTING
                OUTPUT = l_PSPID.

      select single * from prhi where psphi = l_pspid.

    endif.
  else.
    select single * from prhi where posnr = p_pspnr.

* get project header
    CALL FUNCTION 'CONVERSION_EXIT_KONPD_OUTPUT'
         EXPORTING
              INPUT   = prhi-psphi
         IMPORTING
              OUTPUT  = w_proj.

  endif.

* save project data and fix posnr
  move-corresponding prhi to t_prhi.
  move prhi-posnr to t_prhi-pspnr.
  clear t_prhi-posnr.
  append t_prhi.

* save all nodes that are brothers
  select * from prhi where  PSPHI = l_PSPID
                        and right <> ''.

    move prhi-right to t_temp2-right.
    move prhi-posnr to t_temp2-pspnr.
    append t_temp2.

  endselect.


* get siblings
  while ( not t_prhi-down is initial
                  or not t_prhi-right_node is initial ).

    select single * from prhi where posnr = t_prhi-down.

    if not sy-subrc is initial.
      select single * from prhi where posnr = t_prhi-right_node.

      move prhi-posnr to t_prhi-pspnr.
      move prhi-psphi to t_prhi-psphi.
      move prhi-up    to t_prhi-up.
      move prhi-down  to t_prhi-down.
      move prhi-right to t_prhi-right_node.
      move prhi-left  to t_prhi-left_node.
      append t_prhi.

    else.

      move prhi-posnr to t_prhi-pspnr.
      move prhi-psphi to t_prhi-psphi.
      move prhi-up    to t_prhi-up.
      move prhi-down  to t_prhi-down.
      move prhi-right to t_prhi-right_node.
      move prhi-left  to t_prhi-left_node.
      append t_prhi.

    endif.

*   get a brother from the temporary table
    if (  t_prhi-down is initial
                   and t_prhi-right_node is initial ).

      clear t_temp2.
      clear t_prhi-down.
      read table t_temp2 with key  pspnr = t_prhi-up.
      if sy-subrc is initial.
        move t_temp2-right to t_prhi-right_node.
      endif.

    endif.

  endwhile.


* get description and hierarchy levels, note data already sorted
  loop at t_prhi.
    select single * from prps where pspnr = t_prhi-pspnr.

    move prps-post1 to t_prhi-post1.
    move prps-stufe to t_prhi-stufe.

    modify t_prhi.

  endloop.

* GET DIP PROFILE
  loop at t_prhi.

    select * from zbill_rate where pspnr = t_prhi-pspnr.

      CHECK SY-SUBRC IS INITIAL.

      if zbill_rate-ffprf is initial.
        move zbill_rate-vbeln  to t_prhi-vbeln.
        move zbill_rate-posnr  to t_prhi-posnr.
      endif.

      MOVE ZBILL_RATE-FFPRF TO T_PRHI-FFPRF.
      modify t_prhi.

    endselect.
  endloop.

* get DIP profile for a single wbs element
  SELECT SINGLE FFPRF INTO W_FFPRF FROM ZBILL_RATE
                     WHERE Pspnr = P_PSPNR.

data: l_stufe like zforecast-stufe,
      l_ffprf like zforecast-ffprf,
      l_index like sy-tabix.

* set the dip profile for all nodes related to wbs
  clear l_stufe.
  loop at t_prhi.
     if not t_prhi-ffprf is initial.
      l_stufe = t_prhi-stufe.
      l_ffprf = t_prhi-ffprf.
      l_index = sy-tabix.
     endif.

     check not l_ffprf is initial.

     check sy-tabix > l_index and t_prhi-stufe > l_stufe.
     t_prhi-ffprf = l_ffprf.
     modify t_prhi.

  endloop.


ENDFORM.                    " GET_WBS_DATA


*&---------------------------------------------------------------------*
*&      Form  add_level1_line
*&---------------------------------------------------------------------*
*       add hierarchy-level 1 to tree
*----------------------------------------------------------------------*
form add_level1_line using     ps_prhi     type zforecast
                               p_relat_key type lvc_nkey
                     changing  p_node_key  type lvc_nkey.

  data: l_node_text type lvc_value.

* set item-layout
  data: lt_item_layout type lvc_t_layi,
        ls_item_layout type lvc_s_layi.

* set the icon
  case ps_prhi-stufe.
    when 1.
      ls_item_layout-t_image   = '@EC@'.
    when 2.
      ls_item_layout-t_image   = '@ED@'.
  endcase.

  ls_item_layout-fieldname = tree1->c_hierarchy_column_name.
  ls_item_layout-style   = cl_gui_column_tree=>style_intensifd_critical.
  append ls_item_layout to lt_item_layout.

* add node
  l_node_text =  ps_prhi-post1.
  call method tree1->add_node
    exporting
          i_relat_node_key = p_relat_key
          i_relationship   = cl_gui_column_tree=>relat_last_child
          i_node_text      = l_node_text
          is_outtab_line   = ps_prhi
          it_item_layout   = lt_item_layout
       importing
          e_new_node_key = p_node_key.

endform.                               " add_carrid_line

*&---------------------------------------------------------------------*
*&      Form  add_level2_line
*&---------------------------------------------------------------------*
*       add hierarchy-level 2 to tree
*----------------------------------------------------------------------*
form add_level2_line using     ps_prhi     type zforecast
                               p_relat_key type lvc_nkey
                     changing  p_node_key  type lvc_nkey.

  data: l_node_text type lvc_value.

* set item-layout
  data: lt_item_layout type lvc_t_layi,
        ls_item_layout type lvc_s_layi.

* set the icon
  case ps_prhi-stufe.
    when 2.
      ls_item_layout-t_image   = '@ED@'.
    when 3.
      ls_item_layout-t_image   = '@EE@'.
    when 4.
      ls_item_layout-t_image   = '@EF@'.
    when others.
      ls_item_layout-t_image   = '@EG@'.
  endcase.

  ls_item_layout-fieldname = tree1->c_hierarchy_column_name.
  ls_item_layout-style     =  cl_gui_column_tree=>style_intensified.
  append ls_item_layout to lt_item_layout.

* add node
  l_node_text =  ps_prhi-post1.
  call method tree1->add_node
    exporting
          i_relat_node_key = p_relat_key
          i_relationship   = cl_gui_column_tree=>relat_last_child
          i_node_text      = l_node_text
          is_outtab_line   = ps_prhi
          it_item_layout   = lt_item_layout
       importing
          e_new_node_key = p_node_key.

endform.

*&---------------------------------------------------------------------*
*&      Form  GET_BILLING_DOCUMENTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_BILLING_DOCUMENTS.

data: l_kmein like konv-kmein,
      l_kbetr like konv-kbetr.

* get billing documents for all wbs elements
   select * appending CORRESPONDING FIELDS OF TABLE T_BILL
                from zbill_rate FOR ALL ENTRIES IN t_prhi
                    where pspnr = t_prhi-pspnr.

* Second, get konv data
  sort t_bill by vbeln posnr.
  loop at t_bill.

    select * from konv where knumv = t_bill-knumv
                        and  kposn = T_BILL-POSNR
                        and  ( kschl = 'ZPR0'
                        or     kschl = 'PR00'
                        or     kschl = 'K007'
                        or     kschl = 'EK01'
                        or     kschl = 'K017' ).

* check the unit of measure
   CALL FUNCTION 'CONVERSION_EXIT_CUNIT_OUTPUT'
     EXPORTING
          INPUT          = konv-kmein
          LANGUAGE       = SY-LANGU
     IMPORTING
          OUTPUT         = l_kmein.

* use actual document value if the uom is each
      if L_kmein = 'EA'.
          l_kbetr = t_bill-netwr.
      else.
          l_kbetr = KONV-KBETR.
      endif.

* examine each case
      t_bill-kschl = konv-kschl.

      CASE KONV-KSCHL.
        WHEN 'ZPR0'.
          T_BILL-KBETR1 = l_kbetr.
        WHEN 'PR00'.
          T_BILL-KBETR2 = l_kbetr.

*           special case when dip profile is null
          if t_bill-ffprf is initial.
            move l_kbetr to t_bill-kbetr1.
            move l_kbetr to t_bill-kbetr3.
          endif.

        WHEN 'K007'.
          T_BILL-KBETR3 = l_kbetr.
        WHEN 'EK01'.
          T_BILL-KBETR4 = l_kbetr.
        WHEN 'K017'.
          T_BILL-KBETR5 = l_kbetr.
      ENDCASE.

      if not t_bill-ffprf is initial.
        T_BILL-value1 = T_BILL-KBETR2 +
                  ( T_BILL-KBETR3 / 1000 ) * T_BILL-KBETR2.

        T_BILL-value2 = T_BILL-KBETR4 +
                  ( T_BILL-KBETR5 / 1000 ) * T_BILL-KBETR4.
      endif.

      MODIFY T_BILL.
    ENDSELECT.
  ENDLOOP.

* delete record if all revenues are zero - invalid record.
  delete t_bill where kbetr1 = ''
                  and kbetr2 = ''
                  and kbetr3 = ''.

* join the billing document with material type.
  loop at t_bill.
    read table t_sets with key inv_mat = t_bill-MATWA.
    CHECK SY-SUBRC IS INITIAL.
    move t_SETS-vksta TO T_BILL-VKSTA.
    MODIFY T_BILL.
  ENDLOOP.

  SORT T_BILL BY VBELN POSNR.

* debug prints
  check not p_debug is initial.

  WRITE: / 'BILLING DOCUMENT'.
  LOOP AT T_BILL.

    WRITE: / T_BILL-VBELN,
             T_BILL-POSNR,
             T_BILL-MATWA,
             T_BILL-KNUMV,
             T_BILL-KBETR1,
             T_BILL-KBETR2,
             T_BILL-KBETR3,
             T_BILL-KBETR4,
             T_BILL-KBETR5,
             T_BILL-VALUE1,
             T_BILL-VALUE2,
             T_BILL-VKSTA,
             T_BILL-FFPRF,
             T_BILL-PSPNR.
  ENDLOOP.


ENDFORM.                    " GET_BILLING_DOCUMENTS

*&---------------------------------------------------------------------*
*&      Form  GET_ACTIVITY_HRS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_ACTIVITY_HRS.

  DATA: W_SUM LIKE AFRU-ISMNW,
        W_REV LIKE AFRU-ISMNW.

* debug print
  if not p_debug is initial.
    NEW-PAGE.
    WRITE: / 'AFVC'.
  endif.

* GET ORDER INFORMATION FOR EACH WBS ELEMENT
  loop at t_prhi.
    SELECT  * FROM AFVC WHERE PROJN = t_prhi-pspnr
                               AND  LARNT <> ''.
    ENDSELECT.
    CHECK SY-SUBRC IS INITIAL.

    if not p_debug is initial.
      WRITE: / t_prhi-pspnr,
               AFVC-AUFPL,
               AFVC-APLZL,
               AFVC-LARNT.
    endif.

    MOVE AFVC-AUFPL TO T_PRHI-AUFPL.
    MOVE AFVC-APLZL TO T_PRHI-APLZL.
    MOVE AFVC-LARNT TO T_PRHI-LARNT.
    MODIFY T_PRHI.

  ENDLOOP.

* debug prints
  if not p_debug is initial.
    SKIP 5.
    WRITE: / 'AFRU'.
  endif.

* GET HOURS BASED ON ORDER COMPLETION INFORMATION
  LOOP AT T_PRHI.
    CHECK NOT T_PRHI-LARNT IS INITIAL.

    AT NEW POSNR.
      IF NOT P_DEBUG IS INITIAL. SKIP 1. ENDIF.
    ENDAT.

    CLEAR W_SUM.
    CLEAR W_REV.
    SELECT * FROM AFRU WHERE AUFPL = T_PRHI-AUFPL
                         AND APLZL = T_PRHI-APLZL.

      W_SUM = W_SUM + AFRU-ISMNW.
      IF AFRU-STOKZ = 'X'.
        W_REV = W_REV + AFRU-ISMNW.
      ENDIF.

* debug prints
      if not p_debug is initial.
        WRITE: / t_prhi-pspnr,
                 T_PRHI-AUFPL,
                 T_PRHI-APLZL,
                 AFRU-RMZHL,
                 AFRU-ISMNW,
                 AFRU-OFMNW,
                 W_SUM,
                 AFRU-STOKZ.
      ENDIF.

    ENDSELECT.


    T_PRHI-ISMNW = W_SUM - 2 * W_REV.
    T_PRHI-OFMNW = AFRU-OFMNW.

    T_PRHI-TOTAL = T_PRHI-ISMNW + T_PRHI-OFMNW.
    MODIFY T_PRHI.

  ENDLOOP.

* GET PLAN HOURS
  LOOP AT T_PRHI WHERE NOT AUFPL IS INITIAL.
    SELECT SINGLE * FROM AFVV WHERE AUFPL = T_PRHI-AUFPL
                                AND APLZL = T_PRHI-APLZL.

    CHECK SY-SUBRC IS INITIAL.
    MOVE AFVV-ARBEI TO T_PRHI-ARBEI.

* SPECIAL CASE: NO ACTUAL HRS PROCESSED, TOTAL = PLAN
    IF T_PRHI-ISMNW IS INITIAL.
      MOVE AFVV-ARBEI TO T_PRHI-TOTAL.
    ENDIF.

    MODIFY T_PRHI.

  ENDLOOP.

* GET ACTIVITY TYPE
  LOOP AT T_PRHI.

    CLEAR CSLA-VKSTA.
    CLEAR SETLEAF-SETNAME.
    CLEAR AD01C_MATA-LINENR.
    CLEAR AD01C_MAT-INV_MAT.

    SELECT SINGLE * FROM CSLA WHERE LSTAR = T_PRHI-LARNT.

    CHECK NOT CSLA-VKSTA IS INITIAL.
    MOVE CSLA-VKSTA TO T_PRHI-VKSTA.

    MODIFY T_PRHI.
  ENDLOOP.

* GET ALL SETNAMES BASED ON ACTIVITY TYPES
  LOOP AT T_PRHI.
    CHECK NOT T_PRHI-VKSTA IS INITIAL.

    SELECT * FROM SETLEAF WHERE VALFROM = T_PRHI-VKSTA.
      IF SY-SUBRC IS INITIAL.
        MOVE SETLEAF-SETNAME TO T_SETS-SETNAME.
        MOVE T_PRHI-VKSTA    TO T_SETS-VKSTA.
        APPEND T_SETS.
      ENDIF.
    ENDSELECT.

  ENDLOOP.

* GET SET INFORMATION
  IF P_PSPNR IS INITIAL.
    LOOP AT T_PRHI.
      loop at T_SETS Where VKSTA = T_PRHI-VKSTA.

*      CHECK SY-SUBRC IS INITIAL.

      SELECT SINGLE * FROM AD01C_MATA WHERE SETNAME = T_SETS-SETNAME
                                        AND  PROFNR = T_PRHI-FFPRF
                                          AND  DPUS = '01'.
      CHECK SY-SUBRC IS INITIAL.
      MOVE AD01C_MATA-LINENR TO T_SETS-LINENR.

      SELECT SINGLE * FROM AD01C_MAT WHERE LINENR  = T_SETS-LINENR
                                      AND PROFNR = T_PRHI-FFPRF
                                      AND   DPUS = '01'.
      CHECK SY-SUBRC IS INITIAL.
      MOVE AD01C_MAT-INV_MAT TO T_SETS-INV_MAT.

*         MODIFY T_SETS transporting inv_mat where vksta = t_prhi-vksta.
          modify t_sets.
      endloop.
    ENDLOOP.

  ELSE.
* GET SET INFORMATION
    LOOP AT T_SETS.
      SELECT SINGLE * FROM AD01C_MATA WHERE SETNAME = T_SETS-SETNAME
                                        AND  PROFNR = W_FFPRF
                                          AND  DPUS = '01'.
      CHECK SY-SUBRC IS INITIAL.
      MOVE AD01C_MATA-LINENR TO T_SETS-LINENR.

      SELECT SINGLE * FROM AD01C_MAT WHERE LINENR  = T_SETS-LINENR
                                      AND PROFNR = W_FFPRF
                                      AND   DPUS = '01'.
      CHECK SY-SUBRC IS INITIAL.
      MOVE AD01C_MAT-INV_MAT TO T_SETS-INV_MAT.

      MODIFY T_SETS.
    ENDLOOP.

  ENDIF.

*  delete t_sets where linenr is initial.

  check NOT p_debug is initial.

  WRITE: / 'Sets: '.
  LOOP AT T_SETS.
    WRITE: / T_SETS-VKSTA,
             T_SETS-SETNAME,
             T_SETS-LINENR,
             T_SETS-INV_MAT.
  ENDLOOP.

  SKIP 1.

  write: / 'POSNR', 25 'LARNT', 35 'AUFPL',  45 'APLZL',
        55 'ISMNW', 68 'OFMNW', 78 'ARBEI',
        88 'TOTAL'.

  LOOP AT T_PRHI.
    CHECK NOT T_PRHI-LARNT IS INITIAL.
    WRITE: / t_prhi-pspnr,
             T_PRHI-LARNT,
             T_PRHI-AUFPL,
             T_PRHI-APLZL,
             T_PRHI-ISMNW,
             T_PRHI-OFMNW,
             T_PRHI-ARBEI,
             T_PRHI-TOTAL,
             T_PRHI-BUDGETED,
             T_PRHI-VKSTA,
             T_PRHI-VBELN,
             t_prhi-posnr.
  ENDLOOP.

  skip 1.


 ENDFORM.                    " GET_ACTIVITY_HRS

*&---------------------------------------------------------------------*
*&      Form  GET_BUDGET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_BUDGET_DATA.

  data: T_SUM   type BPCOSU occurs 0 with header line,
        w_objnr like BPCOSU-OBJNR.

  data: begin of t_obj occurs 0,
         default(200) type c,
        end of t_obj.

* build object table to get budget data
  loop at t_prhi.
    concatenate 'PR' t_prhi-pspnr into t_obj-default.
    append t_obj.
  endloop.

  CALL FUNCTION 'KBPR_READ_CO_DATA'
    EXPORTING
         ALL               = 'X'
         KOKRS             = '2000'
         PROJECT_ORDERS    = 'X'
         VERSION           = '000'
         VERSION_ALL       = ' '
*               YEAR_BEGIN        = 0000
*               YEAR_END          = 9999
         INOUT             = '1'
*               STATISTICAL_BASES = ' '
         LEDNR             = '0002'
         ONLY_TOP_WBS_ELEM = ' '
    TABLES
         TAB_OBJ           = t_obj
         TAB_SUM           = T_SUM.

  loop at t_prhi.
    concatenate 'PR' t_prhi-pspnr into w_objnr.
    read table t_sum with key objnr = w_objnr
                              GJAHR  = ''.
    if sy-subrc is initial.
      t_prhi-BUDGETED = t_sum-cosum.
      modify t_prhi.
    endif.
  endloop.

ENDFORM.                               " GET_BUDGET_DATA

*&---------------------------------------------------------------------*
*&      Form  CALCULATE_REVENUE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CALCULATE_REVENUE.

  data: w_ct     type i,
        L_RATE   type P decimals 2.

* SET NEW PAGE ONLY IF PRINTING DEBUG STATEMENTS
  IF NOT P_DEBUG IS INITIAL.
    NEW-PAGE.
  ENDIF.


* CALCULATE REVENUE
  LOOP AT T_PRHI.
    IF T_PRHI-VBELN IS INITIAL and not t_prhi-vksta is initial.
      READ TABLE T_BILL WITH KEY VKSTA = T_PRHI-VKSTA
                                 FFPRF = t_prhi-ffprf.

       if not sy-subrc is initial.
          READ TABLE T_BILL WITH KEY pspnr = T_PRHI-pspnr
                                     FFPRF = t_prhi-ffprf.
       endif.

        CHECK SY-SUBRC IS INITIAL.

        L_RATE = T_BILL-VALUE2.
        IF T_BILL-VALUE1 > T_BILL-VALUE2.
          L_RATE = T_BILL-VALUE1.
        ENDIF.

        T_PRHI-STANDARD_REVENUE = T_PRHI-TOTAL * T_BILL-KBETR1.
        T_PRHI-CONTRACT_REVENUE = T_PRHI-TOTAL * L_RATE.
        T_PRHI-ORIGINAL_REVENUE = T_PRHI-ARBEI * L_RATE.  "PLAN HRS

        MODIFY T_PRHI.
    ELSE.
      READ TABLE T_BILL WITH KEY VBELN = T_PRHI-VBELN
                                 POSNR = T_PRHI-POSNR.
        CHECK SY-SUBRC IS INITIAL.

        T_PRHI-STANDARD_REVENUE = T_BILL-KBETR1.
        T_PRHI-CONTRACT_REVENUE = T_BILL-KBETR2.
        T_PRHI-ORIGINAL_REVENUE = T_BILL-KBETR3.

        MODIFY T_PRHI.
     ENDIF.

  ENDLOOP.

* save version data
  loop at t_prhi.

* version 1
     IF RA_STAND = 'X'.
       t_prhi-version1 = t_prhi-standard_revenue.
     elseif RA_BILL  = 'X'.
       t_prhi-version1 = t_prhi-contract_revenue.
     elseif RA_plan  = 'X'.
       t_prhi-version1 = t_prhi-original_revenue.
     endif.

* version 2
     IF Rb_STAND = 'X'.
       t_prhi-version2 = t_prhi-standard_revenue.
     elseif Rb_BILL  = 'X'.
       t_prhi-version2 = t_prhi-contract_revenue.
     elseif Rb_plan  = 'X'.
       t_prhi-version2 = t_prhi-original_revenue.
     endif.

     modify t_prhi.

  endloop.

* calculate unbilled revenue
  if P_EXP is initial.
    loop at t_prhi.

     t_prhi-unbilled_revenue = t_prhi-original_revenue + t_prhi-WTGBTR.
     modify t_prhi.

    endloop.
   endif.


* PRINT OUT RESULTS
  LOOP AT T_PRHI.

    w_ct = T_PRHI-STUFE * 3.
    WRITE: at /W_CT T_PRHI-POST1.

    WRITE:   45  T_PRHI-STANDARD_REVENUE currency 'USD',
                 T_PRHI-CONTRACT_REVENUE currency 'USD',
                 T_PRHI-ORIGINAL_REVENUE currency 'USD',
                 T_PRHI-BUDGETED currency 'USD'.
  ENDLOOP.

ENDFORM.                               " CALCULATE_REVENUE

*&---------------------------------------------------------------------*
*&      Form  GET_ACTUALS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_ACTUALS.

DATA: T_RKB1X          LIKE RKB1X.

data: begin of SELECTED_FIELDS occurs 0.
   include structure CFBSF01.
data: end of SELECTED_FIELDS.

data: begin of SELECTION_TABLE occurs 0.
   include structure CEDST.
data: end of SELECTION_TABLE.

data: begin of SELECTED_HIERAS occurs 0.
   include structure CFBSH01.
data: end of selected_hieras.

data: begin of ADD_SEL_TAB occurs 0.
   include structure CEDST.
data: end of add_sel_tab.

data: begin of T_RPSCO_X occurs 0.
   include structure RPSCO_X.
data: end of T_RPSCO_X.


      t_rkb1x-tabname = 'RPSCO_X'.
      t_rkb1x-perflag = 1.
      t_rkb1x-kokrs   = P_kokrs.
      t_rkb1x-waersg  = 2.
      t_rkb1x-periv   = 'K4'.

      selected_hieras-gwahl  = '0001'.
      selected_hieras-tabnm  = 'RPSCO_X'.
      selected_hieras-field  = 'OBJNR'.
      selected_hieras-hclass = 'PROJ'.
      selected_hieras-hienm  = '0SAP'.
      selected_hieras-varkz  = 'S'.
      selected_hieras-txtin  = 30.
      append selected_hieras.

* BUILD ADD_SELECTION TABLE
      ADD_SEL_TAB-FNAM   = 'CN_MAXL'.
      ADD_SEL_TAB-SIGN   = 'I'.
      ADD_SEL_TAB-OPTION = 'EQ'.
      ADD_SEL_TAB-LOW    = '99'.
      ADD_SEL_TAB-NAVFL  = 0.
      APPEND ADD_SEL_TAB.

      ADD_SEL_TAB-FNAM   = 'CN_PRFD'.
      ADD_SEL_TAB-SIGN   = 'I'.
      ADD_SEL_TAB-OPTION = 'EQ'.
      ADD_SEL_TAB-LOW    = '000000000001'.
      ADD_SEL_TAB-NAVFL  = 0.
      APPEND ADD_SEL_TAB.

      ADD_SEL_TAB-FNAM   = 'CN_PROJN'.
      ADD_SEL_TAB-SIGN   = 'I'.
      ADD_SEL_TAB-OPTION = 'EQ'.
      ADD_SEL_TAB-LOW    = w_proj.
      ADD_SEL_TAB-NAVFL  = 0.
      APPEND ADD_SEL_TAB.

      ADD_SEL_TAB-FNAM   = 'CN_STUFE'.
      ADD_SEL_TAB-SIGN   = 'I'.
      ADD_SEL_TAB-OPTION = 'BT'.
      ADD_SEL_TAB-LOW    = '1'.
      ADD_SEL_TAB-HIGH   = '99'.
      ADD_SEL_TAB-NAVFL  = 0.
      APPEND ADD_SEL_TAB.

* BUILD ADD_SELECTION FIELDS
      SELECTED_FIELDS-FNAM  = 'ACPOS'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = 'X'.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'BELTP'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'GJAHR'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'KOKRS'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-AUSPS = 'VAR009'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'OBJNR'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = 'X'.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'OWAERS'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = 'X'.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'PERIO'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = 'X'.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'TRGKZ'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'VALUTYP'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-AUSPS = 'VAR006'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'VERSN'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'VERSN_CTC'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = 'Y'.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'VORGA'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = 'X'.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'WP00'.
      SELECTED_FIELDS-USGFL = 'B'.
      SELECTED_FIELDS-AGGDI = 'SUM'.
      SELECTED_FIELDS-AGGTM = 'SUM'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.

      SELECTED_FIELDS-FNAM  = 'WRTTP'.
      SELECTED_FIELDS-USGFL = 'D'.
      SELECTED_FIELDS-FREE  = ''.
      APPEND SELECTED_FIELDS.


* GET REMAINING COMMITMENT DATA
  CALL FUNCTION 'ZPS01_VS_READ_DATA'
       EXPORTING
            RKB1X           = T_RKB1X
            S_FORM_NAME     = 'GET_DATA_TAB'
*            S_PROGRAM_NAME  = 'GP2YKY5Z3PPA66TZO744TE8IEHZ'
            S_PROGRAM_NAME  = 'GPCL843JJZF6IUAMBDB1D4KIXD1'
            PROTOCOL        = ' '
            P_VERSION       = 'PV2'
       TABLES
            SELECTED_FIELDS = SELECTED_FIELDS
            SELECTION_TABLE = SELECTION_TABLE
            ADD_SEL_TAB     = ADD_SEL_TAB
            SELECTED_HIERAS = SELECTED_HIERAS
            T_RPSCO_X       = T_RPSCO_X
*      EXCEPTIONS
*           NO_RECORD_FOUND = 1
*           OTHERS          = 2
            .
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  LOOP AT T_PRHI.

* ACTUALS
    clear T_PRHI-ACTUAL.
    loop at t_rpsco_x where PRPS_INT = t_prhi-PSPNR
                        and WRTTP    = '04'.
      T_PRHI-ACTUAL = T_PRHI-ACTUAL + T_RPSCO_X-WP00.
    endloop.

* COMMITMENTS
    clear T_PRHI-COMMITMENTS.
    loop at t_rpsco_x where PRPS_INT = t_prhi-PSPNR
                        and WRTTP    = '21'.
      T_PRHI-COMMITMENTS = T_PRHI-COMMITMENTS + T_RPSCO_X-WP00.
    endloop.

* ESTIMATE TO COMPLETION
    clear T_PRHI-ESTIMATE.
    loop at t_rpsco_x where PRPS_INT = t_prhi-PSPNR
                        and WRTTP    = 'P3'.
      T_PRHI-ESTIMATE = T_PRHI-ESTIMATE + T_RPSCO_X-WP00.
    endloop.

* calculate estimate to completion and margins
    T_PRHI-COMPLETION =    T_PRHI-ACTUAL
                        +  T_PRHI-COMMITMENTS + T_PRHI-ESTIMATE.

    T_PRHI-MARGIN1 = T_PRHI-VERSION1 - T_PRHI-COMPLETION.
    T_PRHI-MARGIN2 = T_PRHI-VERSION2 - T_PRHI-COMPLETION.

    if t_prhi-version1 <> 0.
      t_prhi-margin_pct1 = 100 * t_prhi-margin1 / t_prhi-version1.
    endif.

    if t_prhi-version2 <> 0.
      t_prhi-margin_pct2 = 100 * t_prhi-margin2 / t_prhi-version2.
    endif.

    MODIFY T_PRHI.
  endloop.


ENDFORM.                    " GET_ACTUALS

*&---------------------------------------------------------------------*
*&      Form  GET_EXPENSES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM GET_EXPENSES.

data: l_objnr   like coep-OBJNR.

  check p_exp is initial.

  loop at t_prhi.
*
      concatenate 'PR' t_prhi-pspnr into l_objnr.
      select sum( WTGBTR ) into t_prhi-wtgbtr
                           from coep where objnr = l_objnr.

      check sy-subrc is initial.
      modify t_prhi.

   endloop.

ENDFORM.                    " GET_EXPENSES
*&---------------------------------------------------------------------*
*&      Form  CALCULATE_PERCENTAGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CALCULATE_PERCENTAGE.

data: l_pct     like zforecast-margin_pct1,
      l_total1  like zforecast-version1,
      l_total2  like zforecast-version1,
      l_margin1 like zforecast-version1,
      l_margin2 like zforecast-version1,
      l_stufe   like zforecast-stufe,
      l_index   like sy-tabix,
      l_pspnr   like zforecast-pspnr.

data: l_base    like zforecast-pspnr,
      l_son     like zforecast-pspnr,
      l_brother like zforecast-pspnr,
      l_parent  like zforecast-pspnr.

 data: begin of t_temp occurs 0,
            pspnr   like zforecast-pspnr,
            stufe   like zforecast-stufe,
            son     like zforecast-down,
            total1   type zforecast-version1,
            total2   type zforecast-version1,
            margin1  type zforecast-margin1,
            margin2  type zforecast-margin1,
            percnt1 type zforecast-margin_pct1,
            percnt2 type zforecast-margin_pct1,
       end of t_temp.

 data: begin of t_temp2 occurs 0,
            pspnr   like zforecast-pspnr,
       end of t_temp2.

* save only nodes that have son's
    loop at t_prhi.
        check not t_prhi-down is initial.
          move t_prhi-pspnr   to t_temp-pspnr.
          move t_prhi-stufe   to t_temp-stufe.
          move t_prhi-down    to t_temp-son.
          append t_temp.
    endloop.

    sort t_temp by stufe descending.

* total up margin and revenue for each group
    loop at t_temp.
       l_base = t_temp-pspnr.
       l_son  = t_temp-son.

       clear l_brother.

       clear l_total1.
       clear l_total2.
       clear l_margin1.
       clear l_margin2.

       while ( l_son <> '' or l_brother <> '' ).
          if l_brother is initial.
            read table t_prhi with key pspnr = l_son.
          elseif l_son is initial.
            read table t_prhi with key pspnr = l_brother.
          else.
* special case: both a brother and son exist
            read table t_prhi with key pspnr = l_son.
            if sy-subrc is initial.
               move l_brother to t_temp2-pspnr.
               append t_temp2.
            else.
               clear l_son.
               clear l_brother.
               continue.
            endif.

          endif.

          l_total1  = l_total1  + t_prhi-version1.
          l_margin1 = l_margin1 + t_prhi-margin1.

          l_total2  = l_total2  + t_prhi-version2.
          l_margin2 = l_margin2 + t_prhi-margin2.

          l_son     = t_prhi-down.
          l_brother = t_prhi-RIGHT_NODE.
       endwhile.

       move l_total1  to t_temp-total1.
       move l_margin1 to t_temp-margin1.

       move l_total2  to t_temp-total2.
       move l_margin2 to t_temp-margin2.
       modify t_temp.

   endloop.

* loop over special nodes
  loop at t_temp2.
     read table t_prhi with key pspnr = t_temp2-pspnr.
     l_parent = t_prhi-up.
     l_son    = t_temp2-pspnr.
     clear l_brother.

     clear l_total1.
     clear l_total2.
     clear l_margin1.
     clear l_margin2.

     while ( l_son <> '' or l_brother <> '' ).
          if l_brother is initial.
            read table t_prhi with key pspnr = l_son.
          elseif l_son is initial.
            read table t_prhi with key pspnr = l_brother.
          else.
            clear l_son.
            clear l_brother.
            continue.
          endif.

          l_total1  = l_total1  + t_prhi-version1.
          l_margin1 = l_margin1 + t_prhi-margin1.

          l_total2  = l_total2  + t_prhi-version2.
          l_margin2 = l_margin2 + t_prhi-margin2.

          l_son     = t_prhi-down.
          l_brother = t_prhi-RIGHT_NODE.
     endwhile.

     read table t_temp with key pspnr = l_parent.
     t_temp-margin1 = l_margin1 + t_temp-margin1.
     t_temp-margin2 = l_margin2 + t_temp-margin2.

     t_temp-total1 = l_total1 + t_temp-total1.
     t_temp-total2 = l_total2 + t_temp-total2.
     modify t_temp transporting total1
                                margin1
                                total2
                                margin2 where pspnr = l_parent.

  endloop.

* calculate the precentage for group
  loop at t_temp.
      if t_temp-total1 <> 0.
        t_temp-percnt1 = 100 * t_temp-margin1 / t_temp-total1.
      endif.

      if t_temp-total2 <> 0.
        t_temp-percnt2 = 100 * t_temp-margin2 / t_temp-total2.
      endif.

      modify t_temp.
  endloop.

* update corresponding records
 loop at t_prhi.
    read table t_temp with key pspnr = t_prhi-pspnr.

    check sy-subrc is initial.
    move t_temp-percnt1 to t_prhi-margin_pct1.
    move t_temp-percnt2 to t_prhi-margin_pct2.
    modify t_prhi.

  endloop.

ENDFORM.                    " CALCULATE_PERCENTAGE
