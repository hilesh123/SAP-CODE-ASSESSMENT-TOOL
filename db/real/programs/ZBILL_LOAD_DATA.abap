REPORT zbill_load_data.

*--------------------------------------------------*
* DATA DECLARATION
*--------------------------------------------------*

DATA: gt_cust  TYPE STANDARD TABLE OF zsf_customer,
      gs_cust  TYPE zsf_customer,

      gt_items TYPE STANDARD TABLE OF zsf_bill_items1,
      gs_item  TYPE zsf_bill_items1,

      gv_cust_count TYPE i,
      gv_item_count TYPE i.

START-OF-SELECTION.

*--------------------------------------------------*
* CUSTOMER MASTER DATA
*--------------------------------------------------*

  PERFORM add_cust USING 'C001' 'Ramesh Traders'      'Hyderabad'.
  PERFORM add_cust USING 'C002' 'Sunrise Electronics' 'Chennai'.
  PERFORM add_cust USING 'C003' 'Lakshmi Stores'      'Bengaluru'.
  PERFORM add_cust USING 'C004' 'Metro Supplies'      'Mumbai'.
  PERFORM add_cust USING 'C005' 'Kiran Enterprises'   'Pune'.
  PERFORM add_cust USING 'C006' 'Balaji Agencies'     'Vijayawada'.
  PERFORM add_cust USING 'C007' 'Global Tech Hub'     'Noida'.
  PERFORM add_cust USING 'C008' 'Sai Distributors'    'Warangal'.
  PERFORM add_cust USING 'C009' 'Venkat Mart'         'Visakhapatnam'.
  PERFORM add_cust USING 'C010' 'Orbit Systems'       'Kolkata'.

*--------------------------------------------------*
* BILLING ITEM DATA
*--------------------------------------------------*

* Customer C001 - Total 107000

  PERFORM add_item USING 'C001' '001'
    'MAT-LAPTOP-01' 2 '100000.00'.

  PERFORM add_item USING 'C001' '002'
    'MAT-MOUSE-02' 5 '2500.00'.

  PERFORM add_item USING 'C001' '003'
    'MAT-KEYBRD-03' 3 '4500.00'.

* Customer C002 - Total 46600

  PERFORM add_item USING 'C002' '001'
    'MAT-MOBILE-01' 2 '46000.00'.

  PERFORM add_item USING 'C002' '002'
    'MAT-CHARGER-01' 3 '600.00'.

* Customer C003 - Total 24100

  PERFORM add_item USING 'C003' '001'
    'MAT-CHAIR-01' 2 '10000.00'.

  PERFORM add_item USING 'C003' '002'
    'MAT-TABLE-01' 1 '8000.00'.

  PERFORM add_item USING 'C003' '003'
    'MAT-LAMP-01' 3 '6100.00'.

* Customer C004 - Total 11400

  PERFORM add_item USING 'C004' '001'
    'MAT-PRINTER-01' 1 '6400.00'.

  PERFORM add_item USING 'C004' '002'
    'MAT-PAPER-01' 10 '5000.00'.

* Customer C005 - Total 35200

  PERFORM add_item USING 'C005' '001'
    'MAT-MONITOR-01' 2 '20000.00'.

  PERFORM add_item USING 'C005' '002'
    'MAT-KEYBOARD-02' 4 '15200.00'.

* Customer C006 - Total 15300

  PERFORM add_item USING 'C006' '001'
    'MAT-DESK-01' 1 '5000.00'.

  PERFORM add_item USING 'C006' '002'
    'MAT-MOUSE-03' 2 '4300.00'.

  PERFORM add_item USING 'C006' '003'
    'MAT-CABLE-01' 5 '6000.00'.

* Customer C007 - Total 278000

  PERFORM add_item USING 'C007' '001'
    'MAT-SERVER-01' 2 '200000.00'.

  PERFORM add_item USING 'C007' '002'
    'MAT-STORAGE-01' 2 '78000.00'.

* Customer C008 - Total 66000

  PERFORM add_item USING 'C008' '001'
    'MAT-ROUTER-01' 2 '30000.00'.

  PERFORM add_item USING 'C008' '002'
    'MAT-SWITCH-01' 2 '20000.00'.

  PERFORM add_item USING 'C008' '003'
    'MAT-CABLE-02' 10 '16000.00'.

* Customer C009 - Total 60000

  PERFORM add_item USING 'C009' '001'
    'MAT-TABLET-01' 2 '40000.00'.

  PERFORM add_item USING 'C009' '002'
    'MAT-HEADSET-01' 4 '20000.00'.

* Customer C010 - Total 79200

  PERFORM add_item USING 'C010' '001'
    'MAT-COMPUTER-01' 2 '40000.00'.

  PERFORM add_item USING 'C010' '002'
    'MAT-UPS-01' 2 '25000.00'.

  PERFORM add_item USING 'C010' '003'
    'MAT-WEBCAM-01' 4 '14200.00'.

*--------------------------------------------------*
* INSERT OR UPDATE DATABASE RECORDS
*--------------------------------------------------*

  MODIFY zsf_customer FROM TABLE gt_cust.

  IF sy-subrc <> 0.
    ROLLBACK WORK.
    MESSAGE 'Customer data loading failed' TYPE 'E'.
  ENDIF.

  MODIFY zsf_bill_items1 FROM TABLE gt_items.

  IF sy-subrc <> 0.
    ROLLBACK WORK.
    MESSAGE 'Billing item data loading failed' TYPE 'E'.
  ENDIF.

  COMMIT WORK AND WAIT.

*--------------------------------------------------*
* DISPLAY RESULTS
*--------------------------------------------------*

  DESCRIBE TABLE gt_cust LINES gv_cust_count.
  DESCRIBE TABLE gt_items LINES gv_item_count.

  WRITE: / 'SMARTFORM BILLING DATA LOAD'.
  ULINE.

  WRITE: / 'Customers loaded :', gv_cust_count.
  WRITE: / 'Billing items loaded:', gv_item_count.

  WRITE: / 'Database update completed successfully'.

*--------------------------------------------------*
* FORM TO ADD CUSTOMER
*--------------------------------------------------*

FORM add_cust USING p_id   TYPE zsf_customer-cust_id
                    p_name TYPE zsf_customer-cust_name
                    p_city TYPE zsf_customer-city.

  CLEAR gs_cust.

  gs_cust-cust_id   = p_id.
  gs_cust-cust_name = p_name.
  gs_cust-city      = p_city.

  APPEND gs_cust TO gt_cust.

ENDFORM.

*--------------------------------------------------*
* FORM TO ADD BILLING ITEM
*--------------------------------------------------*

FORM add_item USING p_cust_id TYPE zsf_bill_items1-cust_id
                    p_item_no TYPE zsf_bill_items1-item_no
                    p_mat_id  TYPE zsf_bill_items1-material_id
                    p_qty     TYPE zsf_bill_items1-qty
                    p_amount  TYPE zsf_bill_items1-line_amt.

  CLEAR gs_item.

  gs_item-cust_id    = p_cust_id.
  gs_item-item_no    = p_item_no.
  gs_item-material_id = p_mat_id.
  gs_item-qty        = p_qty.
  gs_item-line_amt   = p_amount.

  APPEND gs_item TO gt_items.

ENDFORM.
