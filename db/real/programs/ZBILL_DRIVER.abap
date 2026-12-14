REPORT zbill_driver.

DATA: ls_header TYPE zst_bill_hdr,
      lt_items  TYPE STANDARD TABLE OF zst_bill_itm,
      ls_item   TYPE zst_bill_itm,
      lv_fname  TYPE rs38l_fnam,
      ls_ctrl   TYPE ssfctrlop,
      ls_opts   TYPE ssfcompop.

CONSTANTS gc_form TYPE tdsfname VALUE 'Z_SIMPLE_BIL'.

START-OF-SELECTION.

* Header data
ls_header-bill_no   = 'BILL000001'.
ls_header-cus_name = 'Ramesh Traders'.
ls_header-bill_date = sy-datum.

* First item
ls_item-item_no    = '001'.
ls_item-material_id = 'MAT-LAPTOP-01'.
ls_item-qty         = 2.
ls_item-line_amt    = '100000.00'.
APPEND ls_item TO lt_items.

* Second item
CLEAR ls_item.
ls_item-item_no     = '002'.
ls_item-material_id = 'MAT-MOUSE-02'.
ls_item-qty         = 5.
ls_item-line_amt    = '2500.00'.
APPEND ls_item TO lt_items.

* Third item
CLEAR ls_item.
ls_item-item_no     = '003'.
ls_item-material_id = 'MAT-KEYBRD-03'.
ls_item-qty         = 3.
ls_item-line_amt    = '4500.00'.
APPEND ls_item TO lt_items.

* Get generated SmartForm function module
CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
  EXPORTING
    formname           = gc_form
  IMPORTING
    fm_name            = lv_fname
  EXCEPTIONS
    no_form            = 1
    no_function_module = 2
    OTHERS             = 3.

IF sy-subrc <> 0.
  MESSAGE 'Error getting SmartForm function module name'
    TYPE 'E'.
ENDIF.

* Print preview settings
ls_ctrl-preview   = 'X'.
ls_ctrl-no_dialog = 'X'.
ls_opts-tddest    = 'LP01'.
ls_opts-tdnoprev  = space.

* Call SmartForm
CALL FUNCTION lv_fname
  EXPORTING
    control_parameters = ls_ctrl
    output_options     = ls_opts
    is_header          = ls_header
  TABLES
    it_items           = lt_items
  EXCEPTIONS
    formatting_error   = 1
    internal_error     = 2
    send_error         = 3
    user_canceled      = 4
    OTHERS             = 5.

IF sy-subrc <> 0.
  MESSAGE 'Error while generating the SmartForm output'
    TYPE 'E'.
ENDIF.
