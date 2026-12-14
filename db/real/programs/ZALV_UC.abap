REPORT ZALV_UC.
Type-pools slis.
Tables vbak.
Select-options s_vbeln for vbak-vbeln.
Data v type vbap-vbeln.
TYPES: BEGIN OF TY_VBAK,
       VBELN TYPE VBAK-VBELN,
       AUDAT TYPE VBAK-AUDAT,
       KUNNR TYPE VBAK-KUNNR,
       BUKRS_VF TYPE VBAK-BUKRS_VF,
       END OF TY_VBAK.
DATA: WA_VBAK TYPE TY_VBAK,
      IT_VBAK TYPE TABLE OF TY_VBAK.
DATA: IT_VBAP TYPE TABLE OF VBAP,
      WA_VBAP LIKE LINE OF IT_VBAP.
* Filling the data internal table.
Select vbeln audat kunnr bukrs_vf from vbak into table it_vbak where
vbeln in s_vbeln.
* Declare the field catalog
Data: it_fcat type slis_t_fieldcat_alv,
  Wa_fcat like line of it_fcat.
* Filling the field catalog.
WA_FCAT-FIELDNAME  =  'VBELN'.
WA_FCAT-COL_POS    =  '1'.
WA_FCAT-SELTEXT_M  =  'SALES DOC'.
APPEND WA_FCAT TO IT_FCAT.
CLEAR WA_FCAT.
WA_FCAT-FIELDNAME  =  'AUDAT'.
WA_FCAT-COL_POS    =  '2'.
WA_FCAT-SELTEXT_M  =  'DOC DATE'.
APPEND WA_FCAT TO IT_FCAT.
CLEAR WA_FCAT.
WA_FCAT-FIELDNAME  =  'KUNNR'.
WA_FCAT-COL_POS    =  '3'.
WA_FCAT-SELTEXT_M  =  'CUST NO'.
APPEND WA_FCAT TO IT_FCAT.
CLEAR WA_FCAT.
WA_FCAT-FIELDNAME  =  'BUKRS_VF'.
WA_FCAT-COL_POS    =  '4'.
WA_FCAT-SELTEXT_M  =  'COCD'.
APPEND WA_FCAT TO IT_FCAT.
CLEAR WA_FCAT.
* Declare the event IT.
Data: it_event type slis_t_event,
  wa_event like line of it_event.
* Filling the event IT.
wa_event-name = 'USER_COMMAND'.
wa_event-form = 'UC'.
* Perform UC using sy-ucomm slis_selfield
Append wa_event to it_event.
* Display output
CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
 EXPORTING
*   I_INTERFACE_CHECK              = ' '
*   I_BYPASSING_BUFFER             =
*   I_BUFFER_ACTIVE                = ' '
   I_CALLBACK_PROGRAM             = sy-cprog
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
    T_OUTTAB                       = it_vbak.
* EXCEPTIONS
*   PROGRAM_ERROR                  = 1
*   OTHERS                         = 2
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.

form UC using A like sy-ucomm B type slis_selfield.
  if B-fieldname = 'vbeln'.
  V = B-value.
CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    INPUT         = V
 IMPORTING
   OUTPUT        = V.


read table it_vbak into wa_vbak index b-tabindex.
select * from vbap into table it_vbap where vbeln = wa_vbak-vbeln.
CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
 EXPORTING
*   I_INTERFACE_CHECK              = ' '
*   I_BYPASSING_BUFFER             =
*   I_BUFFER_ACTIVE                = ' '
*   I_CALLBACK_PROGRAM             = ' '
*   I_CALLBACK_PF_STATUS_SET       = ' '
*   I_CALLBACK_USER_COMMAND        = ' '
   I_STRUCTURE_NAME               = ' VBAP'
*   IS_LAYOUT                      =
*   IT_FIELDCAT                    =
*   IT_EXCLUDING                   =
*   IT_SPECIAL_GROUPS              =
*   IT_SORT                        =
*   IT_FILTER                      =
*   IS_SEL_HIDE                    =
*   I_DEFAULT                      = 'X'
*   I_SAVE                         = ' '
*   IS_VARIANT                     =
*   IT_EVENTS                      =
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
    T_OUTTAB                       = it_vbap.
* EXCEPTIONS
*   PROGRAM_ERROR                  = 1
*   OTHERS                         = 2
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.

endif.
endform.          .
