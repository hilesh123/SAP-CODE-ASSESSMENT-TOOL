REPORT zah_alv_om.
TYPE-POOLS: icon.

DATA: BEGIN OF gs_sbook.
INCLUDE TYPE sbook.
DATA: zahl TYPE i,
END OF gs_sbook,
  gt_sbook LIKE TABLE OF gs_sbook,

  alvy TYPE REF TO cl_salv_table,

  functions TYPE REF TO cl_salv_functions_list,
  display   TYPE REF TO cl_salv_display_settings,
  ueber     TYPE lvc_title,
  columns   TYPE REF TO cl_salv_columns,
  column    TYPE REF TO cl_salv_column.

SELECT-OPTIONS:
  so_car  FOR gs_sbook-carrid DEFAULT 'LH',
  so_con  FOR gs_sbook-connid DEFAULT '0400',
  so_date FOR gs_sbook-fldate.

INITIALIZATION.
  so_date-low = sy-datum - 60.
  so_date-high = sy-datum + 30.
  APPEND so_date.

START-OF-SELECTION.
  SELECT *
    FROM sbook
    INTO TABLE gt_sbook
    WHERE carrid IN so_car AND
          connid IN so_con AND
          fldate IN so_date.

  LOOP AT gt_sbook INTO gs_sbook.
    gs_sbook-zahl = sy-tabix.
    MODIFY gt_sbook FROM gs_sbook.
  ENDLOOP.

  TRY.
      CALL METHOD cl_salv_table=>factory
      EXPORTING
       list_display   = if_salv_c_bool_sap=>false
*    R_CONTAINER    =
*    CONTAINER_NAME =
        IMPORTING
          r_salv_table   = alvy
        CHANGING
          t_table        = gt_sbook.

*Funktionen
      CALL METHOD alvy->get_functions
        RECEIVING
          value = functions.

      CALL METHOD functions->set_all
*  EXPORTING
*    VALUE  = IF_SALV_C_BOOL_SAP=>TRUE
          .

*Anzeigeeigenschaften
      CALL METHOD alvy->get_display_settings
        RECEIVING
          value = display.

      CALL METHOD display->set_list_header
        EXPORTING
          value = 'Unser ALV OM'(AOM).

      CALL METHOD display->set_striped_pattern
        EXPORTING
          value = abap_true.

*Spalteneigenschaften
      CALL METHOD alvy->get_columns
        RECEIVING
          value = columns.

      CALL METHOD columns->get_column
        EXPORTING
          columnname = 'ZAHL'
        RECEIVING
          value      = column.

      CALL METHOD column->set_short_text
        EXPORTING
          value
          ='Zusatz'(add).

*ALV anzeigen
      CALL METHOD alvy->display.

    CATCH cx_root.
  ENDTRY.
