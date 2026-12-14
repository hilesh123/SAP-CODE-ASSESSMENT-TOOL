*&---------------------------------------------------------------------*
*& Report  ZHD_SALES_BAPI03
*&---------------------------------------------------------------------*
*& Display Sales Order Details using BAPI
*& BAPI used: BAPISDORDER_GETDETAILEDLIST
*&---------------------------------------------------------------------*
REPORT zhd_sales_bapi03.

PARAMETERS: p_vbeln TYPE vbak-vbeln OBLIGATORY.   " Sales Order Number

*----------------------------------------------------------------------*
* Data Declarations
*----------------------------------------------------------------------*
DATA: ls_bapi_view        TYPE order_view,
      lt_sales_documents  TYPE TABLE OF sales_key,
      ls_sales_document   TYPE sales_key,

      lt_order_headers    TYPE TABLE OF bapisdhd,
      lt_order_items      TYPE TABLE OF bapisdit,
      lt_order_schedules  TYPE TABLE OF bapisdhedu,
      lt_order_business   TYPE TABLE OF bapisdbusi,
      lt_order_partners   TYPE TABLE OF bapisdpart,
      lt_order_address    TYPE TABLE OF bapisdcoad,
      lt_order_status_h   TYPE TABLE OF bapisdhdst,
      lt_order_status_i   TYPE TABLE OF bapisditst,
      lt_order_conditions TYPE TABLE OF bapisdcond.

*----------------------------------------------------------------------*
* Start of Selection
*----------------------------------------------------------------------*
START-OF-SELECTION.

  " 1. Set the view flags
  CLEAR ls_bapi_view.
  ls_bapi_view-header     = 'X'.
  ls_bapi_view-item       = 'X'.
  ls_bapi_view-sdschedule = 'X'.
  ls_bapi_view-business   = 'X'.
  ls_bapi_view-partner    = 'X'.
  ls_bapi_view-address    = 'X'.
  ls_bapi_view-status_h   = 'X'.
  ls_bapi_view-status_i   = 'X'.
  ls_bapi_view-sdcond     = 'X'.

  " 2. Pass Sales Order number (with leading zeros)
  CLEAR ls_sales_document.
  ls_sales_document-vbeln = |{ p_vbeln ALPHA = IN }|.
  APPEND ls_sales_document TO lt_sales_documents.

  " 3. Call the BAPI
  CALL FUNCTION 'BAPISDORDER_GETDETAILEDLIST'
    EXPORTING
      i_bapi_view             = ls_bapi_view
      i_memory_read           = 'A'
    TABLES
      sales_documents         = lt_sales_documents
      order_headers_out       = lt_order_headers
      order_items_out         = lt_order_items
      order_schedules_out     = lt_order_schedules
      order_business_out      = lt_order_business
      order_partners_out      = lt_order_partners
      order_address_out       = lt_order_address
      order_statusheaders_out = lt_order_status_h
      order_statusitems_out   = lt_order_status_i
      order_conditions_out    = lt_order_conditions.

  " 4. Check if data found
  IF lt_order_headers IS INITIAL.
    MESSAGE 'No data found for the given Sales Order' TYPE 'I'.
    RETURN.
  ENDIF.

  "---- Header Data ----
  WRITE: / '========== SALES ORDER HEADER =========='.
  LOOP AT lt_order_headers INTO DATA(ls_header).
    WRITE: / 'Sales Order     :', ls_header-doc_number,
           / 'Document Type   :', ls_header-doc_type,
           / 'Sales Org       :', ls_header-sales_org,
           / 'Distribution Ch :', ls_header-distr_chan,
           / 'Division        :', ls_header-division,
           / 'Document Date   :', ls_header-doc_date,
           / 'Requested Deliv.:', ls_header-req_date_h,
           / 'Currency        :', ls_header-currency,
           / 'Net Value       :', ls_header-net_val_hd,      " Correct field
           / 'Sales Office    :', ls_header-sales_off,
           / 'Sales Group     :', ls_header-sales_grp.
  ENDLOOP.

  "---- Item Data ----
  SKIP 2.
  WRITE: / '========== SALES ORDER ITEMS =========='.
  WRITE: / 'Item', 10 'Material', 30 'Description', 55 'Quantity', 70 'Unit', 80 'Net Value'.
  ULINE.

  LOOP AT lt_order_items INTO DATA(ls_item).
    WRITE: / ls_item-itm_number,
           10 ls_item-material,
           30 ls_item-short_text,
           55 ls_item-req_qty,
           70 ls_item-sales_unit,
           80 ls_item-net_value.
  ENDLOOP.

  "---- Partners (Sold-to is available here) ----
  SKIP 2.
  WRITE: / '========== PARTNERS =========='.
  LOOP AT lt_order_partners INTO DATA(ls_partner).
    WRITE: / 'Partner Function :', ls_partner-partn_role,
           '  Partner Number  :', ls_partner-customer.
  ENDLOOP.

  "---- Schedule Lines ----
  SKIP 2.
  WRITE: / '========== SCHEDULE LINES =========='.
  LOOP AT lt_order_schedules INTO DATA(ls_sched).
    WRITE: / 'Item           :', ls_sched-itm_number,
           '  Schedule Line :', ls_sched-sched_line,
           '  Date          :', ls_sched-req_date,
           '  Quantity      :', ls_sched-req_qty.
  ENDLOOP.

  "---- Header Status ----
  SKIP 2.
  WRITE: / '========== HEADER STATUS =========='.
  LOOP AT lt_order_status_h INTO DATA(ls_status_h).
    WRITE: / 'Overall Status       :', ls_status_h-prc_stat_h,     " Correct field
           / 'Delivery Status      :', ls_status_h-deliv_stat,     " Correct field
           / 'Billing Status       :', ls_status_h-billstatus,     " Correct field
           / 'Overall Rejection    :', ls_status_h-overallrej.     " Correct field
  ENDLOOP.
