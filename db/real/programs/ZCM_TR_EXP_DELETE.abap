*&---------------------------------------------------------------------*
*& Report  ZCM_TR_EXP_DELETE
*& Deletes Exposure Positions and Exposure Flows
*&---------------------------------------------------------------------*
*& Cedrik Kern <cedrik.kern@sap.com>
*& SAP Internal Test Program! Do not distribute to customers !
*&---------------------------------------------------------------------*

REPORT zcm_tr_exp_delete.


DATA: r_guid TYPE RANGE OF text_pos_flow-os_guid,
      line_guid LIKE LINE OF  r_guid,
      g_guid TYPE text_pos_flow-os_guid,
      gt_guid TYPE TABLE OF text_pos_flow-os_guid,
      g_guid_tmp TYPE text_pos_flow-os_guid,
      g_entry_count TYPE i.

DATA tpos_wa TYPE text_positions.

SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME.
PARAMETERS: p_test AS CHECKBOX DEFAULT 'X'.

SELECT-OPTIONS:
  s_et FOR tpos_wa-exp_type,
  s_rc FOR tpos_wa-risk_cat,
  s_ctry FOR tpos_wa-country,
  s_cc FOR tpos_wa-company_code,
  s_tc FOR tpos_wa-transaction_cat,
  s_ta FOR tpos_wa-transactivity,
  s_sh01 FOR  tpos_wa-attribute_sh01,
  s_sh02 FOR tpos_wa-attribute_sh02,
  s_cty FOR tpos_wa-commodity_id.
SELECTION-SCREEN END OF BLOCK a.

*
START-OF-SELECTION.

* Select all Exposure Positions that fulfill the selection criteria
* GUIDS are put into table gt_guid
  SELECT os_guid FROM text_positions INTO TABLE gt_guid WHERE
  exp_type IN s_et AND
  risk_cat IN s_rc AND
  country IN s_ctry AND
  company_code IN s_cc AND
  transaction_cat IN s_tc AND
  transactivity IN s_ta AND
  attribute_sh01 IN s_sh01 AND
  attribute_sh02 IN s_sh02 AND
  commodity_id IN s_cty.

  IF sy-subrc = 4.
    WRITE: / 'No entries selected', sy-dbcnt .
  ELSE.

    IF p_test = 'X'.

      SELECT COUNT( * )  FROM text_positions  INTO g_entry_count           " Exposure Positions
        FOR ALL ENTRIES IN gt_guid WHERE os_guid = gt_guid-table_line.
      WRITE: / 'Number of Exposure Positions selected: ', g_entry_count .

      SELECT COUNT( * ) FROM text_pos_flow INTO g_entry_count          " Exposure Position Flows
        FOR ALL ENTRIES IN gt_guid WHERE pos_os_guid = gt_guid-table_line.
      WRITE: / 'Number of Exposure Position Flows selected: ', g_entry_count .



    ELSEIF p_test IS INITIAL.
*    Exposure Positions

      CLEAR g_guid_tmp.
      LOOP AT gt_guid INTO g_guid_tmp.

        DELETE FROM text_positions          " Exposure Positions
           WHERE os_guid = g_guid_tmp.
        WRITE: / 'Number of Exposure Positions deleted: ', sy-dbcnt.

        DELETE FROM text_pos_flow           " Exposure Position Flows
          WHERE pos_os_guid = g_guid_tmp.
        WRITE: / 'Number of Exposure Position Flows deleted: ', sy-dbcnt.

      ENDLOOP.

      COMMIT WORK AND WAIT.

    ENDIF.

  ENDIF.


END-OF-SELECTION.
