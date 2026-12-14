REPORT ZAC690_TVARV .

*&---------------------------------------------------------------------*
*& Report  Z_SCHULZV_SCMA_01                                           *
*&                                                                     *
*&---------------------------------------------------------------------*
*& Implementation of report in a flow definition of the schedule       *
*& manager                                                             *
*&---------------------------------------------------------------------*
                 .

* data declaration
  tables: bapi0002_4.

  data: gd_aplstat    like smmain-aplstat.
  data: gd_dummy(20)  type c        value 'ABCDEFGHIJKL'.
  data: gd_handle     type balloghndl.

*  data: gs_appl       like schedman_customer.
  data: gs_appl       like schedman_specific_coom.
  data: gs_detail     like schedman_detail_user.
  data: gs_key        like schedman_key.
  data: gs_message    like schedman_message.
  data: gs_scma_event like scma_event.
  data: gs_witem      like scma_witem.

  data: gt_selkrit    like SCHEDMAN_SELKRIT occurs 0 with header line.

  constants: appl_co(2)             value 'CO'.
  constants: appl_cust(8)           value 'CUSTOMER'.
  constants: c_status_aborted       value 'A'.
  constants: c_status_error         value '4'.
  constants: c_status_ok            value '0'.
  constants: c_status_undefined     value '2'.
  constants: yes                    value 'X'.

  include schedman_events.

*  data: p_gjahr1(4) type c value '2000'.
*  data: p_gjahr(4) type c value '2000'.
*  select-options: selkrit for p_gjahr1.
*  loop at selkrit.
*    p_gjahr = selkrit-low.
*  endloop.
  parameters: p_gjahr(4) type c default '2000'.
  parameters: p_perio(3) type c default '007'.
* parameters: p_test(1)  type c.
  parameters: p_werks(4) type c default '1000'.

  Include RKASMAWF.

*  at selection-screen on p_gjahr.
*    message e001(pep).

*----------------------------------------------------------------------*

* open connection to schedman monitor
  perform moni_init.

* generate messages and results
  perform messages.

* close connection to schedman monitor
  perform moni_close.

*----------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Form  messages
*&---------------------------------------------------------------------*
*       generation of messages and results
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM messages.

  data: ls_balhdri like balhdri.
  data: lt_balmi   like balmi   occurs 0 with header line.
  data: lt_balnri  like balnri  occurs 0 with header line.

*if 1 = 2.                                   "does not work temporarily
* open connection to application log
*{   INSERT         TE3K901607                                        1
   ls_balhdri-SUBOBJECT = 'FIGL_F120'.
*}   INSERT
   ls_balhdri-object = 'FIGL'.
*  ls_balhdri-object = 'FIAA'.
  CALL FUNCTION 'APPL_LOG_WRITE_HEADER'
    EXPORTING
      HEADER                    = ls_balhdri
*     LOG_HANDLE                =
    IMPORTING
*     UPDATE_OR_INSERT          =
      E_LOG_HANDLE              = gd_handle
*   EXCEPTIONS
*     OBJECT_NOT_FOUND          = 1
*     SUBOBJECT_NOT_FOUND       = 2
*     ERROR                     = 3
*     OTHERS                    = 4
         .
  IF SY-SUBRC <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*           WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

* build internal table with messages
  clear lt_balmi.
  lt_balmi-msgty = 'A'.
* lt_balmi-msgty = 'E'.
* lt_balmi-msgty = 'I'.
* lt_balmi-msgty = 'S'.
* lt_balmi-msgty = 'W'.
* lt_balmi-msgty = 'X'.
  lt_balmi-msgid = 'PEP'.
  lt_balmi-msgno = '200'.
  append lt_balmi.

  clear lt_balmi.
* lt_balmi-msgty = 'A'.
  lt_balmi-msgty = 'E'.
* lt_balmi-msgty = 'I'.
* lt_balmi-msgty = 'S'.
* lt_balmi-msgty = 'W'.
* lt_balmi-msgty = 'X'.
  lt_balmi-msgid = 'PEP'.
  lt_balmi-msgno = '201'.
  append lt_balmi.

  clear lt_balmi.
* lt_balmi-msgty = 'A'.
* lt_balmi-msgty = 'E'.
  lt_balmi-msgty = 'I'.
* lt_balmi-msgty = 'S'.
* lt_balmi-msgty = 'W'.
* lt_balmi-msgty = 'X'.
  lt_balmi-msgid = 'PEP'.
  lt_balmi-msgno = '202'.
  append lt_balmi.

  clear lt_balmi.
* lt_balmi-msgty = 'A'.
* lt_balmi-msgty = 'E'.
* lt_balmi-msgty = 'I'.
  lt_balmi-msgty = 'S'.
* lt_balmi-msgty = 'W'.
* lt_balmi-msgty = 'X'.
  lt_balmi-msgid = 'PEP'.
  lt_balmi-msgno = '203'.
  append lt_balmi.

  clear lt_balmi.
* lt_balmi-msgty = 'A'.
* lt_balmi-msgty = 'E'.
* lt_balmi-msgty = 'I'.
* lt_balmi-msgty = 'S'.
  lt_balmi-msgty = 'W'.
* lt_balmi-msgty = 'X'.
  lt_balmi-msgid = 'PEP'.
  lt_balmi-msgno = '204'.
  append lt_balmi.

  clear lt_balmi.
* lt_balmi-msgty = 'A'.
* lt_balmi-msgty = 'E'.
* lt_balmi-msgty = 'I'.
* lt_balmi-msgty = 'S'.
* lt_balmi-msgty = 'W'.
*  lt_balmi-msgty = 'X'.
*  lt_balmi-msgid = 'PEP'.
*  lt_balmi-msgno = '205'.
*  append lt_balmi.


*add messages to application log
  CALL FUNCTION 'APPL_LOG_WRITE_MESSAGES'
    EXPORTING
      OBJECT                    = ls_balhdri-object
*     SUBOBJECT                 = ' '
      LOG_HANDLE                = gd_handle
*     UPDATE_OR_INSERT          = 'U'
    TABLES
      MESSAGES                  = lt_balmi
*   EXCEPTIONS
*     OBJECT_NOT_FOUND          = 1
*     SUBOBJECT_NOT_FOUND       = 2
*     OTHERS                    = 3
          .
  IF SY-SUBRC <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*           WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

* make application log persistent
  CALL FUNCTION 'APPL_LOG_WRITE_DB'
    EXPORTING
*     OBJECT                      = ' '
*     SUBOBJECT                   = ' '
      LOG_HANDLE                  = gd_handle
*     UPDATE_TASK                 = ' '
    TABLES
      OBJECT_WITH_LOGNUMBER       = lt_balnri
*   EXCEPTIONS
*     OBJECT_NOT_FOUND            = 1
*     SUBOBJECT_NOT_FOUND         = 2
*     INTERNAL_ERROR              = 3
*     OTHERS                      = 4
          .
  IF SY-SUBRC <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*           WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

*endif.
*write results to spool
  write: / 'GJAHR:', p_gjahr,
         / 'PERIO:', p_perio,
         / 'WERK:', p_werks.

ENDFORM.                    " messages

*&---------------------------------------------------------------------*
*&      Form  moni_close
*&---------------------------------------------------------------------*
*       close connection to schedman monitor
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM moni_close.

* application status
  gd_aplstat = c_status_ok.
* gd_aplstat = c_status_undefined.
* gd_aplstat = c_status_error.
* gd_aplstat = c_status_aborted.

* producing delay
  wait up to 5 seconds.

* If the report ended with error -> stop whole workflow. Otherwise
* start the next job
  if gd_aplstat = '4' or gd_aplstat = 'A'.
    gs_scma_event-wf_event = cs_wf_events-error.
  else.
    gs_scma_event-wf_event = cs_wf_events-finished.
  endif.

* the variables wf_witem and wf_okey
* are from include RKASMAWF and are filled AUTOMATICALLY
* fill them into strcuture ls_scma_event
  gs_scma_event-WF_WITEM = wf_witem.
  gs_scma_event-WF_OKEY  = wf_okey.

* take messages for application log
  gs_message-log_handle = gd_handle.

  CALL FUNCTION 'KPEP_MONI_CLOSE_RECORD'
       EXPORTING
            LS_KEY        = gs_key
            LS_MESSAGE    = gs_message
            LD_OBJECTS    = 27
*           LS_EXT        =
*           LS_RL         =
            LS_SCMA_EVENT = gs_scma_event
*      TABLES
*         LT_SPOOL      =
       CHANGING
            ld_aplstat    = gd_aplstat
       EXCEPTIONS
            NO_ID_GIVEN   = 1
            OTHERS        = 2.

  commit work.

ENDFORM.                    " moni_close

*&---------------------------------------------------------------------*
*&      Form  moni_init
*&---------------------------------------------------------------------*
*       open connection to schedman monitor
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM moni_init.


* set paramaters and select-options
  perform parameters_set.

  clear gs_detail.
*  gs_detail-application = appl_cust.
  gs_detail-repid = sy-repid.
*  gs_appl-customer_field = gd_dummy.
  gs_witem-wf_witem = wf_witem.
  gs_witem-wf_wlist = wf_wlist.

  CALL FUNCTION 'KPEP_MONI_INIT_RECORD'
    EXPORTING
      LS_DETAIL               = gs_detail
      LS_WITEM                = gs_witem
*      LS_APPL                 = gs_appl
*     LD_WORKLIST_FLAG        = ' '
*     LD_DELAYED_UPDATE       = ' '
*     LD_SEND_MESSAGE         = 'X'
    IMPORTING
      LS_KEY                  = gs_key
*     WILL_BE_SAVED           =
    TABLES
      LT_SELKRIT              = gt_selkrit
      LT_PARAM                = gt_selkrit
          .

  commit work.

ENDFORM.                    " moni_init

*&---------------------------------------------------------------------*
*&      Form  parameters_set
*&---------------------------------------------------------------------*
*       build table with parameters and select-options
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM parameters_set.

  gt_selkrit-structure = 'BAPI0002_4'.
  gt_selkrit-field = 'FISCAL_YEAR'.
  gt_selkrit-entry = 1.
  gt_selkrit-optio = 'EQ'.
  gt_selkrit-low   = p_gjahr.
  gt_selkrit-type  = 'C'.
  append gt_selkrit.

  gt_selkrit-structure = 'BAPI0002_4'.
  gt_selkrit-field = 'FISCAL_PERIOD'.
  gt_selkrit-entry = 2.
  gt_selkrit-optio = 'EQ'.
  gt_selkrit-low   = p_perio.
  gt_selkrit-type  = 'C'.
  append gt_selkrit.

  gt_selkrit-structure = 'CCSS'.
  gt_selkrit-field = 'WERKS'.
  gt_selkrit-entry = 3.
  gt_selkrit-optio = 'EQ'.
  gt_selkrit-low   = p_werks.
  gt_selkrit-type  = 'C'.
  append gt_selkrit.


ENDFORM.                    " parameters_set
