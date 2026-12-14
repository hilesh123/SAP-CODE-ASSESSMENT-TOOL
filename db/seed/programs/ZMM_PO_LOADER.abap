REPORT zmm_po_loader.

DATA lt_ekko TYPE STANDARD TABLE OF ekko.
DATA ls_ekpo TYPE ekpo.

START-OF-SELECTION.
  SELECT * FROM ekko INTO TABLE lt_ekko.
  LOOP AT lt_ekko INTO DATA(ls_ekko).
    SELECT SINGLE * FROM ekpo INTO ls_ekpo WHERE ebeln = ls_ekko-ebeln.
    WRITE: / ls_ekpo-ebeln, ls_ekpo-matnr.
  ENDLOOP.
