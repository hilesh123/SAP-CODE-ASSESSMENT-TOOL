REPORT zmm_stock_list.

DATA: lv_material TYPE matnr,
      lv_text     TYPE char40,
      lv_line     TYPE char80.

START-OF-SELECTION.
  MOVE '000000000000000123' TO lv_material.
  MOVE 'Stock overview' TO lv_text.
  CONCATENATE lv_material lv_text INTO lv_line SEPARATED BY space.
  WRITE / lv_line.
