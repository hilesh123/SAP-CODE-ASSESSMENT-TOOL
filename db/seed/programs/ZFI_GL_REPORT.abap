REPORT zfi_gl_report.

DATA lt_bseg TYPE STANDARD TABLE OF bseg.

START-OF-SELECTION.
  SELECT * FROM bseg INTO TABLE lt_bseg UP TO 100000 ROWS.
  LOOP AT lt_bseg ASSIGNING FIELD-SYMBOL(<ls_bseg>).
    WRITE: / <ls_bseg>-belnr, <ls_bseg>-dmbtr.
  ENDLOOP.
