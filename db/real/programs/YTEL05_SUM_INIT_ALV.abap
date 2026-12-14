*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

REPORT YTEL05_sum_init.

*---------------------------------------------------------------------*
* Change History of ALV Development                                   *
***********************************************************************
* Program :   YTEL05_SUM_INIT_ALV                                     *
* Author:     Vijay Bhaskarudu (C5056148)                             *
* Date:       26/09/2005                                              *
*                                                                     *
*  1) There is no change in the report logic. All the changes are     *
*     related to the output format                                    *
*  2) The output has been shown using Application Log                 *
*                                                                       *
***********************************************************************

*************Start of ALV Coding by C5056148 on 26/09/2005*************
DATA : gv_log_handle TYPE  balloghndl,        "Log Handle
       gv_str(200)   TYPE  c.                 "String for App log Msgs
************* End of ALV Coding by C5056148 on 26/09/2005**************

SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE text-001.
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

*********Start of ALV Commenting by C5056148 on 26-09-2005*************
*  IF flginit = 'X'.
*    PERFORM clear_sums.
*    WRITE: / text-200.
*  ELSE.
*    WRITE: / text-201.
*  ENDIF.
*********  End of ALV Commenting by C5056148 on 26-09-2005*************

*************Start of ALV Coding by C5056148 on 26-09-2005*************
* Add the message from text symbol 001 the application log
  IF flginit = 'X'.
    PERFORM clear_sums.
    MOVE    text-200 TO gv_str.
    MOVE 'I' TO sy-msgty.
    PERFORM msg_add USING gv_str sy-msgty.
  ELSE.
    MOVE    text-201 TO gv_str.
    MOVE 'I' TO sy-msgty.
    PERFORM msg_add USING gv_str sy-msgty.
  ENDIF.
  PERFORM appl_log_display_fullscreen.
************** End of ALV Coding by C5056148 on 26-09-2005*************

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

*********Start of ALV Commenting by C5056148 on 26-09-2005**************
*    WRITE: / text-202.
*    STOP.
*********  End of ALV Commenting by C5056148 on 26-09-2005**************

*************Start of ALV Coding by C5056148 on 26-09-2005**************
* Add the message from text symbol 001 the application log
    MOVE    text-202 TO gv_str.
    MOVE 'A' TO sy-msgty.
    PERFORM msg_add USING gv_str sy-msgty.
    PERFORM appl_log_display_fullscreen.
    STOP.
************** End of ALV Coding by C5056148 on 26-09-2005**************

  ENDIF.

  SELECT * FROM cacs_doc_lock WHERE appl = 'YTEL05'.
    EXIT.
  ENDSELECT.
  IF sy-subrc = 0.

*********Start of ALV Commenting by C5056148 on 26-09-2005**************
*    WRITE: / text-202.
*********  End of ALV Commenting by C5056148 on 26-09-2005**************

*************Start of ALV Coding by C5056148 on 26-09-2005**************
* Add the message from text symbol 001 the application log
    MOVE    text-202 TO gv_str.
    MOVE 'A' TO sy-msgty.
    PERFORM msg_add USING gv_str sy-msgty.
    PERFORM appl_log_display_fullscreen.
************** End of ALV Coding by C5056148 on 26-09-2005**************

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
ENDFORM.                    "clear_sums

*************Start of ALV Coding by C5056148 on 26-09-2005**************
*----------------------------------------------------------------------*
*      Form  msg_add
*----------------------------------------------------------------------*
*       Add the message in application log
*----------------------------------------------------------------------*
*      -->IV_TEXT  IV_MSGTYP text
*----------------------------------------------------------------------*
FORM msg_add  USING    value(iv_text) TYPE any value(iv_msgtyp) TYPE c.

  IF GV_LOG_HANDLE is INITIAL .
    PERFORM appl_log_create_alv .
  ENDIF.

* Function for adding text to the application log
  CALL FUNCTION 'BAL_LOG_MSG_ADD_FREE_TEXT'
    EXPORTING
      i_log_handle     = gv_log_handle
      i_msgty          = iv_msgtyp
      i_text           = iv_text
    EXCEPTIONS
      log_not_found    = 1
      msg_inconsistent = 2
      log_is_full      = 3
      OTHERS           = 4.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " msg_add

*&-------------------------------------------------------------------*
*&      Form  appl_log_create_alv
*&-------------------------------------------------------------------*
*       This Subroutine Creates an internal log file .
*--------------------------------------------------------------------*
FORM appl_log_create_alv .

  DATA : ls_log TYPE bal_s_log.        "log variable

* Create an internal log file
  CALL FUNCTION 'BAL_LOG_CREATE'
    EXPORTING
      i_s_log      = ls_log
    IMPORTING
      e_log_handle = gv_log_handle
    EXCEPTIONS
      OTHERS       = 1.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " appl_log_create_alv

*&---------------------------------------------------------------------*
*&      Form  appl_log_display_fullscreen
*&---------------------------------------------------------------------*
*       Display Application Logs in full screen
*----------------------------------------------------------------------*
FORM appl_log_display_fullscreen.

  DATA : ls_display_profile TYPE bal_s_prof, "For display profile
          gv_title TYPE sy-title.
  CONSTANTS:
    lc_use_grid TYPE c        VALUE 'X'. "use_grid parameter in profile

  gv_title = sy-title.

* To suppress the tree structure on the top of the output
  CALL FUNCTION 'BAL_DSP_PROFILE_NO_TREE_GET'
    IMPORTING
      e_s_display_profile = ls_display_profile
    EXCEPTIONS
      OTHERS              = 1.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
             WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  MOVE : gv_title TO ls_display_profile-title.

* To show application logs in grid
  MOVE lc_use_grid TO ls_display_profile-use_grid.

  CALL FUNCTION 'BAL_DSP_LOG_DISPLAY'
    EXPORTING
      i_s_display_profile  = ls_display_profile
    EXCEPTIONS
      profile_inconsistent = 1
      internal_error       = 2
      no_data_available    = 3
      no_authority         = 4
      OTHERS               = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " appl_log_display_fullscreen

************** End of ALV Coding by C5056148 on 26-09-2005**************
