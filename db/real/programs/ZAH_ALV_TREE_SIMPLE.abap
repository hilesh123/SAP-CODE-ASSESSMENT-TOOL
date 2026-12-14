*&---------------------------------------------------------------------*
*& See also report  SALV_DEMO_TREE_SIMPLE
*&
REPORT  zah_alv_tree_simple.

DATA:
  gr_tree    TYPE REF TO cl_salv_tree,
  gt_flights TYPE TABLE OF dv_flights,
  gs_flight  TYPE dv_flights,
  connid_key TYPE lvc_nkey,
  flight_key TYPE lvc_nkey,
  gr_columns TYPE REF TO cl_salv_columns_tree.

NODES: spfli, sflight.

*----------------------------------------------------------------------*
START-OF-SELECTION.
  TRY.
      cl_salv_tree=>factory(
      IMPORTING
        r_salv_tree = gr_tree
      CHANGING
        t_table      = gt_flights ).
    CATCH cx_salv_no_new_data_allowed cx_salv_error.
      EXIT.
  ENDTRY.

  PERFORM build_header.

*----------------------------------------------------------------------*
GET spfli.
  CLEAR gs_flight.
  MOVE-CORRESPONDING spfli TO gs_flight.
  PERFORM add_line
    USING gs_flight ''
    CHANGING connid_key.

*----------------------------------------------------------------------*
GET sflight.
  CLEAR gs_flight.
  MOVE-CORRESPONDING sflight TO gs_flight.
  PERFORM add_line
    USING gs_flight connid_key
    CHANGING flight_key.

*----------------------------------------------------------------------*
END-OF-SELECTION.
  gr_tree->set_screen_status(
  pfstatus      =  'SALV_STANDARD'
  report        =  'SALV_DEMO_TREE_SIMPLE'
  set_functions =  gr_tree->c_functions_all ).

  gr_columns = gr_tree->get_columns( ).
  gr_columns->set_optimize( 'X' ).

  gr_tree->display( ).

*----------------------------------------------------------------------*
FORM build_header .
  DATA:
    lr_settings TYPE REF TO cl_salv_tree_settings,
    lv_title    TYPE salv_de_tree_text.

  lr_settings = gr_tree->get_tree_settings( ).
  lr_settings->set_hierarchy_header( 'Verbindungen'(hd1) ).
  lr_settings->set_hierarchy_size( 30 ).
  lr_settings->set_header( 'ALV Simple Tree'(tre) ).
ENDFORM.                    " build_header

*----------------------------------------------------------------------*
FORM add_line
  USING
    p_data_row TYPE dv_flights
    p_parent_key
  CHANGING p_current_key.

  DATA:
    lr_nodes TYPE REF TO cl_salv_nodes,
    lr_node  TYPE REF TO cl_salv_node.

  lr_nodes = gr_tree->get_nodes( ).

  TRY.
      lr_node = lr_nodes->add_node(
      related_node = p_parent_key
      data_row     = p_data_row
      relationship = cl_gui_column_tree=>relat_last_child ).

      lr_node->set_data_row( p_data_row ).
      p_current_key = lr_node->get_key( ).
    CATCH cx_salv_msg.
  ENDTRY.
ENDFORM.                    " add_line
