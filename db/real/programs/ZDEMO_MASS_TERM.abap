*&---------------------------------------------------------------------*
*& Report  ZDEMO_MASS_TERM
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZDEMO_MASS_TERM message-id zdemo.
TYPES:
text_linet(110),

Begin of org_type,
hrobjid type HROBJID,
STEXT type stext,
end of org_type,

begin of plans_pernr_type,
plans      type plans,
pernr      type pernr_d,
end   of plans_pernr_type,

BEGIN OF pernr_type,
plans      type plans,
pernr      TYPE pernr_d,
stat1      type stat1,
stat2      type stat2,
nachn      TYPE nachn,
vorna      TYPE vorna,
gbdat      TYPE gbdat,
END OF pernr_type,

BEGIN OF arbgb_range_type,
sign(1) TYPE c,
option(2) TYPE c,
low TYPE arbgb,
high TYPE arbgb,
END OF arbgb_range_type,
arbgb_range_table_type TYPE STANDARD TABLE OF arbgb_range_type,

BEGIN OF rep_type.
INCLUDE TYPE pernr_type.
TYPES:
message(100) type c,
led     TYPE c,
END OF rep_type.

DATA:
errors            type i,
warnings          type i,
successful        type i,
number_of_records TYPE i,
this_record       TYPE i,
last_record       TYPE i,
progname  TYPE progname,
org_tab          type table of org_type,
org_lin          type          org_type,
pernr_tab         TYPE TABLE OF pernr_type,
pernr_lin         type          pernr_type,
rep_tab          type table of rep_type,
rep_lin          type          rep_type,
pp_tab           type table of plans_pernr_type,
pp_lin           type          plans_pernr_type,
ok_code          LIKE sy-ucomm,
screen400title(60) type c,
messlin         TYPE  bdcmsgcoll,
messtab         TYPE  tab_bdcmsgcoll,
message_processor TYPE REF TO zcl_hr_message_manager_1,
text_string     type string,
control1        TYPE REF TO            cl_gui_custom_container,
alv_list1       TYPE REF TO            cl_gui_alv_grid,
alv_cat1        TYPE REF TO            zcl_hr_alv_fieldcat_manager,
alv_sort1       TYPE REF TO            zcl_hr_alv_sort_manager,
alv_layout1     TYPE                   lvc_s_layo,
alv_print1      TYPE                   lvc_s_prnt,
control2        TYPE REF TO            cl_gui_custom_container,
alv_list2       TYPE REF TO            cl_gui_alv_grid,
alv_cat2        TYPE REF TO            zcl_hr_alv_fieldcat_manager,
alv_sort2       TYPE REF TO            zcl_hr_alv_sort_manager,
alv_layout2     TYPE                   lvc_s_layo,
alv_print2      TYPE                   lvc_s_prnt,
control3        TYPE REF TO            cl_gui_custom_container,
alv_list3       TYPE REF TO            cl_gui_alv_grid,
alv_cat3        TYPE REF TO            zcl_hr_alv_fieldcat_manager,
alv_sort3       TYPE REF TO            zcl_hr_alv_sort_manager,
alv_layout3     TYPE                   lvc_s_layo,
alv_print3      TYPE                   lvc_s_prnt,
tab_ROWS        type LVC_T_ROW,
lin_ROW         type LVC_S_ROW,
Tab_ROW_NOs     type LVC_T_ROID,
lin_row_no      type LVC_S_ROID,
SUBRC           LIKE  SYST-SUBRC,
op_begda        like sy-datum,
bdc_pernr       type bDCDATA-FVAL,
bdc_begda       type bDCDATA-FVAL,
pr_data_changed TYPE REF TO cl_alv_changed_data_protocol.


*----------------------------------------------------------------------*
*       CLASS lcl_handler DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_handler DEFINITION.

  PUBLIC SECTION.
    METHODS:

    handle_top_of_page
        FOR EVENT print_top_of_page OF cl_gui_alv_grid,

      handle_double_click
        FOR EVENT double_click OF cl_gui_alv_grid
            IMPORTING e_row
                      sender,

      handle_hotspot_click
        FOR EVENT hotspot_click OF cl_gui_alv_grid
            IMPORTING e_row_id
                      sender.

ENDCLASS.                    "lcl_handler DEFINITION
************************************************************************
DATA: handler TYPE REF TO lcl_handler.
************************************************************************
initialization.
  op_begda = sy-datum.
  create object message_processor.

START-OF-SELECTION.

  IF handler IS INITIAL.
    CREATE OBJECT handler.
  ENDIF.

  progname = sy-repid.

  select objid stext into table org_tab
  from hrp1000
  where
  PLVAR = '01' and
  OTYPE = 'O ' and
  ISTAT = '1'  and
  BEGDA <= sy-datum and
  ENDDA >= sy-datum.

  IF NOT control1 IS INITIAL.
    CALL METHOD control1->free.
    CLEAR control1.
  ENDIF.
  CREATE OBJECT control1
   EXPORTING
     container_name = 'CONTROL200'.

  IF NOT alv_cat1 IS INITIAL.
    CLEAR alv_cat1.
  ENDIF.

  CREATE OBJECT alv_cat1
  EXPORTING
  ref_structure = 'ORG_LIN'
  ref_prog_name = progname.


  CALL METHOD alv_cat1->set_field_text_strings
    EXPORTING
      field_name       = 'HROBJID'
      heading          = 'Client Num'
      long_text        = 'Client Num'
      medium_text      = 'Client Num'
      short_text       = 'Client Num'
      use_text_s_m_l_r = 'R'.

  IF NOT alv_sort1 IS INITIAL.
    CLEAR alv_sort1.
  ENDIF.

  CREATE OBJECT alv_sort1
  EXPORTING
  ref_structure = 'ORG_LIN'
  ref_prog_name = progname
  first_n_fields_of_struc = 1.

  IF NOT alv_list1 IS INITIAL.
    CLEAR alv_list1.
  ENDIF.

  CREATE OBJECT alv_list1
  EXPORTING i_parent = control1.

  alv_layout1-grid_title = 'Client Listing'.

  MOVE:
  'X'                     TO alv_layout1-smalltitle,
  ' '                     TO alv_layout1-sel_mode,
  'X'                     TO alv_layout1-no_merging,
  ' '                     TO alv_layout1-no_toolbar,
  'X'                     TO alv_layout1-no_totline,
  'X'                     TO alv_layout1-cwidth_opt,
  'X'                     TO alv_layout1-zebra.

  CALL METHOD alv_list1->set_table_for_first_display
    EXPORTING
      is_layout       = alv_layout1
      is_print        = alv_print1
    CHANGING
      it_fieldcatalog = alv_cat1->alv_field_cat
      it_sort         = alv_sort1->alv_sort
      it_outtab       = org_tab.

  SET HANDLER handler->handle_hotspot_click FOR alv_list1.
  SET HANDLER handler->handle_double_click  FOR alv_list1.
  SET HANDLER handler->handle_top_of_page FOR alv_list1.

  CALL METHOD cl_gui_cfw=>flush.

  CALL SCREEN 200.

*&---------------------------------------------------------------------*
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0200 OUTPUT.
  SET PF-STATUS 'MASSDEMO'.
  SET TITLEBAR 'MASSDEMO'.

ENDMODULE.                 " STATUS_0200  OUTPUT


*&---------------------------------------------------------------------*
*&      Module  STATUS_0300  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0300 OUTPUT.
  SET PF-STATUS 'MASSDEMO'.
  SET TITLEBAR 'MASSDEMO'.

ENDMODULE.                 " STATUS_0300  OUTPUT

*----------------------------------------------------------------------*
*  MODULE status_0400 OUTPUT
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
MODULE status_0400 OUTPUT.
  SET PF-STATUS 'MASSDEMO'.
  SET TITLEBAR 'MASSDEMO'.

ENDMODULE.                 " STATUS_0400  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.

  CASE ok_code.
    WHEN 'EXIT' OR 'BACK' OR 'CANCEL'.
      SET SCREEN 0.
      LEAVE PROGRAM.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0200  INPUT

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0300  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0300 INPUT.

  CASE ok_code.
    WHEN 'EXIT' OR 'BACK' OR 'CANCEL'.
      SET SCREEN 200.
      LEAVE SCREEN.

    when 'TERM'.
      perform mass_term.
      move 'Suspension Processing Results' to screen400title.
      call screen 400.
    when 'REHIRE'.
      perform mass_rehire.
      move 'Reinstatement Processing Results' to screen400title.
      call screen 400.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0300  INPUT

*----------------------------------------------------------------------*
*  MODULE user_command_0400 INPUT
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
MODULE user_command_0400 INPUT.

  CASE ok_code.
    WHEN 'EXIT' OR 'BACK' OR 'CANCEL'.
      SET SCREEN 200.
      LEAVE SCREEN.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0400  INPUT

*---------------------------------------------------------------------*
*       CLASS lcl_handler IMPLEMENTATION
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
CLASS lcl_handler IMPLEMENTATION.

  METHOD handle_top_of_page.
    ULINE.
    WRITE: / 'Employee Mass Processing'.
    WRITE: / sy-repid, sy-datum.
    ULINE.
  ENDMETHOD.                    "handle_top_of_page

  METHOD handle_double_click.
    CASE sender.
      WHEN alv_list1.
        READ TABLE org_tab INTO org_lin
        INDEX e_row-index.
        PERFORM get_pernrs using org_lin
                        changing subrc.
        if subrc <> 0.
          clear subrc.
          exit.
        endif.
    ENDCASE.
    CALL SCREEN 300.
  ENDMETHOD.                    "handle_double_click

  METHOD handle_hotspot_click.
    CASE sender.
      WHEN alv_list1.

    ENDCASE.
    CALL SCREEN 300.
  ENDMETHOD.                    "handle_hotspot_click

ENDCLASS.                    "lcl_handler IMPLEMENTATION


*&---------------------------------------------------------------------*
*&      Form  get_pernrs
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->ORG_LIN    text
*      -->SUBRC      text
*----------------------------------------------------------------------*
FORM get_pernrs  USING    ORG_LIN type org_type
                 changing subrc.
  data:
  wa_sobid type sobid.

  clear:
  subrc,
  pernr_lin,
  pp_lin.
  refresh:
  pernr_tab,
  pp_tab.

  select objid into pp_lin-plans from HRP1001
  where
  OTYPE = 'S '       and
  PLVAR = '01'       and
  RSIGN = 'A'        and
  RELAT = '003'      and
  ISTAT = '1'        and
  BEGDA <= sy-datum  and
  ENDDA >= sy-datum  and
  sclas = 'O '       and
  sobid = org_lin-hrobjid.
    select sobid into wa_sobid from HRP1001
    where
    OTYPE = 'S '       and
    PLVAR = '01'       and
    RSIGN = 'A'        and
    RELAT = '008'      and
    ISTAT = '1'        and
    BEGDA <= sy-datum  and
    ENDDA >= sy-datum  and
    sclas = 'P '       and
    objid = pp_lin-plans.
      move wa_sobid(8) to pp_lin-pernr.
      append pp_lin to pp_tab.
    endselect.
  endselect.

  if sy-subrc <> 0.
    move sy-subrc to subrc.
    message s016 with 'No employees found for' org_lin-hrobjid org_lin-stext.
    exit.
  endif.
  if pp_tab is initial.
    move '4'      to subrc.
    message s016 with 'No employees found for' org_lin-hrobjid org_lin-stext.
    exit.
  endif.

  select
  p1~plans
  p1~pernr
  p0~stat1
  p0~stat2
  p2~nachn
  p2~vorna
  p2~gbdat
  into pernr_lin
  from pa0001 as p1
  inner join pa0000 as p0
  on p1~pernr = p0~pernr
  inner join pa0002 as p2
  on p1~pernr = p2~pernr
  for all entries in pp_tab
  where
  p1~pernr = pp_tab-pernr and
  p1~begda <= sy-datum    and
  p1~endda >= sy-datum    and
  (
  p0~stat2  = '1'          or
  p0~stat2  = '3'
  )                       and
  p0~begda <= sy-datum    and
  p0~endda >= sy-datum    and
  p2~begda <= sy-datum    and
  p2~endda >= sy-datum.
    append pernr_lin to pernr_tab.
  endselect.

  if sy-subrc <> 0.
    move sy-subrc to subrc.
    message s016 with 'No employees found for' org_lin-hrobjid org_lin-stext.
    exit.
  endif.
  if pernr_tab is initial.
    move '4'      to subrc.
    message s016 with 'No employees found for' org_lin-hrobjid org_lin-stext.
    exit.
  endif.


  IF NOT control2 IS INITIAL.
    CALL METHOD control2->free.
    CLEAR control2.
  ENDIF.
  CREATE OBJECT control2
   EXPORTING
     container_name = 'CONTROL300'.

  IF NOT alv_cat2 IS INITIAL.
    CLEAR alv_cat2.
  ENDIF.

  CREATE OBJECT alv_cat2
  EXPORTING
  ref_structure = 'PERNR_LIN'
  ref_prog_name = progname.

  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'STAT1'
      heading          = 'Suspnd'
      long_text        = 'Suspnd'
      medium_text      = 'Suspnd'
      short_text       = 'Suspnd'
      use_text_s_m_l_r = 'R'.
  .
  CALL METHOD alv_cat2->set_field_text_strings
    EXPORTING
      field_name       = 'STAT2'
      heading          = 'Act/In'
      long_text        = 'Act/In'
      medium_text      = 'Act/In'
      short_text       = 'Act/In'
      use_text_s_m_l_r = 'R'.
  .

  IF NOT alv_sort2 IS INITIAL.
    CLEAR alv_sort2.
  ENDIF.

  CREATE OBJECT alv_sort2
  EXPORTING
  ref_structure = 'PERNR_LIN'
  ref_prog_name = progname
  first_n_fields_of_struc = 2.

  IF NOT alv_list2 IS INITIAL.
    CLEAR alv_list2.
  ENDIF.

  CREATE OBJECT alv_list2
  EXPORTING i_parent = control2.

  concatenate
  'Employees of'
  org_lin-hrobjid
  org_lin-stext
  into alv_layout2-grid_title separated by space.

  MOVE:
  'X'                     TO alv_layout2-smalltitle,
  'A'                     TO alv_layout2-sel_mode,
  ' '                     to alv_layout2-no_rowmark,
  'X'                     TO alv_layout2-no_merging,
  ' '                     TO alv_layout2-no_toolbar,
  'X'                     TO alv_layout2-no_totline,
  'X'                     TO alv_layout2-cwidth_opt,
  'X'                     TO alv_layout2-zebra.

  CALL METHOD alv_list2->set_table_for_first_display
    EXPORTING
      i_save          = 'A'
      is_layout       = alv_layout2
      is_print        = alv_print2
    CHANGING
      it_fieldcatalog = alv_cat2->alv_field_cat
      it_sort         = alv_sort2->alv_sort
      it_outtab       = pernr_tab.

  CALL METHOD cl_gui_cfw=>flush.


ENDFORM.                    " get_pernrs
*&---------------------------------------------------------------------*
*&      Form  mass_term
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM mass_term .

  clear:
  errors,
  warnings,
  successful,
  number_of_records,
  rep_tab.

  CALL METHOD ALV_LIST2->GET_SELECTED_ROWS
    IMPORTING
      ET_INDEX_ROWS = tab_ROWS
      ET_ROW_NO     = Tab_ROW_NOs.

  describe table tab_rows lines number_of_records.

  if number_of_records < 1.
    message s000 with 'No Employees Selected'.
    exit.
  endif.

  loop at tab_rows into lin_row.
    read table pernr_tab into pernr_lin index lin_row-index.

    if sy-subrc = 0.

      clear:
      rep_lin,
      subrc,
      messtab.

*Check if already suspended or inactive
      if pernr_lin-stat1 = '1'
      or pernr_lin-stat2 = '1'.
        move-corresponding pernr_lin to rep_lin.
        rep_lin-message = 'Already Inactive or Suspended. Record Skipped.'.
        move '2' to rep_lin-led.
        add 1 to warnings.
        append rep_lin to rep_tab.
        continue.
      endif.

      write pernr_lin-pernr to bdc_pernr.
      write op_begda        to bdc_begda.

      CALL FUNCTION 'Z_MASS_SUSPENSIONS'
        EXPORTING
*   CTU            = 'X'
*    MODE           = 'A'
*   UPDATE         = 'L'
*   GROUP          =
*   USER           =
*   KEEP           =
*   HOLDDATE       =
*   NODATA         = '/'
          PERNR          = bdc_pernr
*   CHOIC          = '0'
*   SUBTY          = '13'
          BEGDA          = bdc_begda
*   MASSG          = '01'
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
        move 'Suspension Successful' to rep_lin-message.
        MOVE '3' TO rep_lin-led.
      ENDIF.

*Recollect EE data
      select
        p1~plans
        p1~pernr
        p0~stat1
        p0~stat2
        p2~nachn
        p2~vorna
        p2~gbdat
        into pernr_lin
        from pa0001 as p1
        inner join pa0000 as p0
        on p1~pernr = p0~pernr
        inner join pa0002 as p2
        on p1~pernr = p2~pernr
        where
        p1~pernr = pernr_lin-pernr and
        p1~begda <= op_begda    and
        p1~endda >= op_begda    and
        p0~begda <= op_begda    and
        p0~endda >= op_begda    and
        p2~begda <= op_begda    and
        p2~endda >= op_begda.

        move-corresponding pernr_lin to rep_lin.

        append rep_lin to rep_tab.

      endselect.
    endif.
  endloop.


  IF NOT control3 IS INITIAL.
    CALL METHOD control3->free.
    CLEAR control3.
  ENDIF.

  CREATE OBJECT control3
   EXPORTING
     container_name = 'CONTROL400'.

  IF NOT alv_cat3 IS INITIAL.
    CLEAR alv_cat3.
  ENDIF.

  CREATE OBJECT alv_cat3
  EXPORTING
  ref_structure = 'REP_LIN'
  ref_prog_name = progname.


  CALL METHOD alv_cat3->set_field_text_strings
    EXPORTING
      field_name       = 'STAT1'
      heading          = 'Suspnd'
      long_text        = 'Suspnd'
      medium_text      = 'Suspnd'
      short_text       = 'Suspnd'
      use_text_s_m_l_r = 'R'.
  .
  CALL METHOD alv_cat3->set_field_text_strings
    EXPORTING
      field_name       = 'STAT2'
      heading          = 'Act/In'
      long_text        = 'Act/In'
      medium_text      = 'Act/In'
      short_text       = 'Act/In'
      use_text_s_m_l_r = 'R'.
  .

  IF NOT alv_sort3 IS INITIAL.
    CLEAR alv_sort3.
  ENDIF.

  CREATE OBJECT alv_sort3
  EXPORTING
  ref_structure = 'REP_LIN'
  ref_prog_name = progname
  first_n_fields_of_struc = 2.

  IF NOT alv_list3 IS INITIAL.
    CLEAR alv_list3.
  ENDIF.

  CREATE OBJECT alv_list3
  EXPORTING i_parent = control3.

  concatenate
  'Suspension Results for Employees of'
  org_lin-hrobjid
  org_lin-stext
  into alv_layout3-grid_title separated by space.

  MOVE:
*  'CELL'                  to alv_layout3-stylefname,
  'X'                     TO alv_layout3-smalltitle,
  ' '                     TO alv_layout3-sel_mode,
  'X'                     to alv_layout3-no_rowmark,
  'X'                     TO alv_layout3-no_merging,
  ' '                     TO alv_layout3-no_toolbar,
  'X'                     TO alv_layout3-no_totline,
  'X'                     TO alv_layout3-cwidth_opt,
  'LED'                   TO alv_layout3-excp_fname,
  'X'                     TO alv_layout3-zebra.

  CALL METHOD alv_list3->set_table_for_first_display
    EXPORTING
      i_save          = 'A'
      is_layout       = alv_layout3
      is_print        = alv_print3
    CHANGING
      it_fieldcatalog = alv_cat3->alv_field_cat
      it_sort         = alv_sort3->alv_sort
      it_outtab       = rep_tab.

  CALL METHOD cl_gui_cfw=>flush.

ENDFORM.                    " mass_term
*&---------------------------------------------------------------------*
*&      Form  mass_rehire
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM mass_rehire .

  clear:
  errors,
  warnings,
  successful,
  number_of_records,
  rep_tab.

  CALL METHOD ALV_LIST2->GET_SELECTED_ROWS
    IMPORTING
      ET_INDEX_ROWS = tab_ROWS
      ET_ROW_NO     = Tab_ROW_NOs.

  describe table tab_rows lines number_of_records.

  if number_of_records < 1.
    message s000 with 'No Employees Selected'.
    exit.
  endif.

  loop at tab_rows into lin_row.
    read table pernr_tab into pernr_lin index lin_row-index.

    if sy-subrc = 0.

      clear:
      rep_lin,
      subrc,
      messtab.

*Check if already reinstated or active
      if pernr_lin-stat2 = '3'.
        move-corresponding pernr_lin to rep_lin.
        rep_lin-message = 'Already Active or Reinstated. Record Skipped.'.
        move '2' to rep_lin-led.
        add 1 to warnings.
        append rep_lin to rep_tab.
        continue.
*or not Inactive from Suspension action
      elseif pernr_lin-stat1 <> '1'
        and pernr_lin-stat2 = '1'.
        move-corresponding pernr_lin to rep_lin.
        rep_lin-message = 'Employee NOT Inactive from Previous Suspension. Record Skipped.'.
        move '2' to rep_lin-led.
        add 1 to warnings.
        append rep_lin to rep_tab.
        continue.
      endif.

      write pernr_lin-pernr to bdc_pernr.
      write op_begda        to bdc_begda.

      CALL FUNCTION 'Z_MASS_REHIRES'
        EXPORTING
*   CTU            = 'X'
*   MODE           = 'A'
*   UPDATE         = 'L'
*   GROUP          =
*   USER           =
*   KEEP           =
*   HOLDDATE       =
*   NODATA         = '/'
          PERNR          = bdc_pernr
*   CHOIC          = '0'
*   SUBTY          = '23'
          BEGDA          = bdc_begda
*   MASSG          = '01'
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
        move 'Reinstatement Successful' to rep_lin-message.
        MOVE '3' TO rep_lin-led.
      ENDIF.

*Recollect EE data
      select
        p1~plans
        p1~pernr
        p0~stat1
        p0~stat2
        p2~nachn
        p2~vorna
        p2~gbdat
        into pernr_lin
        from pa0001 as p1
        inner join pa0000 as p0
        on p1~pernr = p0~pernr
        inner join pa0002 as p2
        on p1~pernr = p2~pernr
        where
        p1~pernr = pernr_lin-pernr and
        p1~begda <= op_begda    and
        p1~endda >= op_begda    and
        p0~begda <= op_begda    and
        p0~endda >= op_begda    and
        p2~begda <= op_begda    and
        p2~endda >= op_begda.

        move-corresponding pernr_lin to rep_lin.

        append rep_lin to rep_tab.

      endselect.
    endif.
  endloop.


  IF NOT control3 IS INITIAL.
    CALL METHOD control3->free.
    CLEAR control3.
  ENDIF.

  CREATE OBJECT control3
   EXPORTING
     container_name = 'CONTROL400'.

  IF NOT alv_cat3 IS INITIAL.
    CLEAR alv_cat3.
  ENDIF.

  CREATE OBJECT alv_cat3
  EXPORTING
  ref_structure = 'REP_LIN'
  ref_prog_name = progname.


  CALL METHOD alv_cat3->set_field_text_strings
    EXPORTING
      field_name       = 'STAT1'
      heading          = 'Suspnd'
      long_text        = 'Suspnd'
      medium_text      = 'Suspnd'
      short_text       = 'Suspnd'
      use_text_s_m_l_r = 'R'.
  .
  CALL METHOD alv_cat3->set_field_text_strings
    EXPORTING
      field_name       = 'STAT2'
      heading          = 'Act/In'
      long_text        = 'Act/In'
      medium_text      = 'Act/In'
      short_text       = 'Act/In'
      use_text_s_m_l_r = 'R'.
  .

  IF NOT alv_sort3 IS INITIAL.
    CLEAR alv_sort3.
  ENDIF.

  CREATE OBJECT alv_sort3
  EXPORTING
  ref_structure = 'REP_LIN'
  ref_prog_name = progname
  first_n_fields_of_struc = 2.

  IF NOT alv_list3 IS INITIAL.
    CLEAR alv_list3.
  ENDIF.

  CREATE OBJECT alv_list3
  EXPORTING i_parent = control3.

  concatenate
  'Reinstatement Results for Employees of'
  org_lin-hrobjid
  org_lin-stext
  into alv_layout3-grid_title separated by space.

  MOVE:
  'X'                     TO alv_layout3-smalltitle,
  ' '                     TO alv_layout3-sel_mode,
  'X'                     to alv_layout3-no_rowmark,
  'X'                     TO alv_layout3-no_merging,
  ' '                     TO alv_layout3-no_toolbar,
  'X'                     TO alv_layout3-no_totline,
  'X'                     TO alv_layout3-cwidth_opt,
  'LED'                   TO alv_layout3-excp_fname,
  'X'                     TO alv_layout3-zebra.

  CALL METHOD alv_list3->set_table_for_first_display
    EXPORTING
      i_save          = 'A'
      is_layout       = alv_layout3
      is_print        = alv_print3
    CHANGING
      it_fieldcatalog = alv_cat3->alv_field_cat
      it_sort         = alv_sort3->alv_sort
      it_outtab       = rep_tab.

*  SET HANDLER handler->handle_hotspot_click FOR alv_list1.
*  SET HANDLER handler->handle_double_click  FOR alv_list1.
*  SET HANDLER handler->handle_top_of_page FOR alv_list1.

  CALL METHOD cl_gui_cfw=>flush.

ENDFORM.                    " mass_rehire
