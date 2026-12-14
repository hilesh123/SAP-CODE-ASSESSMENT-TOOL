*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YTEL01_rep_0351739 LINE-SIZE 136.

TABLES YTEL01_dochd.

PARAMETERS: xtest AS CHECKBOX DEFAULT 'X'.


IF xtest = 'X'.
  SELECT COUNT( * ) FROM YTEL01_dochd
                    INTO sy-tabix
                    WHERE    doc_type   = '0'
                         AND status_pos = space.
  WRITE:/ sy-tabix, text-001.
ELSE.
  UPDATE YTEL01_dochd SET   status_pos = '1'
                      WHERE    doc_type   = '0'
                           AND status_pos = space.
  WRITE:/ sy-dbcnt, text-002.
ENDIF.
