*&---------------------------------------------------------------------*
*& Report  ZCPRTSCO_IFCHECK
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

* Note 634923  11.03.05   D034749
REPORT  ZCPRTSCO_IFCHECK                        .

TABLES: catsdb, catsco.
* Types definition
TYPES: BEGIN OF ls_catsdb,
       belnr LIKE catsdb-belnr,
       status LIKE catsdb-status,
       zcpr_guid LIKE catsdb-zcpr_guid,
       END OF ls_catsdb.
TYPES: BEGIN OF ls_co_obj,
       cpr_guid TYPE iaom_ext_object_id,
       END OF ls_co_obj.
TYPES: BEGIN OF ls_results,
       cpr_caba_belnr LIKE catsdb-belnr,
       flg_rev LIKE catsco-stokz,
       transf_flg LIKE catsco-transfer,
       flg_not_found TYPE flag,
       END OF ls_results.
TYPES: BEGIN OF ls_display,
       belnr LIKE catsdb-belnr,
       flg_rev LIKE catsco-stokz,
       cpr_relevant(4) TYPE c,
       cpr_docmiss(4) TYPE c,
       cpr_not_transf(4) TYPE c,
       co_relevant(4) TYPE c,
       co_docmiss(4) TYPE c,
       co_not_transf(4) TYPE c,
       END OF ls_display.
TYPE-POOLS: icon.
TYPE-POOLS: slis.
* Data defenition
DATA: lt_co_obj TYPE ls_co_obj OCCURS 0 WITH HEADER LINE,
      lt_catsdb TYPE ls_catsdb OCCURS 0 WITH HEADER LINE,
      lt_catsdbco TYPE ls_catsdb OCCURS 0 WITH HEADER LINE,
      lt_catsdbcpr TYPE ls_catsdb OCCURS 0 WITH HEADER LINE,
      lt_results_cpr TYPE ls_results OCCURS 0 WITH HEADER LINE,
      lt_results_co TYPE ls_results OCCURS 0 WITH HEADER LINE,
      lt_display TYPE ls_display OCCURS 0 WITH HEADER LINE,
      lv_guid TYPE iaom_ext_object_id,
      ls_account_assignment TYPE iaom_account_assignment.
* For display
DATA: BEGIN OF gs_display,
       belnr LIKE catsdb-belnr,
       flg_rev LIKE catsco-stokz,
       cpr_relevant(4) TYPE c,
       cpr_docmiss(4) TYPE c,
       cpr_not_transf(4) TYPE c,
       co_relevant(4) TYPE c,
       co_docmiss(4) TYPE c,
       co_not_transf(4) TYPE c,
      END OF gs_display.
* Constants
CONSTANTS: lc_busscena TYPE caba_bs_identification VALUE 'CPROJECTS',
           lc_conf LIKE catsdb-status VALUE '30',
           lc_cancl LIKE catsdb-status VALUE '60'.

* Selection screen
SELECTION-SCREEN BEGIN OF BLOCK sel1 WITH FRAME TITLE text-001.
SELECT-OPTIONS: date FOR catsdb-workdate.
PARAMETERS: error TYPE flag DEFAULT 'X',
            hidesucc TYPE flag.
SELECTION-SCREEN END OF BLOCK sel1.

*Data selection
SELECT belnr status zcpr_guid FROM catsdb
INTO CORRESPONDING FIELDS OF TABLE lt_catsdb
WHERE workdate IN date AND zcpr_guid NE space.
SORT lt_catsdb BY belnr.

lt_catsdbcpr[] = lt_catsdb[].
* Collect CO-relevant objects
LOOP AT lt_catsdb.
  CLEAR lt_catsdbco.
  CLEAR lv_guid.
  CLEAR lt_co_obj.
  READ TABLE lt_co_obj WITH KEY cpr_guid = lt_catsdb-zcpr_guid.
  IF sy-subrc EQ 0.
    lt_catsdbco = lt_catsdb.
    APPEND lt_catsdbco.
  ELSE.
    lv_guid = lt_catsdb-zcpr_guid.
* Get account assignment object for external object
    CALL FUNCTION 'IAOM_GET_ACCOUNT_ASSIGNMENT'
         EXPORTING
              i_bus_scenario_id          = lc_busscena
              i_ext_object_id            = lv_guid
         IMPORTING
              e_account_assignment       = ls_account_assignment
         EXCEPTIONS
              bus_scenario_unknown       = 1
              ext_object_id_unknown      = 2
              object_locked              = 3
              ext_object_not_co_relevant = 4
              posting_year_missing       = 5
              prof_segment_error         = 6
              other_error                = 7
              OTHERS                     = 8.
    IF sy-subrc EQ 0 AND NOT ls_account_assignment IS INITIAL.
      lt_co_obj-cpr_guid = lt_catsdb-zcpr_guid.
      COLLECT lt_co_obj INTO lt_co_obj.
      lt_catsdbco = lt_catsdb.
      APPEND lt_catsdbco.
    ENDIF.
  ENDIF.
ENDLOOP.
IF NOT lt_catsdbco[] IS INITIAL.
* Check CO-interface
  PERFORM check_co_if TABLES: lt_catsdbco
                              lt_results_co.
ENDIF.

* Check CPR-interface
IF NOT lt_catsdbcpr[] IS INITIAL.
  PERFORM check_cpr_if TABLES: lt_catsdbcpr
                               lt_results_cpr.
ENDIF.
* Summary check
LOOP AT lt_catsdb.
  CLEAR lt_display.
  CLEAR lt_results_cpr.
  CLEAR lt_results_co.
  lt_display-belnr = lt_catsdb-belnr.
  PERFORM check_document TABLES: lt_results_cpr
                                 lt_results_co
                         USING lt_catsdb
                         CHANGING lt_display.
  APPEND lt_display.
* Reversal case
  IF lt_catsdb-status EQ lc_cancl.
    CLEAR lt_results_cpr.
    CLEAR lt_results_co.
    CLEAR lt_display.
    lt_display-belnr = lt_catsdb-belnr.
    lt_display-flg_rev = 'X'.
    PERFORM check_document TABLES: lt_results_cpr
                                   lt_results_co
                          USING    lt_catsdb
                          CHANGING lt_display.

    APPEND lt_display.
  ENDIF.
ENDLOOP.
* Only errors display
IF NOT error IS INITIAL.
  DELETE lt_display
  WHERE cpr_docmiss EQ space AND
        co_docmiss EQ space.
ENDIF.
* Hide posted documents
IF NOT hidesucc IS INITIAL.
  DELETE lt_display
    WHERE cpr_docmiss EQ space AND
          co_docmiss EQ space AND
          cpr_not_transf EQ space AND
          co_not_transf EQ space.
ENDIF.
*   ALV-list with results
PERFORM display_log TABLES: lt_display
                    USING  gs_display.

*&---------------------------------------------------------------------*
*&      Form  check_co_if
*&---------------------------------------------------------------------*
*       Check CO-interface
*----------------------------------------------------------------------*
*      -->P_LT_CATSDBCO  text
*      -->P_LT_RESULTS_CO  text
*----------------------------------------------------------------------*
FORM check_co_if TABLES:   p_lt_catsdbco STRUCTURE lt_catsdbco
                          p_lt_results_co STRUCTURE lt_results_co.
* Lokal types
  TYPES: BEGIN OF ls_catsco,
         belnr LIKE catsco-belnr,
         stokz LIKE catsco-stokz,
         transfer LIKE catsco-transfer,
         END OF ls_catsco.
  DATA:  lt_catsco TYPE ls_catsco OCCURS 0 WITH HEADER LINE.

  SELECT belnr stokz transfer FROM catsco INTO
  CORRESPONDING FIELDS OF TABLE lt_catsco FOR ALL ENTRIES IN
  p_lt_catsdbco WHERE belnr = p_lt_catsdbco-belnr.
  CHECK NOT lt_catsco[] IS INITIAL.
* If document found ?
  LOOP AT p_lt_catsdbco.
    CLEAR p_lt_results_co.
    READ TABLE lt_catsco WITH KEY belnr = p_lt_catsdbco-belnr.
    IF sy-subrc NE 0.
      p_lt_results_co-cpr_caba_belnr = p_lt_catsdbco-belnr.
      p_lt_results_co-flg_not_found = 'X'.
      APPEND p_lt_results_co.
    ENDIF.
  ENDLOOP.
* Fill results
  LOOP AT lt_catsco.
    CLEAR p_lt_results_co.
    p_lt_results_co-cpr_caba_belnr = lt_catsco-belnr.
    p_lt_results_co-flg_rev = lt_catsco-stokz.
    p_lt_results_co-transf_flg = lt_catsco-transfer.
    APPEND p_lt_results_co.
  ENDLOOP.
  SORT p_lt_results_co BY cpr_caba_belnr flg_rev.
ENDFORM.                    " check_co_if
*&---------------------------------------------------------------------*
*&      Form  check_cpr_if
*&---------------------------------------------------------------------*
*       Check CO-interface
*----------------------------------------------------------------------*
*      -->P_LT_CATSDBCPR  text
*      -->P_LT_RESULTS_CPR  text
*----------------------------------------------------------------------*
FORM check_cpr_if TABLES   p_lt_catsdbcpr STRUCTURE  lt_catsdbcpr
                           p_lt_results_cpr STRUCTURE lt_results_cpr.
* Local types
  TYPES: BEGIN OF ls_belnr,
         belnr LIKE catsdb-belnr,
         END OF ls_belnr.
  DATA: lt_belnr TYPE ls_belnr OCCURS 0 WITH HEADER LINE,
        int_belnr LIKE caba_cpr_communication OCCURS 0 WITH HEADER LINE,
        out_belnr LIKE caba_cpr_communication OCCURS 0 WITH HEADER LINE,
        lt_receivers LIKE bdi_logsys OCCURS 0 WITH HEADER LINE,
        lt_filters LIKE bdi_fobj OCCURS 0 WITH HEADER LINE,
        lv_tabix LIKE sy-tabix,
        lv_index TYPE i,
        lv_line TYPE i.
  LOOP AT p_lt_catsdbcpr.
    CLEAR lt_belnr.
    lt_belnr-belnr = p_lt_catsdbcpr-belnr.
    APPEND lt_belnr.
  ENDLOOP.
* Build communication structure
  LOOP AT lt_belnr.
    lv_tabix = sy-tabix.
    CLEAR int_belnr.
    int_belnr-itemno = lv_tabix.
    int_belnr-fieldname = 'CPR_CABA_BELNR'.
    int_belnr-value = lt_belnr-belnr.
    APPEND int_belnr.
  ENDLOOP.
* Get receiver for RFC
  CALL FUNCTION 'ALE_ASYNC_BAPI_GET_RECEIVER'
       EXPORTING
            object                   = 'TSCPRCONNE'
            method                   = 'TransferCPR'
       TABLES
            receivers                = lt_receivers
            filterobject_values      = lt_filters
       EXCEPTIONS
            error_in_filterobjects   = 1
            error_in_ale_customizing = 2
            OTHERS                   = 3.

  IF sy-subrc <> 0.
    EXIT.
  ENDIF.
  DESCRIBE TABLE lt_receivers LINES lv_line.
* Only one receiver
  CHECK lv_line EQ 1.
  READ TABLE lt_receivers INDEX lv_line.
  CHECK sy-subrc EQ 0.
* Get results from CPR
  CALL FUNCTION 'DPR_API_CATS_CHECK_INTERFACE' DESTINATION lt_receivers
     TABLES
         it_belnr = int_belnr
         et_belnr = out_belnr.
  CHECK NOT out_belnr[] IS INITIAL.
  LOOP AT out_belnr.
    IF lv_index IS INITIAL.
      lv_index = out_belnr-itemno.
    ENDIF.
    IF lv_index NE out_belnr-itemno.
      lv_index = out_belnr-itemno.
      APPEND p_lt_results_cpr .
    ENDIF.
    CASE out_belnr-fieldname.
      WHEN 'CPR_CABA_BELNR'.
        p_lt_results_cpr-cpr_caba_belnr = out_belnr-value.
      WHEN 'FLG_REV'.
        p_lt_results_cpr-flg_rev = out_belnr-value.
      WHEN 'TRANSF_FLG'.
        p_lt_results_cpr-transf_flg = out_belnr-value.
      WHEN 'FLG_NOT_FOUND'.
        p_lt_results_cpr-flg_not_found = out_belnr-value.
    ENDCASE.
  ENDLOOP.
* Add last line
  APPEND p_lt_results_cpr.
ENDFORM.                    " check_cpr_if
*&---------------------------------------------------------------------*
*&      Form  prepare_fieldcat
*&---------------------------------------------------------------------*
*       Prepare fieldcat
*----------------------------------------------------------------------*
*      <--P_IT_FIELDCAT  text
*----------------------------------------------------------------------*
FORM prepare_fieldcat USING lst_display STRUCTURE gs_display
                      CHANGING it_fieldcat.

  DATA: ls_fieldcat TYPE slis_fieldcat_alv,
        lv_repid LIKE sy-repid.
  lv_repid = sy-repid.
  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
       EXPORTING
            i_program_name         = lv_repid
            i_internal_tabname     = 'GS_DISPLAY'
            i_inclname             =  lv_repid
       CHANGING
            ct_fieldcat            = it_fieldcat
       EXCEPTIONS
            inconsistent_interface = 1
            program_error          = 2
            OTHERS                 = 3.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                    " prepare_fieldcat
*&---------------------------------------------------------------------*
*&      Form  display_log
*&---------------------------------------------------------------------*
*       Display log as ALV
*----------------------------------------------------------------------*
*      -->P_IT_FIELDCAT  text
*      -->P_LT_DISPLAY  text
*----------------------------------------------------------------------*
FORM display_log    TABLES: lt_display STRUCTURE lt_display
                    USING: gs_display STRUCTURE gs_display.
  TYPE-POOLS: slis.
* For display
  DATA: lv_repid LIKE sy-repid,
        it_fieldcat TYPE slis_t_fieldcat_alv,
        ls_fieldcat TYPE slis_fieldcat_alv,
        ls_layout   TYPE slis_layout_alv,
        lt_events   TYPE slis_t_event,
        ls_events   TYPE slis_alv_event.

  PERFORM prepare_fieldcat USING gs_display
                           CHANGING it_fieldcat.
  LOOP AT it_fieldcat INTO ls_fieldcat.
    CASE ls_fieldcat-fieldname.
      WHEN 'CPR_RELEVANT'.
        ls_fieldcat-seltext_l = 'CPR relevant'.
        ls_fieldcat-seltext_m = 'CPR relevant'.
        ls_fieldcat-seltext_s = 'CPR relevant'.
        ls_fieldcat-reptext_ddic = 'CPR relevant'.
      WHEN 'CPR_DOCMISS'.
        ls_fieldcat-seltext_l = 'CPR document missing'.
        ls_fieldcat-seltext_m = 'CPR document missing'.
        ls_fieldcat-seltext_s = 'CPR document missing'.
        ls_fieldcat-reptext_ddic = 'CPR document missing'.
      WHEN 'CPR_NOT_TRANSF'.
        ls_fieldcat-seltext_l = 'CPR document not transfered'.
        ls_fieldcat-seltext_m = 'CPR document not transfered'.
        ls_fieldcat-seltext_s = 'CPR document not transfered'.
        ls_fieldcat-reptext_ddic = 'CPR document not transfered'.
      WHEN 'CO_RELEVANT'.
        ls_fieldcat-seltext_l = 'CO relevant'.
        ls_fieldcat-seltext_m = 'CO relevant'.
        ls_fieldcat-seltext_s = 'CO relevant'.
        ls_fieldcat-reptext_ddic = 'CO relevant'.
      WHEN 'CO_DOCMISS'.
        ls_fieldcat-seltext_l = 'CO document missing'.
        ls_fieldcat-seltext_m = 'CO document missing'.
        ls_fieldcat-seltext_s = 'CO document missing'.
        ls_fieldcat-reptext_ddic = 'CO document missing'.
      WHEN 'CO_NOT_TRANSF'.
        ls_fieldcat-seltext_l = 'CO document not transfered'.
        ls_fieldcat-seltext_m = 'CO document not transfered'.
        ls_fieldcat-seltext_s = 'CO document not transfered'.
        ls_fieldcat-reptext_ddic = 'CO document not transfered'.
    ENDCASE.
    MODIFY it_fieldcat FROM ls_fieldcat.
  ENDLOOP.
  lv_repid = sy-repid.
* build up layout
  ls_layout-no_input = 'X'.
  ls_layout-colwidth_optimize    = 'X'.
  ls_layout-zebra                = 'X'.
  ls_layout-detail_popup         = 'X'.
  ls_layout-detail_initial_lines = ''.
  ls_layout-max_linesize         = 1020.
  ls_layout-info_fieldname       = 'INFO'.

* build up events table
  ls_events-name = 'TOP_OF_PAGE'.
  ls_events-form = 'TOP_OF_PAGE'.
  APPEND ls_events TO lt_events.
  lv_repid = sy-repid.
* call alv
  CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
       EXPORTING
            i_callback_program      = lv_repid
            i_callback_user_command = 'USER_COMMAND'
            is_layout               = ls_layout
            it_fieldcat             = it_fieldcat
            it_events               = lt_events
       TABLES
            t_outtab                = lt_display
       EXCEPTIONS
            program_error           = 0
            OTHERS                  = 0.
  IF sy-subrc EQ 0.
  ENDIF.
ENDFORM.                    " display_log
*&---------------------------------------------------------------------*
*&      Form  check_document
*&---------------------------------------------------------------------*
*       Cross application check document
*----------------------------------------------------------------------*
*      -->P_LT_RESULTS_CPR  text
*      -->P_LT_RESULTS_CO  text
*      -->P_LT_CATSDB  text
*      <--P_LT_DISPLAY  text
*----------------------------------------------------------------------*
FORM check_document TABLES   lt_results_cpr STRUCTURE  lt_results_cpr
                             lt_results_co STRUCTURE lt_results_co
                    USING    lt_catsdb STRUCTURE lt_catsdb
                    CHANGING lt_display STRUCTURE lt_display.
  DATA: lv_rev LIKE catsco-stokz.
  CLEAR: lv_rev.
  IF lt_catsdb-status EQ lc_cancl.
    lv_rev = 'X'.
  ENDIF.
* cProjects
  READ TABLE lt_results_cpr WITH KEY cpr_caba_belnr = lt_catsdb-belnr
                                     flg_rev = lv_rev
                                     flg_not_found = space.
  IF sy-subrc EQ 0.
    lt_display-cpr_relevant = icon_green_light.
    IF lt_results_cpr-transf_flg IS INITIAL.
      lt_display-cpr_not_transf = icon_yellow_light.
    ENDIF.
  ELSE.
    READ TABLE lt_results_cpr WITH KEY cpr_caba_belnr = lt_catsdb-belnr
                                                    flg_not_found = 'X'.
    lt_display-cpr_docmiss = icon_red_light.
    lt_display-cpr_relevant = icon_green_light.
  ENDIF.
* Controlling
  READ TABLE lt_results_co WITH KEY cpr_caba_belnr = lt_catsdb-belnr.
  IF sy-subrc NE 0.
    lt_display-co_relevant = space.
  ELSE.
    lt_display-co_relevant = icon_green_light.
    READ TABLE lt_results_co WITH KEY cpr_caba_belnr = lt_catsdb-belnr
                                                flg_rev = lv_rev
                                                flg_not_found = space.
    IF sy-subrc EQ 0.
      IF lt_results_co-transf_flg IS INITIAL.
        lt_display-co_not_transf = icon_yellow_light.
      ENDIF.
    ELSE.
     READ TABLE lt_results_co WITH KEY cpr_caba_belnr = lt_catsdb-belnr
                                                    flg_not_found = 'X'.
      lt_display-cpr_docmiss = icon_red_light.
    ENDIF.
  ENDIF.
ENDFORM.                    " check_document
