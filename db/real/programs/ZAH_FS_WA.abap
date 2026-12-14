REPORT  zah_fs_wa.
DATA:
  gs_sbook TYPE sbook,
  gt_sbook TYPE TABLE OF sbook.

FIELD-SYMBOLS: <sbook> TYPE sbook.

SELECT-OPTIONS: so_car FOR gs_sbook-carrid.

SELECT *
  FROM sbook
  INTO TABLE gt_sbook
  WHERE carrid IN so_car.

PERFORM time USING 'WA'.
PERFORM time USING 'FS'.

*---------------------------------------------------------------------*
FORM time
USING value(fs_or_wa) TYPE c.
  DATA:
    lv_time1 TYPE i,
    lv_time2 TYPE i.

  GET RUN TIME FIELD lv_time1.

  CASE fs_or_wa.
    WHEN 'WA'.
      LOOP AT gt_sbook
        INTO gs_sbook.
      ENDLOOP.
    WHEN 'FS'.
      LOOP AT gt_sbook
        ASSIGNING <sbook>.
      ENDLOOP.
  ENDCASE.

  GET RUN TIME FIELD lv_time2.
  lv_time1 = lv_time2 - lv_time1.
  WRITE: / lv_time1, fs_or_wa.
ENDFORM.                    "time
