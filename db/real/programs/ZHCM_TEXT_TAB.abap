REPORT  zhcm_text_tab MESSAGE-ID zhcm_translations.
* Assumption - number of fields - number of the key fields - to select / insert the translations
*            - one text field to be translated
PARAMETERS: p_tab     TYPE vim_name  OBLIGATORY,
            p_key(1)  TYPE n DEFAULT 3 OBLIGATORY.
PARAMETERS: p_lang(2).
PARAMETERS: p_file    TYPE ibipparms-path  OBLIGATORY.
PARAMETERS: p_col(3)  TYPE i DEFAULT 100,
            p_row(6)  TYPE i DEFAULT 90000.

FIELD-SYMBOLS: <fs_dyn_table>   TYPE STANDARD TABLE,
               <fs_dyn_wa>      TYPE any,
               <fs_field_name>  TYPE any.

DATA: BEGIN OF lt_intern OCCURS 0.
        INCLUDE STRUCTURE  alsmex_tabline.
DATA: END OF lt_intern.

DATA: new_line TYPE REF TO data,
      w_dref   TYPE REF TO data.

DATA: zlc           TYPE REF TO zcl_translation,
      lv_return     TYPE sy-subrc,
      lt_fields     TYPE abap_compdescr_tab,
      ls_fields     LIKE LINE OF lt_fields,
      ls_intern     LIKE LINE OF lt_intern,
      lv_filename   TYPE rlgrap-filename,
      lv_index      TYPE p,
      p_langu       LIKE t77rcf_func_t-langu.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.
  CALL FUNCTION 'F4_FILENAME'
    IMPORTING
      file_name = p_file.

START-OF-SELECTION.
* Convert language
  CALL FUNCTION 'CONVERSION_EXIT_ISOLA_INPUT'
      EXPORTING
        input                  = p_lang
      IMPORTING
        output                 = p_langu
* EXCEPTIONS
*   UNKNOWN_LANGUAGE       = 1
*   OTHERS                 = 2
              .
* Read excel data.

  lv_filename = p_file.

*  MESSAGE i003.
  CALL FUNCTION 'ALSM_EXCEL_TO_INTERNAL_TABLE'
    EXPORTING
      filename                = lv_filename
      i_begin_col             = 1
      i_begin_row             = 1
      i_end_col               = p_col
      i_end_row               = p_row
    TABLES
      intern                  = lt_intern
    EXCEPTIONS
      inconsistent_parameters = 1
      upload_ole              = 2
      OTHERS                  = 3.
  IF sy-subrc <> 0.
    MESSAGE w001.
    EXIT.
  ENDIF.

* Get the structure of the target table.
  CREATE OBJECT zlc.
  CALL METHOD zlc->get_table_fields
    EXPORTING
      iv_tabname = p_tab
    IMPORTING
      ev_result  = lv_return
    CHANGING
      ct_fields  = lt_fields. "Here are the fields client, language, the key
  "We generate the entries with the target language and the
  "translated text and using MODIFY DBTAB either overwrite or
  "insert the values into the table p_tab.
* Create the internal table and the line for the table corresponding to p_table.
  CALL METHOD zlc->create_dynamic_table(
    EXPORTING
      iv_table = p_tab
    CHANGING
      ct_ref   = w_dref ).

  ASSIGN w_dref->* TO <fs_dyn_table>.
  CREATE DATA new_line LIKE LINE OF <fs_dyn_table>.
  ASSIGN new_line->* TO <fs_dyn_wa>.

  LOOP AT lt_intern INTO ls_intern.
    AT NEW row.
      lv_index = 1.
      IF NOT <fs_dyn_wa> IS INITIAL.
        APPEND <fs_dyn_wa> TO <fs_dyn_table>.
      ENDIF.
    ENDAT.
    READ TABLE lt_fields INTO ls_fields INDEX lv_index.
    ASSIGN COMPONENT ls_fields-name OF STRUCTURE <fs_dyn_wa> TO <fs_field_name>.
    IF sy-subrc = 0.
      IF ls_fields-name = 'LANGU'.
        <fs_field_name> = p_langu.
      ELSE.
        IF ls_fields-type_kind = 'N'.
*{   INSERT         ID3K941543                                        1
*

          <fs_field_name> = ls_intern-value.
*}   INSERT
*{   DELETE         ID3K941543                                        2
*\          UNPACK ls_intern-value TO <fs_field_name>.
*}   DELETE
        ELSE.
          <fs_field_name> = ls_intern-value.
        ENDIF.
      ENDIF.
    ELSE.
      MESSAGE w002 WITH ls_fields-name.
    ENDIF.
    lv_index = lv_index + 1.
  ENDLOOP.

  IF NOT <fs_dyn_table>[] IS INITIAL.
    MODIFY  (p_tab) FROM TABLE <fs_dyn_table>.
    COMMIT WORK.
  ENDIF.

END-OF-SELECTION.
