*&---------------------------------------------------------------------*
*& Report  ZCM_REXP_DELETE
*& Deletes Raw Exposures, Raw Exposure Line Items and Sub Raw Exposures
*&---------------------------------------------------------------------*
*& Cedrik Kern <cedrik.kern@sap.com>
*& SAP Internal Test Program! Do not distribute to customers !
*&---------------------------------------------------------------------*

REPORT z_rexp_delete.


*DATA: r_guid TYPE RANGE OF  text_rawexpos-os_guid,
*      line_guid LIKE LINE OF  r_guid,
*      gt_guid TYPE TABLE OF  text_rawexpos-os_guid,
*      g_guid_tmp TYPE  text_rawexpos-os_guid,
*      g_guid TYPE text_rawexpos-os_guid,
*      g_entry_count TYPE i.
*
*DATA trexp_wa TYPE text_rawexpos.
*
*DATA:
*g_exposure_id TYPE text_rawexpos-exposure_id,
*g_exposure_origin TYPE text_rawexpos-exposure_origin,
*g_exp_act_type TYPE text_rawexpos-exp_flow_type,
*g_transaction_cat TYPE text_rawexpos-transaction_cat,
*g_country TYPE text_rawexpos-country,
*g_company_code TYPE text_rawexpos-company_code.
*
*selection-screen begin of block a with frame.
*
*PARAMETERS: p_test AS CHECKBOX DEFAULT 'X'.
*
*SELECT-OPTIONS:
*  s_eid FOR trexp_wa-exposure_id,
*  s_eo FOR trexp_wa-exposure_origin,
*  s_eat FOR trexp_wa-exp_flow_type,
*  s_tc FOR trexp_wa-transaction_cat,
*  s_cc FOR trexp_wa-company_code,
*  s_ctry FOR trexp_wa-country,
*  s_ctndt FOR trexp_wa-creation_date,
*  s_ctntm FOR trexp_wa-creation_time,
*  s_ctnusr FOR trexp_wa-creation_user.
*SELECTION-SCREEN END OF BLOCK a.
*
*START-OF-SELECTION.
*
** Select all Raw Exposures that fulfill the selection criteria
** GUIDS are put into table gt_guid
*  SELECT os_guid FROM  text_rawexpos INTO TABLE gt_guid WHERE
*  exposure_id IN s_eid AND
*  exposure_origin IN s_eo AND
*  exp_flow_type IN s_eat AND
*  transaction_cat IN s_tc AND
*  company_code IN s_cc AND
*  country IN s_ctry AND
*  creation_date IN s_ctndt AND
*  creation_time IN s_ctntm AND
*  creation_user IN s_ctnusr.
*
*  IF sy-subrc = 4.
*    WRITE: / 'No entries selected'.
*  ELSE.
*
*    IF p_test = 'X'.
*
**     Rohexposure
*      SELECT COUNT( * ) FROM text_rawexpos  INTO g_entry_count            " Raw Exposure
*        FOR ALL ENTRIES IN gt_guid WHERE os_guid = gt_guid-table_line.
*      WRITE: / 'Number of Raw Exposures selected: ', g_entry_count .
*
*      SELECT COUNT( * )  FROM text_rexp_item INTO g_entry_count            " Raw Exposure Item
*        FOR ALL ENTRIES IN gt_guid WHERE head_os_guid = gt_guid-table_line.
*      WRITE: / 'Number of Raw Exposure Items selected: ', g_entry_count .
*
*      SELECT COUNT( * ) FROM text_rexp_subit  INTO g_entry_count          " Sub Raw Exposures (Split Items)
*        FOR ALL ENTRIES IN gt_guid WHERE head_os_guid = gt_guid-table_line.
*      WRITE: / 'Number of Sub Raw Exposures selected: ', g_entry_count .
*
*    ELSEIF p_test IS INITIAL.
*
*      CLEAR g_guid_tmp.
*
*      LOOP AT gt_guid INTO g_guid_tmp.
*
**   Rohexposure
*        DELETE FROM text_rawexpos           " Raw Exposure
*        WHERE os_guid = g_guid_tmp.
*        WRITE: / 'Number of Raw Exposures deleted: ', sy-dbcnt.
*
*        DELETE FROM text_rexp_item          " Raw Exposure Item
*        WHERE head_os_guid = g_guid_tmp.
*        WRITE: / 'Number of Raw Exposure Line Items deleted: ', sy-dbcnt.
*
*        DELETE FROM text_rexp_subit         " Sub Raw Exposures (Split Items)
*        WHERE head_os_guid = g_guid_tmp.
*        WRITE: / 'Number of Sub Raw Exposures deleted: ', sy-dbcnt.
*
*      ENDLOOP.
*
*      COMMIT WORK AND WAIT.
*
*    ENDIF.
*
*  ENDIF.
*
*
*END-OF-SELECTION.
