*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YTEL05_sum_init.

SELECTION-SCREEN
BEGIN OF BLOCK 1 WITH FRAME TITLE text-001.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 01(68) text-011.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 01(68) text-012.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 01(68) text-013.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 01(68) text-014.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 01(68) text-015.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 01(68) uline.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS: flginit AS CHECKBOX.
SELECTION-SCREEN COMMENT 03(68) text-100 FOR FIELD flginit.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK 1.

END-OF-SELECTION.
  IF flginit = 'X'.
    PERFORM clear_sums.
    WRITE: / text-200.
  ELSE.
    WRITE: / text-201.
  ENDIF.
  COMMIT WORK.

  STOP.

*---------------------------------------------------------------------*
*       FORM clear_sums:                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM clear_sums.
  TABLES: cacs_doc_lock.

  cacs_doc_lock-appl = 'YTEL05'.
  cacs_doc_lock-ident_min = '0000'.
  cacs_doc_lock-ident_max = '9999'.

  CALL FUNCTION 'ENQUEUE_ECACS_DOC_LOCK'
       EXPORTING
            mandt          = sy-mandt
            appl           = cacs_doc_lock-appl
            _wait          = 'X'
       EXCEPTIONS
            foreign_lock   = 1
            system_failure = 2
            OTHERS         = 99.
  IF sy-subrc > 0.
    WRITE: / text-202.
    STOP.
  ENDIF.

  SELECT * FROM cacs_doc_lock WHERE appl = 'YTEL05'.
    EXIT.
  ENDSELECT.
  IF sy-subrc = 0.
    WRITE: / text-202.
    CALL FUNCTION 'DEQUEUE_ECACS_DOC_LOCK'
         EXPORTING
              mandt = sy-mandt
              appl  = cacs_doc_lock-appl.
    STOP.
  ENDIF.

  INSERT cacs_doc_lock. "DBC_NR
  CALL FUNCTION 'DEQUEUE_ECACS_DOC_LOCK'
       EXPORTING
            mandt = sy-mandt
            appl  = cacs_doc_lock-appl.
  COMMIT WORK.

  CALL FUNCTION 'YTEL05_DOC_SUMINIT'.
  DELETE cacs_doc_lock.
ENDFORM.
