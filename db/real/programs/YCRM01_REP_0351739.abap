*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YCRM01_rep_0351739 LINE-SIZE 136.

TABLES YCRM01_dochd.

PARAMETERS: xtest AS CHECKBOX DEFAULT 'X'.

*Local variables
DATA: lv_ts TYPE cacstimestamp.

*DB Conversion get the timestamp for database changes
CALL FUNCTION 'YCRM01_DB_UPDATE_TS_GET'
  IMPORTING
    ev_timestamp = lv_ts.

IF xtest = 'X'.
  SELECT COUNT( * ) FROM YCRM01_dochd
                    INTO sy-tabix
                    WHERE    doc_type   = '0'
                         AND status_pos = space.
  WRITE:/ sy-tabix, text-001.
ELSE.
  UPDATE YCRM01_dochd "DBC_OK
    SET   status_pos = '1'
          upd_timestamp = lv_ts
    WHERE doc_type   = '0'
    AND   status_pos = space.
  WRITE:/ sy-dbcnt, text-002.
ENDIF.
