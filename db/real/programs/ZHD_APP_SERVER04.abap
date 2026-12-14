REPORT zhd_app_server04.


TYPES: BEGIN OF ty_data,
         id      TYPE char10,
         country TYPE char2,
         name    TYPE char20,
         city    TYPE char20,
         pin     TYPE char6,
         code    TYPE char2,
       END OF ty_data.

PARAMETERS: pa_file TYPE string DEFAULT '/usr/sap/tmp/customer_data2.txt' LOWER CASE.

DATA: lt_data   TYPE TABLE OF ty_data,
      ls_data   TYPE ty_data,
      lv_line   TYPE string,
      lt_split  TYPE TABLE OF string,
      lv_val    TYPE string,
      lt_vals   TYPE TABLE OF string,
      lv_idx    TYPE i,
      lt_fcat   TYPE slis_t_fieldcat_alv,
      ls_fcat   TYPE slis_fieldcat_alv.

START-OF-SELECTION.

  OPEN DATASET pa_file FOR INPUT IN TEXT MODE ENCODING DEFAULT.

  IF sy-subrc EQ 0.

    " Read file line by line and parse into structure
    DO.
      CLEAR: lv_line.
      READ DATASET pa_file INTO lv_line.
      IF sy-subrc <> 0.
        EXIT.
      ENDIF.

      CLEAR: ls_data, lt_split, lt_vals.

      " Split line by '#' or tab delimiter
      SPLIT lv_line AT '#' INTO TABLE lt_split.

      LOOP AT lt_split INTO lv_val.
        CONDENSE lv_val.
        IF lv_val IS NOT INITIAL.
          APPEND lv_val TO lt_vals.
        ENDIF.
      ENDLOOP.

      " Map fields sequentially
      lv_idx = 1.
      READ TABLE lt_vals INTO lv_val INDEX lv_idx. ls_data-id = lv_val.       lv_idx = lv_idx + 1.
      READ TABLE lt_vals INTO lv_val INDEX lv_idx. ls_data-country = lv_val. lv_idx = lv_idx + 1.
      READ TABLE lt_vals INTO lv_val INDEX lv_idx. ls_data-name = lv_val.    lv_idx = lv_idx + 1.
      READ TABLE lt_vals INTO lv_val INDEX lv_idx. ls_data-city = lv_val.    lv_idx = lv_idx + 1.
      READ TABLE lt_vals INTO lv_val INDEX lv_idx. ls_data-pin = lv_val.     lv_idx = lv_idx + 1.
      READ TABLE lt_vals INTO lv_val INDEX lv_idx. ls_data-code = lv_val.

      IF ls_data-id IS NOT INITIAL.
        APPEND ls_data TO lt_data.
      ENDIF.
    ENDDO.

    CLOSE DATASET pa_file.

    " Build Field Catalog for neat columns
    CLEAR ls_fcat. ls_fcat-fieldname = 'ID'.      ls_fcat-seltext_m = 'Customer ID'. APPEND ls_fcat TO lt_fcat.
    CLEAR ls_fcat. ls_fcat-fieldname = 'COUNTRY'. ls_fcat-seltext_m = 'Country'.     APPEND ls_fcat TO lt_fcat.
    CLEAR ls_fcat. ls_fcat-fieldname = 'NAME'.    ls_fcat-seltext_m = 'Name'.        APPEND ls_fcat TO lt_fcat.
    CLEAR ls_fcat. ls_fcat-fieldname = 'CITY'.    ls_fcat-seltext_m = 'City'.        APPEND ls_fcat TO lt_fcat.
    CLEAR ls_fcat. ls_fcat-fieldname = 'PIN'.     ls_fcat-seltext_m = 'PIN Code'.    APPEND ls_fcat TO lt_fcat.
    CLEAR ls_fcat. ls_fcat-fieldname = 'CODE'.    ls_fcat-seltext_m = 'Code'.        APPEND ls_fcat TO lt_fcat.

    " Display in a neat ALV Grid (Box format)
    IF lt_data IS NOT INITIAL.
      CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
        EXPORTING
          it_fieldcat = lt_fcat
        TABLES
          t_outtab    = lt_data.
    ELSE.
      MESSAGE 'No records found to display' TYPE 'I'.
    ENDIF.

  ELSE.
    MESSAGE 'File open failed' TYPE 'E'.
  ENDIF.
