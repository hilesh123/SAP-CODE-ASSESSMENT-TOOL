REPORT ZALV_EVENTS.
tables t001.
data v type t001-bukrs.
select-OPTIONS: s_bukrs for t001-bukrs.
types: begin of ty_final,
       bukrs type t001-bukrs,
       butxt type t001-butxt,
       kunnr type knb1-kunnr,
       end of ty_final.
data: it_final type table of ty_final,
      wa_final type ty_final.

data: it_fcat type SLIS_T_FIELDCAT_ALV,
      wa_fcat like line of it_fcat.
data: it_event type SLIS_T_EVENT,
      wa_event like line of it_event.

at selection-screen.
select single bukrs from t001 into v where bukrs in s_bukrs.
if sy-subrc <> 0.
   message e001(zmessage1) with 'enter valid number'.
endif.
SELECT t001~bukrs t001~butxt knb1~kunnr into table it_final from t001 inner join knb1 on t001~bukrs = knb1~bukrs where t001~bukrs in s_bukrs.
  WA_FCAT-FIELDNAME = 'BUKRS'.
  WA_FCAT-COL_POS  =  '1'.
  WA_FCAT-SELTEXT_M  =  'COCD'.
  APPEND WA_FCAT TO IT_FCAT.
  CLEAR WA_FCAT.
  WA_FCAT-FIELDNAME  =  'BUTXT'.
  WA_FCAT-COL_POS  =  '2'.
  WA_FCAT-SELTEXT_M  =  'COMPANY NAME'.
  APPEND WA_FCAT TO IT_FCAT.
  CLEAR WA_FCAT.
  WA_FCAT-FIELDNAME  =  'KUNNR'.
  WA_FCAT-COL_POS  =  '3'.
  WA_FCAT-SELTEXT_M  =  'CUSTOMER'.
  APPEND WA_FCAT TO IT_FCAT.
  CLEAR WA_FCAT.

wa_event-name = 'TOP_OF_PAGE'.
wa_event-form = 'top'.

* append wa to it is called perfoming the sub-routine.

append wa_event to it_event.
CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
 EXPORTING
*   I_INTERFACE_CHECK              = ' '
*   I_BYPASSING_BUFFER             =
*   I_BUFFER_ACTIVE                = ' '
   I_CALLBACK_PROGRAM            = 'sy-cprog'
*   I_CALLBACK_PF_STATUS_SET       = ' '
*   I_CALLBACK_USER_COMMAND        = ' '
*   I_STRUCTURE_NAME               =
*   IS_LAYOUT                      =
   IT_FIELDCAT                    = it_fcat
*   IT_EXCLUDING                   =
*   IT_SPECIAL_GROUPS              =
*   IT_SORT                        =
*   IT_FILTER                      =
*   IS_SEL_HIDE                    =
*   I_DEFAULT                      = 'X'
*   I_SAVE                         = ' '
*   IS_VARIANT                     =
   IT_EVENTS                      = it_event
*   IT_EVENT_EXIT                  =
*   IS_PRINT                       =
*   IS_REPREP_ID                   =
*   I_SCREEN_START_COLUMN          = 0
*   I_SCREEN_START_LINE            = 0
*   I_SCREEN_END_COLUMN            = 0
*   I_SCREEN_END_LINE              = 0
*   IR_SALV_LIST_ADAPTER           =
*   IT_EXCEPT_QINFO                =
*   I_SUPPRESS_EMPTY_DATA          = ABAP_FALSE
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER        =
*   ES_EXIT_CAUSED_BY_USER         =
  TABLES
    T_OUTTAB                       = it_final
* EXCEPTIONS
*   PROGRAM_ERROR                  = 1
*   OTHERS                         = 2
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.

form top.
write:/' SAP ABAP'.
write:/ 'these are customer under company'.
endform.
