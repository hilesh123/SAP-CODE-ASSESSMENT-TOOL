*&---------------------------------------------------------------------*
*& Report  ZEIMUPLOAD
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZEIMUPLOAD.

* The dynamic program source table
DATA: BEGIN OF itab OCCURS 10,
            line(72),
      END OF   itab.


TYPES: BEGIN OF T_INPUT,   CONTENT(4000) TYPE C,
  END OF T_INPUT.
DATA: IT_INPUT TYPE TRUXS_T_TEXT_DATA,
      WA_INPUT TYPE T_INPUT.

DATA lt_table TYPE TABLE OF dfies. "data field stru
DATA ls_table TYPE dfies.

DATA lr_struc TYPE REF TO cl_abap_structdescr.
DATA lr_table TYPE REF TO cl_abap_tabledescr.

DATA lr_type TYPE REF TO cl_abap_typedescr.
DATA lr_data  TYPE REF TO cl_abap_datadescr.

DATA lt_comp TYPE  abap_component_tab.
DATA ls_comp LIKE LINE OF  lt_comp.

DATA dyn_wa TYPE REF TO data.
DATA dyn_table TYPE REF TO data.

DATA l_string TYPE string.

DATA ITAB_MARA TYPE STANDARD TABLE OF ZEIM39189.

FIELD-SYMBOLS: <dyn_table> TYPE STANDARD TABLE,
                            <dyn_wa> TYPE ANY.

*---------------------------------------------------------------------*
*       SELECTION-SCREEN                                            *
*---------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK bl_1 WITH FRAME TITLE title_1.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (31)  t_tab      FOR  FIELD tab_name.
PARAMETERS: tab_name LIKE dd03l-tabname          OBLIGATORY.

SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK bl_1.

SELECTION-SCREEN SKIP 1.
SELECTION-SCREEN BEGIN OF BLOCK bl_2 WITH FRAME TITLE title_2.

SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (31)  t_fname    FOR  FIELD filename.
PARAMETERS: filename LIKE rlgrap-filename
                     DEFAULT space        OBLIGATORY.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN SKIP 1.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 3(40)  t_head     FOR  FIELD p_head.
PARAMETERS: p_head          AS  CHECKBOX   DEFAULT 'X'.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 3(40)  p_refr     FOR  FIELD r_refr.
PARAMETERS: r_refr          AS  CHECKBOX   DEFAULT ''.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 3(40)  t_disp     FOR  FIELD p_disp.
PARAMETERS: p_disp          AS  CHECKBOX   DEFAULT ''.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 3(40)  t_seper   FOR  FIELD p_seper.
PARAMETERS: p_seper(1)     TYPE c   DEFAULT ','.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK bl_2.

INITIALIZATION.
  title_1  = 'Select Options'.
  title_2  = 'Upload Options'.
  t_fname  = 'File Name'.
  t_tab    = 'Table Name'.
  t_head   = 'Remove The First Line Of Data'.
  p_refr   = 'Delete Data & Upload New Data'.
  t_disp   = 'Display Data From CSV Only'.
  t_seper = 'Data Seperator'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR filename.
  CALL FUNCTION 'WS_FILENAME_GET'
    EXPORTING
      DEF_FILENAME     = '*.*'
*     DEF_PATH         = ' '
      MASK             = ',*.*,*.*.'
*     MODE             = ' '
      TITLE            = 'SELECT YOUR LOCAL FILE'
    IMPORTING
      FILENAME         = filename
*     RC               =
    EXCEPTIONS
      INV_WINSYS       = 1
      NO_BATCH         = 2
      SELECTION_CANCEL = 3
      SELECTION_ERROR  = 4
      OTHERS           = 5.
  IF SY-SUBRC = 0.
* Implement suitable error handling here
  ENDIF.

*-----------------------------------------------------------------------
*  START-OF-SELECTION.
*-----------------------------------------------------------------------
START-OF-SELECTION.
  PERFORM get_structure.
  PERFORM PC_SERVER.
  IF p_disp = 'X'.           "- Display Only Without Upload
    PERFORM display_data_from_csv.
  ELSE.
    IF r_refr = 'X'.         "- Delete & Update
      PERFORM table_data_delete_all.
    ENDIF.
    PERFORM insert_data.
  ENDIF.

END-OF-SELECTION.
COMMIT WORK.


*---------------------------------------------------------------------*
*       FORM get_structure                                            *
*---------------------------------------------------------------------*
FORM get_structure.

CALL FUNCTION 'DDIF_NAMETAB_GET'
  EXPORTING
    tabname   = tab_name
  TABLES
    dfies_tab = lt_table
  EXCEPTIONS
    not_found = 1
    OTHERS    = 2.
IF sy-subrc <> 0.
  MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDIF.

LOOP AT lt_table INTO ls_table.

  CONCATENATE ls_table-tabname '-' ls_table-fieldname INTO l_string.

  ls_comp-name = ls_table-fieldname.
*??????
  CALL METHOD cl_abap_datadescr=>describe_by_name
    EXPORTING
      p_name         = l_string
    RECEIVING
      p_descr_ref    = lr_type
    EXCEPTIONS
      type_not_found = 1
      OTHERS         = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  ls_comp-type ?= lr_type.
  APPEND ls_comp TO lt_comp.
  CLEAR ls_comp.
ENDLOOP.

*??????????????
CALL METHOD cl_abap_structdescr=>create
  EXPORTING
    p_components = lt_comp
  RECEIVING
    p_result     = lr_struc.

*??????????????
CALL METHOD cl_abap_tabledescr=>create
  EXPORTING
    p_line_type = lr_struc
  RECEIVING
    p_result    = lr_table.

*???????????????????????
CREATE DATA dyn_wa    TYPE HANDLE lr_struc.
CREATE DATA dyn_table TYPE HANDLE lr_table.

*?????????????
ASSIGN dyn_wa->* TO <dyn_wa>.
ASSIGN dyn_table->* TO <dyn_table>.

ENDFORM.               " get_structure.

*&--------------------------------------------------------------------*
*&      Form  table_data_delete_all
*&--------------------------------------------------------------------*
FORM table_data_delete_all.
  DATA: hd_text(100)           TYPE c,
        return_code            TYPE c.

  IF ( tab_name NP 'Y*' ) AND ( tab_name NP 'Z*' ).
    MESSAGE i001(00) WITH
      'It is not possible to delete data in standard table'.

    STOP.
  ENDIF.

  CONCATENATE 'Data of (' tab_name
              ') will be deleted !!'
              INTO  hd_text SEPARATED BY space.
  CALL FUNCTION 'POPUP_TO_CONFIRM_STEP'
    EXPORTING
      textline1      = hd_text
      textline2      = 'Do you want to ?'
      titel          = 'Confirm deleteing data'
      defaultoption  = 'N'
      cancel_display = ''
    IMPORTING
      answer         = return_code.
  IF return_code <> 'J'.
    MESSAGE s001(00)  WITH 'Cancel the process!!'.
    STOP.
  ENDIF.

* Delete data of table.
  DELETE  FROM (tab_name).

ENDFORM.

*---------------------------------------------------------------------*
*       FORM PC_SERVER                                    *
*---------------------------------------------------------------------*
FORM PC_SERVER.
  CALL FUNCTION 'WS_UPLOAD'
   EXPORTING
*        CODEPAGE                      = ' '
     FILENAME                      = filename
     FILETYPE                      = 'ASC'
*        HEADLEN                       = ' '
*        LINE_EXIT                     = ' '
*        TRUNCLEN                      = ' '
*        USER_FORM                     = ' '
*        USER_PROG                     = ' '
*        DAT_D_FORMAT                  =
*      IMPORTING
*        FILELENGTH                    =
    TABLES
      DATA_TAB                      = IT_INPUT
   EXCEPTIONS
     CONVERSION_ERROR              = 1
     FILE_OPEN_ERROR               = 2
     FILE_READ_ERROR               = 3
     INVALID_TYPE                  = 4
     NO_BATCH                      = 5
     UNKNOWN_ERROR                 = 6
     INVALID_TABLE_WIDTH           = 7
     GUI_REFUSE_FILETRANSFER       = 8
     CUSTOMER_ERROR                = 9
     NO_AUTHORITY                  = 10
     OTHERS                        = 11.
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.

CALL FUNCTION 'TEXT_CONVERT_TEX_TO_SAP'
  EXPORTING
   I_FIELD_SEPERATOR          = CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
   I_LINE_HEADER              = p_head
    I_TAB_RAW_DATA             = IT_INPUT
*   I_FILENAME                 =
  TABLES
    I_TAB_CONVERTED_DATA       = ITAB_MARA
* EXCEPTIONS
*   CONVERSION_FAILED          = 1
*   OTHERS                     = 2
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.

ENDFORM.

*&--------------------------------------------------------------------*
*&      Form  display_data_from_csv
*&--------------------------------------------------------------------*
FORM display_data_from_csv.
CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_structure_name = tab_name
    TABLES
      t_outtab         = <dyn_table>
    EXCEPTIONS
      program_error    = 1
      OTHERS           = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM insert_data                                    *
*---------------------------------------------------------------------*
FORM insert_data.
  MODIFY (tab_name) FROM   TABLE ITAB_MARA.
  IF SY-SUBRC = 0.

  ENDIF.
  MESSAGE s001(00)  WITH sy-dbcnt ' records updated!! '.
ENDFORM.
