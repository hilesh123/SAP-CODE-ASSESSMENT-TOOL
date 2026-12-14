*&---------------------------------------------------------------------*
*& Report  ZAK_GUI_TRANSFER
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZAK_GUI_TRANSFER.


*----------------------------------------------------------------------*
*   G L O B A L   D A T A
*----------------------------------------------------------------------*
TYPE-POOLS sabc.

TYPES:
  BEGIN OF gtyp_buffer,
    data(1024) TYPE x,
  END OF gtyp_buffer.

DATA:
  gv_pos          TYPE i,
  gv_spath        TYPE filep,
  gv_spath_cofile TYPE filep,
  gv_spath_data   TYPE filep,
  gv_spath_bin    TYPE filep,
  gv_fk           TYPE filep,
  gv_fr           TYPE filep,
  gv_fd           TYPE filep,
  gv_sep          TYPE c.

*----------------------------------------------------------------------*
*   S E L E C T I O N   S C R E E N
*----------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK s01 WITH FRAME TITLE text-s01.
PARAMETERS p_gpath TYPE filep  OBLIGATORY DEFAULT 'C:\TA\'.
PARAMETERS p_tr    TYPE e070-trkorr OBLIGATORY.
SELECTION-SCREEN END OF BLOCK s01.

SELECTION-SCREEN BEGIN OF BLOCK s02 WITH FRAME TITLE text-s02.
PARAMETERS p_down RADIOBUTTON GROUP ud DEFAULT 'X'.
PARAMETERS p_up   RADIOBUTTON GROUP ud.
PARAMETERS p_add  TYPE flag AS CHECKBOX.
SELECTION-SCREEN END OF BLOCK s02.

*----------------------------------------------------------------------*
*   A T   S E L E C T I O N   S C R E E N
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
* check, if last character contains path separator
* windows as frontent is required!
  gv_pos  = STRLEN( p_gpath ) - 1.
  IF p_gpath+gv_pos(1) <> '\'.
    CONCATENATE p_gpath '\' INTO p_gpath.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_gpath.

  DATA:
    lv_up     TYPE flag,
    ls_field  TYPE dynpread,
    lt_fields TYPE TABLE OF dynpread.

* read checkbox status from dynp-buffer, because data transport could be inclomplete
  ls_field-fieldname = 'P_UP'.
  APPEND ls_field TO lt_fields.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname                         = sy-cprog
      dynumb                         = '1000'
      start_search_in_current_screen = 'X'
    TABLES
      dynpfields                     = lt_fields
    EXCEPTIONS
      invalid_abapworkarea           = 1
      invalid_dynprofield            = 2
      invalid_dynproname             = 3
      invalid_dynpronummer           = 4
      invalid_request                = 5
      no_fielddescription            = 6
      invalid_parameter              = 7
      undefind_error                 = 8
      double_conversion              = 9
      stepl_not_found                = 10
      OTHERS                         = 11.
  IF sy-subrc = 0.
    READ TABLE lt_fields INTO ls_field
        WITH KEY fieldname = 'P_UP'.
    IF sy-subrc EQ 0.
      lv_up = ls_field-fieldvalue.
    ELSE.
      lv_up = p_up.
    ENDIF.
  ELSE.
    lv_up = p_up.
  ENDIF.

  IF lv_up = 'X'.
    PERFORM f4_file CHANGING p_gpath p_tr.
  ELSE.
    PERFORM f4_path CHANGING p_gpath.
  ENDIF.

*----------------------------------------------------------------------*
*   S T A R T   O F   S E L E C T I O N
*----------------------------------------------------------------------*
START-OF-SELECTION.

  DATA:
    lv_error TYPE flag.

* Call kernel to get transport directory
  CALL 'C_SAPGPARAM' ID 'NAME'  FIELD 'DIR_TRANS'
                     ID 'VALUE' FIELD  gv_spath.

* Get server directory separator
  IF sy-opsys = 'Windows NT'.
    gv_sep = '\'.
  ELSE.
    gv_sep = '/'.
  ENDIF.

* Calculate server transport directories
  CONCATENATE gv_spath gv_sep 'cofiles' gv_sep
      INTO gv_spath_cofile.
  CONCATENATE gv_spath gv_sep 'data'    gv_sep
      INTO gv_spath_data.
  CONCATENATE gv_spath gv_sep 'data'    gv_sep
      INTO gv_spath_bin.

* Build filenames of file and cofile
  CONCATENATE p_tr+3(7) p_tr+0(3)
      INTO gv_fk SEPARATED BY '.'.
  CONCATENATE 'R' p_tr+4(6) '.' p_tr+0(3)
      INTO gv_fr.
  CONCATENATE 'D' p_tr+4(6) '.' p_tr+0(3)
      INTO gv_fd.

* start upload/download process
  IF p_down = 'X'.
    PERFORM server2gui USING gv_spath_cofile
                             p_gpath
                             gv_fk
                             ' '
                       CHANGING lv_error.
    PERFORM server2gui USING gv_spath_data
                             p_gpath
                             gv_fr
                             ' '
                       CHANGING lv_error.
    PERFORM server2gui USING gv_spath_data
                             p_gpath
                             gv_fd
                             'X'
                       CHANGING lv_error.
  ELSE.
    PERFORM gui2server USING p_gpath
                             gv_spath_cofile
                             gv_fk
                             ' '
                       CHANGING lv_error.
    PERFORM gui2server USING p_gpath
                             gv_spath_data
                             gv_fr
                             ' '
                       CHANGING lv_error.
    PERFORM gui2server USING p_gpath
                             gv_spath_data
                             gv_fd
                             'X'
                       CHANGING lv_error.
  ENDIF.


  IF p_up = 'X' AND p_add = 'X' AND lv_error IS INITIAL.
    PERFORM add2queue USING p_tr
                      CHANGING lv_error.
  ENDIF.


*----------------------------------------------------------------------*
*   F O R M   R O U T I N E S
*----------------------------------------------------------------------*


*&---------------------------------------------------------------------*
*&      Form  server2gui
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->PV_SRC     text
*      -->PV_DEST    text
*      -->PV_FILE    text
*----------------------------------------------------------------------*
FORM server2gui USING pv_src  TYPE filep
                      pv_dest TYPE filep
                      pv_file TYPE filep
                      pv_opt  TYPE flag
                CHANGING
                      pv_error TYPE flag.

  DATA:
    lt_buffer   TYPE TABLE OF gtyp_buffer,
    lv_buffer   TYPE gtyp_buffer,
    lv_filename TYPE localfile,
    lv_reclen   TYPE i,
    lv_filelen  TYPE i.

* open file on server and read to memory
  CONCATENATE pv_src pv_file INTO lv_filename.
  OPEN DATASET lv_filename FOR INPUT IN BINARY MODE.
  IF sy-subrc <> 0.
    IF pv_opt IS INITIAL.
      WRITE: / 'Error reading server file: ', lv_filename.
    ENDIF.
    pv_error = 'X'.
    RETURN.
  ENDIF.
  WHILE sy-subrc = 0.
    READ DATASET lv_filename INTO lv_buffer LENGTH lv_reclen.
    lv_filelen = lv_filelen + lv_reclen.
    APPEND lv_buffer TO lt_buffer.
  ENDWHILE.
  CLOSE DATASET lv_filename.

* Download file from memory to GUI
  CONCATENATE pv_dest pv_file INTO lv_filename.
  CALL FUNCTION 'WS_DOWNLOAD'
    EXPORTING
      bin_filesize = lv_filelen
      filename     = lv_filename
      filetype     = 'BIN'
    TABLES
      data_tab     = lt_buffer
    EXCEPTIONS
      OTHERS       = 1.
  IF sy-subrc NE 0.
    pv_error = 'X'.
    WRITE: / 'Error writing GUI file: ', lv_filename.
  ELSE.
    WRITE: / 'Download ok:', (128) pv_file.
  ENDIF.
ENDFORM.                                                    "server2gui



*&---------------------------------------------------------------------*
*&      Form  gui2server
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->PV_SRC     text
*      -->PV_DEST    text
*      -->PV_FILE    text
*----------------------------------------------------------------------*
FORM gui2server USING pv_src  TYPE filep
                      pv_dest TYPE filep
                      pv_file TYPE filep
                      pv_opt  TYPE flag
                CHANGING
                      pv_error TYPE flag.

  DATA:
    lt_buffer   TYPE TABLE OF gtyp_buffer,
    lv_buffer   TYPE gtyp_buffer,
    lv_filename TYPE localfile,
    lv_reclen   TYPE i,
    lv_filelen  TYPE i,
    lv_ret      TYPE c.

* Check file on GUI
  CONCATENATE pv_src pv_file INTO lv_filename.
  CALL FUNCTION 'WS_QUERY'
    EXPORTING
      filename = lv_filename
      query    = 'FE'
    IMPORTING
      return   = lv_ret
    EXCEPTIONS
      OTHERS   = 1.
  IF ( sy-subrc <> 0 OR lv_ret <> '1' ).
    IF pv_opt IS INITIAL.
      pv_error = 'X'.
      WRITE: / 'Error reading GUI-File:', lv_filename.
    ENDIF.
    EXIT.
  ENDIF.

* Read GUI File to memory
  CALL FUNCTION 'WS_UPLOAD'
    EXPORTING
      filename   = lv_filename
      filetype   = 'BIN'
    IMPORTING
      filelength = lv_filelen
    TABLES
      data_tab   = lt_buffer
    EXCEPTIONS
      OTHERS     = 1.
  IF sy-subrc NE 0.
    pv_error = 'X'.
    WRITE: / 'Error loading GUI-File to MEM:', lv_filename.
    EXIT.
  ENDIF.

* Write memory to server file
  CONCATENATE pv_dest pv_file INTO lv_filename.
  OPEN DATASET lv_filename FOR OUTPUT IN BINARY MODE.
  IF sy-subrc NE 0.
    pv_error = 'X'.
    WRITE: / 'Error writing file to server directory:', lv_filename.
    EXIT.
  ENDIF.
  LOOP AT lt_buffer INTO lv_buffer.
    DESCRIBE FIELD lv_buffer-data LENGTH lv_reclen IN BYTE MODE.
    IF lv_filelen > lv_reclen.
      lv_filelen = lv_filelen - lv_reclen.
    ELSE.
      lv_reclen = lv_filelen.
    ENDIF.
    TRANSFER lv_buffer TO lv_filename LENGTH lv_reclen.
  ENDLOOP.
  CLOSE DATASET lv_filename.
  WRITE: / 'Upload ok:', (128) pv_file.

ENDFORM.                                                    "gui2server
*&---------------------------------------------------------------------*
*&      Form  ADD2QUEUE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_P_TR  text
*----------------------------------------------------------------------*
FORM add2queue  USING    pv_tr TYPE e070-trkorr
                CHANGING pv_error TYPE flag.

  DATA:
    lv_dummy  TYPE string,
    lv_sysnam TYPE tmssysnam.

* Check authority to add transport to queue
  CALL FUNCTION 'TR_AUTHORITY_CHECK_ADMIN'
    EXPORTING
      iv_adminfunction = 'TADD'
    EXCEPTIONS
      e_no_authority   = 1
      e_invalid_user   = 2
      OTHERS           = 3.
  IF sy-subrc NE 0.
    IF sy-msgty = 'E'.
      MESSAGE ID     sy-msgid TYPE 'E' NUMBER sy-msgno
              WITH   sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
            INTO lv_dummy.
    ENDIF.
    WRITE: / 'Error: no authority to add ', pv_tr, ' to import queue.'.
    WRITE: / '  ', lv_dummy.
    pv_error = 'X'.
    RETURN.
  ENDIF.
  lv_sysnam = sy-sysid.
  CALL FUNCTION 'TMS_UI_APPEND_TR_REQUEST'
    EXPORTING
      iv_system             = lv_sysnam
      iv_request            = pv_tr
      iv_expert_mode        = 'X'
      iv_ctc_active         = 'X'
    EXCEPTIONS
      cancelled_by_user     = 1
      append_request_failed = 2
      OTHERS                = 3.
  IF sy-subrc NE 0.
    IF sy-msgty = 'E'.
      MESSAGE ID     sy-msgid TYPE 'E' NUMBER sy-msgno
              WITH   sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
            INTO lv_dummy.
    ENDIF.
    WRITE: / 'Error when adding ', pv_tr, ' to import queue.'.
    WRITE: / '  ', lv_dummy.
    pv_error = 'X'.
    RETURN.
  ELSE.
    WRITE: / 'Added to queue (import has to be done via STMS).'.
*   refresh queue
    CALL FUNCTION 'TMS_UIQ_IQD_READ_QUEUE'
      EXPORTING
        iv_system         = lv_sysnam
        iv_collect        = 'X'
      EXCEPTIONS
        read_queue_failed = 1
        OTHERS            = 2.
    IF sy-subrc = 0.
      WRITE: / 'Import queue refresh.'.
    ENDIF.
  ENDIF.

ENDFORM.                                                    " ADD2QUEUE
*&---------------------------------------------------------------------*
*&      Form  F4_FILE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_P_GPATH  text
*      <--P_P_TR  text
*----------------------------------------------------------------------*
FORM f4_file  CHANGING pv_gpath TYPE filep
                       pv_tr   TYPE trkorr.

  DATA:
    lt_fields TYPE TABLE OF dynpread,
    ls_fields TYPE dynpread,
    lt_files  TYPE filetable,
    ls_file   TYPE file_table,
    lv_file   TYPE filep,
    lv_path   TYPE filep,
    lv_regex  TYPE string,
    lv_count  TYPE i,
    lv_rc     TYPE i.

* select file
  CALL METHOD cl_gui_frontend_services=>file_open_dialog
    EXPORTING
      window_title            = 'Select file for upload'
      file_filter             = 'K*.*'
    CHANGING
      file_table              = lt_files
      rc                      = lv_rc
    EXCEPTIONS
      file_open_dialog_failed = 1
      cntl_error              = 2
      error_no_gui            = 3
      not_supported_by_gui    = 4
      OTHERS                  = 5.
  IF sy-subrc <> 0.
    RETURN.
  ENDIF.

  READ TABLE lt_files INTO ls_file INDEX 1.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* seperate file from path
  CALL FUNCTION 'CV120_SPLIT_PATH'
    EXPORTING
      pf_path  = ls_file-filename
    IMPORTING
      pfx_path = lv_path
      pfx_file = lv_file.
  IF lv_path IS NOT INITIAL.
    pv_gpath = lv_path.
  ENDIF.

* check filename against mask Knnnnnn.xxx
  lv_regex = '[KRkr].{6}\..{3}'.
  FIND FIRST OCCURRENCE OF REGEX lv_regex IN lv_file MATCH COUNT lv_count.
  IF lv_count = 1.
    CONCATENATE lv_file+8(3) 'K' lv_file+1(6) INTO pv_tr.
    ls_fields-fieldname  = 'P_TR'.
    ls_fields-fieldvalue = pv_tr.
    ls_fields-fieldinp   = 'X'.
    APPEND ls_fields TO lt_fields.
    CALL FUNCTION 'DYNP_VALUES_UPDATE'
      EXPORTING
        dyname               = sy-cprog
        dynumb               = '1000'
      TABLES
        dynpfields           = lt_fields
      EXCEPTIONS
        invalid_abapworkarea = 1
        invalid_dynprofield  = 2
        invalid_dynproname   = 3
        invalid_dynpronummer = 4
        invalid_request      = 5
        no_fielddescription  = 6
        undefind_error       = 7
        OTHERS               = 8.
    IF sy-subrc <> 0.
    ENDIF.
  ELSE.
    MESSAGE i000(cl) WITH 'File does not match pattern' 'Knnnnnn.xxx' 'or Rnnnnnn.xxx'.
  ENDIF.

ENDFORM.                                                    " F4_FILE
*&---------------------------------------------------------------------*
*&      Form  F4_PATH
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_P_GPATH  text
*----------------------------------------------------------------------*
FORM f4_path  CHANGING pv_gpath TYPE filep.


  DATA:
    lv_folder TYPE string.

  CALL METHOD cl_gui_frontend_services=>directory_browse
    EXPORTING
      window_title         = 'Select download folder'
    CHANGING
      selected_folder      = lv_folder
    EXCEPTIONS
      cntl_error           = 1
      error_no_gui         = 2
      not_supported_by_gui = 3
      OTHERS               = 4.
  IF sy-subrc <> 0.
    RETURN.
  ENDIF.

  IF lv_folder IS NOT INITIAL.
    pv_gpath = lv_folder.
  ENDIF.

ENDFORM.
