*&---------------------------------------------------------------------*
*& Report  ZEPF_CURRMAP_PUBLISHER                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
*&   Changes:                                                          *
*&      03.05.04    UTF-8 to DEFAULT in cl_abap_conv_in_ce             *
*&      19.11.04    GUI-Upload, GUI-Download -> codepage commented     *
*&                  Method download -> charset DELETE re-commented     *
*&---------------------------------------------------------------------*

REPORT  zepf_currmap_publisher.
INCLUDE <icon>.
CLASS cl_gui_frontend_services DEFINITION LOAD.
CLASS cl_ixml                  DEFINITION LOAD.
* types.
TYPES:
  rc_ty                TYPE sy-subrc,
  file_name_ty         TYPE sdokpath,
  file_name_tty        TYPE STANDARD TABLE OF file_name_ty
                       WITH DEFAULT KEY,
  content_ty(4096)     TYPE c,
  content_tty          TYPE STANDARD TABLE OF content_ty
                       WITH DEFAULT KEY,
  result_ty            TYPE string,
  result_tty           TYPE STANDARD TABLE OF result_ty
                       WITH DEFAULT KEY,


  output_format_ty(3)  TYPE c.

*---------------------------------------------------------------------*
*       CLASS lcl_data_table DEFINITION
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
CLASS lcl_data_table DEFINITION.
  PUBLIC SECTION.
    DATA:
      name             TYPE file_name_ty,
      it_content       TYPE content_tty,
      it_result        TYPE result_tty,
      xresult          TYPE xstring,
      ressize          TYPE i VALUE 0,
      xslt_err         TYPE REF TO cx_xslt_exception.

    METHODS:
      constructor
        IMPORTING
          name          TYPE file_name_ty,
*     -----------------------------------------------
      transform
        IMPORTING
          output_format TYPE output_format_ty,
*     -----------------------------------------------
      download.


    CLASS-METHODS:
      call_file_selector
        EXPORTING
          it_names      TYPE file_name_tty
          rc            TYPE rc_ty,
*     -----------------------------------------------
      get_current_dir
        EXPORTING
          directory     TYPE file_name_ty,
*     -----------------------------------------------
      set_target_dir
        EXPORTING
          directory     TYPE file_name_ty.



  PRIVATE SECTION.
    METHODS:
      extract_filename
        IMPORTING
          long_name     TYPE file_name_ty
        EXPORTING
          pure_name     TYPE file_name_ty.


ENDCLASS.                    "lcl_data_table DEFINITION

*---------------------------------------------------------------------*
*       CLASS lcl_appl DEFINITION
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
CLASS lcl_appl DEFINITION.
  PUBLIC SECTION.
    METHODS:
      on_alv_drag FOR EVENT ondrag OF cl_gui_alv_grid
        IMPORTING e_row e_column e_dragdropobj,
*     -------------------------------------------------------
      on_alv_drop FOR EVENT ondrop OF cl_gui_alv_grid
        IMPORTING e_row e_column e_dragdropobj,
*     -------------------------------------------------------
      on_toolbar  FOR EVENT toolbar OF cl_gui_alv_grid
        IMPORTING e_object e_interactive,
*     -------------------------------------------------------
      on_user_command FOR EVENT user_command OF cl_gui_alv_grid
        IMPORTING e_ucomm,
*     -------------------------------------------------------
      on_context_menu FOR EVENT context_menu_request OF cl_gui_alv_grid
        IMPORTING e_object,
*     -------------------------------------------------------
      execute_function
        IMPORTING
          e_ucomm  TYPE sy-ucomm.
*     -------------------------------------------------------

  PRIVATE SECTION.
    DATA:
      it_ref_file TYPE STANDARD TABLE OF REF TO lcl_data_table
                  WITH DEFAULT KEY.


ENDCLASS.                    "lcl_appl DEFINITION

*---------------------------------------------------------------------*
*       CLASS lcl_dragdropobj DEFINITION
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
CLASS lcl_dragdropobj DEFINITION.
  PUBLIC SECTION.
    DATA:
      wa_file_name TYPE file_name_ty,
      index        TYPE i.

ENDCLASS.                    "lcl_dragdropobj DEFINITION

* global constants
CONSTANTS:
  c_format_html     TYPE  output_format_ty
                    VALUE 'htm',
  c_encoding        TYPE string VALUE 'UTF-8'.  "'Windows-1252'.


* global data
DATA:
  ref_gui           TYPE REF TO cl_gui_frontend_services,
  it_file_name      TYPE file_name_tty,
  l_rc              TYPE rc_ty,
  l_wtitle          TYPE string,
  l_extension       LIKE cl_gui_frontend_services=>filetype_xml,

  ref_cont          TYPE REF TO cl_gui_custom_container,
  ref_alv           TYPE REF TO cl_gui_alv_grid,
  ok_code           TYPE sy-ucomm,

  ref_appl          TYPE REF TO lcl_appl,
  ref_behaviour_alv TYPE REF TO cl_dragdrop,
  gs_layout         TYPE lvc_s_layo,

  save_dir          TYPE file_name_ty,

  it_output         TYPE content_tty,
  wa_output         LIKE LINE OF it_output.



START-OF-SELECTION.
* set initial values
  l_wtitle    = text-001.
  l_extension = cl_gui_frontend_services=>filetype_xml.
  CALL METHOD lcl_data_table=>get_current_dir
    IMPORTING
      directory = save_dir.

  CALL SCREEN 100.



*---------------------------------------------------------------------*
*       CLASS lcl_data_table IMPLEMENTATION
*---------------------------------------------------------------------*
*
*---------------------------------------------------------------------*
CLASS lcl_data_table IMPLEMENTATION.

  METHOD constructor.
* -----------------------------------------
*   IMPORTING
*     name        TYPE file_name_ty
* -----------------------------------------
*   local data
    DATA:
      l_filename    TYPE string,
      filelength    TYPE i.

*   store file name
    me->name = name.

*   set auxiliary variable (if typisation)
    l_filename = name.

*   read file content
    CALL METHOD cl_gui_frontend_services=>gui_upload
      EXPORTING
        filename                = l_filename
        filetype                = 'ASC' " 'BIN'
*        codepage                = 'UTF-8'
*        HAS_FIELD_SEPARATOR     = SPACE
*        HEADER_LENGTH           = 0
*        READ_BY_LINE            = 'X'
      IMPORTING
        filelength              = filelength
*        HEADER                  =
      CHANGING
        data_tab                = me->it_content
      EXCEPTIONS
        file_open_error         = 1
        file_read_error         = 2
        no_batch                = 3
        gui_refuse_filetransfer = 4
        invalid_type            = 5
        no_authority            = 6
        unknown_error           = 7
        bad_data_format         = 8
        header_not_allowed      = 9
        separator_not_allowed   = 10
        header_too_long         = 11
        unknown_dp_error        = 12
        access_denied           = 13
        dp_out_of_memory        = 14
        disk_full               = 15
        dp_timeout              = 16
        not_supported_by_gui    = 17
        error_no_gui            = 18
        OTHERS                  = 19
              .
    IF sy-subrc <> 0.
*      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

    CALL METHOD cl_gui_cfw=>flush
      EXCEPTIONS
        cntl_system_error = 1
        cntl_error        = 2
        OTHERS            = 3.

    IF sy-subrc <> 0.
*      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ELSE.

    ENDIF.

  ENDMETHOD.                    "constructor


* -----------------------------------------------------------------

  METHOD transform.
* -----------------------------------------
*   importing
*     output_format TYPE output_format_ty
* -----------------------------------------
*   local data
    DATA:
*      resstream    TYPE REF TO if_ixml_ostream,
      s            TYPE string,
      aux          TYPE x VALUE '0A',
      it_xresult   TYPE STANDARD TABLE OF xstring
                   WITH DEFAULT KEY,
      wa_xresult   LIKE LINE OF it_xresult,
      wa_result    LIKE LINE OF it_result,
      xleng        TYPE i,
      count        TYPE i,
      result_lines TYPE i,
      conv         TYPE REF TO cl_abap_conv_in_ce.


    FIELD-SYMBOLS:
      <wa_result1> LIKE LINE OF it_result,
      <wa_result2> LIKE LINE OF it_result.

    TRY.
        CALL TRANSFORMATION zepf_xml2html4currmaps
*      CALL TRANSFORMATION ZEPF_CURRICULUM_V2
          PARAMETERS enduser = 'sapnet' language = 'en'
          SOURCE XML it_content
          RESULT XML xresult.
      CATCH cx_xslt_exception INTO xslt_err.
*      write: / 'Error in XML transformation ( program', xslt, ')'.
        s = xslt_err->get_text( ).
*      write: ': ', s.
        EXIT.
    ENDTRY.

    SPLIT xresult AT aux INTO TABLE it_xresult IN BYTE MODE.

*   convert to ASC
    LOOP AT it_xresult INTO wa_xresult.

      xleng = XSTRLEN( wa_xresult ).

      conv = cl_abap_conv_in_ce=>create(
          encoding = 'UTF-8'                                "'UTF-8'
          endian = 'L'
          replacement = '-'
          ignore_cerr = 'X'
          input = wa_xresult
        ).

      CALL METHOD conv->read(
        EXPORTING n    = xleng
        IMPORTING data = wa_result
        ).

      INSERT wa_result INTO TABLE it_result.
    ENDLOOP.

*   repair image problem for lines!
    count = 1.
    DESCRIBE TABLE it_result LINES result_lines.
    LOOP AT it_result ASSIGNING <wa_result1>.
      IF count < result_lines.
        ADD 1 TO count.
      ENDIF.
      SEARCH <wa_result1> FOR '<img'.
      IF sy-subrc = 0.
*       test: does next line contain "</div>" ?
        READ TABLE it_result ASSIGNING <wa_result2> INDEX count.
        SEARCH <wa_result2> FOR '</div>'.
        IF sy-subrc = 0.
          CONCATENATE <wa_result1> '</div>' INTO <wa_result1>.
          CLEAR <wa_result2>.
        ENDIF.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.                    "transform

* -----------------------------------------------------------------

  METHOD download.
* -----------------------------------------
*   empty
* -----------------------------------------
*   local data
    DATA:
      save_name   TYPE string,
      aux(2)      TYPE x,

      l_pure_name TYPE file_name_ty.

    FIELD-SYMBOLS:
      <wa_result> LIKE LINE OF it_result.

*   --- meta ... charset=utf-8 deleted
    DELETE it_result INDEX 3.

    CALL METHOD extract_filename
      EXPORTING
        long_name = name
      IMPORTING
        pure_name = l_pure_name.

    CONCATENATE save_dir '\' l_pure_name '.htm' INTO save_name.

    CALL METHOD cl_gui_frontend_services=>gui_download
      EXPORTING
*        BIN_FILESIZE            = ressize
        filename                = save_name
        filetype                = 'ASC'
*        codepage                = '4110'
*        APPEND                  = SPACE
*        WRITE_FIELD_SEPARATOR   = SPACE
*        HEADER                  = '00'
*        TRUNC_TRAILING_BLANKS   = SPACE
*        WRITE_LF                = ' '
*        COL_SELECT              = SPACE
*        COL_SELECT_MASK         = SPACE
*      IMPORTING
*        FILELENGTH              =
      CHANGING
        data_tab                = it_result
      EXCEPTIONS
        file_write_error        = 1
        no_batch                = 2
        gui_refuse_filetransfer = 3
        invalid_type            = 4
        no_authority            = 5
        unknown_error           = 6
        header_not_allowed      = 7
        separator_not_allowed   = 8
        filesize_not_allowed    = 9
        header_too_long         = 10
        dp_error_create         = 11
        dp_error_send           = 12
        dp_error_write          = 13
        unknown_dp_error        = 14
        access_denied           = 15
        dp_out_of_memory        = 16
        disk_full               = 17
        dp_timeout              = 18
        file_not_found          = 19
        dataprovider_exception  = 20
        control_flush_error     = 21
        not_supported_by_gui    = 22
        error_no_gui            = 23
        OTHERS                  = 24
            .
    IF sy-subrc <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.


  ENDMETHOD.                    "download

* -----------------------------------------------------------------

  METHOD extract_filename.
*   ---------------------------------------
*   IMPORTING
*     long_name     TYPE file_name_ty
*   EXPORTING
*     pure_name     TYPE file_name_ty.
*   ---------------------------------------
*   local data
    DATA:
      shiftn  TYPE i,
      del_slash(1)   TYPE c             VALUE '/',
      del_back_slash TYPE c             VALUE '\',
      del_point(1)   TYPE c             VALUE '.',
      pure_extension TYPE file_name_ty,
      long_filename  TYPE file_name_ty.

    long_filename = long_name.

*   Delete the path-part
*   search for '/'
    DO.
      SEARCH long_filename FOR del_slash.
      IF sy-subrc > 0.
        EXIT.
      ENDIF.
      shiftn = sy-fdpos + 1.
      SHIFT long_filename BY shiftn PLACES LEFT.
    ENDDO.
*   search for '\'
    DO.
      SEARCH long_filename FOR del_back_slash.
      IF sy-subrc > 0.
        EXIT.
      ENDIF.
      shiftn = sy-fdpos + 1.
      SHIFT long_filename BY shiftn PLACES LEFT.
    ENDDO.

*   Split the rest
    SPLIT long_filename AT del_point INTO pure_name pure_extension.
    CONDENSE pure_name NO-GAPS.
    CONDENSE pure_extension NO-GAPS.

  ENDMETHOD.                    "extract_filename

* -----------------------------------------------------------------

  METHOD call_file_selector.
* -----------------------------------------
*    exporting
*      it_names    TYPE file_name_tty
*      rc          TYPE rc_ty.
* -----------------------------------------
*   local data
    DATA:
      it_new_filename   TYPE filetable,
      wa_new_filename   LIKE LINE OF it_new_filename,
      wa_names          LIKE LINE OF it_names.

    CALL METHOD cl_gui_frontend_services=>file_open_dialog
      EXPORTING
        window_title            = l_wtitle
        default_extension       = l_extension
*        DEFAULT_FILENAME        =
        file_filter             = l_extension
*        INITIAL_DIRECTORY       =
        multiselection          = 'X'
      CHANGING
        file_table              = it_new_filename
        rc                      = l_rc
*        USER_ACTION             =
      EXCEPTIONS
        file_open_dialog_failed = 1
        cntl_error              = 2
        error_no_gui            = 3
        not_supported_by_gui    = 4
        OTHERS                  = 5
          .
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

    rc = l_rc.
    IF l_rc > 0.
      LOOP AT it_new_filename INTO wa_new_filename.
        wa_names = wa_new_filename.
        INSERT wa_names INTO TABLE it_names.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.                    "call_file_selector

* --------------------------------------------------------

  METHOD get_current_dir.
*   -----------------------------------
*   EXPORTING
*     directory   TYPE file_name_ty
*   -----------------------------------
*   local data
    DATA:
      l_dir TYPE string.

    CALL METHOD cl_gui_frontend_services=>directory_get_current
      CHANGING
        current_directory            = l_dir
      EXCEPTIONS
        directory_get_current_failed = 1
        cntl_error                   = 2
        error_no_gui                 = 3
        not_supported_by_gui         = 4
        OTHERS                       = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

    CALL METHOD cl_gui_cfw=>flush
      EXCEPTIONS
        cntl_system_error = 1
        cntl_error        = 2
        OTHERS            = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ELSE.
      directory = l_dir.

    ENDIF.


  ENDMETHOD.                    "get_current_dir

* --------------------------------------------------------

  METHOD set_target_dir.
*   -----------------------------------
*   EXPORTING
*     directory   TYPE file_name_ty
*   -----------------------------------
*   local data
    DATA:
      l_dir TYPE string.

    CALL METHOD cl_gui_frontend_services=>directory_browse
      EXPORTING
        window_title         = 'Zielverzeichnis'
*        INITIAL_FOLDER       =
      CHANGING
        selected_folder      = l_dir
      EXCEPTIONS
        cntl_error           = 1
        error_no_gui         = 2
        not_supported_by_gui = 3
        OTHERS               = 4
            .
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

    CALL METHOD cl_gui_cfw=>flush
      EXCEPTIONS
        cntl_system_error = 1
        cntl_error        = 2
        OTHERS            = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                 WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ELSE.
      IF NOT l_dir IS INITIAL.
        directory = l_dir.
      ENDIF.

    ENDIF.

  ENDMETHOD.                    "set_target_dir

ENDCLASS.                    "lcl_data_table IMPLEMENTATION

*---------------------------------------------------------------------*
*       CLASS lcl_appl IMPLEMENTATION
*---------------------------------------------------------------------*
*
*---------------------------------------------------------------------*
CLASS lcl_appl IMPLEMENTATION.
  METHOD on_alv_drag.
* ----------------------------------------------------
*    for event ondrag OF cl_gui_alv_grid
*    IMPORTING e_row e_column e_dragdropobj,
* ----------------------------------------------------
    DATA:
      ref_dragdrop TYPE REF TO lcl_dragdropobj,
      line         TYPE file_name_ty.

    READ TABLE it_file_name INDEX e_row-index INTO line.

    CREATE OBJECT ref_dragdrop.
    MOVE e_row-index TO ref_dragdrop->index.
    READ TABLE it_file_name INTO ref_dragdrop->wa_file_name
         INDEX e_row-index.

    e_dragdropobj->object = ref_dragdrop.
  ENDMETHOD.                    "on_alv_drag

* -------------------------------------------------------------

  METHOD on_alv_drop.
* ----------------------------------------------------
*    for event ondrop OF cl_gui_alv_grid
*    IMPORTING e_row e_column e_dragdropobj.
* ----------------------------------------------------
    DATA:
      ref_dragdrop     TYPE REF TO lcl_dragdropobj,
      stable           TYPE lvc_s_stbl.

*    refresh ALV Grid Control without scrolling
    stable-row = 'X'.
    stable-col = 'X'.

    CATCH SYSTEM-EXCEPTIONS move_cast_error = 1.
      ref_dragdrop ?= e_dragdropobj->object.
      DELETE it_file_name INDEX ref_dragdrop->index.
      INSERT ref_dragdrop->wa_file_name INTO it_file_name
        INDEX e_row-index.

      CALL METHOD ref_alv->refresh_table_display
        EXPORTING
          is_stable      = stable
          i_soft_refresh = 'X'
        EXCEPTIONS
          finished       = 1
          OTHERS         = 2.
      IF sy-subrc <> 0.
*        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                   WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.
    ENDCATCH.

    IF sy-subrc <> 0.
      CALL METHOD e_dragdropobj->abort.
    ENDIF.

  ENDMETHOD.                    "on_alv_drop

* -------------------------------------------------------------------

  METHOD on_toolbar.
* --------------------------------------------------
*    FOR EVENT toolbar OF cl_gui_alv_grid
*    IMPORTING e_object e_interactive,
* --------------------------------------------------
    DATA:
      ls_toolbar TYPE stb_button.

*   remove all standard buttons
    CLEAR e_object->mt_toolbar.
*   button 'insert line'
    CLEAR ls_toolbar.
    ls_toolbar-function  = 'insert'.
    ls_toolbar-icon      = icon_insert_row.
    ls_toolbar-quickinfo = text-001.
    ls_toolbar-disabled  = ' '.
    INSERT ls_toolbar INTO TABLE e_object->mt_toolbar.
    CLEAR ls_toolbar.
*   button 'cancel line'
    ls_toolbar-function  = 'delete'.
    ls_toolbar-icon      = icon_delete_row.
    ls_toolbar-quickinfo = text-002.
    ls_toolbar-disabled  = ' '.
    INSERT ls_toolbar INTO TABLE e_object->mt_toolbar.
**   button 'shift block to top'
*    ls_toolbar-function  = 'block_top'.
*    ls_toolbar-icon      = icon_first_page.
*    ls_toolbar-quickinfo = text-004.
*    ls_toolbar-disabled  = ' '.
*    INSERT ls_toolbar INTO TABLE e_object->mt_toolbar.
**   button 'scroll block up'
*    ls_toolbar-function  = 'block_up'.
*    ls_toolbar-icon      = icon_previous_page.
*    ls_toolbar-quickinfo = text-005.
*    ls_toolbar-disabled  = ' '.
*    INSERT ls_toolbar INTO TABLE e_object->mt_toolbar.
**   button 'scroll block down'
*    ls_toolbar-function  = 'block_down'.
*    ls_toolbar-icon      = icon_next_page.
*    ls_toolbar-quickinfo = text-006.
*    ls_toolbar-disabled  = ' '.
*    INSERT ls_toolbar INTO TABLE e_object->mt_toolbar.
**   button 'shift block to end'
*    ls_toolbar-function  = 'block_end'.
*    ls_toolbar-icon      = icon_last_page.
*    ls_toolbar-quickinfo = text-007.
*    ls_toolbar-disabled  = ' '.
*    INSERT ls_toolbar INTO TABLE e_object->mt_toolbar.

  ENDMETHOD.                    "on_toolbar

* -------------------------------------------------------------------

  METHOD on_context_menu.
* -------------------------------------------------------
*    FOR EVENT context_menu_request of cl_gui_alv_grid
*    IMPORTING e_object.
* -------------------------------------------------------
    DATA:
      it_funcattr TYPE ui_funcattr,
      it_fcode    TYPE ui_functions.

    FIELD-SYMBOLS:
      <wa_funcattr> LIKE LINE OF it_funcattr.
* -------------------------------------------------------
*   hide standard functions
* -------------------------------------------------------
    CALL METHOD e_object->get_functions
      IMPORTING
        fcodes = it_funcattr.
    .
    LOOP AT it_funcattr ASSIGNING <wa_funcattr>.
      INSERT <wa_funcattr>-fcode INTO TABLE it_fcode.
    ENDLOOP.

    CALL METHOD e_object->hide_functions
      EXPORTING
        fcodes = it_fcode.

* -------------------------------------------------------
*   add own functions
* -------------------------------------------------------
    CALL METHOD e_object->add_function
      EXPORTING
        fcode       = 'insert'
        text        = text-001
*        ICON        =
*        FTYPE       =
*        DISABLED    =
*        HIDDEN      =
*        CHECKED     =
*        ACCELERATOR =
        .

    CALL METHOD e_object->add_function
      EXPORTING
        fcode       = 'delete'
        text        = text-002
*        ICON        =
*        FTYPE       =
*        DISABLED    =
*        HIDDEN      =
*        CHECKED     =
*        ACCELERATOR =
        .

*    CALL METHOD e_object->add_function
*      EXPORTING
*        fcode       = 'append'
*        text        = text-003
**        ICON        =
**        FTYPE       =
**        DISABLED    =
**        HIDDEN      =
**        CHECKED     =
**        ACCELERATOR =
*        .
*
*    CALL METHOD e_object->add_separator
*      .
*
*
*    CALL METHOD e_object->add_function
*      EXPORTING
*        fcode       = 'block_top'
*        text        = text-004
**        ICON        =
**        FTYPE       =
**        DISABLED    =
**        HIDDEN      =
**        CHECKED     =
**        ACCELERATOR =
*        .
*
*    CALL METHOD e_object->add_function
*      EXPORTING
*        fcode       = 'block_up'
*        text        = text-005
**        ICON        =
**        FTYPE       =
**        DISABLED    =
**        HIDDEN      =
**        CHECKED     =
**        ACCELERATOR =
*        .
*
*    CALL METHOD e_object->add_function
*      EXPORTING
*        fcode       = 'block_down'
*        text        = text-006
**        ICON        =
**        FTYPE       =
**        DISABLED    =
**        HIDDEN      =
**        CHECKED     =
**        ACCELERATOR =
*        .
*
*    CALL METHOD e_object->add_function
*      EXPORTING
*        fcode       = 'block_end'
*        text        = text-007
**        ICON        =
**        FTYPE       =
**        DISABLED    =
**        HIDDEN      =
**        CHECKED     =
**        ACCELERATOR =
*        .



  ENDMETHOD.                    "on_context_menu

* -------------------------------------------------------------------

  METHOD on_user_command.
* --------------------------------------------------
*    FOR EVENT user_command OF cl_gui_alv_grid
*    IMPORTING e_ucomm.
* --------------------------------------------------
    CALL METHOD execute_function
      EXPORTING
        e_ucomm = e_ucomm.

  ENDMETHOD.                    "on_user_command

  METHOD execute_function.
* -----------------------------------------------
*   IMPORTING
*     e_ucomm  TYPE sy_ucomm
* -----------------------------------------------
    DATA:
      it_row       TYPE lvc_t_row,
      wa_row       LIKE LINE OF it_row,
      it_lines     TYPE file_name_tty,
      wa_lines     TYPE file_name_ty,
      rc           TYPE rc_ty,
      stable       TYPE lvc_s_stbl,
      l_index      TYPE sy-tabix,

      wa_file_name TYPE file_name_ty,
      ref_file     LIKE LINE OF it_ref_file,

      wa_result    TYPE content_ty.


    stable-row = 'X'.
    stable-col = 'X'.

    CASE e_ucomm.
*     -----------------------------------------------
*        I N S E R T
*     -----------------------------------------------
      WHEN 'insert'.
*      determine selected row
        CALL METHOD ref_alv->get_selected_rows
           IMPORTING
             et_index_rows = it_row
*            ET_ROW_NO     =
             .
        CALL METHOD cl_gui_cfw=>flush.
        IF sy-subrc <> 0.
*         to be implemented
        ENDIF.
        IF it_row IS INITIAL.
*         no row selected --> append new lines
          CALL METHOD lcl_data_table=>call_file_selector
            IMPORTING
              it_names = it_lines
              rc       = rc.
          IF rc <> 0. " o.k.
            APPEND LINES OF it_lines TO it_file_name.

            CALL METHOD ref_alv->refresh_table_display
              EXPORTING
                is_stable      = stable
                i_soft_refresh = 'X'
              EXCEPTIONS
                finished       = 1
                OTHERS         = 2.
            IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
            ENDIF.

          ELSE.
            EXIT.
          ENDIF.
        ELSE.

          READ TABLE it_row INTO wa_row INDEX 1.
          CALL METHOD lcl_data_table=>call_file_selector
            IMPORTING
              it_names = it_lines
              rc       = rc.
          IF rc <> 0. " o.k.
            INSERT LINES OF it_lines INTO it_file_name
                   INDEX wa_row-index.

            CALL METHOD ref_alv->refresh_table_display
              EXPORTING
                is_stable      = stable
                i_soft_refresh = 'X'
              EXCEPTIONS
                finished       = 1
                OTHERS         = 2.
            IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
            ENDIF.

          ELSE.
*           no new files
            EXIT.
          ENDIF.
        ENDIF.

*     -----------------------------------------------
*        D E L E T E
*     -----------------------------------------------
      WHEN 'delete'.
*       determine selected row
        CALL METHOD ref_alv->get_selected_rows
          IMPORTING
            et_index_rows = it_row
*            ET_ROW_NO     =
            .
        CALL METHOD cl_gui_cfw=>flush.
        IF sy-subrc <> 0.
*         to be implemented
        ENDIF.
        IF it_row IS INITIAL.
*         no row selected --> output i-message here
          EXIT.
        ELSE.
          SORT it_row BY index DESCENDING .
          LOOP AT it_row INTO wa_row.
            DELETE it_file_name INDEX wa_row-index.
          ENDLOOP.

          CALL METHOD ref_alv->refresh_table_display
            EXPORTING
              is_stable      = stable
              i_soft_refresh = 'X'
            EXCEPTIONS
              finished       = 1
              OTHERS         = 2.
          IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          ENDIF.

        ENDIF.

*     -----------------------------------------------
*        A P P E N D
*     -----------------------------------------------
      WHEN 'append'.
        CALL METHOD lcl_data_table=>call_file_selector
          IMPORTING
            it_names = it_lines
            rc       = rc.
        IF rc <> 0. " o.k.
          APPEND LINES OF it_lines TO it_file_name.

          CALL METHOD ref_alv->refresh_table_display
            EXPORTING
              is_stable      = stable
              i_soft_refresh = 'X'
            EXCEPTIONS
              finished       = 1
              OTHERS         = 2.
          IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          ENDIF.
        ELSE.
          EXIT.
        ENDIF.

*     -----------------------------------------------
*        B L O C K   T O P
*     -----------------------------------------------
      WHEN 'block_top'.
*       determine selected row
        CALL METHOD ref_alv->get_selected_rows
          IMPORTING
            et_index_rows = it_row
*            ET_ROW_NO     =
            .
        CALL METHOD cl_gui_cfw=>flush.
        IF sy-subrc <> 0.
*         to be implemented
        ENDIF.
        IF it_row IS INITIAL.
*         no row selected --> output i-message here
          EXIT.
        ELSE.
*         move marked block to it_lines and delete in it_file_name
          SORT it_row BY index DESCENDING.
          LOOP AT it_row INTO wa_row.
            READ TABLE it_file_name INTO wa_lines INDEX wa_row-index.
            INSERT wa_lines INTO TABLE it_lines.
            DELETE it_file_name INDEX wa_row-index.
          ENDLOOP.
*         insert cut lines on top
          LOOP AT it_lines INTO wa_lines.
            INSERT wa_lines INTO it_file_name INDEX 1.
          ENDLOOP.

          CALL METHOD ref_alv->refresh_table_display
            EXPORTING
              is_stable      = stable
              i_soft_refresh = 'X'
            EXCEPTIONS
              finished       = 1
              OTHERS         = 2.
          IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          ENDIF.

        ENDIF.
*     -----------------------------------------------
*        B L O C K   U P
*     -----------------------------------------------
      WHEN 'block_up'.
*       -------------------------------------------------------
*       impl. idea: move line above the block behind the block
*       -------------------------------------------------------
*       determine selected row
        CALL METHOD ref_alv->get_selected_rows
          IMPORTING
            et_index_rows = it_row
*            ET_ROW_NO     =
            .
        CALL METHOD cl_gui_cfw=>flush.
        IF sy-subrc <> 0.
*         to be implemented
        ENDIF.
        IF it_row IS INITIAL.
*         no row selected --> output i-message here
          EXIT.
        ELSE.
          READ TABLE it_row INTO wa_row INDEX 1.
          wa_row-index = wa_row-index - 1.
          IF wa_row-index < 1.
            EXIT.  " cannot move up
          ELSE.
            READ TABLE it_file_name INTO wa_lines INDEX wa_row-index.
            DELETE it_file_name INDEX wa_row-index.
            DESCRIBE TABLE it_row LINES l_index.
            READ TABLE it_row INTO wa_row INDEX l_index.
            INSERT wa_lines INTO it_file_name INDEX wa_row-index.

            CALL METHOD ref_alv->refresh_table_display
              EXPORTING
                is_stable      = stable
                i_soft_refresh = 'X'
              EXCEPTIONS
                finished       = 1
                OTHERS         = 2.
            IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
            ENDIF.

          ENDIF.
        ENDIF.
*     -----------------------------------------------
*        B L O C K   D O W N
*     -----------------------------------------------
      WHEN 'block_down'.
*       -------------------------------------------------------
*       impl. idea: move line below the block before the block
*       -------------------------------------------------------
*       determine selected row
        CALL METHOD ref_alv->get_selected_rows
          IMPORTING
            et_index_rows = it_row
*            ET_ROW_NO     =
            .
        CALL METHOD cl_gui_cfw=>flush.
        IF sy-subrc <> 0.
*         to be implemented
        ENDIF.
        IF it_row IS INITIAL.
*         no row selected --> output i-message here
          EXIT.
        ELSE.
          SORT it_row BY index DESCENDING.
          READ TABLE it_row INTO wa_row INDEX 1.
          wa_row-index = wa_row-index + 1.
          DESCRIBE TABLE it_file_name LINES l_index.
          IF wa_row-index > l_index.
            EXIT.  " cannot move down
          ELSE.
            READ TABLE it_file_name INTO wa_lines INDEX wa_row-index.
            DELETE it_file_name INDEX wa_row-index.
            DESCRIBE TABLE it_row LINES l_index.
            READ TABLE it_row INTO wa_row INDEX l_index.
            INSERT wa_lines INTO it_file_name INDEX wa_row-index.

            CALL METHOD ref_alv->refresh_table_display
              EXPORTING
                is_stable      = stable
                i_soft_refresh = 'X'
              EXCEPTIONS
                finished       = 1
                OTHERS         = 2.
            IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
            ENDIF.

          ENDIF.
        ENDIF.
*     -----------------------------------------------
*        B L O C K   E N D
*     -----------------------------------------------
      WHEN 'block_end'.
*       determine selected row
        CALL METHOD ref_alv->get_selected_rows
          IMPORTING
            et_index_rows = it_row
*            ET_ROW_NO     =
            .
        CALL METHOD cl_gui_cfw=>flush.
        IF sy-subrc <> 0.
*         to be implemented
        ENDIF.
        IF it_row IS INITIAL.
*         no row selected --> output i-message here
          EXIT.
        ELSE.
*         move marked block to it_lines and delete in it_file_name
          SORT it_row BY index DESCENDING.
          LOOP AT it_row INTO wa_row.
            READ TABLE it_file_name INTO wa_lines INDEX wa_row-index.
            INSERT wa_lines INTO it_lines INDEX 1.
            DELETE it_file_name INDEX wa_row-index.
          ENDLOOP.
*         insert cut lines on top
          LOOP AT it_lines INTO wa_lines.
            APPEND wa_lines TO it_file_name.
          ENDLOOP.

          CALL METHOD ref_alv->refresh_table_display
            EXPORTING
              is_stable      = stable
              i_soft_refresh = 'X'
            EXCEPTIONS
              finished       = 1
              OTHERS         = 2.
          IF sy-subrc <> 0.
*             MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          ENDIF.
        ENDIF.

      WHEN 'SET_TARGET_DIR'.
*     -----------------------------------------------
*       S E T   T A R G E T    D I R
*     -----------------------------------------------
        CALL METHOD lcl_data_table=>set_target_dir
          IMPORTING
            directory = save_dir.

      WHEN 'PUBLISH'.
*     -----------------------------------------------
*       P U B L I S H
*     -----------------------------------------------
        CLEAR it_ref_file.
        IF NOT it_file_name IS INITIAL.

*         read files
          LOOP AT it_file_name INTO wa_file_name.
*           create object and store file name
            CREATE OBJECT ref_file
              EXPORTING
                name = wa_file_name.

            INSERT ref_file INTO TABLE it_ref_file.
          ENDLOOP.

          LOOP AT it_ref_file INTO ref_file.
*           execute transformation
            CALL METHOD ref_file->transform
              EXPORTING
                output_format = c_format_html.

*           download files

            CALL METHOD ref_file->download.
            CLEAR ref_file.
          ENDLOOP.

          MESSAGE s002(znie).

        ENDIF.

    ENDCASE.

  ENDMETHOD.                    "execute_function

* ------------------------------------------------------------------

ENDCLASS.                    "lcl_appl IMPLEMENTATION



*&---------------------------------------------------------------------*
*&      Module  status_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET TITLEBAR  'NORM_0100'.
  SET PF-STATUS 'NORM_0100'.
ENDMODULE.                 " status_0100  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  init_controls  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE init_controls OUTPUT.
  IF ref_cont IS INITIAL.
    CREATE OBJECT ref_cont
      EXPORTING
        container_name              = 'CONTROL_AREA1'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5
        OTHERS                      = 6
        .
    IF sy-subrc <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    CREATE OBJECT ref_alv
      EXPORTING
        i_parent          = ref_cont
*        I_APPL_EVENTS     = 'X'
      EXCEPTIONS
        error_cntl_create = 1
        error_cntl_init   = 2
        error_cntl_link   = 3
        error_dp_create   = 4
        OTHERS            = 5
        .
    IF sy-subrc <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    CREATE OBJECT ref_appl.
    SET HANDLER ref_appl->on_alv_drag     FOR ref_alv.
    SET HANDLER ref_appl->on_alv_drop     FOR ref_alv.

    PERFORM build_and_assign_handle.

    gs_layout-sel_mode = 'A'.

    CALL METHOD ref_alv->set_table_for_first_display
      EXPORTING
*        I_BYPASSING_BUFFER            =
*        I_BUFFER_ACTIVE               =
*        I_CONSISTENCY_CHECK           =
        i_structure_name              = 'SDOKPATH'
*        IS_VARIANT                    =
*        I_SAVE                        =
*        I_DEFAULT                     = 'X'
        is_layout                     = gs_layout
*        IS_PRINT                      =
*        IT_SPECIAL_GROUPS             =
*        IT_TOOLBAR_EXCLUDING          =
*        IT_HYPERLINK                  =
*        IT_ALV_GRAPHICS               =
      CHANGING
        it_outtab                     = it_file_name
*        IT_FIELDCATALOG               =
*        IT_SORT                       =
*        IT_FILTER                     =
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4
            .
    IF sy-subrc <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    SET HANDLER ref_appl->on_toolbar      FOR ref_alv.
    SET HANDLER ref_appl->on_user_command FOR ref_alv.
    SET HANDLER ref_appl->on_context_menu FOR ref_alv.

    CALL METHOD ref_alv->set_toolbar_interactive.

  ENDIF.
  CALL METHOD cl_gui_control=>set_focus
    EXPORTING
      control = ref_alv.

ENDMODULE.                 " init_controls  OUTPUT
*&---------------------------------------------------------------------*
*&      Form  build_and_assign_handle
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_and_assign_handle .
  DATA:
    effect     TYPE i,
    handle_alv TYPE i.

  CREATE OBJECT ref_behaviour_alv.
  effect = cl_dragdrop=>move.
  CALL METHOD ref_behaviour_alv->add
    EXPORTING
      flavor          = 'Line'
      dragsrc         = 'X'
      droptarget      = 'X'
      effect          = effect
    EXCEPTIONS
      already_defined = 1
      obj_invalid     = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  CALL METHOD ref_behaviour_alv->get_handle
    IMPORTING
      handle      = handle_alv
    EXCEPTIONS
      obj_invalid = 1
      OTHERS      = 2.
  IF sy-subrc <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  gs_layout-s_dragdrop-row_ddid = handle_alv.

ENDFORM.                    " build_and_assign_handle
*&---------------------------------------------------------------------*
*&      Module  exit_command_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command_0100 INPUT.
  CASE ok_code.
    WHEN 'EXIT' OR 'CANCEL'.
      IF NOT ref_cont IS INITIAL.
        CALL METHOD ref_cont->free
          EXCEPTIONS
            cntl_error        = 1
            cntl_system_error = 2
            OTHERS            = 3.
        IF sy-subrc <> 0.
*         MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        ENDIF.
        CALL METHOD cl_gui_cfw=>flush
          EXCEPTIONS
            cntl_system_error = 1
            cntl_error        = 2
            OTHERS            = 3.
        IF sy-subrc <> 0.
*         MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        ENDIF.
        CLEAR:
          ref_cont,
          ref_alv.
        LEAVE PROGRAM.
      ENDIF.
  ENDCASE.
ENDMODULE.                 " exit_command_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  user_command_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
*   --------------------------------------
*     B A C K
*   --------------------------------------
      LEAVE TO SCREEN 0.

    WHEN OTHERS.
      CALL METHOD ref_appl->execute_function
        EXPORTING
          e_ucomm = ok_code.

  ENDCASE.
ENDMODULE.                 " user_command_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  clear_ok_code  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE clear_ok_code OUTPUT.
  CLEAR ok_code.
ENDMODULE.                 " clear_ok_code  OUTPUT
