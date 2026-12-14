*&---------------------------------------------------------------------*
*& Report  ZAH_DOWNLOAD_REQUEST
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zah_download_request.

*---------------------------------------------------------------------*
*       CLASS cl_alvi DEFINITION
*---------------------------------------------------------------------*
*       needed for chosing a request by double clicking on it in ALV
*---------------------------------------------------------------------*
CLASS cl_alvi DEFINITION.
  PUBLIC SECTION.
    METHODS on_doubleclick FOR EVENT double_click
      OF cl_gui_alv_grid IMPORTING e_row.
ENDCLASS.                    "cl_alvi DEFINITION


**********************************************************************
TABLES:
    sscrfields, e070, e07t.

** Selection Screen
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(25) text-s01.
PARAMETERS:
    pa_trkor TYPE e070-trkorr VISIBLE LENGTH 10 MEMORY ID korrektur.
SELECTION-SCREEN POSITION 41.
PARAMETERS:
    pa_stat TYPE e070-trstatus MODIF ID inf.
SELECTION-SCREEN POSITION 45.
PARAMETERS:
    pa_ktxt TYPE e07t-as4text VISIBLE LENGTH 50 MODIF ID inf.
SELECTION-SCREEN END OF LINE.

* transport directory
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(25) text-s02.
PARAMETERS:
    pa_dir    TYPE stpa-file VISIBLE LENGTH 50 LOWER CASE
             MODIF ID inf.
SELECTION-SCREEN END OF LINE.

* download directory
SELECTION-SCREEN SKIP.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(25) text-s06.
PARAMETERS: pa_pcpat TYPE rlgrap-filename MEMORY ID download_dir.
SELECTION-SCREEN END OF LINE.
PARAMETERS:
  pa_time(2) TYPE p.

* log list
SELECTION-SCREEN SKIP.
PARAMETERS: pa_list AS CHECKBOX MEMORY ID list_check.


** Global Data Definitions
DATA:

    data_file          LIKE  epsf-epsfilnam,
    cofile             LIKE  epsf-epsfilnam,
    ado_file           LIKE  epsf-epsfilnam,

    data_dir           LIKE  epsf-epsdirnam,
    cofiles_dir        LIKE  epsf-epsdirnam,  " same as ado directory

    data_file_path     TYPE  epsf-epspath,
    cofile_path        TYPE  epsf-epspath,
    ado_file_path      TYPE  epsf-epspath,

    separator    VALUE '\',

    protocol TYPE TABLE OF sprot_u WITH HEADER LINE,

  BEGIN OF wa_korr,
    trkorr             TYPE e070-trkorr,
    as4user            TYPE e070-as4user,
    as4text            TYPE e07t-as4text,
  END OF wa_korr,
  it_korr              LIKE TABLE OF wa_korr,

* time stamps for read dataset timeout
    t1                 TYPE i,
    t2                 LIKE t1,
    timeout            TYPE i,

* data needed for F4 help for request
  conti                TYPE REF TO cl_gui_custom_container,
  alvi                 TYPE REF TO cl_gui_alv_grid,
  wa_fieldcatalog      TYPE lvc_s_fcat,
  it_fieldcatalog      TYPE TABLE OF lvc_s_fcat,
  wa_toolbar_excluding TYPE ui_func,
  it_toolbar_excluding TYPE ui_functions,
  alvi_doubleclick     TYPE REF TO cl_alvi.


*----------------------------------------------------------------------*
*  INITIALIZATION                                                      *
*----------------------------------------------------------------------*
INITIALIZATION.
  SET PF-STATUS 'SELSCREEN'.

* find out name of transport directory.
  CALL FUNCTION 'TRINT_FI_GET_DIRECTORY_NAMES'
    IMPORTING
      ev_trans_dir         = pa_dir
    EXCEPTIONS
      get_dir_trans_failed = 1
      build_path_failed    = 2
      OTHERS               = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

* Check whether values were filled into SAP/ABAP memory
  GET PARAMETER ID:
    'DOWNLOAD_DIR' FIELD pa_pcpat,
    'KORREKTUR' FIELD pa_trkor.
  IMPORT little_pa_time TO pa_time FROM MEMORY ID 'TIMEOUT_ID'.

  IF pa_time IS INITIAL. pa_time = 20. ENDIF.
  CHECK pa_trkor IS INITIAL.
  CONCATENATE sy-sysid '%' INTO pa_trkor.
  SELECT SINGLE *
    FROM e070
    WHERE trkorr LIKE pa_trkor AND
          as4user = sy-uname AND
          trstatus = 'R'.  "released
  pa_trkor = e070-trkorr.
  pa_stat = e070-trstatus.
*TRFUNCTION
*TARSYSTEM
*KORRDEV

*----------------------------------------------------------------------*
*  AT SELECTION-SCREEN OUTPUT                                          *
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF screen-group1 = 'INF'.
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

  SELECT SINGLE as4text
    FROM e07t
    INTO pa_ktxt
    WHERE trkorr = pa_trkor AND
          langu = sy-langu.

*----------------------------------------------------------------------*
*  AT SELECTION-SCREEN                                                 *
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.

  CASE sscrfields-ucomm.
    WHEN 'CTS'.
      CALL TRANSACTION 'SE09'.
      CLEAR sscrfields-ucomm.
    WHEN 'TMS'.
      CALL TRANSACTION 'STMS'.
      CLEAR sscrfields-ucomm.
  ENDCASE.

  IF pa_dir CA '/'.
    separator = '/'.
  ELSE.
    separator = '\'.
  ENDIF.


*----------------------------------------------------------------------*
*  AT SELECTION-SCREEN ON p_trkorr
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON pa_trkor.

  SELECT SINGLE *
    FROM e070
    WHERE e070~trkorr = pa_trkor.
  IF sy-dbcnt = 0.
    MESSAGE e012(zah_nk) WITH pa_trkor.
  ELSEIF e070-trstatus <> 'R'.
    MESSAGE e011(zah_nk) WITH pa_trkor.
  ENDIF.


*----------------------------------------------------------------------*
* AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_trkor.
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_trkor.
  CALL SCREEN 100 STARTING AT 10 2 ENDING AT 95 25.


*----------------------------------------------------------------------*
* AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_pcpat.
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_pcpat.
  DATA: mask(20).

  CONCATENATE ',*.' sy-sysid ',*.' sy-sysid '.' INTO mask.

  CALL FUNCTION 'WS_FILENAME_GET'
    EXPORTING
      def_path = ' '
      mask     = mask
      mode     = 'S'
      title    = 'Wohin mit den Auftragsdateien?'(s03)
    IMPORTING
      filename = pa_pcpat
    EXCEPTIONS
      OTHERS   = 1.

  IF sy-subrc <> 0.
  ENDIF.

*----------------------------------------------------------------------*
* START-OF-SELECTION                                                   *
*----------------------------------------------------------------------*
START-OF-SELECTION.
  timeout = pa_time * 1000000. " time stamp needs microseconds
  IF timeout < 0. timeout = - timeout. ENDIF.

*** Build names of directories
  CONCATENATE pa_dir
              separator
              'data'
      INTO data_dir.

  CONCATENATE pa_dir
              separator
              'cofiles'
      INTO cofiles_dir.

  PERFORM initialize_protocol.

* Build names of files
  CONCATENATE 'R'
              pa_trkor+4(6)
              '.'
              pa_trkor(3)
      INTO data_file.

  CONCATENATE 'D'
              pa_trkor+4(6)
              '.'
              pa_trkor(3)
      INTO ado_file.

  CONCATENATE 'K'
              pa_trkor+4(6)
              '.'
              pa_trkor(3)
      INTO cofile.

* Build fully qualified names of files
  CONCATENATE data_dir separator data_file INTO data_file_path.

  CONCATENATE cofiles_dir separator ado_file INTO ado_file_path.

  CONCATENATE cofiles_dir separator cofile INTO cofile_path.


  PERFORM transfer_data
            USING
                data_file_path
                data_file
                'ZAH_NK'
                '002'
                '003'
                '004'.

  PERFORM transfer_data
            USING
                cofile_path
                cofile
                'ZAH_NK'
                '005'
                '006'
                '007'.

  PERFORM transfer_data
            USING
                ado_file_path
                ado_file
                'ZAH_NK'
                '008'
                '009'
                '010'.

*&---------------------------------------------------------------------*
*&   Event END-OF-SELECTION
*&---------------------------------------------------------------------*

END-OF-SELECTION.
  CHECK pa_list = 'X'.
  CALL FUNCTION 'TR_APPEND_LOG'
    TABLES
      xmsg = protocol.

  CALL FUNCTION 'TR_FLUSH_LOG'.


*&---------------------------------------------------------------------*
FORM transfer_data
*&---------------------------------------------------------------------*
  USING value(p_file_path)   TYPE epsf-epspath
        value(p_file)        TYPE epsf-epsfilnam
        value(p_msgid)       TYPE sy-msgid
        value(p_msgno_start) TYPE sy-msgid
        value(p_msgno_ok)    TYPE sy-msgid
        value(p_msgno_bad)   TYPE sy-msgno.

  DATA:
    wa_file_content(80),
    it_file_content     LIKE TABLE OF wa_file_content,
    single_bin_filesize TYPE i,
    bin_filesize        TYPE i,
    pc_file_path        TYPE string,
    pc_separator,
    str_length TYPE i.



** Transfer file
  protocol-ag = 'ZAH_NK'.
  protocol-msgnr = p_msgno_start.
  APPEND protocol.
  GET RUN TIME FIELD t1.
  DO.
    OPEN DATASET p_file_path FOR INPUT IN BINARY MODE.
    GET RUN TIME FIELD t2.
    t2 = t2 - t1.
    IF sy-subrc = 0 OR t2 > timeout.
      EXIT.
    ENDIF.
  ENDDO.

  IF sy-subrc = 0.  " File could be opened
    DO.
      READ DATASET p_file_path INTO wa_file_content
        LENGTH single_bin_filesize.
      bin_filesize = bin_filesize + single_bin_filesize.
      IF sy-subrc <> 0.
        EXIT.
      ELSE.
        APPEND wa_file_content TO it_file_content.
      ENDIF.
    ENDDO.

    IF pa_pcpat CA '/'.
      pc_separator = '/'.
    ELSE.
      pc_separator = '\'.
    ENDIF.

    str_length = strlen( pc_file_path ).
    IF pc_file_path(str_length) = pc_separator.
      CONCATENATE pa_pcpat p_file INTO pc_file_path.
    ELSE.
      CONCATENATE pa_pcpat pc_separator p_file INTO pc_file_path.
    ENDIF.

    CONCATENATE pa_pcpat pc_separator p_file INTO pc_file_path.
    CALL FUNCTION 'GUI_DOWNLOAD'
      EXPORTING
        bin_filesize            = bin_filesize
        filename                = pc_file_path
        filetype                = 'BIN'
      IMPORTING
        filelength              = bin_filesize
      TABLES
        data_tab                = it_file_content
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
        OTHERS                  = 22.
    IF sy-subrc <> 0.
      protocol-ag       = sy-msgid.
      protocol-msgnr    = sy-msgno.
      protocol-var1     = sy-msgv1.
      APPEND protocol.
      EXPORT download_failed FROM 'X' TO MEMORY ID 'DOWNLAOD'.
    ELSE.
* successful data transfer
      protocol-ag       = 'ZAH_NK'.
      protocol-msgnr    = p_msgno_ok.
      protocol-var1     = p_file.
      APPEND protocol.
    ENDIF.

  ELSE.  " file could not opened (likely case: it does not exist,
    " for example the ADO file
    protocol-ag       = 'ZAH_NK'.
    protocol-msgnr    = p_msgno_bad.
    protocol-var1     = p_file.
    APPEND protocol.
  ENDIF.
  CLOSE DATASET p_file_path.

ENDFORM.                    "transfer_data

*&---------------------------------------------------------------------*
*&      Form  INITIALIZE_PROTOCOL
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
FORM initialize_protocol.

  protocol-level    = 1.
  protocol-severity = 'S'.
  protocol-langu    = sy-langu.
  protocol-ag       = 'ZAH_NK'.
  protocol-msgnr    = '001'.
  protocol-newobj   = space.
  protocol-var1     = pa_trkor.
  APPEND protocol.

ENDFORM.                               " INITIALIZE_PROTOCOL


*&---------------------------------------------------------------------*
*&      Module  create_objects  OUTPUT
*&---------------------------------------------------------------------*
*       prepare ALV grid control
*----------------------------------------------------------------------*
MODULE create_objects OUTPUT.
  IF conti IS INITIAL.
    CREATE OBJECT conti
      EXPORTING
        container_name              = 'ALV_AREA'.
    CREATE OBJECT alvi
      EXPORTING
        i_parent          = conti.
    CLEAR wa_fieldcatalog.
    wa_fieldcatalog-col_pos   = 1.
    wa_fieldcatalog-fieldname = 'TRKORR'.
    wa_fieldcatalog-tabname   = 'E070'.
    wa_fieldcatalog-outputlen = 20.
    wa_fieldcatalog-reptext = 'Aufgabe'.
    APPEND wa_fieldcatalog TO it_fieldcatalog.

    CLEAR wa_fieldcatalog.
    wa_fieldcatalog-col_pos   = 2.
    wa_fieldcatalog-fieldname = 'AS4USER'.
    wa_fieldcatalog-tabname   = 'E070'.
    wa_fieldcatalog-outputlen = 20.
    wa_fieldcatalog-reptext = 'Verantwortlicher'(s04).
    APPEND wa_fieldcatalog TO it_fieldcatalog.

    CLEAR wa_fieldcatalog.
    wa_fieldcatalog-col_pos   = 3.
    wa_fieldcatalog-fieldname = 'AS4TEXT'.
    wa_fieldcatalog-tabname   = 'E07T'.
    wa_fieldcatalog-outputlen = 30.
    wa_fieldcatalog-reptext = 'Kurzbeschreibung'(s05).
    APPEND wa_fieldcatalog TO it_fieldcatalog.

* Exclude certain functions from the menu bar
    wa_toolbar_excluding = cl_gui_alv_grid=>mc_fc_data_save.
    APPEND wa_toolbar_excluding TO it_toolbar_excluding.

    wa_toolbar_excluding = cl_gui_alv_grid=>mc_mb_export.
    APPEND wa_toolbar_excluding TO it_toolbar_excluding.

    wa_toolbar_excluding = cl_gui_alv_grid=>mc_fc_save_variant.
    APPEND wa_toolbar_excluding TO it_toolbar_excluding.

    wa_toolbar_excluding = cl_gui_alv_grid=>mc_fc_graph.
    APPEND wa_toolbar_excluding TO it_toolbar_excluding.

    wa_toolbar_excluding = cl_gui_alv_grid=>mc_fc_print.
    APPEND wa_toolbar_excluding TO it_toolbar_excluding.

    wa_toolbar_excluding = cl_gui_alv_grid=>mc_mb_view.
    APPEND wa_toolbar_excluding TO it_toolbar_excluding.

* Enable double clicking in ALV grid control
    CREATE OBJECT alvi_doubleclick.

    SET HANDLER alvi_doubleclick->on_doubleclick FOR alvi.
  ENDIF.
ENDMODULE.                 " create_objects  OUTPUT


*&---------------------------------------------------------------------*
*&      Module  show_alv  OUTPUT
*&---------------------------------------------------------------------*
* Displays all requests from the current system, together with
* the responsible person and the short text. The user can choose an
* entry by double clicking on it.
*----------------------------------------------------------------------*
MODULE show_alv OUTPUT.
  CONCATENATE sy-sysid '%' INTO wa_korr-trkorr.

  SELECT e070~trkorr e070~as4user e07t~as4text
    FROM e070 LEFT OUTER JOIN e07t
    ON e070~trkorr = e07t~trkorr
    INTO TABLE IT_KORR
    WHERE e070~trkorr LIKE wa_korr-trkorr AND
          e070~trstatus = 'R'. "released requests only

  CALL METHOD alvi->set_table_for_first_display
    EXPORTING
      it_toolbar_excluding = it_toolbar_excluding
    CHANGING
      it_outtab            = it_korr
      it_fieldcatalog      = it_fieldcatalog
    EXCEPTIONS
      OTHERS               = 1.
  IF sy-subrc <> 0.
  ENDIF.

ENDMODULE.                 " show_alv  OUTPUT


*---------------------------------------------------------------------*
*       CLASS cl_alvi IMPLEMENTATION
*---------------------------------------------------------------------*
CLASS cl_alvi IMPLEMENTATION.
  METHOD on_doubleclick .
    READ TABLE it_korr INTO wa_korr INDEX e_row.
    pa_ktxt = wa_korr-as4text.
    pa_trkor = wa_korr-trkorr.

    LEAVE TO SCREEN 0.
  ENDMETHOD.                    "on_doubleclick
ENDCLASS.                    "cl_alvi IMPLEMENTATION
