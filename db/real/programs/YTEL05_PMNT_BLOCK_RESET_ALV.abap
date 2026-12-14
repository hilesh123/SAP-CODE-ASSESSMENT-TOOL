*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_PMNT_BLOCK_RESET                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

* Change History of ALV Development                                    *
************************************************************************
* Program :   YTEL05_PMNT_BLOCK_RESET_ALV                              *
* Author:     Mihir Mashkaria. (C5063371)                              *
* Date:       04/10/2005.                                              *
*                                                                      *
*  1) There is no change in the report logic. All the changes are      *
*     related to the output format                                     *
*  2) The output has been shown using ABAP Objects (List Display)      *
*  3) The changes are marked with : Specified User name                *
*                                   and with Description               *
************************************************************************


REPORT  YTEL05_pmnt_block_reset
*******Start Of ALV Coding  03/10/2005 C5063371*************
NO STANDARD PAGE HEADING
*******End Of ALV Coding  03/10/2005   C5063371*************
.
DATA: lv_pmnt_block TYPE dzlspr
     ,lv_ctrtbu_id  TYPE cacs_s_ctrtbu_id_s-ctrtbu_id.

DATA: markfield1    TYPE c.
DATA: lv_docse      LIKE YTEL05_docse .
DATA: so_vert       LIKE RANGE OF cacs_ctrtbu-ctrtbu_id.
DATA: so_pmnt       TYPE RANGE OF dzlspr.
DATA: pa_date       LIKE sy-datum.
DATA: pa_appl       TYPE cacsappl.
DATA: cacs_pmnt     LIKE indx-srtfd.
DATA: lv_stm_ty     LIKE tcacs_stmty-stm_typ
     ,lv_trisys     LIKE tcacs_trisys
     ,lv_docse_stm  LIKE YTEL05_docse.


IMPORT so_vert so_pmnt pa_date pa_appl FROM
                                            MEMORY ID cacs_pmnt.

*----------------------------------------------------------------------*
*Now the application is right and its allowed for the user to acces the
* information
***********************************************************
* Check what if the user already want to leave the program.
***********************************************************
CHECK sy-subrc = 0.

*Get Documents with reserve marked with the choosen select-options
PERFORM select_documents TABLES so_vert so_pmnt
                         USING pa_date .

*******Start Of ALV Coding  03/10/2005 C5063371*************
TYPE-POOLS: slis.

CONSTANTS: gc_true(1) VALUE 'X',
           gc_append(1) VALUE 'Y'.

DATA: gt_outtab1 TYPE TABLE OF cacs_s_pmnt_block_reset_alv1,
      gs_outtab1 TYPE cacs_s_pmnt_block_reset_alv1,
      gt_outtab2 TYPE TABLE OF YTEL05_docse,
      gs_outtab2 TYPE YTEL05_docse.

DATA: gv_repid TYPE sy-repid.

*...  5 Definition is later
CLASS lcl_handle_events DEFINITION DEFERRED.

DATA: gr_events TYPE REF TO lcl_handle_events,
      gr_table TYPE REF TO cl_salv_table, "For ALV Display
      gt_rows TYPE salv_t_row.

*---------------------------------------------------------------------*
*       CLASS lcl_handle_events DEFINITION
*---------------------------------------------------------------------*
*  define a local class for handling events of cl_salv_table
*---------------------------------------------------------------------*
CLASS lcl_handle_events DEFINITION.
  PUBLIC SECTION.
    METHODS:
      on_top_of_page FOR EVENT top_of_page OF cl_salv_events_table
        IMPORTING r_top_of_page page table_index,

      on_user_command FOR EVENT added_function OF cl_salv_events
        IMPORTING e_salv_function. "Method to handle user actions.


ENDCLASS.                    "lcl_handle_events DEFINITION

*---------------------------------------------------------------------*
*       CLASS lcl_handle_events IMPLEMENTATION
*---------------------------------------------------------------------*
*  implement the events for handling the events of cl_salv_table
*---------------------------------------------------------------------*
CLASS lcl_handle_events IMPLEMENTATION.

*  "on_top_of_page
  METHOD on_top_of_page.

    DATA: lr_content TYPE REF TO cl_salv_form_element.

*... create the content
    PERFORM create_alv_form_content CHANGING lr_content.

*... set the content
    r_top_of_page->set_content( lr_content ).
  ENDMETHOD.                    "on_top_of_page

* On User Command
  METHOD on_user_command.
    PERFORM handle_user_command USING e_salv_function.
  ENDMETHOD.                    "on_after_salv_function

ENDCLASS.                    "lcl_handle_events IMPLEMENTATION
*******End Of ALV Coding  03/10/2005   C5063371*************


******Start Of ALV Commenting 03/10/2005  C5063371**********
*SET PF-STATUS '0001'.
******End Of ALV Commenting  03/10/2005   C5063371**********


*******Start Of ALV Coding  03/10/2005 C5063371*************
END-OF-SELECTION.
  IF NOT gt_outtab1[] IS INITIAL.
    PERFORM alv_output.
  ENDIF.
*******End Of ALV Coding  03/10/2005   C5063371*************

******Start Of ALV Commenting 03/10/2005  C5063371**********
*AT USER-COMMAND.
*  CASE sy-ucomm.
**Button with Payment_block reset choosen
*    WHEN  'LIST'.
*      SET PF-STATUS '0002'.
*      DO.
*        CLEAR markfield1.
*        READ LINE sy-index
*             FIELD VALUE markfield1.
*        IF sy-subrc NE 0. EXIT. ENDIF.
*        CHECK markfield1 NE space.
*
*        PERFORM check_posting_possible.
*
*        CALL FUNCTION 'YTEL05_PMNT_GET_PAYINFO'
*          EXPORTING
*            i_docse     = lv_docse
*            i_appl      = pa_appl
*          IMPORTING
*            e_stm_ty    = lv_stm_ty
*            e_docse_stm = lv_docse_stm
*            e_trisys    = lv_trisys.
*
*        CASE lv_trisys-payee_id.
*          WHEN 'FI  '.
**Check the document in FI
*            PERFORM check_ac_document USING pa_appl.
**Check the document in HR
*          WHEN 'HR  '.
**Removed for transporting reasons
*            DATA: lv_dochd     LIKE YTEL05_dochd .
*
*            CALL FUNCTION 'YTEL05_PMNT_POST_RES_HR'
*              EXPORTING
*                i_docse     = lv_docse
*                i_appl      = pa_appl
*                i_stm_ty    = lv_stm_ty
*                i_trisys    = lv_trisys
*                i_docse_stm = lv_docse_stm
*              IMPORTING
*                e_dochd     = lv_dochd
*              EXCEPTIONS
*                hr_error    = 1.
*            PERFORM update_docse
*                            USING
*                             lv_dochd-doc_id
*                             lv_dochd-post_year
*                             lv_docse-settl_pos.
*
**Check the document in IS-CS
*          WHEN 'ISCD'.
*            CALL FUNCTION 'YTEL05_PMNT_POST_RES_ISCD'
*              EXPORTING
*                i_docse     = lv_docse
*                i_appl      = pa_appl
*                i_stm_ty    = lv_stm_ty
*                i_trisys    = lv_trisys
*                i_docse_stm = lv_docse_stm
*              IMPORTING
*                e_dochd     = lv_dochd
*              EXCEPTIONS
*                iscd_error  = 1.
*            IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*            ENDIF.
*            PERFORM update_docse
*                            USING
*                             lv_dochd-doc_id
*                             lv_dochd-post_year
*                             lv_docse-settl_pos.
*
*          WHEN OTHERS.
*        ENDCASE.
*      ENDDO.
*
**Button for select all rows choosen
*    WHEN 'ALL'.
*
*      DO.
*        READ LINE sy-index
*             FIELD VALUE markfield1.
*
*        IF sy-subrc NE 0. EXIT. ENDIF.
*
*        MODIFY CURRENT LINE
*        FIELD VALUE markfield1 FROM 'X'.
*
*      ENDDO.
**Button for unselect all rows choosen
*    WHEN 'UNDOALL'.
*      DO.
*        READ LINE sy-index
*             FIELD VALUE markfield1.
*
*        IF sy-subrc NE 0. EXIT. ENDIF.
*
*        MODIFY CURRENT LINE
*        FIELD VALUE markfield1 FROM ' '.
*      ENDDO.
*    WHEN 'REFRESH'.
*      NEW-PAGE WITH-HEADING WITH-TITLE.
*      SET PF-STATUS '0001'.
*      PERFORM select_documents TABLES so_vert so_pmnt
*                               USING  pa_date .
*    WHEN 'BACK'.
*      EXIT.
*
*  ENDCASE.
******End Of ALV Commenting  03/10/2005   C5063371**********

*&---------------------------------------------------------------------*
*&      Form  Update_docse
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LV_DOCHD_DOC_ID  text
*      -->P_LV_DOCHD_POST_YEAR  text
*      -->P_LV_DOCSE_SETTL_POS  text
*----------------------------------------------------------------------*
FORM update_docse USING    p_lv_dochd_doc_id
                           p_lv_dochd_post_year
                           p_lv_docse_settl_pos.

*local declarations
  DATA: lv_ts TYPE cacstimestamp.

*DB Conversion get the timestamp for database changes
  CALL FUNCTION 'YTEL05_DB_UPDATE_TS_GET'
    IMPORTING
      ev_timestamp = lv_ts.

*-Update the Pmnt-block mark in the Commision system (reset it with
*-blank)
  UPDATE YTEL05_docse "DBC_OK
    SET pmnt_block = ''
        upd_timestamp = lv_ts
  WHERE doc_id     = p_lv_dochd_doc_id
    AND post_year  = p_lv_dochd_post_year
    AND settl_pos  = p_lv_docse_settl_pos.

  IF sy-subrc <> 0.
    MESSAGE a507(cacspy). " database error
*    message id sy-msgid type sy-msgty number sy-msgno
*            with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ROLLBACK WORK.
  ENDIF.
ENDFORM.                    " Update_docse

INCLUDE YTEL05_pmnt_block_reset_alvf07.

**********Start Of Coding C5063371 03/10/2005*************************
*&---------------------------------------------------------------------*
*&      Form  ALV_OUTPUT
*&---------------------------------------------------------------------*
*       Subroutine to display ALV output
*----------------------------------------------------------------------*
FORM alv_output .

  DATA: lr_grid   TYPE REF TO cl_salv_form_layout_grid,
        lr_columns TYPE REF TO cl_salv_columns_table,
        lr_functions TYPE REF TO cl_salv_functions,
        lr_events TYPE REF TO cl_salv_events_table,
        lr_selections TYPE REF TO cl_salv_selections.


  gv_repid = sy-repid.

  CREATE OBJECT lr_grid.

* Create the ALV list...
  TRY.
      cl_salv_table=>factory(
        EXPORTING
          list_display = gc_true
        IMPORTING
          r_salv_table  =  gr_table
        CHANGING
          t_table       =  gt_outtab1 ).
    CATCH cx_salv_msg.                                  "#EC NO_HANDLER
  ENDTRY.

*Set PF-Status
  gr_table->set_screen_status( EXPORTING
                                 report = gv_repid
                                 pfstatus = 'STANDARD_ALV'
                                 set_functions = gr_table->c_functions_all ).

*SETTING ALL FUNCTIONS
  lr_functions = gr_table->get_functions( ).
  lr_functions->set_all( gc_true ).

  lr_columns = gr_table->get_columns( ).

*TO PERFORM COLUMN SPECIFIC SETTING
  PERFORM set_columns_alv USING lr_columns.

  lr_events = gr_table->get_event( ).

  CREATE OBJECT gr_events.

* register to the event TOP_OF_PAGE
  SET HANDLER gr_events->on_top_of_page FOR lr_events.

*... register to the event after_salv_FUNCTION
  SET HANDLER gr_events->on_user_command FOR lr_events.

*...  7 selections
  lr_selections = gr_table->get_selections( ).

*...  7.1 set selection mode
  lr_selections->set_selection_mode( if_salv_c_selection_mode=>multiple ).


  gr_table->display( ).

ENDFORM.                    " ALV_OUTPUT

*&---------------------------------------------------------------------*
*&      Form  handle_user_command
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_E_SALV_FUNCTION  text
*----------------------------------------------------------------------*
FORM handle_user_command USING iv_function TYPE salv_de_function.


  CASE iv_function.

*Button with Payment_block reset choosen
    WHEN  'LIST'.

*******Start Of ALV Coding  03/10/2005 C5063371*************
      CLEAR gt_rows[].
      PERFORM get_selections USING gt_rows.
      CALL SCREEN 200.
*******End Of ALV Coding  03/10/2005   C5063371*************


******Start Of ALV Commenting 03/10/2005  C5063371**********
*Button for select all rows choosen
*    WHEN 'ALL'.

*      DO.
*        READ LINE sy-index
*             FIELD VALUE markfield1.
*
*        IF sy-subrc NE 0. EXIT. ENDIF.
*
*        MODIFY CURRENT LINE
*        FIELD VALUE markfield1 FROM 'X'.
*
*      ENDDO.
******End Of ALV Commenting  03/10/2005   C5063371**********


******Start Of ALV Commenting 03/10/2005  C5063371**********
*Button for unselect all rows choosen
*    WHEN 'UNDOALL'.

*      DO.
*        READ LINE sy-index
*             FIELD VALUE markfield1.
*
*        IF sy-subrc NE 0. EXIT. ENDIF.
*
*        MODIFY CURRENT LINE
*        FIELD VALUE markfield1 FROM ' '.
*
*      ENDDO.
******End Of ALV Commenting  03/10/2005   C5063371**********

    WHEN 'REFRESH'.

      PERFORM select_documents TABLES so_vert so_pmnt
                               USING  pa_date .

*******Start Of ALV Coding  03/10/2005 C5063371*************
      IF NOT gt_outtab1[] IS INITIAL.
        PERFORM alv_output.
      ENDIF.
*******End Of ALV Coding  03/10/2005   C5063371*************

    WHEN 'BACK'.
      EXIT.

  ENDCASE.

ENDFORM.                    " handle_after_salv_function


*&---------------------------------------------------------------------*
*&      Form  SET_COLUMNS_ALV
*&---------------------------------------------------------------------*
*       Subroutine to perform column specific settings
*----------------------------------------------------------------------*
*      --> IR_COLUMNS  Columns
*----------------------------------------------------------------------*
FORM set_columns_alv   USING ir_columns TYPE REF TO
                             cl_salv_columns_table.

  DATA:    lr_column TYPE REF TO cl_salv_column_table.
  DATA : lv_text_l TYPE scrtext_l,
         lv_text_m TYPE scrtext_m,
         lv_text_s TYPE scrtext_s,
         LV_HDR_LEN(6) TYPE n.

  clear: lv_text_l, lv_text_m, lv_text_s.
  MOVE text-902 TO : lv_text_l, lv_text_m, lv_text_s.
  clear lv_hdr_len.
  lv_hdr_len = strlen( text-902 ).
  TRY.
      lr_column ?= ir_columns->get_column( 'SETTLE_DATE' ).
      lr_column->set_long_text( lv_text_l ).
      lr_column->set_medium_text( lv_text_m ).
      lr_column->set_short_text( lv_text_s ).
      lr_column->set_output_length( lv_hdr_len ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column ?= ir_columns->get_column( 'PMNT_BLOCK' ).
      lr_column->set_output_length( '13' ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  clear: lv_text_l, lv_text_m, lv_text_s.
  MOVE text-903 TO : lv_text_l, lv_text_m, lv_text_s.
  TRY.
      lr_column ?= ir_columns->get_column( 'DUE_CONAMNT' ).
      lr_column->set_long_text( lv_text_l ).
      lr_column->set_medium_text( lv_text_m ).
      lr_column->set_short_text( lv_text_s ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  clear: lv_text_l, lv_text_m, lv_text_s.
  MOVE text-904 TO : lv_text_l, lv_text_m, lv_text_s.
  clear lv_hdr_len.
  lv_hdr_len = strlen( text-904 ).
  TRY.
      lr_column ?= ir_columns->get_column( 'CON_CURR' ).
      lr_column->set_long_text( lv_text_l ).
      lr_column->set_medium_text( lv_text_m ).
      lr_column->set_short_text( lv_text_s ).
      lr_column->set_output_length( lv_hdr_len ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column ?= ir_columns->get_column( 'POST_YEAR' ).
      lr_column->set_technical( ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column ?= ir_columns->get_column( 'STMTYPE_ID' ).
      lr_column->set_technical( ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

ENDFORM.                    " SET_COLUMNS_ALV

*&---------------------------------------------------------------------*
*&      Form  CREATE_ALV_FORM_CONTENT
*&---------------------------------------------------------------------*
*       Subroutine to set content of top-of-list
*----------------------------------------------------------------------*
*      <--> CR_CONTENT Content of top-of-list
*----------------------------------------------------------------------*
FORM create_alv_form_content      CHANGING cr_content TYPE REF TO
                                       cl_salv_form_element.

  DATA:  lr_grid   TYPE REF TO cl_salv_form_layout_grid,
         lr_text  TYPE REF TO cl_salv_form_text,
         lr_layout_data_grid TYPE REF TO cl_salv_form_layout_data_grid.

  DATA : lv_date(10),
         lv_page(5),
         lv_title_length TYPE i,
         lv_width TYPE string,
         lv_length1 TYPE i,
         lv_width1 TYPE string,
         lv_list_width TYPE int4.


  CREATE OBJECT lr_grid.

  WRITE sy-datum TO lv_date.

***heading 1.
  lr_grid->set_column_count( 3 ). "Setting number of columns = 3

*Calling FM to get width of ALV list
  CALL FUNCTION 'REUSE_ALV_LIST_LAYOUT_INFO_GET'
    IMPORTING
      e_width       = lv_list_width  "lv_list_width = width of ALV list
    EXCEPTIONS
      no_infos      = 1
      program_error = 2
      OTHERS        = 3.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  lv_title_length = STRLEN( text-901 ).
  lv_width = lv_title_length.

  lv_length1 = ( lv_list_width - lv_title_length ) / 2.
  lv_width1 = lv_length1.

  lr_text = lr_grid->create_text(
       row = 1
       column = 1
       text = lv_date ).
  CLEAR lr_layout_data_grid.
  lr_layout_data_grid ?= lr_text->get_layout_data( ).
  lr_layout_data_grid->set_width( lv_width1 ).
  lr_layout_data_grid->set_h_align( 1 ).

  lr_text =  lr_grid->create_text(
         row = 1
         column = 2
         text = text-901 ).

  CLEAR lr_layout_data_grid.
  lr_layout_data_grid ?= lr_text->get_layout_data( ).
  lr_layout_data_grid->set_width( lv_width ).
  lr_layout_data_grid->set_h_align( 2 ).

  WRITE sy-pagno TO lv_page.

  lr_text =  lr_grid->create_text(
         row = 1
         column = 3
         text = lv_page ).

  CLEAR lr_layout_data_grid.
  lr_layout_data_grid ?= lr_text->get_layout_data( ).
  lr_layout_data_grid->set_width( lv_width1 ).
  lr_layout_data_grid->set_h_align( 3 ).

  lr_grid->add_row( ).

  cr_content = lr_grid.
ENDFORM.                    " CREATE_ALV_FORM_CONTENT

*&---------------------------------------------------------------------*
*&      Form  get_selections
*&---------------------------------------------------------------------*
*       Get selected rows
*----------------------------------------------------------------------*
*      <--> XT_ROWS Index of rows that are selected
*----------------------------------------------------------------------*
FORM get_selections USING xt_rows TYPE salv_t_row.

  DATA: lr_selections TYPE REF TO cl_salv_selections.

  lr_selections = gr_table->get_selections( ).
  xt_rows = lr_selections->get_selected_rows( ).

ENDFORM.                    " get_selections

*&---------------------------------------------------------------------*
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*       Display output using write statements
*----------------------------------------------------------------------*
MODULE status_0200 OUTPUT.

  DATA:
    ls_cell TYPE salv_s_cell.

*******Start Of ALV Coding  03/10/2005 C5063371*************
  DATA: lv_row TYPE i.

  LEAVE TO LIST-PROCESSING AND RETURN TO SCREEN 0.
*******End Of ALV Coding  03/10/2005   C5063371*************


  SET PF-STATUS '0002'.

******Start Of ALV Commenting 03/10/2005  C5063371**********
*      DO.
*        CLEAR markfield1.
*        READ LINE sy-index
*             FIELD VALUE markfield1.
*        IF sy-subrc NE 0. EXIT. ENDIF.
******End Of ALV Commenting  03/10/2005   C5063371**********

*******Start Of ALV Coding  03/10/2005 C5063371*************
  LOOP AT gt_rows INTO lv_row.
*******End Of ALV Coding  03/10/2005   C5063371*************

******Start Of ALV Commenting 03/10/2005  C5063371**********
*        CHECK markfield1 NE space.
******End Of ALV Commenting  03/10/2005   C5063371**********

*******Start Of ALV Coding  03/10/2005 C5063371*************
    CLEAR gs_outtab2.
    READ TABLE gt_outtab2 INDEX lv_row INTO gs_outtab2.
    CLEAR lv_docse.
    MOVE gs_outtab2 TO lv_docse.
*******End Of ALV Coding  03/10/2005   C5063371*************

    PERFORM check_posting_possible.

    CALL FUNCTION 'YTEL05_PMNT_GET_PAYINFO'
      EXPORTING
        i_docse     = lv_docse
        i_appl      = pa_appl
      IMPORTING
        e_stm_ty    = lv_stm_ty
        e_docse_stm = lv_docse_stm
        e_trisys    = lv_trisys.

    CASE lv_trisys-payee_id.
      WHEN 'FI  '.
*Check the document in FI
        PERFORM check_ac_document USING pa_appl.
*Check the document in HR
      WHEN 'HR  '.
*Removed for transporting reasons
        DATA: lv_dochd     LIKE YTEL05_dochd .

        CALL FUNCTION 'YTEL05_PMNT_POST_RES_HR'
          EXPORTING
            i_docse     = lv_docse
            i_appl      = pa_appl
            i_stm_ty    = lv_stm_ty
            i_trisys    = lv_trisys
            i_docse_stm = lv_docse_stm
          IMPORTING
            e_dochd     = lv_dochd
          EXCEPTIONS
            hr_error    = 1.
        PERFORM update_docse
                        USING
                         lv_dochd-doc_id
                         lv_dochd-post_year
                         lv_docse-settl_pos.

*Check the document in IS-CS
      WHEN 'ISCD'.
        CALL FUNCTION 'YTEL05_PMNT_POST_RES_ISCD'
          EXPORTING
            i_docse     = lv_docse
            i_appl      = pa_appl
            i_stm_ty    = lv_stm_ty
            i_trisys    = lv_trisys
            i_docse_stm = lv_docse_stm
          IMPORTING
            e_dochd     = lv_dochd
          EXCEPTIONS
            iscd_error  = 1.
        IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        ENDIF.
        PERFORM update_docse
                        USING
                         lv_dochd-doc_id
                         lv_dochd-post_year
                         lv_docse-settl_pos.

      WHEN OTHERS.
    ENDCASE.

******Start Of ALV Commenting 03/10/2005  C5063371**********
*      ENDDO.
******End Of ALV Commenting  03/10/2005   C5063371**********

*******Start Of ALV Coding  03/10/2005 C5063371*************
  ENDLOOP.

  LEAVE SCREEN.
*******End Of ALV Coding  03/10/2005   C5063371*************

ENDMODULE.                 " STATUS_0200  OUTPUT

*******End Of ALV Coding  03/10/2005   C5063371*************


******Start Of ALV Commenting 03/10/2005  C5063371**********
*  INCLUDE YTEL05_pmnt_block_reset_f001.
******End Of ALV Commenting  03/10/2005   C5063371**********
*  INCLUDE cacs_pmnt_block_reset_f001.

*******Start Of ALV Coding  03/10/2005 C5063371*************
INCLUDE YTEL05_pmnt_block_reset_alvf01.
*******End Of ALV Coding  03/10/2005   C5063371*************


INCLUDE YTEL05_pmnt_block_reset_alvf02.
*  INCLUDE cacs_pmnt_block_reset_f002.


INCLUDE YTEL05_pmnt_block_reset_alvf03.
*  INCLUDE cacs_pmnt_block_reset_f003.

INCLUDE cacs_pmnt_block_reset_f004.

INCLUDE cacs_pmnt_block_reset_f005.

INCLUDE cacs_pmnt_block_reset_f006.
