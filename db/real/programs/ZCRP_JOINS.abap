REPORT ZCRP_JOINS.


TYPES : BEGIN OF TY_FINAL,   "ty is a  local structure .
          "vbak is a header data .
          VBELN TYPE VBAK-VBELN,
          AUART TYPE AUART,
          VKORG TYPE VKORG,
          VBTYP TYPE VBTYP,
          NETWR TYPE NETWR,
          WAERK TYPE WAERK,
          VTWEG TYPE VTWEG,
          ERDAT TYPE ERDAT,


*vbap is a item table data .
          POSNR TYPE POSNR_VF,
          MATNR TYPE MATNR,
          MATWA TYPE MATWA,
          VRKME TYPE VRKME,
        END OF TY_FINAL.

DATA: IT_FINAL TYPE STANDARD TABLE OF TY_FINAL,
      WA_FINAL TYPE TY_FINAL.

DATA : LV_VBELN TYPE VBELN_VF,VAR TYPE VBELN.
SELECT-OPTIONS : S_VBELN FOR LV_VBELN.



** alv grid display
*CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
*  EXPORTING
**   I_INTERFACE_CHECK                 = ' '
**   I_BYPASSING_BUFFER                = ' '
**   I_BUFFER_ACTIVE                   = ' '
**   I_CALLBACK_PROGRAM                = ' '
**   I_CALLBACK_PF_STATUS_SET          = ' '
**   I_CALLBACK_USER_COMMAND           = ' '
**   I_CALLBACK_TOP_OF_PAGE            = ' '
**   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
**   I_CALLBACK_HTML_END_OF_LIST       = ' '
*  I_STRUCTURE_NAME                  = 'vbak'
**   I_BACKGROUND_ID                   = ' '
**   I_GRID_TITLE                      =
**   I_GRID_SETTINGS                   =
**   IS_LAYOUT                         =
**   IT_FIELDCAT                       =
**   IT_EXCLUDING                      =
**   IT_SPECIAL_GROUPS                 =
**   IT_SORT =
**   IT_FILTER                         =
**   IS_SEL_HIDE                       =
**   I_DEFAULT                         = 'X'
**   I_SAVE  = ' '
**   IS_VARIANT                        =
**   IT_EVENTS                         =
**   IT_EVENT_EXIT                     =
**   IS_PRINT                          =
**   IS_REPREP_ID                      =
**   I_SCREEN_START_COLUMN             = 0
**   I_SCREEN_START_LINE               = 0
**   I_SCREEN_END_COLUMN               = 0
**   I_SCREEN_END_LINE                 = 0
**   I_HTML_HEIGHT_TOP                 = 0
**   I_HTML_HEIGHT_END                 = 0
**   IT_ALV_GRAPHICS                   =
**   IT_HYPERLINK                      =
**   IT_ADD_FIELDCAT                   =
**   IT_EXCEPT_QINFO                   =
**   IR_SALV_FULLSCREEN_ADAPTER        =
** IMPORTING
**   E_EXIT_CAUSED_BY_CALLER           =
**   ES_EXIT_CAUSED_BY_USER            =
*  TABLES
*    T_outtab                          = it_vbak.
** EXCEPTIONS
**   PROGRAM_ERROR                     = 1
**   OTHERS                            = 2
*.
*IF SY-SUBRC <> 0.
** Implement suitable error handling here
*ENDIF.




SELECT * FROM Vbap into table @data(it_vbap) up to 10 rows.

                  CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
                  EXPORTING
*                     I_INTERFACE_CHECK              = ' '
*                     I_BYPASSING_BUFFER             =
*                     I_BUFFER_ACTIVE                = ' '
*                     I_CALLBACK_PROGRAM             = ' '
*                     I_CALLBACK_PF_STATUS_SET       = ' '
*                     I_CALLBACK_USER_COMMAND        = ' '
                  I_STRUCTURE_NAME                   = 'vbap'
*                     IS_LAYOUT                      =
*                     IT_FIELDCAT                    =
*                     IT_EXCLUDING                   =
*                     IT_SPECIAL_GROUPS              =
*                     IT_SORT                        =
*                     IT_FILTER                      =
*                     IS_SEL_HIDE                    =
*                     I_DEFAULT                      = 'X'
*                     I_SAVE                         = ' '
*                     IS_VARIANT                     =
*                     IT_EVENTS                      =
*                     IT_EVENT_EXIT                  =
*                     IS_PRINT                       =
*                     IS_REPREP_ID                   =
*                     I_SCREEN_START_COLUMN          = 0
*                     I_SCREEN_START_LINE            = 0
*                     I_SCREEN_END_COLUMN            = 0
*                     I_SCREEN_END_LINE              = 0
*                     IR_SALV_LIST_ADAPTER           =
*                     IT_EXCEPT_QINFO                =
*                     I_SUPPRESS_EMPTY_DATA          = ABAP_FALSE
*                   IMPORTING
*                     E_EXIT_CAUSED_BY_CALLER        =
*                     ES_EXIT_CAUSED_BY_USER         =
                    TABLES
                      T_OUTTAB                       = it_vbap.
*                   EXCEPTIONS
*                     PROGRAM_ERROR                  = 1
*                     OTHERS                         = 2
                            .
                  IF SY-SUBRC <> 0.
* Implement suitable error handling here
                  ENDIF.
*alv list display











*loop at it_vbak into data(wa_vbak).
*write:/ wa_vbak-vbeln, wa_vbak-erdat.
**endloop.


*SELECT
*VBAK~VBELN
*VBAK~AUART
*VBAK~VKORG
*vbak~vbtyp
*vbak~netwr
*vbak~waerk
*vbak~vtweg
*
*VBAP~POSNR
*VBAP~MATNR
*VBAP~MATWA
*VBAP~VRKME
**
**FROM VBAK inner join vbap              "changing here
**ON VBAK~VBELN = VBAP~VBELN
**INTO TABLE IT_FINAL
**WHERE VBAK~VBELN IN S_VBELN.
*
*FROM VBAK left outer join vbap
*ON VBAK~VBELN = VBAP~VBELN
*INTO TABLE IT_FINAL
*WHERE VBAK~VBELN IN S_VBELN.

*data it_vbak type standard table of vbak.

*SELECT SINGLE VBELN,AUART,VKORG FROM VBAK WHERE VBELN in @s_vbeln into @data(it_vbak1).
" we using inline declartions put in (,) field to field and declaring the data use @data .


*SELECT VBELN,
*       ERDAT,
*       BNDDT,
*       SPART,
*       VKBUR,
*       GUEEN
*FROM VBAK
*INTO TABLE @DATA(IT_VBAK)
*WHERE VBELN IN @s_vbeln.
*
*
*IF SY-SUBRC EQ 0.
*
*  SELECT VBELN,
*         POSNR,
*         MATWA,
*         UMZIZ,
*         ABDAT
*  FROM VBAP
*  INTO TABLE @DATA(IT_VBAP)
*  FOR ALL ENTRIES IN @it_vbak
*  WHERE vbeln = @it_vbak-vbeln.
*endif.
*
*loop at it_vbak into data(wa_vbak).      " for all enteries .
*wa_final-vbeln = wa_vbak-vbeln.
*wa_final-erdat = wa_vbak-erdat.
*
*loop at it_vbap into data(wa_vbap) where vbeln = wa_vbak-vbeln.
*wa_final-vbeln = wa_vbap-vbeln.
*wa_final-vbeln = wa_vbap-posnr.
*
*
*append wa_final to it_final.
*clear: wa_vbap , wa_final.
*
*endloop .
*endloop.


*  DATA LV_COUNT TYPE I.
*  DESCRIBE TABLE IT_FINAL LINES LV_COUNT.
*
*  ULINE.
*  WRITE: / 'No of records' COLOR 4, LV_COUNT.
*  ULINE.


"LOOP AT IT_FINAL INTO WA_FINAL.
"    WRITE: / WA_FINAL-VBELN,
"             WA_FINAL-POSNR,
"             WA_FINAL-AUART,
"             WA_FINAL-VKORG,
"             wa_final-vbtyp,
"             wa_final-netwr,
"             wa_final-vtweg,


"             WA_FINAL-MATNR,
"             wa_final-matwa,
"             WA_FINAL-VRKME.
"  ENDLOOP.

*ELSE.
*  MESSAGE 'No records found' TYPE 'I'.
*ENDIF.
