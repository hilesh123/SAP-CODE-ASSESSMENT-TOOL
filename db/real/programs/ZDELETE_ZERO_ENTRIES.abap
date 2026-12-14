*&---------------------------------------------------------------------*
*& Report  ZDELETE_ZERO_ENTRIES
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zdelete_zero_entries.

DATA:
      gv_extid            TYPE /rpm/tv_extid,
      gv_itype            TYPE /rpm/tv_item_id,
      gv_istat            TYPE /rpm/tv_status_common,
      gv_portfolio_guid   TYPE /rpm/tv_guid,
      gv_bucket_guid      TYPE /rpm/tv_guid,
      gv_itemd_guid       TYPE /rpm/tv_guid,
      lt_itype            TYPE TABLE OF /rpm/item_type,
      lt_istat            TYPE TABLE OF /rpm/status,
      lt_proj_type        TYPE /rpm/tt_fi_range_proj_type,
      ls_proj_type        TYPE /rpm/ts_fi_range_proj_type,
      ls_proj_status      TYPE /rpm/ts_fi_range_proj_status,
      lt_proj_id          TYPE rpm_tt_fi_range_projid,
      ls_proj_id          TYPE rpm_ts_fi_range_projid,
      lt_proj_status      TYPE /rpm/tt_fi_range_proj_status,
      lt_items            TYPE /rpm/tt_item_d_api,
      lt_fin_group        TYPE /rpm/tt_fin_groups,
      lt_cap_group        TYPE /rpm/tt_cap_group,
      lt_fin_plan         TYPE TABLE OF /rpm/fin_plan,
      lt_cap_plan         TYPE TABLE OF /rpm/cap_plan.


DATA: BEGIN OF ls_extid,
        sign   TYPE char1,
        option  TYPE char2,
        low   TYPE /rpm/tv_extid,
        high   TYPE /rpm/tv_extid,
      END OF ls_extid.
DATA: BEGIN OF ls_stat,
        sign   TYPE char1,
        option  TYPE char2,
        low   TYPE /rpm/tv_status_common,
        high   TYPE /rpm/tv_status_common,
      END OF ls_stat.

*/Read maintenance options
SELECTION-SCREEN BEGIN OF BLOCK f01 WITH FRAME TITLE text-f01.
PARAMETERS:
  p_test  TYPE xfeld DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK f01.


SELECTION-SCREEN BEGIN OF BLOCK f02 WITH FRAME TITLE text-f02.
PARAMETERS:
  p_prtid TYPE /rpm/tv_extid,
  p_bckid TYPE /rpm/tv_extid.
SELECTION-SCREEN END OF BLOCK f02.

SELECTION-SCREEN BEGIN OF BLOCK f03 WITH FRAME TITLE text-f03.
SELECT-OPTIONS: p_extid FOR gv_extid,
                p_itype FOR gv_itype,
                p_istat FOR gv_istat.
SELECTION-SCREEN END OF BLOCK f03.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_prtid.
  PERFORM f4_on_portfolio_name
    CHANGING p_prtid.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_bckid.
  PERFORM f4_on_bucket_name
    CHANGING p_bckid.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_extid-low.
  PERFORM f4_on_extid USING 'L'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_extid-high.
  PERFORM f4_on_extid USING 'H'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_itype-low.
  PERFORM f4_on_item_type CHANGING p_itype-low.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_itype-high.
  PERFORM f4_on_item_type CHANGING p_itype-high.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_istat-low.
  PERFORM f4_on_item_status CHANGING p_istat-low.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_istat-high.
  PERFORM f4_on_item_status CHANGING p_istat-high.

START-OF-SELECTION.
  DATA: lv_rc                 TYPE i,
        gs_msglog             TYPE bal_s_msg,
        gt_msglog             TYPE sfb_t_bal_s_msg.
  CONSTANTS:
        gc_msgty_error        TYPE symsg-msgty VALUE 'E',
        gc_msgty_success      TYPE symsg-msgty VALUE 'S',
        gc_msgty_info         TYPE symsg-msgty VALUE 'I',
        co_log_object         TYPE balobj_d  VALUE 'RPM_PLANNING',
        co_log_cap_plan       TYPE balsubobj VALUE 'PREP',
        gc_plan_log_title     TYPE baltitle VALUE 'Log'.
  IF p_prtid IS NOT INITIAL.
    SELECT SINGLE guid FROM /rpm/portfolio_d
           INTO gv_portfolio_guid
           WHERE external_id = p_prtid.                 "#EC CI_NOFIELD
    IF sy-subrc <> 0.
      MESSAGE e002(/rpm/planning) .
      RETURN.
    ENDIF.
  ENDIF.
*   Check if bucket ID is valid
  IF p_bckid IS NOT INITIAL.
    SELECT SINGLE guid FROM /rpm/bucket_d
           INTO gv_bucket_guid
           WHERE external_id = p_bckid
           AND portfolio_guid = gv_portfolio_guid.      "#EC CI_NOFIELD
    IF sy-subrc <> 0.
      MESSAGE e003(/rpm/planning).
      RETURN.
    ENDIF.
  ENDIF.

*   Check if Item ID is valid
  IF p_extid-low IS NOT INITIAL.
    LOOP AT p_extid INTO ls_extid.
      IF gv_portfolio_guid IS NOT INITIAL AND gv_bucket_guid IS NOT INITIAL.
        SELECT SINGLE guid FROM /rpm/item_d
               INTO gv_itemd_guid
               WHERE external_id = ls_extid-low
               AND portfolio_guid = gv_portfolio_guid
               AND parent_guid = gv_bucket_guid.
        IF sy-subrc <> 0.
          MESSAGE e004(/rpm/planning).
          RETURN.
        ENDIF.
      ENDIF.
      IF gv_portfolio_guid IS NOT INITIAL AND gv_bucket_guid IS INITIAL.
        SELECT SINGLE guid FROM /rpm/item_d
               INTO gv_itemd_guid
               WHERE external_id = ls_extid-low
               AND portfolio_guid = gv_portfolio_guid.
        IF sy-subrc <> 0.
          MESSAGE e040(/rpm/planning).
          RETURN.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.

  IF p_extid-high IS NOT INITIAL.
    IF gv_portfolio_guid IS NOT INITIAL AND gv_bucket_guid IS NOT INITIAL.
      SELECT SINGLE guid FROM /rpm/item_d
             INTO gv_itemd_guid
             WHERE external_id = p_extid-high
             AND portfolio_guid = gv_portfolio_guid
             AND parent_guid = gv_bucket_guid.
      IF sy-subrc <> 0.
        MESSAGE e004(/rpm/planning).
        RETURN.
      ENDIF.
    ENDIF.
    IF gv_portfolio_guid IS NOT INITIAL AND gv_bucket_guid IS INITIAL.
      SELECT SINGLE guid FROM /rpm/item_d
             INTO gv_itemd_guid
             WHERE external_id = p_extid-high
             AND portfolio_guid = gv_portfolio_guid.
      IF sy-subrc <> 0.
        MESSAGE e040(/rpm/planning).
        RETURN.
      ENDIF.
    ENDIF.
  ENDIF.
*   Validate Item Type
  IF p_itype IS NOT INITIAL.
    SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_itype
           FROM /rpm/item_type
           WHERE item_type IN p_itype.
    IF sy-subrc IS NOT INITIAL.
      MESSAGE e115(/rpm/planning).
    ENDIF.
  ENDIF.
*   Validate Item Status
  IF p_istat IS NOT INITIAL.
    SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_istat
           FROM /rpm/status
           WHERE status IN p_istat.
    IF sy-subrc IS NOT INITIAL.
      MESSAGE e116(/rpm/planning).
    ENDIF.
  ENDIF.
  " Convert structure
  LOOP AT p_itype  INTO ls_extid.
    MOVE-CORRESPONDING ls_extid TO ls_proj_type.
    APPEND ls_proj_type TO lt_proj_type.
  ENDLOOP.

  LOOP AT p_istat  INTO ls_stat.
    MOVE-CORRESPONDING ls_stat TO ls_proj_status.
    APPEND ls_stat TO lt_proj_status.
  ENDLOOP.

  LOOP AT p_extid INTO ls_extid.
    MOVE-CORRESPONDING ls_extid TO ls_proj_id.
    APPEND ls_proj_id TO lt_proj_id.
  ENDLOOP.

*  if all input fields are empty, run for all items in a portfolio
  IF p_prtid IS INITIAL AND p_bckid IS INITIAL AND p_extid IS INITIAL AND p_itype IS INITIAL
    AND p_istat IS INITIAL.
    IF p_test EQ abap_false.
      DELETE FROM /rpm/fin_plan CLIENT SPECIFIED WHERE amount EQ 0.
      IF sy-subrc NE 0 AND sy-dbcnt NE 0.
        lv_rc = 4.
      ENDIF.

      DELETE FROM /rpm/cap_plan CLIENT SPECIFIED WHERE amount EQ 0.
      IF sy-subrc NE 0 AND sy-dbcnt NE 0.
        lv_rc = 4.
      ENDIF.
    ENDIF.

  ELSE.
*  else get the items based on input
    PERFORM read_items
                USING
                    p_prtid
                    p_bckid
                   lt_proj_id
                   lt_proj_type
                   lt_proj_status
                CHANGING
                   lt_items.
*   read fin cap groups
    PERFORM read_fin_cap_item
                USING
                   lt_items
                CHANGING
                   lt_fin_group
                   lt_cap_group.
    IF p_test EQ abap_false.
      IF lt_fin_group IS NOT INITIAL.
        SELECT * FROM /rpm/fin_plan INTO TABLE lt_fin_plan
          FOR ALL ENTRIES IN lt_fin_group
          WHERE guid EQ lt_fin_group-guid
          AND amount EQ 0.
        IF lt_fin_plan IS NOT INITIAL.
          DELETE /rpm/fin_plan CLIENT SPECIFIED FROM TABLE lt_fin_plan.
          IF sy-subrc NE 0 AND sy-dbcnt NE 0.
            lv_rc = 4.
          ENDIF.
        ENDIF.
      ENDIF.

      IF lt_cap_group IS NOT INITIAL.

        SELECT * FROM /rpm/cap_plan INTO TABLE lt_cap_plan
          FOR ALL ENTRIES IN lt_cap_group
          WHERE guid EQ lt_cap_group-guid
          AND amount EQ 0.
        IF  lt_cap_plan IS NOT INITIAL.
          DELETE /rpm/cap_plan CLIENT SPECIFIED FROM TABLE lt_cap_plan.
          IF sy-subrc NE 0 AND sy-dbcnt NE 0.
            lv_rc = 4.
          ENDIF.

        ENDIF.
      ENDIF.

    ENDIF.
  ENDIF.


  IF p_test EQ abap_false.
*    production run
    CLEAR gs_msglog.
    gs_msglog-msgty = gc_msgty_info.
    gs_msglog-msgid = '/RPM/PLANNING'.
    gs_msglog-msgno = '320'.
    APPEND gs_msglog TO gt_msglog.

    IF lv_rc NE 0.
*     error while deleting entries
      CLEAR gs_msglog.
      gs_msglog-msgty = gc_msgty_error.
      gs_msglog-msgid = 'RPM_UTILITIES'.
      gs_msglog-msgno = '068'.
      gs_msglog-msgv1 = text-001.
      APPEND gs_msglog TO gt_msglog.
      ROLLBACK WORK.
    ELSE.
*      sucessfully deleted
      CLEAR gs_msglog.
      gs_msglog-msgty = gc_msgty_info.
      gs_msglog-msgid = 'RPM_UTILITIES'.
      gs_msglog-msgno = '063'.
      gs_msglog-msgv1 = text-001.
      APPEND gs_msglog TO gt_msglog.
      COMMIT WORK.
    ENDIF.
  ELSE.
*  simulation run
    ROLLBACK WORK.

    CLEAR gs_msglog.
    gs_msglog-msgty = gc_msgty_info.
    gs_msglog-msgid = '/RPM/PLANNING'.
    gs_msglog-msgno = '319'.
    APPEND gs_msglog TO gt_msglog.

    CLEAR gs_msglog.
    gs_msglog-msgty = gc_msgty_info.
    gs_msglog-msgid = '/RPM/PLANNING'.
    gs_msglog-msgno = '033'.
    APPEND gs_msglog TO gt_msglog.
  ENDIF.
  PERFORM create_log.

END-OF-SELECTION.

*&---------------------------------------------------------------------*
*&      Form  create_log
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM create_log .
  DATA:   ls_log_header         TYPE bal_s_log,
          ls_log_msg            TYPE bal_s_msg,
          ls_dummy              TYPE rpm_ts_dx_application_log,
          ls_context            TYPE rpm_ts_dx_message_context.
  DATA:   ls_log_handle         TYPE balloghndl,
          lv_log_handle         TYPE balloghndl,
          lt_r_msg              TYPE /rpm/tt_messages,
          lt_log_handle         TYPE bal_t_logh,
          lt_lognumber          TYPE bal_t_lgnm.

* Create log
  ls_log_header-object    = co_log_object.
  ls_log_header-subobject = co_log_cap_plan.
  ls_log_header-extnumber = sy-repid.
  ls_log_header-alprog    = sy-repid.

**Create Log handle
  CALL METHOD cl_inm_appl_log=>create_log
    EXPORTING
      is_log_header = ls_log_header
      it_msg        = gt_msglog
    IMPORTING
      ev_log_handle = lv_log_handle
      et_msg        = lt_r_msg.

  IF lv_log_handle IS NOT INITIAL.
    APPEND lv_log_handle TO lt_log_handle.
    CALL METHOD cl_inm_appl_log=>commit_log
      EXPORTING
        it_log_handle     = lt_log_handle
        iv_in_update_task = 'X'
      IMPORTING
        et_lognumber      = lt_lognumber
        et_msg            = lt_r_msg.
  ENDIF.

* Display log
  CALL METHOD cl_inm_appl_log=>display_log
    EXPORTING
      iv_log_title = gc_plan_log_title.


ENDFORM.                    " CREATE_LOG

*&---------------------------------------------------------------------*
*&      Form  f4_on_portfolio_name
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->VALUE             text
*      -->(EV_EXTERNAL_ID)  text
*----------------------------------------------------------------------*
FORM f4_on_portfolio_name
  CHANGING
    value(ev_external_id) TYPE cgpl_project-external_id.

  DATA: BEGIN OF i_guid_tab OCCURS 10,
          external_id LIKE cgpl_project-external_id,
          text        TYPE cgpl_text1,
        END OF i_guid_tab.

  DATA: BEGIN OF field_tab OCCURS 3.
          INCLUDE STRUCTURE help_value.
  DATA: END OF field_tab.

  DATA: ls_cgpl_project   TYPE cgpl_project,
        ls_rpm_portfolio  TYPE /rpm/portfolio_d,
        lv_text           TYPE cgpl_text1.

  DATA: index LIKE sy-tabix.

  SELECT * FROM cgpl_project INTO ls_cgpl_project
    WHERE object_type = 'RPH'.                          "#EC CI_NOFIELD
    SELECT SINGLE * FROM /rpm/portfolio_d INTO ls_rpm_portfolio
      WHERE guid = ls_cgpl_project-guid.
    CHECK sy-subrc = 0.
    CLEAR lv_text.
    SELECT SINGLE text1 FROM cgpl_text INTO lv_text
      WHERE guid  = ls_cgpl_project-guid
        AND langu = sy-langu.
    i_guid_tab-external_id = ls_rpm_portfolio-external_id.
    i_guid_tab-text        = lv_text.
    APPEND i_guid_tab.
  ENDSELECT.

  SORT i_guid_tab ASCENDING  BY text.

  field_tab-tabname    = 'CGPL_PROJECT'.
  field_tab-fieldname  = 'EXTERNAL_ID'.
  field_tab-selectflag = 'X'.
  APPEND field_tab.
  field_tab-tabname    = 'CGPL_TEXT'.
  field_tab-fieldname  = 'TEXT1'.
  field_tab-selectflag = ' '.
  APPEND field_tab.

  CALL FUNCTION 'HELP_VALUES_GET_NO_DD_NAME'
    EXPORTING
      display                 = ' '
      selectfield             = 'EXTERNAL_ID'
      titel                   = ' '
    IMPORTING
      ind                     = index
    TABLES
      fields                  = field_tab
      full_table              = i_guid_tab
    EXCEPTIONS
      full_table_empty        = 01
      no_tablestructure_given = 02.
  IF sy-subrc = 0.
    READ TABLE i_guid_tab INDEX index.
    ev_external_id = i_guid_tab-external_id.
  ELSE.
    CLEAR ev_external_id.
  ENDIF.
ENDFORM.                    " f4_on_portfolio_name
*&---------------------------------------------------------------------*
*&      Form  f4_on_bucket_name
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->VALUE             text
*      -->(EV_EXTERNAL_ID)  text
*----------------------------------------------------------------------*
FORM f4_on_bucket_name
  CHANGING
    value(ev_external_id) TYPE cgpl_project-external_id.

  DATA: BEGIN OF i_guid_tab OCCURS 10,
          external_id LIKE cgpl_project-external_id,
          text        TYPE cgpl_text1,
        END OF i_guid_tab.

  DATA: BEGIN OF field_tab OCCURS 3.
          INCLUDE STRUCTURE help_value.
  DATA: END OF field_tab.

  DATA: ls_cgpl_project   TYPE cgpl_project,
        ls_rpm_bucket     TYPE /rpm/bucket_d,
        lv_text           TYPE cgpl_text1,
        lv_portfolio_guid TYPE /rpm/tv_guid.

  DATA: index LIKE sy-tabix.

  PERFORM read_dynp_field
       USING 'P_PRTID'
       CHANGING p_prtid.

  SELECT SINGLE guid FROM /rpm/portfolio_d INTO lv_portfolio_guid WHERE external_id = p_prtid. "#EC CI_NOFIELD

  SELECT * FROM cgpl_project INTO ls_cgpl_project
    WHERE object_type = 'RBH'.
    SELECT SINGLE * FROM /rpm/bucket_d INTO ls_rpm_bucket
      WHERE guid           = ls_cgpl_project-guid
      AND   portfolio_guid = lv_portfolio_guid.         "#EC CI_NOFIELD
    CHECK sy-subrc = 0.
    CLEAR lv_text.
    SELECT SINGLE text1 FROM cgpl_text INTO lv_text
      WHERE guid  = ls_cgpl_project-guid
        AND langu = sy-langu.
    i_guid_tab-external_id = ls_rpm_bucket-external_id.
    i_guid_tab-text        = lv_text.
    APPEND i_guid_tab.
  ENDSELECT.

  SORT i_guid_tab BY external_id.

  field_tab-tabname    = 'CGPL_PROJECT'.
  field_tab-fieldname  = 'EXTERNAL_ID'.
  field_tab-selectflag = 'X'.
  APPEND field_tab.
  field_tab-tabname    = 'CGPL_TEXT'.
  field_tab-fieldname  = 'TEXT1'.
  field_tab-selectflag = ' '.
  APPEND field_tab.

  CALL FUNCTION 'HELP_VALUES_GET_NO_DD_NAME'
    EXPORTING
      display                 = ' '
      selectfield             = 'EXTERNAL_ID'
      titel                   = ' '
    IMPORTING
      ind                     = index
    TABLES
      fields                  = field_tab
      full_table              = i_guid_tab
    EXCEPTIONS
      full_table_empty        = 01
      no_tablestructure_given = 02.
  IF sy-subrc = 0.
    READ TABLE i_guid_tab INDEX index.
    ev_external_id = i_guid_tab-external_id.
  ELSE.
    CLEAR ev_external_id.
  ENDIF.
ENDFORM.                    " f4_on_bucket_name



*&---------------------------------------------------------------------*
*&      Form  f4_on_extid
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->VALUE(IV_POSITION)  text
*----------------------------------------------------------------------*
FORM f4_on_extid   USING
    value(iv_position) TYPE string.

  DATA: BEGIN OF i_guid_tab OCCURS 10,
          external_id LIKE cgpl_project-external_id,
          text        TYPE cgpl_text1,
        END OF i_guid_tab.

  DATA: BEGIN OF dummy_tab OCCURS 10,
          external_id LIKE cgpl_project-external_id,
          text        TYPE cgpl_text1,
        END OF dummy_tab.

  DATA: BEGIN OF field_tab OCCURS 3.
          INCLUDE STRUCTURE help_value.
  DATA: END OF field_tab.

  DATA: ls_cgpl_project   TYPE cgpl_project,
        lt_cgpl_text      TYPE TABLE OF cgpl_text,
        ls_cgpl_text      TYPE cgpl_text,
        lt_cgpl_project   TYPE TABLE OF cgpl_project,
        ls_cgpl_task      TYPE cgpl_task,
        ls_rpm_task       TYPE rpm_task,
        ls_rpm_bucket     TYPE /rpm/bucket_d,
        lv_text           TYPE cgpl_text1,
        lv_bucket_guid    TYPE /rpm/tv_guid,
        lv_prt_guid       TYPE /rpm/tv_guid,
        lv_guid           TYPE /rpm/tv_guid,
        ls_prt_item       TYPE /rpm/item_h,
        ls_rpm_portfolio_d TYPE /rpm/portfolio_d,
        ls_rpm_bucket_d    TYPE /rpm/bucket_d,
        ls_guid_tab       LIKE LINE OF i_guid_tab.

  DATA: index LIKE sy-tabix.

  PERFORM read_dynp_field
       USING 'P_PRTID'
       CHANGING p_prtid.

  PERFORM read_dynp_field
          USING 'P_BCKID'
          CHANGING p_bckid.


  IF p_bckid IS NOT INITIAL.
    CLEAR: gv_portfolio_guid, gv_bucket_guid.
    SELECT SINGLE * FROM /rpm/portfolio_d INTO ls_rpm_portfolio_d
           WHERE external_id = p_prtid.                 "#EC CI_NOFIELD
    gv_portfolio_guid =  ls_rpm_portfolio_d-guid.

    SELECT SINGLE * FROM /rpm/bucket_d INTO ls_rpm_bucket_d
         WHERE external_id = p_bckid
          AND  portfolio_guid = gv_portfolio_guid.      "#EC CI_NOFIELD
    gv_bucket_guid =  ls_rpm_bucket_d-guid.

  ENDIF.

  IF gv_bucket_guid IS NOT INITIAL.
    SELECT * INTO CORRESPONDING FIELDS OF TABLE dummy_tab
    FROM /rpm/item_d
      WHERE parent_guid = gv_bucket_guid
      AND item_class <> '1'
      AND item_class <> '4'.                            "#EC CI_NOFIRST

    SELECT * FROM cgpl_project INTO TABLE lt_cgpl_project
         WHERE  object_type = 'PPO'.

    IF lt_cgpl_project IS NOT INITIAL.
      SELECT * FROM cgpl_text INTO TABLE lt_cgpl_text
          FOR ALL ENTRIES IN lt_cgpl_project
           WHERE  guid = lt_cgpl_project-guid.
    ENDIF.

    LOOP AT dummy_tab INTO ls_guid_tab.
      READ TABLE  lt_cgpl_project INTO ls_cgpl_project
        WITH KEY external_id = ls_guid_tab-external_id.

      CHECK sy-subrc = 0.
      lv_guid = ls_cgpl_project-guid.

      CLEAR lv_text.
      READ TABLE  lt_cgpl_text INTO ls_cgpl_text
        WITH KEY guid = lv_guid.
      ls_guid_tab-text        = ls_cgpl_text-text1.
      APPEND ls_guid_tab TO i_guid_tab.
    ENDLOOP.


    field_tab-tabname    = 'CGPL_PROJECT'.
    field_tab-fieldname  = 'EXTERNAL_ID'.
    field_tab-selectflag = 'X'.
    APPEND field_tab.
    field_tab-tabname    = 'CGPL_TEXT'.
    field_tab-fieldname  = 'TEXT1'.
    field_tab-selectflag = ' '.
    APPEND field_tab.
  ENDIF.

  CALL FUNCTION 'HELP_VALUES_GET_NO_DD_NAME'
    EXPORTING
      display                 = ' '
      selectfield             = 'EXTERNAL_ID'
      titel                   = ' '
    IMPORTING
      ind                     = index
    TABLES
      fields                  = field_tab
      full_table              = i_guid_tab
    EXCEPTIONS
      full_table_empty        = 01
      no_tablestructure_given = 02.

  IF sy-subrc = 0.
    READ TABLE i_guid_tab INDEX index.
    IF iv_position = 'L'.
      p_extid-low = i_guid_tab-external_id.
    ELSE.
      p_extid-high = i_guid_tab-external_id.
    ENDIF.
  ENDIF.

ENDFORM.                    "f4_on_extid
*&---------------------------------------------------------------------*
*&      Form  f4_on_item_status
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_P_ISTAT_LOW  text
*----------------------------------------------------------------------*
FORM f4_on_item_status  CHANGING p_p_istat_low.

  DATA: BEGIN OF i_guid_tab OCCURS 10,
          status  TYPE /rpm/tv_status_common,
          text    TYPE /rpm/object_type_t,
        END OF i_guid_tab.
  DATA: BEGIN OF field_tab OCCURS 3.
          INCLUDE STRUCTURE help_value.
  DATA: END OF field_tab.
  DATA: index LIKE sy-tabix.

  SELECT * INTO CORRESPONDING FIELDS OF TABLE i_guid_tab
         FROM /rpm/status AS a
         INNER JOIN /rpm/status_t AS b
         ON a~status = b~status
         WHERE langu = sy-langu.                       "#EC CI_BUFFJOIN

  field_tab-tabname    = '/RPM/STATUS'.
  field_tab-fieldname  = 'STATUS'.
  field_tab-selectflag = 'X'.
  APPEND field_tab.
  field_tab-tabname    = '/RPM/STATUS_T'.
  field_tab-fieldname  = 'TEXT'.
  field_tab-selectflag = ' '.
  APPEND field_tab.

  CALL FUNCTION 'HELP_VALUES_GET_NO_DD_NAME'
    EXPORTING
      display                 = ' '
      selectfield             = 'STATUS'
      titel                   = ' '
    IMPORTING
      ind                     = index
    TABLES
      fields                  = field_tab
      full_table              = i_guid_tab
    EXCEPTIONS
      full_table_empty        = 01
      no_tablestructure_given = 02.
  IF sy-subrc = 0.
    READ TABLE i_guid_tab INDEX index.
    p_p_istat_low = i_guid_tab-status.
  ENDIF.
ENDFORM.                    " f4_on_item_status
*&---------------------------------------------------------------------*
*&      Form  f4_on_item_type
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_P_ITYPE  text
*----------------------------------------------------------------------*
FORM f4_on_item_type  CHANGING p_p_itype.

  DATA: BEGIN OF i_guid_tab OCCURS 10,
            item_type TYPE /rpm/tv_item_id,
            item_type_t TYPE /rpm/tv_item_type_t,
          END OF i_guid_tab.

  DATA: BEGIN OF field_tab OCCURS 3.
          INCLUDE STRUCTURE help_value.
  DATA: END OF field_tab.

  DATA: index LIKE sy-tabix.

  SELECT * INTO CORRESPONDING FIELDS OF TABLE i_guid_tab
           FROM /rpm/item_type AS a
           INNER JOIN /rpm/item_type_t AS b
           ON a~item_type = b~item_type
           WHERE langu = sy-langu
           AND a~master_item <> 'X'.                   "#EC CI_BUFFJOIN

  field_tab-tabname    = '/RPM/ITEM_TYPE'.
  field_tab-fieldname  = 'ITEM_TYPE'.
  field_tab-selectflag = 'X'.
  APPEND field_tab.
  field_tab-tabname    = '/RPM/ITEM_TYPE_T'.
  field_tab-fieldname  = 'ITEM_TYPE_T'.
  field_tab-selectflag = ' '.
  APPEND field_tab.

  CALL FUNCTION 'HELP_VALUES_GET_NO_DD_NAME'
    EXPORTING
      display                 = ' '
      selectfield             = 'ITEM_TYPE'
      titel                   = ' '
    IMPORTING
      ind                     = index
    TABLES
      fields                  = field_tab
      full_table              = i_guid_tab
    EXCEPTIONS
      full_table_empty        = 01
      no_tablestructure_given = 02.
  IF sy-subrc = 0.
    READ TABLE i_guid_tab INDEX index.
    p_p_itype = i_guid_tab-item_type.
  ENDIF.

ENDFORM.                    " f4_on_item_type
*&---------------------------------------------------------------------*
*&      Form  read_dynp_field
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->VALUE      text
*      -->(P_0672)   text
*      -->P_VALUE    text
*----------------------------------------------------------------------*
FORM read_dynp_field  USING    value(p_0672)
                      CHANGING p_value .


  DATA : lt_dynpread TYPE dynpread OCCURS 10,
         ls_dynpread TYPE dynpread.

  ls_dynpread-fieldname = p_0672.
  APPEND ls_dynpread TO lt_dynpread.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = sy-repid
      dynumb               = sy-dynnr
      translate_to_upper   = 'X'
    TABLES
      dynpfields           = lt_dynpread
    EXCEPTIONS
      invalid_abapworkarea = 01
      invalid_dynprofield  = 02
      invalid_dynproname   = 03
      invalid_dynpronummer = 04
      invalid_request      = 05
      no_fielddescription  = 06
      undefind_error       = 07.

  READ TABLE lt_dynpread INTO ls_dynpread
  WITH KEY fieldname = p_0672.

  IF sy-subrc = 0.
    p_value = ls_dynpread-fieldvalue.
  ENDIF.

ENDFORM.                    " read_dynp_field

*&---------------------------------------------------------------------*
*&      Form  read_items
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->VALUE              text
*      -->(IV_PORTFOLIO_ID)  text
*      -->VALUE              text
*      -->(IV_BUCKET_ID)     text
*      -->IT_PROJ_ID         text
*      -->IT_PROJ_TYPE       text
*      -->IT_PROJ_STATUS     text
*      -->OPTIONAL           text
*      -->ET_ITEMS           text
*----------------------------------------------------------------------*
FORM read_items
  USING value(iv_portfolio_id)  TYPE /rpm/tv_extid
        value(iv_bucket_id)     TYPE /rpm/tv_extid
        it_proj_id              TYPE rpm_tt_fi_range_projid
        it_proj_type            TYPE /rpm/tt_fi_range_proj_type
        it_proj_status          TYPE /rpm/tt_fi_range_proj_status
  CHANGING
      et_items       TYPE /rpm/tt_item_d_api.

  DATA: lv_item_class       TYPE /rpm/tv_item_class,
        r_item_class        LIKE RANGE OF lv_item_class,
        r_item_class_line   LIKE LINE OF r_item_class,
        lt_all_bucket       TYPE TABLE OF /rpm/bucket_d,
        lt_all_items        TYPE /rpm/tt_item_d_api,
        lv_bucket_guid      TYPE /rpm/tv_guid,
        lt_all_bucket1      TYPE TABLE OF /rpm/bucket_d,
        ls_all_bucket       TYPE /rpm/bucket_d,
        ls_item             TYPE /rpm/ts_item_d_api,
        lv_tabix            TYPE i.

  r_item_class_line-sign = 'E'.
  r_item_class_line-option = 'EQ'.
  r_item_class_line-low = '1'.
  APPEND r_item_class_line TO r_item_class.
  r_item_class_line-sign = 'E'.
  r_item_class_line-option = 'EQ'.
  r_item_class_line-low = '4'.
  APPEND r_item_class_line TO r_item_class.
  REFRESH : lt_all_bucket, lt_all_items.

*  if portfolio ID is given
  IF iv_portfolio_id IS NOT INITIAL AND iv_bucket_id IS INITIAL AND it_proj_id IS INITIAL.
    SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_all_items
      FROM /rpm/item_d
      WHERE portfolio_guid = gv_portfolio_guid
      AND item_type IN it_proj_type
      AND status    IN it_proj_status
      AND item_class IN r_item_class.
  ENDIF.

*  if bucket id is given
  IF iv_bucket_id IS NOT INITIAL AND it_proj_id IS INITIAL.
    SELECT SINGLE guid INTO lv_bucket_guid
  FROM /rpm/bucket_d
  WHERE external_id = iv_bucket_id.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_all_bucket "Include the current bucket
      FROM /rpm/bucket_d
      WHERE guid = lv_bucket_guid
      OR parent_guid = lv_bucket_guid.                  "#EC CI_NOFIELD

    IF lt_all_bucket IS NOT INITIAL.
      CLEAR lt_all_bucket1.
      LOOP AT lt_all_bucket INTO ls_all_bucket.
        SELECT * APPENDING CORRESPONDING FIELDS OF TABLE lt_all_bucket1
          FROM /rpm/bucket_d
          WHERE parent_guid = ls_all_bucket-guid.       "#EC CI_NOFIELD
      ENDLOOP.
    ENDIF.
    APPEND LINES OF lt_all_bucket1 TO lt_all_bucket.
    SORT lt_all_bucket BY guid.
    DELETE ADJACENT DUPLICATES FROM lt_all_bucket
                               COMPARING guid.

    IF lt_all_bucket IS NOT INITIAL.
      SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_all_items
        FROM /rpm/item_d
        FOR ALL ENTRIES IN lt_all_bucket
        WHERE parent_guid = lt_all_bucket-guid
        AND item_type IN it_proj_type
        AND status    IN it_proj_status
        AND item_class IN r_item_class.                 "#EC CI_NOFIRST
    ENDIF.
  ENDIF.

*/ Item range alone
  IF it_proj_id IS NOT INITIAL AND iv_portfolio_id IS INITIAL AND iv_bucket_id IS INITIAL.
    SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_all_items
      FROM /rpm/item_d
      WHERE external_id IN it_proj_id
      AND item_type IN it_proj_type
      AND status    IN it_proj_status
      AND item_class IN r_item_class.
  ENDIF.

*  item range and portfolio
  IF it_proj_id IS NOT INITIAL AND NOT iv_portfolio_id IS INITIAL.

    SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_all_items
      FROM /rpm/item_d
      WHERE external_id IN it_proj_id
      AND portfolio_guid = gv_portfolio_guid
      AND item_type IN it_proj_type
      AND status    IN it_proj_status
      AND item_class IN r_item_class.

    IF NOT iv_bucket_id IS INITIAL.
      SELECT SINGLE guid INTO lv_bucket_guid
        FROM /rpm/bucket_d
        WHERE external_id = iv_bucket_id.
*/  remove items that are not assigned to bucket (and its child buckets)
      SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_all_bucket
        FROM /rpm/bucket_d
        WHERE guid = lv_bucket_guid
        OR parent_guid = lv_bucket_guid.                    "#EC *

      IF lt_all_bucket IS NOT INITIAL.
        CLEAR lt_all_bucket1.
        LOOP AT lt_all_bucket INTO ls_all_bucket.
          SELECT * FROM /rpm/bucket_d
                   APPENDING CORRESPONDING FIELDS OF TABLE lt_all_bucket1
                   WHERE parent_guid = ls_all_bucket-guid. "#EC CI_NOFIELD
        ENDLOOP.
      ENDIF.
      APPEND LINES OF lt_all_bucket1 TO lt_all_bucket.
      SORT lt_all_bucket BY guid .
      DELETE ADJACENT DUPLICATES FROM lt_all_bucket
                      COMPARING guid.

      LOOP AT lt_all_items INTO ls_item.
        lv_tabix = sy-tabix.
        READ TABLE lt_all_bucket WITH KEY guid = ls_item-parent_guid
                   TRANSPORTING NO FIELDS
                   BINARY SEARCH.

        IF sy-subrc = 0.
          CONTINUE.
        ENDIF.

        DELETE lt_all_items INDEX lv_tabix.

      ENDLOOP.

    ENDIF.
  ENDIF.

*/ Item range plus bucket w/o portfolio
  IF it_proj_id IS NOT INITIAL AND iv_portfolio_id IS INITIAL AND NOT iv_bucket_id IS INITIAL.
    SELECT SINGLE guid INTO lv_bucket_guid
      FROM /rpm/bucket_d
      WHERE external_id = iv_bucket_id.

    SELECT * FROM /rpm/bucket_d
        INTO CORRESPONDING FIELDS OF TABLE lt_all_bucket
        WHERE guid        = lv_bucket_guid
           OR parent_guid = lv_bucket_guid.             "#EC CI_NOFIELD

    IF lt_all_bucket IS NOT INITIAL.
      CLEAR lt_all_bucket1.
      LOOP AT lt_all_bucket INTO ls_all_bucket.
        SELECT * FROM /rpm/bucket_d
                 APPENDING CORRESPONDING FIELDS OF TABLE lt_all_bucket1
                 WHERE parent_guid = ls_all_bucket-guid. "#EC CI_NOFIELD
      ENDLOOP.
    ENDIF.
    APPEND LINES OF lt_all_bucket1 TO lt_all_bucket.
    SORT lt_all_bucket BY guid .
    DELETE ADJACENT DUPLICATES FROM lt_all_bucket
                    COMPARING guid.
    IF lt_all_bucket IS NOT INITIAL.

      SELECT * FROM /rpm/item_d
        INTO CORRESPONDING FIELDS OF TABLE lt_all_items
        FOR ALL ENTRIES IN lt_all_bucket
        WHERE external_id IN it_proj_id
        AND parent_guid = lt_all_bucket-guid
        AND item_type IN it_proj_type
        AND status    IN it_proj_status
        AND item_class IN r_item_class.
    ENDIF.
  ENDIF.

  APPEND LINES OF lt_all_items TO et_items.

ENDFORM.                    "read_items

*&---------------------------------------------------------------------*
*&      Form  read_fin_cap_item
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_ALL_ITEMS  text
*----------------------------------------------------------------------*
FORM read_fin_cap_item
  USING     it_all_items    TYPE /rpm/tt_item_d_api
  CHANGING  et_fin_group    TYPE /rpm/tt_fin_groups
            et_cap_group    TYPE /rpm/tt_cap_group.

  DATA: lt_fin_group TYPE TABLE OF /rpm/fin_group,
        lt_fin_cat   TYPE TABLE OF /rpm/fin_cat,
        lt_cap_group TYPE TABLE OF /rpm/cap_group,
        lt_cap_cat   TYPE TABLE OF /rpm/cap_cat.

  IF it_all_items IS NOT INITIAL.
*    financial
    SELECT * FROM /rpm/fin_cat INTO TABLE lt_fin_cat FOR ALL ENTRIES IN it_all_items
      WHERE parent_guid EQ it_all_items-guid.
    IF  lt_fin_cat IS NOT INITIAL.
      SELECT * FROM /rpm/fin_group INTO TABLE lt_fin_group
        FOR ALL ENTRIES IN lt_fin_cat
        WHERE parent_guid EQ lt_fin_cat-guid.
    ENDIF.

*   capacity
    SELECT * FROM /rpm/cap_cat INTO TABLE lt_cap_cat FOR ALL ENTRIES IN it_all_items
      WHERE parent_guid EQ it_all_items-guid.
    IF  lt_cap_cat IS NOT INITIAL.
      SELECT * FROM /rpm/cap_group INTO TABLE lt_cap_group
        FOR ALL ENTRIES IN lt_cap_cat
        WHERE parent_guid EQ lt_cap_cat-guid.
    ENDIF.
  ENDIF.

  APPEND LINES OF lt_fin_group TO et_fin_group.
  APPEND LINES OF lt_cap_group TO et_cap_group.

ENDFORM.                    "read_fin_cap_item
