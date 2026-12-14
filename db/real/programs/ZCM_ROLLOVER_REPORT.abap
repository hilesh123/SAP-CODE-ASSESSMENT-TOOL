*&---------------------------------------------------------------------*
*& Report  ZZ_D059268_2_ROLLOVER_REPORT
*&
*&---------------------------------------------------------------------*
*& This program creates a reporting for Roll-Over Costs
*& The class zcl_assistance assists to create this reporting
*&---------------------------------------------------------------------*

REPORT zcm_rollover_report.

*Global Data
DATA: r_tree TYPE REF TO cl_salv_tree.


CLASS zcl_assistance DEFINITION.
  PUBLIC SECTION.
    TYPES: BEGIN OF lty_key,
      trans_id TYPE tb_rfha,
      ccode TYPE bukrs,
      key TYPE lvc_nkey,
    END OF lty_key.

    CLASS-DATA: lt_key            TYPE STANDARD TABLE OF lty_key,
                lt_linkages       TYPE zcm_t_linkage_like_data_base,
                lv_contract_size  TYPE vtideri-contract_size,
                lv_uom            TYPE zcm_s_rollover_costs-quantity_unit,
                lv_price_unit     TYPE zcm_s_rollover_costs-currency.

    CLASS-METHODS build_hierarchy       IMPORTING iv_ccode       TYPE bukrs
                                                  iv_trans_id    TYPE tb_rfha
                                        RETURNING VALUE(rv_head) TYPE REF TO cl_salv_node.

    CLASS-METHODS fill_data_rek         IMPORTING iv_node        TYPE REF TO cl_salv_node
                                        RETURNING VALUE(rs_this_rollover_data) TYPE zcm_s_rollover_costs.

    CLASS-METHODS fill_rollover_line    IMPORTING iv_this_node   TYPE REF TO cl_salv_node
                                                  is_child_node  TYPE salv_s_nodes
                                        CHANGING  cs_this_rollover_data TYPE zcm_s_rollover_costs.

    CLASS-METHODS fill_transaction_line IMPORTING iv_node        TYPE REF TO cl_salv_node
                                        CHANGING  cs_this_rollover_data TYPE zcm_s_rollover_costs.

    CLASS-METHODS build_header.

    CLASS-METHODS set_columns_technical IMPORTING ir_columns TYPE REF TO cl_salv_columns_tree.

    CLASS-METHODS add_transaction_line  IMPORTING iv_text TYPE lvc_value
                                        CHANGING  iv_key  TYPE lvc_nkey.

    CLASS-METHODS add_rollover_line     CHANGING  iv_key  TYPE lvc_nkey.

    CLASS-METHODS select_flows  IMPORTING iv_ccode TYPE bukrs
                                          iv_trans_id TYPE tb_rfha
                                          iv_pos_acc TYPE tpm_pos_account_fut
                                RETURNING VALUE(rt_flows) TYPE z_cm_ccode_and_trans_id.
  PROTECTED SECTION.
  PRIVATE SECTION.


ENDCLASS.

CLASS zcl_assistance IMPLEMENTATION.
  METHOD select_flows.
    DATA: lv_selection TYPE difs_selection_ranges,
          l_positionservice TYPE REF TO cl_positionservice_trq,
          lt_position TYPE trqy_position_obj,
          ls_position LIKE LINE OF lt_position,
          ls_product LIKE LINE OF lv_selection-product_category,
          ls_company_code LIKE LINE OF lv_selection-company_code,
          ls_trans LIKE LINE OF lv_selection-deal_number,
          ls_sec LIKE LINE OF lv_selection-security_id,
          ls_pos_acc LIKE LINE OF lv_selection-position_account.

    DATA: lt_lots TYPE trqy_lot_w_attr,
          ls_lots LIKE LINE OF lt_lots,
          lt_bustrans TYPE TABLE OF tpm_bustransid,
          lv_lot_bus TYPE tpm_bustransid.

    DATA: lo_bustrans TYPE REF TO cl_businesstransaction_trd,
          lo_bustrans2 TYPE REF TO cl_businesstransaction_trd,
          lv_bustransid TYPE tpm_bustransid,
          ls_flows LIKE LINE OF rt_flows,
          lt_pos_flows_lot TYPE trqy_pos_flow,
          ls_pos_flows_lot LIKE LINE OF lt_pos_flows_lot.
    lo_bustrans = cl_query_service_trd=>cls_get_persist_by_dealnr(
                                        EXPORTING
                                              im_company_code = iv_ccode
                                              im_deal_number  = iv_trans_id ).

    lo_bustrans->if_sortable_transaction_trg~get_attributes(
                                          IMPORTING
                                                ex_bustransid = lv_bustransid ).

* Specify Range
    ls_company_code-sign = 'I'.
    ls_company_code-option = 'EQ'.
    ls_company_code-low = iv_ccode.
    APPEND ls_company_code TO lv_selection-company_code.
    ls_sec-sign = 'I'.
    ls_sec-option = 'EQ'.
    ls_sec-low = 'CM_CU15'.
    APPEND ls_sec TO lv_selection-security_id.
    ls_trans-sign = 'I'.
    ls_trans-option = 'EQ'.
    ls_trans-low = iv_trans_id.
    APPEND ls_sec TO lv_selection-security_id.
    ls_pos_acc-sign = 'I'.
    ls_pos_acc-option = 'EQ'.
    ls_pos_acc-low = iv_pos_acc.
    APPEND ls_pos_acc TO lv_selection-position_account.


    l_positionservice =
               cl_positionservice_trq=>cls_get_positionservice_trq( ).

* Get Positions for range
    lt_position = l_positionservice->get_positions_by_diff( lv_selection ).

    DATA: lv_break TYPE abap_bool VALUE abap_false.

*find the right bustransid and the flow lots
    LOOP AT lt_position INTO ls_position.
      lt_lots = ls_position->getu_tab_lots_for_position( ).
      LOOP AT lt_lots INTO ls_lots.
        lv_lot_bus = ls_lots-lot->getu_bustransid( ).
        IF lv_bustransid = lv_lot_bus.
          lt_pos_flows_lot = ls_lots-lot->getu_tab_position_flows( ).
          lv_break = abap_true.
          EXIT.
        ENDIF.
      ENDLOOP.
      IF lv_break = abap_true.
        EXIT.
      ENDIF.
    ENDLOOP.

    CLEAR lv_lot_bus.

*fill all dealnumbers in the returning table
    LOOP AT lt_pos_flows_lot INTO ls_pos_flows_lot.

      lo_bustrans2 = cl_query_service_trd=>cls_get_persist_by_bustransid( EXPORTING
                                                                im_bustransid = ls_pos_flows_lot-trd_transaction ) .
      lo_bustrans2->if_business_transaction_trd~get_attributes(
       IMPORTING
         ex_company_code       = ls_flows-company_code    " Company Code
         ex_deal_number        = ls_flows-transaction_id    " Financial Transaction
        ).
      APPEND ls_flows TO rt_flows.
    ENDLOOP.
  ENDMETHOD.

  METHOD build_hierarchy.
    DATA: lv_last_key TYPE lvc_nkey,
          lv_text TYPE lvc_value,
          ls_key TYPE lty_key,
          ls_linkages LIKE LINE OF lt_linkages.

*Get all Open Position which are rolled over (Linkage Framework)
    lt_linkages = zcl_linkage_services=>select_line_for_trans_complete(
       EXPORTING
         iv_company_code   = iv_ccode    " Company Code
         iv_transaction_id = iv_trans_id    " Financial Transaction
     ).

*Create Node for first entry
    MOVE iv_trans_id TO lv_text.

    zcl_assistance=>add_transaction_line(
      EXPORTING
        iv_text = lv_text
      CHANGING
        iv_key  = lv_last_key
    ).

    ls_key-ccode = iv_ccode.
    ls_key-trans_id = iv_trans_id.
    ls_key-key = lv_last_key.

    TRY .
        rv_head = r_tree->get_nodes( )->get_node( lv_last_key ).
      CATCH cx_salv_msg.

    ENDTRY.
    APPEND ls_key TO lt_key.
    CLEAR ls_key.

*Go over all entries and build a hierarchie
    LOOP AT lt_linkages INTO ls_linkages.
      "If the first transaction in the ls_linkages was used before than get the key from this
      READ TABLE lt_key INTO ls_key WITH KEY trans_id = ls_linkages-transaction_1 ccode = ls_linkages-company_code_transaction_1.
      lv_last_key = ls_key-key.

      zcl_assistance=>add_rollover_line(
        CHANGING
          iv_key = lv_last_key
      ).

      MOVE ls_linkages-transaction_2 TO lv_text.
      zcl_assistance=>add_transaction_line(
        EXPORTING
          iv_text = lv_text
        CHANGING
          iv_key  = lv_last_key
      ).

*Maintain Key Table
      CLEAR ls_key.
      ls_key-ccode = ls_linkages-company_code_transaction_2.
      ls_key-trans_id = ls_linkages-transaction_2.
      ls_key-key = lv_last_key.
      APPEND ls_key TO lt_key.
      CLEAR ls_key.
    ENDLOOP.

    lv_uom = ls_linkages-quantity_unit.
  ENDMETHOD.

  METHOD fill_data_rek.
    DATA:  lt_child TYPE salv_t_nodes,
           ls_child TYPE salv_s_nodes,
           ls_child_rollover_costs TYPE zcm_s_rollover_costs.

    CLEAR rs_this_rollover_data.
    CLEAR ls_child_rollover_costs.

    TRY .
        lt_child = iv_node->get_children( ).
        LOOP AT lt_child INTO ls_child.
          "If there are nodes under it, then call this class again with this node
          ls_child_rollover_costs = fill_data_rek( ls_child-node ).

          rs_this_rollover_data-rolled_lots = rs_this_rollover_data-rolled_lots + ls_child_rollover_costs-rolled_lots + ls_child_rollover_costs-notrolled_lots.
          rs_this_rollover_data-total_roll_costs = rs_this_rollover_data-total_roll_costs + ls_child_rollover_costs-total_roll_costs.

        ENDLOOP.
      CATCH cx_salv_msg.
    ENDTRY.

    IF iv_node->get_text( ) = 'Rollover'.
      zcl_assistance=>fill_rollover_line(
        EXPORTING
          iv_this_node          = iv_node
          is_child_node         = ls_child
        CHANGING
          cs_this_rollover_data = rs_this_rollover_data
      ).
    ELSE.
      zcl_assistance=>fill_transaction_line(
        EXPORTING
          iv_node               = iv_node
        CHANGING
          cs_this_rollover_data = rs_this_rollover_data
      ).
    ENDIF.

    rs_this_rollover_data-rolled_quantity = rs_this_rollover_data-rolled_lots * lv_contract_size.
    rs_this_rollover_data-notrolled_quantity = rs_this_rollover_data-notrolled_lots * lv_contract_size.
    rs_this_rollover_data-quantity_unit = lv_uom.
    rs_this_rollover_data-currency = lv_price_unit.
    iv_node->set_data_row( rs_this_rollover_data ).
  ENDMETHOD.

  METHOD fill_rollover_line.
    DATA:  ls_key_parent TYPE lty_key,
           ls_key_child TYPE lty_key.

    "Data for get Future details
    DATA:   ls_future_parent TYPE bapi_ftr_getdetail_future,
            ls_general_parent TYPE bapi_ftr_getdetail,
            ls_future_child TYPE bapi_ftr_getdetail_future,
            ls_general_child TYPE bapi_ftr_getdetail,
            lt_ccode_and_trans_id TYPE STANDARD TABLE OF zcm_ccode_and_trans_id,
            ls_ccode_and_trans_id TYPE zcm_ccode_and_trans_id,
            ls_linkages LIKE LINE OF lt_linkages,
            lv_unit_counter TYPE i VALUE 0.

    CLEAR ls_key_parent.
    CLEAR ls_key_child.

    TRY .
        READ TABLE lt_key INTO ls_key_parent WITH KEY key = iv_this_node->get_parent( )->get_key( ).
        READ TABLE lt_key INTO ls_key_child WITH KEY key = is_child_node-key.
      CATCH cx_salv_msg.

    ENDTRY.


    IF ls_key_parent IS NOT INITIAL AND ls_key_child IS NOT INITIAL.

      CALL FUNCTION 'BAPI_FTR_FUTURE_GETDETAIL'
        EXPORTING
          companycode               = ls_key_parent-ccode
          financialtransaction      = ls_key_parent-trans_id
        IMPORTING
          returnfuture              = ls_future_parent
          returngeneralcontractdata = ls_general_parent.

*Get all flows
      lt_ccode_and_trans_id = zcl_assistance=>select_flows(
                            iv_ccode    = ls_key_parent-ccode
                            iv_trans_id = ls_key_parent-trans_id
                            iv_pos_acc  = ls_future_parent-position_account
                        ).

*calculate a average close price for one unit
      LOOP AT lt_ccode_and_trans_id INTO ls_ccode_and_trans_id.

        IF ls_ccode_and_trans_id-transaction_id ne ls_key_parent-trans_id.
          CALL FUNCTION 'BAPI_FTR_FUTURE_GETDETAIL'
            EXPORTING
              companycode               = ls_ccode_and_trans_id-company_code
              financialtransaction      = ls_ccode_and_trans_id-transaction_id
            IMPORTING
              returnfuture              = ls_future_parent
              returngeneralcontractdata = ls_general_parent.

          "For Average Calculation
          cs_this_rollover_data-pos_roll_costs = cs_this_rollover_data-pos_roll_costs + ls_future_parent-number_units * ls_future_parent-price.
          lv_unit_counter = lv_unit_counter + ls_future_parent-number_units.
        ENDIF.
      ENDLOOP.

      "Average for Closing Price
      cs_this_rollover_data-pos_roll_costs = cs_this_rollover_data-pos_roll_costs / lv_unit_counter.

      CALL FUNCTION 'BAPI_FTR_FUTURE_GETDETAIL'
        EXPORTING
          companycode               = ls_key_child-ccode
          financialtransaction      = ls_key_child-trans_id
        IMPORTING
          returnfuture              = ls_future_child
          returngeneralcontractdata = ls_general_child.

      READ TABLE lt_linkages INTO ls_linkages WITH KEY company_code_transaction_1 = ls_key_parent-ccode
                                                       company_code_transaction_2 = ls_key_child-ccode
                                                       transaction_1 = ls_key_parent-trans_id
                                                       transaction_2 = ls_key_child-trans_id.

      cs_this_rollover_data-pos_roll_costs = (  ls_future_child-price - cs_this_rollover_data-pos_roll_costs ) * ls_linkages-quantity.

**Calculate the difference between the Average Close Price and the Open Price from the next Transaction
*      cs_this_rollover_data-pos_roll_costs = cs_this_rollover_data-pos_roll_costs / lv_unit_counter * ( ls_linkages-quantity / lv_contract_size ).
*      "Attention: in the Framework you only have the quantity and not the lots
*      cs_this_rollover_data-pos_roll_costs = cs_this_rollover_data-pos_roll_costs - ls_linkages-quantity * ls_future_child-price.
      cs_this_rollover_data-total_roll_costs = cs_this_rollover_data-total_roll_costs + cs_this_rollover_data-pos_roll_costs.
    ENDIF.

  ENDMETHOD.

  METHOD fill_transaction_line.
    DATA:  ls_key_parent TYPE lty_key,
           ls_key_child TYPE lty_key,
           ls_key_this TYPE lty_key.

    "Data for get Future details
    DATA:   ls_future_child TYPE bapi_ftr_getdetail_future,
            ls_general_child TYPE bapi_ftr_getdetail,
            ls_future_this TYPE bapi_ftr_getdetail_future,
            ls_general_this TYPE bapi_ftr_getdetail,
            lt_ccode_and_trans_id TYPE STANDARD TABLE OF zcm_ccode_and_trans_id,
            ls_ccode_and_trans_id TYPE zcm_ccode_and_trans_id,
            ls_linkages LIKE LINE OF lt_linkages,
            lv_unit_counter TYPE i VALUE 0.

    CLEAR ls_linkages.
    CLEAR ls_key_parent.
    CLEAR ls_key_child.

    READ TABLE lt_key INTO ls_key_this WITH KEY key = iv_node->get_key( ).

    IF ls_key_this IS NOT INITIAL.
      cs_this_rollover_data-ccode = ls_key_this-ccode.
      cs_this_rollover_data-transaction_id = ls_key_this-trans_id.


      CALL FUNCTION 'BAPI_FTR_FUTURE_GETDETAIL'
        EXPORTING
          companycode               = ls_key_this-ccode
          financialtransaction      = ls_key_this-trans_id
        IMPORTING
          returnfuture              = ls_future_this
          returngeneralcontractdata = ls_general_this.

      cs_this_rollover_data-security_id = ls_future_this-security_id.

      IF lv_contract_size IS INITIAL.
        SELECT SINGLE contract_size FROM vtideri INTO lv_contract_size WHERE ranl = ls_future_this-security_id.
        lv_price_unit = ls_future_this-price_unit.
      ENDIF.

      TRY .
          READ TABLE lt_key INTO ls_key_parent WITH KEY key = iv_node->get_parent( )->get_parent( )->get_key( ).
        CATCH cx_salv_msg.

      ENDTRY.


      READ TABLE lt_linkages INTO ls_linkages WITH KEY company_code_transaction_1 = ls_key_parent-ccode
                                                       company_code_transaction_2 = cs_this_rollover_data-ccode
                                                       transaction_1 = ls_key_parent-trans_id
                                                       transaction_2 = cs_this_rollover_data-transaction_id.

      IF ls_linkages IS INITIAL.
        "For the head transaction
        cs_this_rollover_data-notrolled_lots = ls_future_this-number_units - cs_this_rollover_data-rolled_lots.
      ELSE.
        cs_this_rollover_data-notrolled_lots = ls_linkages-quantity / lv_contract_size - cs_this_rollover_data-rolled_lots.
      ENDIF.


*Realised and Unrealised P&L
      lt_ccode_and_trans_id = zcl_assistance=>select_flows(
                            iv_ccode    = ls_key_this-ccode
                            iv_trans_id = ls_key_this-trans_id
                            iv_pos_acc  = ls_future_this-position_account
                        ).

      LOOP AT lt_ccode_and_trans_id INTO ls_ccode_and_trans_id.

        IF ls_ccode_and_trans_id-transaction_id <> cs_this_rollover_data-transaction_id.
          CALL FUNCTION 'BAPI_FTR_FUTURE_GETDETAIL'
            EXPORTING
              companycode               = ls_ccode_and_trans_id-company_code
              financialtransaction      = ls_ccode_and_trans_id-transaction_id
            IMPORTING
              returnfuture              = ls_future_child
              returngeneralcontractdata = ls_general_child.
          cs_this_rollover_data-realised_p_and_l = cs_this_rollover_data-realised_p_and_l + ls_future_child-number_units * lv_contract_size * ( ls_future_child-price - ls_future_this-price ).
        ENDIF.
      ENDLOOP.
      DATA: lv_market_price TYPE atras-pktkur.

      CALL FUNCTION 'STOCK_RATE_SELECT'
        EXPORTING
          anlage_nummer = cs_this_rollover_data-security_id
          kursdatum_ges = sy-datum
        IMPORTING
          kurs_abs_proz = lv_market_price.
*        EXCEPTIONS
*          OTHERS        = 1.

*  ( -1 ) *, because profit is negativ and loss is positiv
      IF ls_future_this-beweg_art = '1500'.
        cs_this_rollover_data-unrealised_p_and_l = ( -1 ) * ( ls_future_this-number_units - ls_future_child-number_units ) * lv_contract_size * ( lv_market_price - ls_future_this-price ).
      ELSE.
        cs_this_rollover_data-unrealised_p_and_l = ( -1 ) * ( ls_future_this-number_units - ls_future_child-number_units ) * lv_contract_size * ( ls_future_this-price - lv_market_price ).
      ENDIF.



      "cs_this_rollover_data-unrealised_p_and_l = ( ls_future_this-number_units - ls_future_child-number_units ) * ( lv_market_price - ls_future_this-price ). "1 = Marktpreis!!

    ENDIF.

  ENDMETHOD.

  METHOD build_header.
    DATA: settings TYPE REF TO cl_salv_tree_settings.

    settings = r_tree->get_tree_settings( ).
    settings->set_hierarchy_header( 'Rollover Cost Report' ).
    settings->set_hierarchy_tooltip( 'Rollover Cost Report' ).
    settings->set_hierarchy_size( 30 ).

    DATA: title TYPE salv_de_tree_text.
    title = 'Rollover Cost Report'.
    settings->set_header( title ).
  ENDMETHOD.

  METHOD set_columns_technical.
    DATA: ir_column TYPE REF TO cl_salv_column.

    TRY.
        ir_column = ir_columns->get_column( 'MANDT' ).
        ir_column->set_technical( if_salv_c_bool_sap=>true ).
      CATCH cx_salv_not_found.                          "#EC NO_HANDLER
    ENDTRY.
  ENDMETHOD.

  METHOD add_transaction_line.
    DATA: nodes TYPE REF TO cl_salv_nodes,
          node TYPE REF TO cl_salv_node.
* working with nodes
    nodes = r_tree->get_nodes( ).
    TRY.
* add a new node
        node = nodes->add_node( related_node = iv_key
                                relationship =
                                cl_gui_column_tree=>relat_last_child
                                text = iv_text ).
* set color combination
        node->set_row_style( if_salv_c_tree_style=>emphasized_positive ).

        iv_key = node->get_key( ).
      CATCH cx_salv_msg.
    ENDTRY.
  ENDMETHOD.

  METHOD add_rollover_line.
    DATA: nodes TYPE REF TO cl_salv_nodes,
          node TYPE REF TO cl_salv_node.
    nodes = r_tree->get_nodes( ).
    TRY.
        node = nodes->add_node( related_node = iv_key
                                relationship =
                                  cl_gui_column_tree=>relat_last_child
                                text = 'Rollover' ).
        node->set_row_style( if_salv_c_tree_style=>emphasized_b ).
        iv_key = node->get_key( ).
      CATCH cx_salv_msg.
    ENDTRY.
  ENDMETHOD.

ENDCLASS.

*Selection
PARAMETERS:
 trans_id TYPE tb_rfha,
 ccode TYPE bukrs.



*Data Statement for Create the cl_salve_tree
DATA: lt_rollover_costs TYPE STANDARD TABLE OF zcm_s_rollover_costs,
      lv_head TYPE REF TO cl_salv_node.

DATA: gr_functions  TYPE REF TO cl_salv_functions_tree.



START-OF-SELECTION.


*Create Object Tree
  CALL METHOD cl_salv_tree=>factory
    IMPORTING
      r_salv_tree = r_tree
    CHANGING
      t_table     = lt_rollover_costs.

*Enable Toolbar Elements
  gr_functions = r_tree->get_functions( ).
  gr_functions->set_collapse( abap_true ).
  gr_functions->set_expand( abap_true ).
  gr_functions->set_layout_change( value = abap_true ).

*Set Tree Settings
  zcl_assistance=>build_header( ).

*Build the tree only with text for the line
  lv_head = zcl_assistance=>build_hierarchy(
    EXPORTING
      iv_ccode    = ccode
      iv_trans_id = trans_id
  ).

*fill the Lines of the tree with data
  zcl_assistance=>fill_data_rek( lv_head ).

END-OF-SELECTION.

*... set the columns technical
  DATA: r_columns TYPE REF TO cl_salv_columns_tree.

  r_columns = r_tree->get_columns( ).
  r_columns->set_optimize( 'X' ).

  zcl_assistance=>set_columns_technical( r_columns ).

*Display Tree
  CALL METHOD r_tree->display.
