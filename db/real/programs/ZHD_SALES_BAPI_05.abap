REPORT zhd_sales_bapi_05.


PARAMETERS: pa_kunnr TYPE kna1-kunnr.

DATA: gv_kunnr TYPE bapi1007-customer,
      gv_vkorg TYPE bapiorders-sales_org.

DATA: wa_return  TYPE TABLE OF bapireturn,
      it_sorders TYPE TABLE OF bapiorders,
      it_creturn type TABLE OF bapireturn.

SELECT SINGLE kunnr FROM kna1 INTO gv_kunnr WHERE kunnr EQ pa_kunnr.

IF gv_kunnr IS NOT INITIAL.
  SELECT SINGLE vkorg FROM vbak INTO gv_vkorg WHERE kunnr = gv_kunnr.
ENDIF.


CALL FUNCTION 'BAPI_SALESORDER_GETLIST'
  EXPORTING
    customer_number    = gv_kunnr
    sales_organization = gv_vkorg
*   MATERIAL           =
*   DOCUMENT_DATE      =
*   DOCUMENT_DATE_TO   =
*   PURCHASE_ORDER     =
*   TRANSACTION_GROUP  = 0
*   PURCHASE_ORDER_NUMBER       =
*   MATERIAL_EVG       =
  IMPORTING
   return             = wa_return
  TABLES
    sales_orders       = it_sorders
*   EXTENSIONIN        =
*   EXTENSIONEX        =

.
DATA: it_fcat TYPE TABLE OF slis_fieldcat_alv.
IF it_sorders[] IS NOT INITIAL.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name   = sy-repid
*     I_INTERNAL_TABNAME           =
      i_structure_name = 'BAPIORDERS'
*     I_CLIENT_NEVER_DISPLAY       = 'X'
*     I_INCLNAME       =
*     I_BYPASSING_BUFFER           =
*     I_BUFFER_ACTIVE  =
    CHANGING
      ct_fieldcat      = it_fcat
* EXCEPTIONS
*     INCONSISTENT_INTERFACE       = 1
*     PROGRAM_ERROR    = 2
*     OTHERS           = 3
    .
  IF sy-subrc EQ 0.
    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
*       I_INTERFACE_CHECK                 = ' '
*       I_BYPASSING_BUFFER                = ' '
*       I_BUFFER_ACTIVE                   = ' '
*       I_CALLBACK_PROGRAM                = ' '
*       I_CALLBACK_PF_STATUS_SET          = ' '
*       I_CALLBACK_USER_COMMAND           = ' '
*       I_CALLBACK_TOP_OF_PAGE            = ' '
*       I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*       I_CALLBACK_HTML_END_OF_LIST       = ' '
*       I_STRUCTURE_NAME                  =
*       I_BACKGROUND_ID                   = ' '
*       I_GRID_TITLE                      =
*       I_GRID_SETTINGS                   =
*       IS_LAYOUT   =
        it_fieldcat = it_fcat
*       IT_EXCLUDING                      =
*       IT_SPECIAL_GROUPS                 =
*       IT_SORT     =
*       IT_FILTER   =
*       IS_SEL_HIDE =
*       I_DEFAULT   = 'X'
*       I_SAVE      = ' '
*       IS_VARIANT  =
*       IT_EVENTS   =
*       IT_EVENT_EXIT                     =
*       IS_PRINT    =
*       IS_REPREP_ID                      =
*       I_SCREEN_START_COLUMN             = 0
*       I_SCREEN_START_LINE               = 0
*       I_SCREEN_END_COLUMN               = 0
*       I_SCREEN_END_LINE                 = 0
*       I_HTML_HEIGHT_TOP                 = 0
*       I_HTML_HEIGHT_END                 = 0
*       IT_ALV_GRAPHICS                   =
*       IT_HYPERLINK                      =
*       IT_ADD_FIELDCAT                   =
*       IT_EXCEPT_QINFO                   =
*       IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*       E_EXIT_CAUSED_BY_CALLER           =
*       ES_EXIT_CAUSED_BY_USER            =
      TABLES
        t_outtab    = it_sorders
* EXCEPTIONS
*       PROGRAM_ERROR                     = 1
*       OTHERS      = 2
      .
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.

  ENDIF.


ENDIF.
