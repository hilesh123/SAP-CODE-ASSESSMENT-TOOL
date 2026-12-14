
REPORT zupload_notepad_data.

TYPES: BEGIN OF ty_data,
         id      TYPE char10,
         country TYPE char2,
         name    TYPE char20,
         city    TYPE char20,
         pin     TYPE char6,
         code    TYPE char2,
       END OF ty_data.

DATA: lt_data  TYPE TABLE OF ty_data,
      ls_data  TYPE ty_data,
      lt_file  TYPE TABLE OF string,
      lv_line  TYPE string,
      lv_file  TYPE string,
      lt_split TYPE TABLE OF string,
      lv_val   TYPE string,
      lt_vals  TYPE TABLE OF string,
      lv_idx   TYPE i,
      lt_fcat  TYPE slis_t_fieldcat_alv,
      ls_fcat  TYPE slis_fieldcat_alv.

PARAMETERS: p_file TYPE rlgrap-filename OBLIGATORY.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.
  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      program_name = syst-cprog
    IMPORTING
      file_name    = p_file.

START-OF-SELECTION.
  lv_file = p_file.

  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      filename = lv_file
      filetype = 'ASC'
    TABLES
      data_tab = lt_file
    EXCEPTIONS
      OTHERS   = 1.

  IF sy-subrc <> 0.
    MESSAGE 'Error while uploading file' TYPE 'E'.
  ENDIF.

  LOOP AT lt_file INTO lv_line.
    CLEAR: ls_data, lt_split, lt_vals.

    " Split by tab
    SPLIT lv_line AT cl_abap_char_utilities=>horizontal_tab INTO TABLE lt_split.

    " Collect only non-empty values
    LOOP AT lt_split INTO lv_val.
      CONDENSE lv_val.
      IF lv_val IS NOT INITIAL.
        APPEND lv_val TO lt_vals.
      ENDIF.
    ENDLOOP.

    " Assign in sequence: ID, Country, Name, City, PIN, Code
    lv_idx = 1.
    READ TABLE lt_vals INTO lv_val INDEX lv_idx.
    ls_data-id      = lv_val. lv_idx = lv_idx + 1.

    READ TABLE lt_vals INTO lv_val INDEX lv_idx.
    ls_data-country = lv_val. lv_idx = lv_idx + 1.

    READ TABLE lt_vals INTO lv_val INDEX lv_idx.
    ls_data-name    = lv_val. lv_idx = lv_idx + 1.

    READ TABLE lt_vals INTO lv_val INDEX lv_idx.
    ls_data-city    = lv_val. lv_idx = lv_idx + 1.

    READ TABLE lt_vals INTO lv_val INDEX lv_idx.
    ls_data-pin     = lv_val. lv_idx = lv_idx + 1.

    READ TABLE lt_vals INTO lv_val INDEX lv_idx.
    ls_data-code    = lv_val.

    IF ls_data-id IS NOT INITIAL.
      APPEND ls_data TO lt_data.
    ENDIF.
  ENDLOOP.

  " Field Catalog
  CLEAR ls_fcat. ls_fcat-fieldname = 'ID'.
        ls_fcat-seltext_m = 'ID'.
        APPEND ls_fcat TO lt_fcat.

  CLEAR ls_fcat. ls_fcat-fieldname = 'COUNTRY'.
        ls_fcat-seltext_m = 'Country'.
        APPEND ls_fcat TO lt_fcat.

  CLEAR ls_fcat. ls_fcat-fieldname = 'NAME'.
  ls_fcat-seltext_m = 'Name'.
  APPEND ls_fcat TO lt_fcat.

  CLEAR ls_fcat. ls_fcat-fieldname = 'CITY'.
        ls_fcat-seltext_m = 'City'.
        APPEND ls_fcat TO lt_fcat.

  CLEAR ls_fcat. ls_fcat-fieldname = 'PIN'.
        ls_fcat-seltext_m = 'PIN'.
        APPEND ls_fcat TO lt_fcat.

  CLEAR ls_fcat. ls_fcat-fieldname = 'CODE'.
        ls_fcat-seltext_m = 'Code'.
        APPEND ls_fcat TO lt_fcat.

  IF lt_data IS NOT INITIAL.
    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
        it_fieldcat = lt_fcat
      TABLES
        t_outtab    = lt_data.
  ELSE.
    MESSAGE 'No data found' TYPE 'I'.
  ENDIF.
