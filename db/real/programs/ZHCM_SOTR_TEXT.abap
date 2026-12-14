REPORT  zhcm_sotr_text MESSAGE-ID zhcm_translations.

TABLES: sotr_head,
        sotr_text.

TYPES: BEGIN OF ty_itab,
           concept    TYPE  sotr_conc,
           paket      TYPE  devclass,
           crea_lan   TYPE  sylangu,
           trala_type TYPE  sotr_trala,
           alias_name TYPE  sotr_alias,
           text TYPE  sotr_txt,
       END OF ty_itab.

DATA: BEGIN OF lt_intern OCCURS 0.
        INCLUDE STRUCTURE  alsmex_tabline.
DATA: END OF lt_intern.

DATA: gt_itab         TYPE STANDARD TABLE OF ty_itab,
      gt_sotr_text_tr TYPE STANDARD TABLE OF sotr_text,
      ls_sotr_text_tr LIKE LINE OF gt_sotr_text_tr,
      gt_sotr_text    TYPE STANDARD TABLE OF sotr_text,
      ls_sotr_text    LIKE LINE OF gt_sotr_text,
      ls_itab         TYPE ty_itab,
      lv_path         TYPE ibipparms-path,
      lv_filename     TYPE rlgrap-filename,
      ls_intern       LIKE LINE OF lt_intern,
      ls_temp         LIKE LINE OF lt_intern,
      lv_time_stamp   TYPE timestampl.

PARAMETERS: p_alias     LIKE sotr_head-alias_name DEFAULT 'ZC5163255%',
            p_langu     LIKE sy-langu DEFAULT 'EN'.
PARAMETERS: p_path      TYPE ibipparms-path OBLIGATORY.
PARAMETERS: p_srcl      TYPE char2 DEFAULT 'EN' OBLIGATORY,
            p_trgl      TYPE char2 DEFAULT 'DE' OBLIGATORY.
PARAMETERS: p_col(3)    TYPE i DEFAULT 6 OBLIGATORY,
            p_row(3)    TYPE i DEFAULT 100 OBLIGATORY.
PARAMETER:  p_length    TYPE sotr_leng DEFAULT 100.
PARAMETERS: p_exp     RADIOBUTTON GROUP a,
            p_inport  RADIOBUTTON GROUP a DEFAULT 'X'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_path.
  CALL FUNCTION 'F4_FILENAME'
    IMPORTING
      file_name = p_path.

START-OF-SELECTION.
  CALL FUNCTION 'CONVERSION_EXIT_ISOLA_INPUT'
    EXPORTING
      input                  = p_trgl
    IMPORTING
      output                 = p_trgl
* EXCEPTIONS
*   UNKNOWN_LANGUAGE       = 1
*   OTHERS                 = 2
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  lv_filename = p_path.
  IF NOT p_exp IS INITIAL.
    SELECT * INTO CORRESPONDING  FIELDS OF TABLE gt_itab FROM sotr_head WHERE
                  crea_lan   = p_langu AND alias_name LIKE p_alias.
    LOOP AT gt_itab INTO ls_itab .
      SELECT SINGLE text INTO ls_itab-text FROM sotr_text WHERE concept = ls_itab-concept AND
                                                                langu = ls_itab-crea_lan.
      IF sy-subrc = 0.
        MODIFY gt_itab FROM ls_itab.
      ENDIF.
    ENDLOOP.
    CHECK gt_itab[] IS NOT INITIAL.
    lv_filename = lv_path.
    CALL FUNCTION 'Z_TRANSLATION'
      EXPORTING
        it_table    = gt_itab
        iv_filename = lv_filename.
  ELSE.
* Read excel file
    CLEAR: lt_intern.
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

    CLEAR ls_sotr_text.

    LOOP AT lt_intern INTO ls_intern.

      MOVE-CORRESPONDING ls_intern TO ls_temp.

      AT END OF row.
        IF NOT gt_sotr_text_tr[] IS INITIAL.
          LOOP AT gt_sotr_text_tr INTO ls_sotr_text_tr.
            ls_sotr_text_tr-length = p_length.
            ls_sotr_text_tr-langu  = p_trgl.
            CLEAR: ls_sotr_text_tr-chan_tstut,
                   ls_sotr_text_tr-chan_tstut.
            ls_sotr_text_tr-crea_name = sy-uname.
            GET TIME STAMP FIELD lv_time_stamp.
            ls_sotr_text-crea_tstut = lv_time_stamp.
            ls_sotr_text_tr-text    = ls_temp-value.
            MODIFY gt_sotr_text_tr FROM ls_sotr_text_tr.
          ENDLOOP.
          APPEND LINES OF gt_sotr_text_tr TO gt_sotr_text.
        ENDIF.
      ENDAT.

      CASE ls_intern-col.
        WHEN 1.
          CLEAR: gt_sotr_text_tr.
          SELECT * INTO CORRESPONDING FIELDS OF TABLE  gt_sotr_text_tr
            FROM sotr_text
            WHERE langu = 'E' AND concept = ls_intern-value.
      ENDCASE.

    ENDLOOP.

  ENDIF.
  IF NOT gt_sotr_text[] IS INITIAL.
    MODIFY sotr_text FROM TABLE gt_sotr_text.
    COMMIT WORK.
  ENDIF.

END-OF-SELECTION.
