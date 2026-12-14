*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YCRM01_REP_896955
*&---------------------------------------------------------------------*

INCLUDE YCRM01_rep_896955top.

*Local data
DATA: lt_ses_run       TYPE tt_cacs_stmrnjo,
      lt_dochd_asis    TYPE tt_dochd,
      lt_seshd_asis    TYPE tt_seshd,
      lt_sesit_asis    TYPE tt_sesit,
      lt_sesit_changed TYPE tt_sesit.

DATA: lb_flg_error TYPE boolean_flg.

*Selection screen
SELECTION-SCREEN BEGIN OF BLOCK select WITH FRAME.
PARAMETERS: p_simu TYPE boolean_flg AS CHECKBOX DEFAULT true.
SELECTION-SCREEN END OF BLOCK select.

INITIALIZATION.

*Create new log
  PERFORM message_log_create
    CHANGING
      gd_log_handle.

START-OF-SELECTION.

*Message handling simulation run or productive run
  IF p_simu EQ true.
    PERFORM message_store
      USING 'I' '897' 'CACSBAS' text-001 text-003 text-004 ''.
  ELSE.
    PERFORM message_store
      USING 'I' '897' 'CACSBAS' text-002 text-003 text-004 ''.
  ENDIF.
  PERFORM message_chg_detlevel USING gc_ballevel_increase.

*Get log data
  PERFORM read_journal_data
    CHANGING
      lt_ses_run[].

*Get document headers for all ses runs
  PERFORM read_doc_headers
    USING
      lt_ses_run[]
    CHANGING
      lt_dochd_asis[]
      lb_flg_error.

*Process all documents and determine all affected settlement schedules
  PERFORM determine_inconsistent_ses
    USING
      lt_dochd_asis[]
    CHANGING
      lt_seshd_asis[]
      lt_sesit_asis[].

*...message handling: start of document analysis
  PERFORM message_store
    USING 'I' '895' 'CACSBAS' text-019 '' '' ''.
  PERFORM message_chg_detlevel USING gc_ballevel_increase.

  PERFORM write_ses_to_log
    USING
      lt_seshd_asis[].

  PERFORM correct_ses_items
    USING
      lt_sesit_asis[]
    CHANGING
      lt_sesit_changed[].

  PERFORM message_chg_detlevel USING gc_ballevel_decrease.

  IF p_simu EQ false.

*...message handling: posting documents
    PERFORM message_store
      USING 'I' '895' 'CACSBAS' text-020 '' '' ''.

    PERFORM post_ses_items
      USING
        lt_sesit_changed[]
      CHANGING
        lb_flg_error.

    PERFORM message_log_save
      USING
        gd_log_handle.

    IF lb_flg_error EQ false.
      COMMIT WORK.
    ELSE.
      ROLLBACK WORK.
      MESSAGE e895(cacsbas) WITH text-021.
    ENDIF.

  ENDIF.

  PERFORM message_log_display
    USING
      gd_log_handle.

  INCLUDE YCRM01_rep_896955f01.
  INCLUDE YCRM01_rep_896955f02.
  INCLUDE YCRM01_rep_896955f03.
