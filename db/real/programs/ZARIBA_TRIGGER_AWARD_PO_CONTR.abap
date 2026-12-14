*&---------------------------------------------------------------------*
*& Report  ZARIBA_TRIGGER_AWARD_PO_CONTR
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZARIBA_TRIGGER_AWARD_PO_CONTR.
PARAMETERS: p_doc_id TYPE string LOWER CASE DEFAULT 'Doc1733951'.

DATA: lo_proxy TYPE REF TO zarbco_si_ob_sync_award,
      lo_sys TYPE REF TO cx_ai_system_fault,
      lo_appl TYPE REF TO cx_ai_application_fault,
      ls_output  TYPE zarbmt_award_req,
      ls_input TYPE zarbmt_bapi_po_request,
      ls_item TYPE zarbdt_award_req_item,
      ls_ppurchaseorder LIKE  bapimepoheader-po_number,
      ls_pheader  LIKE  bapimepoheader,
      ls_ppoexpimpheader  LIKE  bapieikp,
      ls_poheader TYPE bapimepoheader,
      ls_poheaderx TYPE bapimepoheaderx,
      ls_poitem TYPE bapimepoitem,
      ls_poitemx TYPE bapimepoitemx,
      ls_con_header TYPE  bapimeoutheader,
      ls_con_headerx  TYPE  bapimeoutheaderx,
      lt_con_item TYPE TABLE OF   bapimeoutitem,
      lt_con_itemx  TYPE TABLE OF  bapimeoutitemx,
            ls_con_item TYPE   bapimeoutitem,
      ls_con_itemx  TYPE  bapimeoutitemx,
      lt_poitem TYPE TABLE OF bapimepoitem,
      lt_poitemx TYPE TABLE OF bapimepoitemx,
      ls_sched  TYPE bapimeposchedule,
      ls_schedx TYPE bapimeposchedulx,
      lt_sched  TYPE TABLE OF bapimeposchedule,
      lt_schedx TYPE TABLE OF bapimeposchedulx,
      lt_return TYPE  bapiret2_t.
FIELD-SYMBOLS: <fs_poitem> TYPE zarbbapimepoitem,
               <fs_poitemx> TYPE zarbbapimepoitemx,
               <fs_sched> TYPE zarbbapimeposchedule,
               <fs_schedx> TYPE zarbbapimeposchedulx,
               <fs_return> TYPE bapiret2.

CREATE OBJECT lo_proxy.

ls_item-rfx_internal_id = p_doc_id.

APPEND ls_item TO ls_output-mt_award_req-request-item.

TRY.
    CALL METHOD lo_proxy->si_ob_sync_award
      EXPORTING
        output = ls_output
      IMPORTING
        input  = ls_input.
  CATCH cx_ai_system_fault INTO lo_sys.
  CATCH cx_ai_application_fault INTO lo_appl.
ENDTRY.

IF ls_input-mt_bapi_po_request-order_type = 'PO'.
  MOVE-CORRESPONDING ls_input-mt_bapi_po_request-poheader TO ls_poheader.

  MOVE-CORRESPONDING ls_input-mt_bapi_po_request-poheaderx TO ls_poheaderx.
  LOOP AT ls_input-mt_bapi_po_request-poitem-item ASSIGNING <fs_poitem>.
    CLEAR ls_poitem.
    MOVE-CORRESPONDING <fs_poitem> TO ls_poitem.
    APPEND ls_poitem TO lt_poitem.
  ENDLOOP.

  LOOP AT ls_input-mt_bapi_po_request-poitemx-item ASSIGNING <fs_poitemx>.
    CLEAR ls_poitemx.
    MOVE-CORRESPONDING <fs_poitemx> TO ls_poitemx.
    APPEND ls_poitemx TO lt_poitemx.
  ENDLOOP.

  LOOP AT ls_input-mt_bapi_po_request-poschedule-item ASSIGNING <fs_sched>.
    CLEAR ls_sched.
    MOVE-CORRESPONDING <fs_sched> TO ls_sched.
    CONCATENATE <fs_sched>-delivery_date+0(4)  <fs_sched>-delivery_date+5(2)  <fs_sched>-delivery_date+8(2)  INTO ls_sched-delivery_date.
    APPEND ls_sched TO lt_sched.
  ENDLOOP.

  LOOP AT ls_input-mt_bapi_po_request-poschedulex-item ASSIGNING <fs_schedx>.
    CLEAR ls_schedx.
    MOVE-CORRESPONDING <fs_schedx> TO ls_schedx.
    APPEND ls_schedx TO lt_schedx.
  ENDLOOP.


  CALL FUNCTION 'BAPI_PO_CREATE1'
    EXPORTING
      poheader          = ls_poheader
      poheaderx         = ls_poheaderx
    IMPORTING
      exppurchaseorder  = ls_ppurchaseorder
      expheader         = ls_pheader
      exppoexpimpheader = ls_ppoexpimpheader
    TABLES
      return            = lt_return
      poitem            = lt_poitem
      poitemx           = lt_poitemx
      poschedule        = lt_sched
      poschedulex       = lt_schedx.


  CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
    EXPORTING
      wait = abap_true.

ELSEIF ls_input-mt_bapi_po_request-order_type = 'CTR'.

  MOVE-CORRESPONDING ls_input-mt_bapi_po_request-poheader TO ls_con_header.
  MOVE-CORRESPONDING ls_input-mt_bapi_po_request-poheaderx TO ls_con_headerx.

  LOOP AT ls_input-mt_bapi_po_request-poitem-item ASSIGNING <fs_poitem>.
    CLEAR ls_con_item.
    MOVE-CORRESPONDING <fs_poitem> TO ls_con_item.
    ls_con_item-item_no = <fs_poitem>-po_item.
    ls_con_item-target_qty = <fs_poitem>-quantity.
    APPEND ls_con_item TO lt_con_item.
  ENDLOOP.

  LOOP AT ls_input-mt_bapi_po_request-poitemx-item ASSIGNING <fs_poitemx>.
    CLEAR ls_con_itemx.
    MOVE-CORRESPONDING <fs_poitemx> TO ls_con_itemx.
    APPEND ls_con_itemx TO lt_con_itemx.
  ENDLOOP.

  CALL FUNCTION 'BAPI_CONTRACT_CREATE'
    EXPORTING
      header  = ls_con_header
      headerx = ls_con_headerx
    TABLES
      return  = lt_return
      item    = lt_con_item
      itemx   = lt_con_itemx.

  CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
    EXPORTING
      wait = abap_true.
ENDIF.

LOOP AT lt_return ASSIGNING <fs_return>.
  WRITE: / <fs_return>-type, <fs_return>-message, <fs_return>-message_v1, <fs_return>-message_v2, <fs_return>-message_v3, <fs_return>-message_v4.
ENDLOOP.
