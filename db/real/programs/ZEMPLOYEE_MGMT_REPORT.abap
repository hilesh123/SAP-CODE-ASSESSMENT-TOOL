REPORT ZEMPLOYEE_MGMT_REPORT.
TABLES: ZEMPLOYEE_MGMT.
TYPE-POOLS: SLIS.
SELECT-OPTIONS:
  S_DEPT FOR ZEMPLOYEE_MGMT-DEPARTMENT,
  S_SAL FOR ZEMPLOYEE_MGMT-SALARY.
DATA: LT_EMP TYPE TABLE OF ZEMPLOYEE_MGMT,
      LS_EMP TYPE ZEMPLOYEE_MGMT.
DATA: LT_FCAT TYPE SLIS_T_FIELDCAT_ALV,
      LS_FCAT TYPE SLIS_FIELDCAT_ALV.
START-OF-SELECTION.
PERFORM VALIDATE_INPUTS.
PERFORM FETCH_EMPLOYEES.
PERFORM DISPLAY_ALV.
FORM VALIDATE_INPUTS.
LOOP AT S_SAL.
    IF S_SAL-LOW < 0 OR S_SAL-HIGH < 0.
MESSAGE 'SALARY CANNOT BE NEGATIVE'
 TYPE 'E'.
ENDIF.
ENDLOOP.
ENDFORM.
FORM FETCH_EMPLOYEES.
SELECT *
 FROM ZEMPLOYEE_MGMT
 INTO TABLE @LT_EMP
 WHERE DEPARTMENT IN @S_DEPT
 AND SALARY IN @S_SAL.
ENDFORM.
FORM DISPLAY_ALV.
CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
 EXPORTING
   I_PROGRAM_NAME               = 'ZEMPLOYEE_MGMT_REPORT'
  I_INTERNAL_TABNAME           = 'LT_EMP'
 I_STRUCTURE_NAME             = ' ZEMPLOYEE_MGMT'
*   I_CLIENT_NEVER_DISPLAY       = 'X'
  I_INCLNAME                   = 'ZEMPLOYEE_MGMT_REPORT'
*   I_BYPASSING_BUFFER           =
*   I_BUFFER_ACTIVE              =
  CHANGING
    CT_FIELDCAT                  = LT_FCAT
* EXCEPTIONS
*   INCONSISTENT_INTERFACE       = 1
*   PROGRAM_ERROR                = 2
*   OTHERS                       = 3
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.
CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
 EXPORTING
*   I_INTERFACE_CHECK                 = ' '
*   I_BYPASSING_BUFFER                = ' '
*   I_BUFFER_ACTIVE                   = ' '
   I_CALLBACK_PROGRAM                = SY-REPID
*   I_CALLBACK_PF_STATUS_SET          = ' '
*   I_CALLBACK_USER_COMMAND           = ' '
*   I_CALLBACK_TOP_OF_PAGE            = ' '
*   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*   I_CALLBACK_HTML_END_OF_LIST       = ' '
  I_STRUCTURE_NAME                  = 'ZEMPLOYEE_MGMT'
*   I_BACKGROUND_ID                   = ' '
*   I_GRID_TITLE                      =
*   I_GRID_SETTINGS                   =
*   IS_LAYOUT                         =
   IT_FIELDCAT                       = LT_FCAT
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
    T_OUTTAB                          = LT_EMP
* EXCEPTIONS
*   PROGRAM_ERROR                     = 1
*   OTHERS                            = 2
          .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.
ENDFORM.
