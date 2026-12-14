*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YHITEC_rep_0351739 LINE-SIZE 136.

TABLES YHITEC_dochd.

PARAMETERS: xtest AS CHECKBOX DEFAULT 'X'.


IF xtest = 'X'.
  SELECT COUNT( * ) FROM YHITEC_dochd
                    INTO sy-tabix
                    WHERE    doc_type   = '0'
                         AND status_pos = space.
  WRITE:/ sy-tabix, text-001.
ELSE.
  UPDATE YHITEC_dochd SET   status_pos = '1'
                      WHERE    doc_type   = '0'
                           AND status_pos = space.
  WRITE:/ sy-dbcnt, text-002.
ENDIF.
