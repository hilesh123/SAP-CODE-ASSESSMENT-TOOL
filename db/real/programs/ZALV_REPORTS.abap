REPORT ZALV_REPORTS.
type-pools slis.
tables ekko.
select-options s_ebeln for ekko-ebeln.

types: begin of ty_ekko,
       ebeln type ekko-ebeln,
       bedat type ekko-bedat,
       lifnr type ekko-lifnr,
       end of ty_ekko.

data: it_ekko type table of ty_ekko.
select ebeln bedat lifnr from ekko into table it_ekko
       where ebeln in s_ebeln.

data: it_fcat type slis_t_fieldcat_alv,
      wa_fcat type slis_fieldcat_alv.

wa_fcat-fieldname = 'ebeln'.
wa_fcat-col_pos = '1'.
wa_fcat-seltext_m = 'pur.doc'.
wa_fcat-emphasize = 'c310'.
append wa_fcat to it_fcat.
clear wa_fcat.

wa_fcat-fieldname = 'bedat'.
wa_fcat-col_pos = '2'.
wa_fcat-seltext_m = 'doc.dt'.
wa_fcat-edit = 'X'.
append wa_fcat to it_fcat.
clear wa_fcat.

wa_fcat-fieldname = 'lifnr'.
wa_fcat-col_pos = '3'.
wa_fcat-seltext_m = 'vendor'.
wa_fcat-hotspot = 'X'.
append wa_fcat to it_fcat.
clear wa_fcat.

CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
 EXPORTING
*   I_INTERFACE_CHECK                 = ' '
*   I_BYPASSING_BUFFER                = ' '
*   I_BUFFER_ACTIVE                   = ' '
*I_CALLBACK_PROGRAM                = 'sy-repid'
*   I_CALLBACK_PF_STATUS_SET          = ' '
*   I_CALLBACK_USER_COMMAND           = ' '
*   I_CALLBACK_TOP_OF_PAGE            = ' '
*   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*   I_CALLBACK_HTML_END_OF_LIST       = ' '
*I_STRUCTURE_NAME                  = ekko
*   I_BACKGROUND_ID                   = ' '
*   I_GRID_TITLE                      =
*   I_GRID_SETTINGS                   =
*   IS_LAYOUT                         =
IT_FIELDCAT                       = it_fcat
*   IT_EXCLUDING                      =
*   IT_SPECIAL_GROUPS                 =
*   IT_SORT                           =
*   IT_FILTER                         =
*   IS_SEL_HIDE                       =
*   I_DEFAULT                         = 'X'
*   I_SAVE                            = ' '
*   IS_VARIANT                        =
*   IT_EVENTS                         =
*   IT_EVENT_EXIT                     =
*   IS_PRINT                          =
*   IS_REPREP_ID                      =
*   I_SCREEN_START_COLUMN             = 0
*   I_SCREEN_START_LINE               = 0
*   I_SCREEN_END_COLUMN               = 0
*   I_SCREEN_END_LINE                 = 0
*   I_HTML_HEIGHT_TOP                 = 0
*   I_HTML_HEIGHT_END                 = 0
*   IT_ALV_GRAPHICS                   =
*   IT_HYPERLINK                      =
*   IT_ADD_FIELDCAT                   =
*   IT_EXCEPT_QINFO                   =
*   IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER           =
*   ES_EXIT_CAUSED_BY_USER            =
  TABLES
    T_OUTTAB                          = it_ekko.
* EXCEPTIONS
*   PROGRAM_ERROR                     = 1
*   OTHERS                            = 2
          .
IF SY-SUBRC <> 0.
write:/ 'Data not found'.
ENDIF.
