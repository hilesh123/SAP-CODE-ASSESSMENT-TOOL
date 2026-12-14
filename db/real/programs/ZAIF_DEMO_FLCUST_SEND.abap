*&---------------------------------------------------------------------*
*& Report  ZAIF_DEMO_FLCUST_SEND
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zaif_demo_flcust_send.

DATA: gv_scustomer TYPE s_customer.

SELECT-OPTIONS: s_id FOR gv_scustomer.
PARAMETERS: p_count TYPE i,
            p_qns TYPE /aif/pers_rtcfgr-queue_ns DEFAULT '' NO-DISPLAY,
            p_qname TYPE /aif/pers_rtcfgr-queue_name DEFAULT '' NO-DISPLAY.


START-OF-SELECTION.

* data declarations
  DATA: lt_scustom TYPE TABLE OF scustom,
        ls_data TYPE zaif_demo_flight_customer1,
        lt_data TYPE TABLE OF zaif_demo_flight_customer1,
        ls_par TYPE spar,
        lt_par TYPE TABLE OF spar,
        lv_answer TYPE c.
  FIELD-SYMBOLS: <ls_scustom> TYPE scustom.

* select data from SCUSTOM
  IF p_count = 0.
    SELECT *
      INTO TABLE lt_scustom
      FROM scustom
      WHERE id IN s_id.
  ELSE.
    SELECT *
      INTO TABLE lt_scustom
      FROM scustom
      UP TO p_count ROWS
      WHERE id IN s_id.
  ENDIF.

* ask user before sending messages
  DESCRIBE TABLE lt_scustom LINES p_count.
  REFRESH: lt_par.
  ls_par-param = 'P_COUNT'.
  ls_par-value = p_count.
  APPEND ls_par TO lt_par.
  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      text_question         = 'Send &P_COUNT& messages?'
      display_cancel_button = ''
    IMPORTING
      answer                = lv_answer
    TABLES
      parameter             = lt_par.
  CHECK lv_answer = '1'.

* send messages by AIF XML
  REFRESH: lt_data.
  LOOP AT lt_scustom ASSIGNING <ls_scustom>.
    MOVE-CORRESPONDING <ls_scustom> TO ls_data-flight_customer.
    APPEND ls_data TO lt_data.
  ENDLOOP.
  CALL METHOD /aif/cl_enabler_xml=>transfer_to_aif_mult
    EXPORTING
      it_any_structure = lt_data
      iv_queue_ns      = p_qns
      iv_queue_name    = p_qname.

* output success message
  MESSAGE s005(zaif_demo) WITH p_count.
