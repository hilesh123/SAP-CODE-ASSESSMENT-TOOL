*&---------------------------------------------------------------------*
*& Report  ZCC_LOAD_TEST_DATA
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zcc_load_test_data_dso.

TYPES: ltt_string       TYPE TABLE OF string.

CONSTANTS: lv_dir TYPE string VALUE '\\Client\N$\Work\Demo\'.
CONSTANTS: cv_client TYPE mandt VALUE '777'.

DATA: lt_file_table     TYPE filetable,
      lv_file           TYPE file_table,
      lv_filename       TYPE string,
      lv_tabname        TYPE string,
      lv_rc             TYPE i,
      lv_user_action    TYPE i,
      lv_file_encoding  TYPE abap_encod,
      lt_data           TYPE ltt_string,
      lv_dummy          TYPE string,
      lv_no_load        TYPE char01.

PARAMETERS:  p_csv    RADIOBUTTON GROUP mod,
             p_sqls   RADIOBUTTON GROUP mod,
             p_delete RADIOBUTTON GROUP mod,
             p_check  RADIOBUTTON GROUP mod,
             p_commit AS CHECKBOX.

START-OF-SELECTION.

*  data: lt_bseg type TABLE OF bseg.
*
*  select  * UP TO 100 rows from bseg CLIENT SPECIFIED into TABLE lt_bseg where mandt = '777' .
*
*  exit.

  WRITE: 'Welcome to the loading process'.

  IF p_commit = ''.
    WRITE: / 'No database actions will be performed!'.
  ENDIF.

  IF p_check = 'X'.

    PERFORM check_data.

  ELSEIF p_delete = 'X'.

    PERFORM delete_stuff.

  ELSEIF p_csv = 'X'.

    WRITE: / 'Start loading process of CSV files'.

    CALL METHOD cl_gui_frontend_services=>file_open_dialog
      EXPORTING
        window_title            = 'Load Data File'
        default_extension       = '*.csv'
*    default_filename        =
        file_filter             = '*.csv'
*    with_encoding           =
        initial_directory       = lv_dir
        multiselection          = 'X'
      CHANGING
        file_table              = lt_file_table
        rc                      = lv_rc
        user_action             = lv_user_action
        file_encoding           = lv_file_encoding
      EXCEPTIONS
        file_open_dialog_failed = 1
        cntl_error              = 2
        error_no_gui            = 3
        not_supported_by_gui    = 4
        OTHERS                  = 5.
    IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    IF lv_user_action = cl_gui_frontend_services=>action_cancel.
      lv_no_load = abap_true.
      WRITE: / 'No load file selected, loading of files canceled!'.
    ENDIF.

    IF lv_no_load = abap_false.

      LOOP AT lt_file_table INTO lv_file.

        lv_filename = lv_file.

        SPLIT lv_filename AT lv_dir INTO lv_dummy lv_tabname.
* only CSV files
        IF NOT lv_tabname CS '.csv'.
          CONTINUE.
        ENDIF.

        CALL METHOD cl_gui_frontend_services=>gui_upload
          EXPORTING
            filename                = lv_filename
*    filetype                = 'ASC'
*    has_field_separator     = SPACE
*    header_length           = 0
*    read_by_line            = 'X'
*    dat_mode                = SPACE
*    codepage                = SPACE
*    ignore_cerr             = ABAP_TRUE
*    replacement             = '#'
*    virus_scan_profile      =
*    show_transfer_status    = 'X'
*  IMPORTING
*    filelength              =
*    header                  =
          CHANGING
            data_tab                = lt_data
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
            OTHERS                  = 19      .
        IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        ENDIF.

        WRITE: / 'File ', lv_tabname, ' loaded from network!'.

        SPLIT lv_tabname AT '.' INTO lv_tabname lv_dummy.

        IF lv_tabname CS 'TEST_'.
          SPLIT lv_tabname AT 'TEST_' INTO lv_dummy lv_tabname .
        ENDIF.

        CASE lv_tabname.
          WHEN 'BKPF'.
            PERFORM process_bkpf USING lt_data.
          WHEN 'BSEG'.
            PERFORM process_bseg USING lt_data.
          WHEN 'KNA1'.
            PERFORM process_kna1 USING lt_data.
          WHEN 'T001'.
            PERFORM process_t001 USING lt_data.
          when 'TVKO'.
            PERFORM process_tvko USING lt_data.
          when 'TVKOT'.
           PERFORM process_tvkot USING lt_data.
          when 'TVTW'.
            PERFORM process_tvtw USING lt_data.
          when 'TVTWT'.
           PERFORM process_tvtwt USING lt_data.
          when 'TSPA'.
           PERFORM process_tspa USING lt_data.
          when 'TSPAT'.
           PERFORM process_tspat USING lt_data.
          when 'T171'.
           PERFORM process_t171 USING lt_data.
          when 'T171T'.
           PERFORM process_t171t USING lt_data.
          when 'T151'.
           PERFORM process_t151 USING lt_data.
          when 'T151T'.
           PERFORM process_t151t USING lt_data.
         when 'VBRK'.
           PERFORM process_vbrk USING lt_data.



        ENDCASE.

      ENDLOOP.

    ENDIF.

  ELSEIF p_sqls = abap_true.

*    PERFORM load_further_tables.

  ENDIF.

  WRITE: / 'End process!'.

  EXIT.

END-OF-SELECTION.

*&---------------------------------------------------------------------*
*&      Form  process_bkpf
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_DATA    text
*----------------------------------------------------------------------*
FORM process_bkpf USING it_csv_data TYPE ltt_string.

  DATA: ls_bkpf TYPE bkpf,
        lt_bkpf TYPE TABLE OF bkpf.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_bkpf TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_bkpf
                    CHANGING <lt_tab> .

* remove duplicates
  SORT lt_bkpf BY mandt bukrs belnr gjahr ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_bkpf COMPARING mandt bukrs belnr gjahr.

* write to db
  IF p_commit = 'X'.
*     update bkpf CLIENT SPECIFIED FROM TABLE lt_bkpf.
    INSERT bkpf CLIENT SPECIFIED FROM TABLE lt_bkpf.

  ENDIF.
  WRITE: / 'BKPF data stored'.

ENDFORM.                    "process_bkpf

*&---------------------------------------------------------------------*
*&      Form  process_bseg
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_DATA    text
*----------------------------------------------------------------------*
FORM process_bseg USING it_csv_data TYPE ltt_string.

  DATA: ls_bseg TYPE bseg,
        lt_bseg TYPE TABLE OF bseg.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_bseg TO <lt_tab>.

  PERFORM fill_data_bseg USING it_csv_data
                          ls_bseg
                    CHANGING <lt_tab> .

* remove duplicates
  SORT lt_bseg BY mandt bukrs belnr gjahr buzei ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_bseg COMPARING mandt bukrs belnr gjahr buzei.

* write to db
  IF p_commit = 'X'.
   INSERT bseg CLIENT SPECIFIED FROM TABLE lt_bseg .
*   update bseg CLIENT SPECIFIED FROM TABLE lt_bseg .
  ENDIF.
  WRITE: / 'BSEG data stored'.

ENDFORM.                    "process_bseg

*&---------------------------------------------------------------------*
*&      Form  process_kna1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_DATA    text
*----------------------------------------------------------------------*
FORM process_kna1 USING it_csv_data TYPE ltt_string.

  DATA: ls_kna1 TYPE kna1,
        lt_kna1 TYPE TABLE OF kna1.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_kna1 TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_kna1
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_kna1 BY mandt kunnr ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_kna1 COMPARING mandt kunnr.

* write to db
  IF p_commit = 'X'.
    INSERT kna1 CLIENT SPECIFIED FROM TABLE lt_kna1.
  ENDIF.
  WRITE: / 'KNA1 data stored'.

ENDFORM.                    "process_kna1

*&---------------------------------------------------------------------*
*&      Form  process_t005
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_DATA    text
*----------------------------------------------------------------------*
FORM process_t005 USING it_csv_data TYPE ltt_string.

  DATA: ls_t005 TYPE t005,
        lt_t005 TYPE TABLE OF t005.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_t005 TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_t005
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_t005 BY mandt land1 ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_t005 COMPARING mandt land1.

* write to db
  IF p_commit = 'X'.
    INSERT t005 CLIENT SPECIFIED FROM TABLE lt_t005.
  ENDIF.
  WRITE: / 'T005 data stored'.

ENDFORM.                    "process_t005

*&---------------------------------------------------------------------*
*&      Form  process_t005t
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_DATA    text
*----------------------------------------------------------------------*
FORM process_t005t USING it_csv_data TYPE ltt_string.

  DATA: ls_t005t TYPE t005t,
        lt_t005t TYPE TABLE OF t005t.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_t005t TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_t005t
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_t005t BY mandt spras land1 ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_t005t COMPARING mandt spras land1.

* write to db
  IF p_commit = 'X'.
    INSERT t005t CLIENT SPECIFIED FROM TABLE lt_t005t .
  ENDIF.
  WRITE: / 'T005T data stored'.

ENDFORM.                    "process_t005

*&---------------------------------------------------------------------*
*&      Form  fill_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_DATA    text
*      -->IT_TAB     text
*----------------------------------------------------------------------*
FORM fill_data USING it_data   TYPE ltt_string
                     is_struct TYPE any
               CHANGING ct_dbtab TYPE table.

  DATA: lv_data   TYPE string,
        lv_field  TYPE string,
        ls_struct TYPE bseg.

  FIELD-SYMBOLS: <lv_structfield> TYPE ANY.

  LOOP AT it_data INTO lv_data.

    DO.

      SPLIT lv_data AT ';' INTO lv_field lv_data.
      IF lv_data IS INITIAL AND lv_field IS INITIAL.
        EXIT.
      ENDIF.

      ASSIGN COMPONENT sy-index OF STRUCTURE is_struct TO <lv_structfield>.
      IF sy-subrc = 0.
        <lv_structfield> = lv_field.
      ELSE.
* error
      ENDIF.

    ENDDO.

    APPEND is_struct TO ct_dbtab.

  ENDLOOP.


ENDFORM.                    "fill_data

*&---------------------------------------------------------------------*
*&      Form  delete_stuff
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM delete_stuff.

  WRITE: / 'Start deletion process for client ', cv_client ,'!'.

*  IF p_commit = 'X'.
*    DELETE FROM t000 CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from T001'.
*
*  IF p_commit = 'X'.
*    DELETE FROM t001 CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from T001'.
*
*  IF p_commit = 'X'.
*    DELETE FROM t001k CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from T001K'.
*
*  IF p_commit = 'X'.
*    DELETE FROM ska1 CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from SKA1'.
*
*  IF p_commit = 'X'.
*    DELETE FROM skb1 CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from SKB1'.
*
*  IF p_commit = 'X'.
*    DELETE FROM tcurc CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from TCURC'.
*
*  IF p_commit = 'X'.
*    DELETE FROM tcurt CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from TCURT'.

*  IF p_commit = 'X'.
*    DELETE FROM bkpf CLIENT SPECIFIED WHERE mandt = cv_client
*      and belnr like '2%'.
*  ENDIF.
*  WRITE: / 'Deleted data from BKPF'. write sy-dbcnt.
*
*  IF p_commit = 'X'.
*    DELETE FROM bseg CLIENT SPECIFIED WHERE mandt = cv_client
*     and koart = 'K'.
*  ENDIF.
*  WRITE: / 'Deleted data from BSEG'. write sy-dbcnt.

*  IF p_commit = 'X'.
*    DELETE FROM lfa1 CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from LFA1'. write sy-dbcnt.
*
*  IF p_commit = 'X'.
*    DELETE FROM t005 CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from T005'.
*
*  IF p_commit = 'X'.
*    DELETE FROM t005t CLIENT SPECIFIED WHERE mandt = cv_client.
*  ENDIF.
*  WRITE: / 'Deleted data from T005T'.

ENDFORM.                    "delete_stuff


*&---------------------------------------------------------------------*
*&      Form  load_further_tables
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM load_further_tables.

  DATA: ls_t000   TYPE t000,
        ls_t001   TYPE t001,
        ls_t001k  TYPE t001k,
        ls_ska1   TYPE ska1,
        ls_skb1   TYPE skb1,
        ls_tcurc  TYPE tcurc,
        ls_tcurt  TYPE tcurt,
        lv_bukrs  TYPE bukrs.

  WRITE: / 'Starting loading of further tables'.

  DO 3 TIMES.
* load bukrs dependend tables for 2 bukrs, 1000 and 2000
    IF sy-index = 1.
      lv_bukrs = '1000'.
    ELSEIF sy-index = 2.
      lv_bukrs = '2000'.
    ELSEIF sy-index = 2.
      lv_bukrs = '3000'.
    ELSE.
      EXIT.
    ENDIF.


**********************************************************************
* t001
**********************************************************************

    ls_t001-mandt = cv_client.
    ls_t001-bukrs = lv_bukrs.
    ls_t001-butxt = 'IDES'.
    ls_t001-ktopl = 'INT'.
    ls_t001-periv = 'K4'.

    IF p_commit = 'X'.
      INSERT INTO t001 CLIENT SPECIFIED VALUES ls_t001.
    ENDIF.

    WRITE:/ 'T000 data stored'.

**********************************************************************
* t001k
**********************************************************************

    ls_t001k-mandt = cv_client.
    ls_t001k-bwkey = lv_bukrs.
    ls_t001k-bukrs = lv_bukrs.

    IF p_commit = 'X'.
      INSERT INTO t001k CLIENT SPECIFIED VALUES ls_t001k.
    ENDIF.

    WRITE:/ 'T001K data stored'.

**********************************************************************
* skb1
**********************************************************************

    ls_skb1-mandt = cv_client.
    ls_skb1-bukrs = lv_bukrs.
    ls_skb1-saknr = '0000140000'.

    IF p_commit = 'X'.
      INSERT INTO skb1 CLIENT SPECIFIED VALUES ls_skb1.
    ENDIF.

    WRITE:/ 'SKB1 data stored'.

  ENDDO.

**********************************************************************
* ska1
**********************************************************************

  ls_ska1-mandt = cv_client.
  ls_ska1-ktopl = 'INT'.
  ls_ska1-saknr = '0000140000'.

  IF p_commit = 'X'.
    INSERT INTO ska1 CLIENT SPECIFIED VALUES ls_ska1.
  ENDIF.

  WRITE:/ 'SKA1 data stored'.

**********************************************************************
* TCURC
**********************************************************************

  ls_tcurc-mandt = cv_client.
  ls_tcurc-waers = 'USD'.

  IF p_commit = 'X'.
    INSERT INTO tcurc CLIENT SPECIFIED VALUES ls_tcurc.
  ENDIF.

  WRITE:/ 'TCURC lodata storedaded'.

**********************************************************************
* tcurt
**********************************************************************

  ls_tcurt-mandt = cv_client.
  ls_tcurt-spras = 'E'.
  ls_tcurt-waers = 'USD'.
  ls_tcurt-ltext = 'United States Dollar'.
  ls_tcurt-ktext = 'US Dollar'.

  IF p_commit = 'X'.
    INSERT INTO tcurt CLIENT SPECIFIED VALUES ls_tcurt.
  ENDIF.

  WRITE:/ 'TCURT data stored'.

**********************************************************************
* t000
**********************************************************************

    ls_t000-mandt = cv_client.
    ls_t000-mtext = 'WCM'.
    ls_t000-ort01 = 'Walldorf'.
    ls_t000-mwaer = 'EUR'.
    ls_t000-cccategory = 'T'.

    IF p_commit = 'X'.
      INSERT INTO t000 CLIENT SPECIFIED VALUES ls_t000.
    ENDIF.

    WRITE:/ 'T000 data stored'.

ENDFORM.                    "load_further_tables

*&---------------------------------------------------------------------*
*&      Form  check_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM check_data.

  DATA: lv_count     TYPE i,
        lv_count_all TYPE i.


  WRITE: / 'Count stored data in client ', cv_client.

  SELECT COUNT(*) FROM t001 CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM t001 CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'T001 has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM t001k CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM t001k CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'T001K has ', lv_count, ' records in client ',cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM t005 CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM t005 CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'T005 has ', lv_count, ' records in client ', cv_client , ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM t005t CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM t005t CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'T005T has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM ska1 CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM ska1 CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'SKA1 has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM skb1 CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM skb1 CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'SKB1 has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM tcurc CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM tcurc CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'TCURC has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM tcurt CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM tcurt CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'TCURT has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM bkpf CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM bkpf CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'BKPF has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM bseg CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM bseg CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'BSEG has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

  SELECT COUNT(*) FROM lfa1 CLIENT SPECIFIED
    INTO lv_count
    WHERE mandt = cv_client.
  SELECT COUNT(*) FROM lfa1 CLIENT SPECIFIED
    INTO lv_count_all.
  WRITE:/ 'LFA1 has ', lv_count, ' records in client ', cv_client, ', of total', lv_count_all, ' records'.

ENDFORM.                    "check_data
*&---------------------------------------------------------------------*
*&      Form  PROCESS_T001
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LT_DATA  text
*----------------------------------------------------------------------*
FORM PROCESS_T001  USING  it_csv_data TYPE ltt_string.

 DATA: ls_t001 TYPE t001,
        lt_t001 TYPE TABLE OF t001.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_t001 TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_t001
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_t001 BY mandt bukrs ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_t001 COMPARING mandt bukrs.

* write to db
  IF p_commit = 'X'.
    INSERT t001 CLIENT SPECIFIED FROM TABLE lt_t001.
  ENDIF.
  WRITE: / 'T001 data stored'.

ENDFORM.                    " PROCESS_T001
*&---------------------------------------------------------------------*
*&      Form  PROCESS_TVKO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LT_DATA  text
*----------------------------------------------------------------------*
FORM PROCESS_VBRK  USING  it_csv_data TYPE ltt_string.
   DATA: ls_vbrk TYPE vbrk,
        lt_vbrk TYPE TABLE OF vbrk.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_vbrk TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_vbrk
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_vbrk BY mandt vbeln ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_vbrk COMPARING mandt vbeln.

* write to db
  IF p_commit = 'X'.
    INSERT vbrk CLIENT SPECIFIED FROM TABLE lt_vbrk.
  ENDIF.
  WRITE: / 'vbrk data stored'.

ENDFORM.                    " PROCESS_TVKO

FORM PROCESS_TVKO  USING  it_csv_data TYPE ltt_string.
   DATA: ls_tvko TYPE tvko,
        lt_tvko TYPE TABLE OF tvko.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_tvko TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_tvko
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_tvko BY mandt vkorg ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_tvko COMPARING mandt vkorg.

* write to db
  IF p_commit = 'X'.
    INSERT tvko CLIENT SPECIFIED FROM TABLE lt_tvko.
  ENDIF.
  WRITE: / 'tvko data stored'.

ENDFORM.                    " PROCESS_TVKO

FORM PROCESS_TVKOT  USING  it_csv_data TYPE ltt_string.
   DATA: ls_tvkot TYPE tvkot,
        lt_tvkot TYPE TABLE OF tvkot.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_tvkot TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_tvkot
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_tvkot BY mandt spras vkorg ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_tvkot COMPARING mandt spras vkorg.

* write to db
  IF p_commit = 'X'.
    INSERT tvkot CLIENT SPECIFIED FROM TABLE lt_tvkot.
  ENDIF.
  WRITE: / 'tvkot data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_TVTW  USING  it_csv_data TYPE ltt_string.
   DATA: ls_tvtw TYPE tvtw,
        lt_tvtw TYPE TABLE OF tvtw.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_tvtw TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_tvtw
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_tvtw BY mandt vtweg ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_tvtw COMPARING mandt vtweg.

* write to db
  IF p_commit = 'X'.
    INSERT tvtw CLIENT SPECIFIED FROM TABLE lt_tvtw.
  ENDIF.
  WRITE: / 'tvtw data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_TVTWT  USING  it_csv_data TYPE ltt_string.
   DATA: ls_tvtwt TYPE tvtwt,
        lt_tvtwt TYPE TABLE OF tvtwt.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_tvtwt TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_tvtwt
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_tvtwt BY mandt spras vtweg ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_tvtwt COMPARING mandt spras vtweg.

* write to db
  IF p_commit = 'X'.
    INSERT tvtwt CLIENT SPECIFIED FROM TABLE lt_tvtwt.
  ENDIF.
  WRITE: / 'tvtwt data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_TSPA  USING  it_csv_data TYPE ltt_string.
   DATA: ls_tspa TYPE tspa,
        lt_tspa TYPE TABLE OF tspa.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_tspa TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_tspa
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_tspa BY mandt spart ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_tspa COMPARING mandt spart.

* write to db
  IF p_commit = 'X'.
    INSERT tspa CLIENT SPECIFIED FROM TABLE lt_tspa.
  ENDIF.
  WRITE: / 'tspa data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_TSPAT  USING  it_csv_data TYPE ltt_string.
   DATA: ls_tspat TYPE tspat,
        lt_tspat TYPE TABLE OF tspat.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_tspat TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_tspat
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_tspat BY mandt spras spart ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_tspat COMPARING mandt spras spart.

* write to db
  IF p_commit = 'X'.
    INSERT tspat CLIENT SPECIFIED FROM TABLE lt_tspat.
  ENDIF.
  WRITE: / 'tspat data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_T151  USING  it_csv_data TYPE ltt_string.
   DATA: ls_t151 TYPE t151,
        lt_t151 TYPE TABLE OF t151.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_t151 TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_t151
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_t151 BY mandt kdgrp ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_t151 COMPARING mandt kdgrp.

* write to db
  IF p_commit = 'X'.
    INSERT t151 CLIENT SPECIFIED FROM TABLE lt_t151.
  ENDIF.
  WRITE: / 't151 data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_T151T  USING  it_csv_data TYPE ltt_string.
   DATA: ls_t151t TYPE t151t,
        lt_t151t TYPE TABLE OF t151t.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_t151t TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_t151t
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_t151t BY mandt spras kdgrp ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_t151t COMPARING mandt spras kdgrp.

* write to db
  IF p_commit = 'X'.
    INSERT t151t CLIENT SPECIFIED FROM TABLE lt_t151t.
  ENDIF.
  WRITE: / 't151t data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_T171  USING  it_csv_data TYPE ltt_string.
   DATA: ls_t171 TYPE t171,
        lt_t171 TYPE TABLE OF t171.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_t171 TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_t171
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_t171 BY mandt bzirk ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_t171 COMPARING mandt bzirk.

* write to db
  IF p_commit = 'X'.
    INSERT t171 CLIENT SPECIFIED FROM TABLE lt_t171.
  ENDIF.
  WRITE: / 't171 data stored'.

ENDFORM.                    " PROCESS_TVKO
FORM PROCESS_T171T  USING  it_csv_data TYPE ltt_string.
   DATA: ls_t171t TYPE t171t,
        lt_t171t TYPE TABLE OF t171t.

  FIELD-SYMBOLS: <lt_tab> TYPE ANY TABLE.

  ASSIGN lt_t171t TO <lt_tab>.

  PERFORM fill_data USING it_csv_data
                          ls_t171t
                    CHANGING <lt_tab>.

* remove duplicates
  SORT lt_t171t BY mandt spras bzirk ASCENDING.
  DELETE ADJACENT DUPLICATES FROM lt_t171t COMPARING mandt spras bzirk.

* write to db
  IF p_commit = 'X'.
    INSERT t171t CLIENT SPECIFIED FROM TABLE lt_t171t.
  ENDIF.
  WRITE: / 't171t data stored'.

ENDFORM.                    " PROCESS_TVKO


FORM fill_data_bseg USING it_data   TYPE ltt_string
                     is_struct TYPE any
               CHANGING ct_dbtab TYPE table.

  DATA: lv_data   TYPE string,
        lv_field  TYPE string,
        ls_struct TYPE bseg,
        l_index like sy-index.

  FIELD-SYMBOLS: <lv_structfield> TYPE ANY.

  LOOP AT it_data INTO lv_data.

    DO.

      SPLIT lv_data AT ';' INTO lv_field lv_data.
      IF lv_data IS INITIAL AND lv_field IS INITIAL.
        EXIT.
      ENDIF.

      if sy-index <= 19.
        l_index = sy-index.
      else.
        l_index = sy-index + 11.
      endif.
      ASSIGN COMPONENT l_index OF STRUCTURE is_struct TO <lv_structfield>.
      IF sy-subrc = 0.
        <lv_structfield> = lv_field.
      ELSE.
* error
      ENDIF.

    ENDDO.

    APPEND is_struct TO ct_dbtab.

  ENDLOOP.


ENDFORM.                    "fill_data
