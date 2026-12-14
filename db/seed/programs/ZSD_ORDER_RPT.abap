REPORT zsd_order_rpt.

TYPES: BEGIN OF ty_order,
         vbeln TYPE vbak-vbeln,
         kunnr TYPE vbak-kunnr,
         netwr TYPE vbak-netwr,
         knumv TYPE vbak-knumv,
         name1 TYPE kna1-name1,
       END OF ty_order.

TYPES: BEGIN OF ty_konv,
         knumv TYPE konv-knumv,
         kposn TYPE konv-kposn,
         kschl TYPE konv-kschl,
         kbetr TYPE konv-kbetr,
       END OF ty_konv.

DATA: lt_orders    TYPE STANDARD TABLE OF ty_order,
      ls_order     TYPE ty_order,
      lv_name      TYPE kna1-name1,
      lt_konv      TYPE STANDARD TABLE OF ty_konv,
      ls_vbak      TYPE vbak,
      lv_matnr(18) TYPE c,
      lv_maktx     TYPE makt-maktx.

START-OF-SELECTION.

* Read recent sales orders
  SELECT vbeln kunnr netwr knumv FROM vbak
    INTO CORRESPONDING FIELDS OF TABLE lt_orders
    WHERE erdat >= sy-datum.

* Add customer name to each order
  LOOP AT lt_orders INTO ls_order.
    SELECT SINGLE name1 FROM kna1 INTO lv_name
      WHERE kunnr = ls_order-kunnr.
    ls_order-name1 = lv_name.
    MODIFY lt_orders FROM ls_order.
  ENDLOOP.

* Output
  LOOP AT lt_orders INTO ls_order.
    WRITE: / ls_order-vbeln, ls_order-kunnr, ls_order-name1, ls_order-netwr.
  ENDLOOP.

* Material description
  lv_matnr = '000000000000001234'.
  SELECT SINGLE maktx FROM makt INTO lv_maktx
    WHERE matnr = lv_matnr AND spras = sy-langu.
  WRITE: / lv_matnr, lv_maktx.

* Pricing conditions for one order
  SELECT SINGLE * FROM vbak INTO ls_vbak
    WHERE vbeln = '0000000001'.
  SELECT knumv kposn kschl kbetr FROM konv
    INTO TABLE lt_konv
    WHERE knumv = ls_vbak-knumv.
