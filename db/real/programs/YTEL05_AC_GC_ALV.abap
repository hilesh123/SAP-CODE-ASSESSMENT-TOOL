*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_AC_GC
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

*---------------------------------------------------------------------*
* Change History of ALV Development                                   *
***********************************************************************
* Program :   YTEL05_AC_GC_ALV                                        *
* Author:     Vijay Bhaskarudu (C5056148)                             *
* Date:       04/10/2005                                              *
*                                                                     *
*  1) There is no change in the report logic. All the changes are     *
*     related to the output format                                    *
*  2) The output has been shown using Object Model ALV Technology     *
*                                                                     *
***********************************************************************

******** Start of ALV Commenting by C5056148 on 04/10/2005 ************
*INCLUDE YTEL05_ac_gctop                         .    " global Data
*INCLUDE YTEL05_ac_gcf01.
*INCLUDE YTEL05_ac_gcf02.
*INCLUDE YTEL05_ac_gcf03.
*INCLUDE YTEL05_ac_gcf04.
*INCLUDE YTEL05_ac_gcf05.
*INCLUDE YTEL05_ac_gcf06.
********   End  of ALV Commenting by C5056148 on 04/10/2005 ***********

*********** Start of ALV Coding by C5056148 on 04/10/2005 *************
*>> SAP-Note 931874
*INCLUDE YTEL05_ac_gctop_alv                     .    " global Data
*INCLUDE YTEL05_ac_gcf01_alv.
*INCLUDE YTEL05_ac_gcf02.
*INCLUDE YTEL05_ac_gcf03.
*INCLUDE YTEL05_ac_gcf04.
*INCLUDE YTEL05_ac_gcf05_alv.
*INCLUDE YTEL05_ac_gcf06_alv.
INCLUDE YTEL05_ac_gc_alvtop.
INCLUDE YTEL05_ac_gc_alvf01.
INCLUDE YTEL05_ac_gc_alvf02.
INCLUDE YTEL05_ac_gc_alvf03.
INCLUDE YTEL05_ac_gc_alvf04.
INCLUDE YTEL05_ac_gc_alvf05.
INCLUDE YTEL05_ac_gc_alvf06.
*<< SAP-Note 931874
***********   End  of ALV Coding by C5056148 on 04/10/2005 ************



****************************************************************
START-OF-SELECTION.


* -- Kopftext ausgeben:
  PERFORM print_header.


  WHILE lv_flg_last_fetch = false.

* -- Abr.Plan.Pos. mit SES_YEAR <= p_year suchen:
    PERFORM get_old_locked_ses
      TABLES it_cacs_seshdm
             it_cacs_sesitm
      USING    p_year
      CHANGING lv_flg_last_fetch.

* -- Ergebnisse vorhanden?
    CHECK NOT it_cacs_seshdm IS INITIAL.
    CLEAR xnoresults.

* -- FFL_FROM/TO und FFL auslesen:
    PERFORM read_ffl_for_ses
      TABLES it_cacs_seshdm
             it_cacs_sesitm
       CHANGING lv_flg_error.

* -- Ergebniss ausgeben:
    PERFORM output_results_to_list
      TABLES it_cacs_seshdm
            it_cacs_sesitm.

  ENDWHILE.

*********** Start of ALV Coding by C5056148 on 04/10/2005 *************
*       Display the hierarchial sequential list
  PERFORM display_hierseq.
***********   End  of ALV Coding by C5056148 on 04/10/2005 ************

* -- Fusstext ausgeben:
  PERFORM print_footer
    USING xnoresults.



*********** Start of ALV Coding by C5056148 on 04/10/2005 *************

*&--------------------------------------------------------------------*
*&      Form  display_hierseq
*&--------------------------------------------------------------------*
*       Display the hierarchial sequential list
*---------------------------------------------------------------------*
*No interface parameters
*----------------------------------------------------------------------*

FORM display_hierseq.

  DATA:
    lt_binding TYPE salv_t_hierseq_binding,
    ls_binding TYPE salv_s_hierseq_binding,
    lr_functions TYPE REF TO cl_salv_functions_list,
    lr_content   TYPE REF TO cl_salv_form_element,
    lr_columns TYPE REF TO cl_salv_columns_hierseq,
    lr_column  TYPE REF TO cl_salv_column,
    lv_longtext   TYPE scrtext_l,
    lv_shorttext  TYPE scrtext_s,
    lv_mediumtext TYPE scrtext_m,
    lr_layout TYPE REF TO cl_salv_layout,
    ls_key    TYPE salv_s_layout_key.


*... create the binding information between master and slave
  ls_binding-master = 'COUNT1'.
  ls_binding-slave  = 'COUNT1'.
  APPEND ls_binding TO lt_binding.

*... create an ALV hierseq table
  TRY.
      cl_salv_hierseq_table=>factory(
        EXPORTING
          t_binding_level1_level2 = lt_binding
        IMPORTING
          r_hierseq               = gr_hierseq
        CHANGING
          t_table_level1           = gt_master
          t_table_level2           = gt_slave ).
    CATCH cx_salv_data_error cx_salv_not_found.
  ENDTRY.

*... activate ALV generic Functions
  lr_functions = gr_hierseq->get_functions( ).
  lr_functions->set_all( abap_true ).

*... to set the top of list
  PERFORM create_alv_form_content_top CHANGING lr_content.
  gr_hierseq->set_top_of_list( lr_content ).


*... *** MASTER Settings ***
*... set the columns technical
  TRY.
      lr_columns = gr_hierseq->get_columns( 1 ).
    CATCH cx_salv_not_found.
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'COUNT1' ).
      lr_column->set_technical( if_salv_c_bool_sap=>true ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'SES_YEAR' ).
      lr_column->set_output_length( 10 ).
      MOVE text-006 TO : lv_longtext, lv_mediumtext, lv_shorttext.
      lr_column->set_long_text( lv_longtext ).
      lr_column->set_medium_text( lv_mediumtext ).
      lr_column->set_short_text( lv_shorttext ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'SES_ID' ).
      lr_column->set_output_length( 110 ).
      MOVE text-007 TO : lv_longtext, lv_mediumtext, lv_shorttext.
      lr_column->set_long_text( lv_longtext ).
      lr_column->set_medium_text( lv_mediumtext ).
      lr_column->set_short_text( lv_shorttext ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.


*... *** SLAVE Settings ***
*... set the columns technical

  TRY.
      lr_columns = gr_hierseq->get_columns( 2 ).
    CATCH cx_salv_not_found.
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'COUNT1' ).
      lr_column->set_technical( if_salv_c_bool_sap=>true ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'SES_IT' ).
      lr_column->set_output_length( 10 ).
      MOVE text-008 TO : lv_longtext, lv_mediumtext, lv_shorttext.
      lr_column->set_long_text( lv_longtext ).
      lr_column->set_medium_text( lv_mediumtext ).
      lr_column->set_short_text( lv_shorttext ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'FFLSTATUS' ).
      lr_column->set_output_length( 25 ).
      MOVE text-009 TO : lv_longtext, lv_mediumtext, lv_shorttext.
      lr_column->set_long_text( lv_longtext ).
      lr_column->set_medium_text( lv_mediumtext ).
      lr_column->set_short_text( lv_shorttext ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'FFL_FROM' ).
      lr_column->set_output_length( 30 ).
      MOVE text-010 TO : lv_longtext, lv_mediumtext, lv_shorttext.
      lr_column->set_long_text( lv_longtext ).
      lr_column->set_medium_text( lv_mediumtext ).
      lr_column->set_short_text( lv_shorttext ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'FFL_TO' ).
      lr_column->set_output_length( 30 ).
      MOVE text-011 TO : lv_longtext, lv_mediumtext, lv_shorttext.
      lr_column->set_long_text( lv_longtext ).
      lr_column->set_medium_text( lv_mediumtext ).
      lr_column->set_short_text( lv_shorttext ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

  TRY.
      lr_column = lr_columns->get_column( 'FFL' ).
      lr_column->set_alignment( 1 ).
      lr_column->set_output_length( 20 ).
      MOVE text-012 TO : lv_longtext, lv_mediumtext, lv_shorttext.
      lr_column->set_long_text( lv_longtext ).
      lr_column->set_medium_text( lv_mediumtext ).
      lr_column->set_short_text( lv_shorttext ).
    CATCH cx_salv_not_found.                            "#EC NO_HANDLER
  ENDTRY.

*... set layout
  lr_layout = gr_hierseq->get_layout( ).

*...set the Layout Key
  ls_key-report = sy-repid.
  lr_layout->set_key( ls_key ).

*... set Layout save restriction
  lr_layout->set_save_restriction( 3 ).


*... display the table
  gr_hierseq->display( ).

ENDFORM.                    "display_hierseq

*&--------------------------------------------------------------------*
*&      Form  create_alv_form_content_top
*&--------------------------------------------------------------------*
*      This subroutine sets the top of list of ALV  list
*---------------------------------------------------------------------*
*      <->XR_CONTENT TYPE REF TO cl_salv_form_element
*---------------------------------------------------------------------*
FORM create_alv_form_content_top  CHANGING xr_content
                                      TYPE REF TO cl_salv_form_element.

  DATA: lr_grid   TYPE REF TO cl_salv_form_layout_grid, "local reference
        lv_title(140)  TYPE c.


  CREATE OBJECT lr_grid.      "creating an object to set the header inf.

  lr_grid->create_label(
                          row    = 1
                          column = 1
                          text   = sy-title ).

  CONCATENATE text-001 text-002 text-003
              p_year   text-004
              INTO lv_title SEPARATED BY space.

  lr_grid->create_label(
                          row    = 2
                          column = 1
                          text   = lv_title ).

  CALL METHOD cl_salv_form_content=>set
    EXPORTING
      value = lr_grid.

  xr_content = lr_grid.

ENDFORM.                    "create_alv_form_content_top


***********   End  of ALV Coding by C5056148 on 04/10/2005 ************
