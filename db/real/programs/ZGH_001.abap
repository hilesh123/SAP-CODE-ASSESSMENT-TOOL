
REPORT  ZGH_001                       .
*
*-- DEKLARATION --
*
TABLES: PERNR.
INFOTYPES: 0002,
           0008,
           0001.                       "Personal Data
SELECT-OPTIONS: pa_konfe FOR P0002-konfe.

data:   it_persname type zgh_t_persname,
        wa_persname type zgh_persname,
        ok_code like sy-ucomm,
        it_sort type LVC_T_SORT,
        wa_sort type lvc_s_sort,
        it_lvc_t_fcat type LVC_T_FCAT,
        wa_lvc_s_fcat type lvc_s_fcat,
        wa_LVC_S_LAYO type LVC_S_LAYO,
        container_r type ref to cl_gui_custom_container,
        grid_r type ref to cl_gui_alv_grid.


*
*-- HAUPTPROGRAMM --
*
start-of-selection.
  clear it_persname[].

GET PERNR.
  PROVIDE * FROM P0001 * from P0002  * from P0008
    BETWEEN PN-BEGDA AND PN-ENDDA.
    CHECK pa_konfe.
    move-corresponding p0002 to wa_persname.
    move-corresponding p0001 to wa_persname.
    concatenate p0002-nachn p0002-vorna
      into wa_persname-name separated by ' '.
    move p0008-bsgrd to wa_persname-headcount.
    divide wa_persname-headcount by 100.
    append wa_persname to it_persname.
  ENDPROVIDE.


end-of-selection.

  call screen 100.

*
*-- MODULE --
*
MODULE fill_100 OUTPUT.
  set pf-status '001'.
  set titlebar '001'.

  clear ok_code.
  if container_r is initial.
    CREATE OBJECT CONTAINER_R
      EXPORTING
        CONTAINER_NAME              = 'GRID_PNR'
      EXCEPTIONS
        CNTL_ERROR                  = 1
        CNTL_SYSTEM_ERROR           = 2
        CREATE_ERROR                = 3
        LIFETIME_ERROR              = 4
        LIFETIME_DYNPRO_DYNPRO_LINK = 5
        others                      = 6
        .
    IF SY-SUBRC <> 0.
    ENDIF.

    CREATE OBJECT GRID_R
      EXPORTING
        I_PARENT          = container_r
      EXCEPTIONS
        ERROR_CNTL_CREATE = 1
        ERROR_CNTL_INIT   = 2
        ERROR_CNTL_LINK   = 3
        ERROR_DP_CREATE   = 4
        others            = 5
        .
    IF SY-SUBRC <> 0.
    ENDIF.

    wa_LVC_S_LAYO-CWIDTH_OPT = 'X'.


    clear it_sort[].
    clear wa_sort.

    wa_sort-spos = 1.
    wa_sort-fieldname = 'BUKRS'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    wa_sort-subtot = 'X'.
    append wa_sort to it_sort.
    clear wa_sort.

    wa_sort-spos = 1.
    wa_sort-fieldname = 'WERKS'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    wa_sort-subtot = 'X'.
    append wa_sort to it_sort.
    clear wa_sort.

    wa_sort-spos = 1.
    wa_sort-fieldname = 'BTRTL'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    wa_sort-subtot = 'X'.
    append wa_sort to it_sort.
    clear wa_sort.

    wa_sort-spos = 1.
    wa_sort-fieldname = 'PERNR'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    append wa_sort to it_sort.
    clear wa_sort.

    clear it_LVC_t_FCAT[].
    clear wa_LVC_S_FCAT.

    wa_LVC_S_FCAT-col_pos = 3.
    wa_LVC_S_FCAT-coltext = 'Identit t'.
    wa_LVC_S_FCAT-ref_field = 'PERNR'.
    append wa_LVC_S_FCAT to it_LVC_t_FCAT.
    clear wa_LVC_S_FCAT.

    CALL METHOD GRID_R->SET_TABLE_FOR_FIRST_DISPLAY
      EXPORTING
*    I_BYPASSING_BUFFER            =
*    I_BUFFER_ACTIVE               =
*    I_CONSISTENCY_CHECK           =
        I_STRUCTURE_NAME              = 'ZGH_PERSNAME'
*    IS_VARIANT                    =
*    I_SAVE                        =
*    I_DEFAULT                     = 'X'
        IS_LAYOUT                     = wa_LVC_S_LAYO
*    IS_PRINT                      =
*    IT_SPECIAL_GROUPS             =
*    IT_TOOLBAR_EXCLUDING          =
*    IT_HYPERLINK                  =
*    IT_ALV_GRAPHICS               =
      CHANGING
        IT_OUTTAB                     = it_persname
        IT_FIELDCATALOG               = it_LVC_T_FCAT
        IT_SORT                       = it_sort
*    IT_FILTER                     =
      EXCEPTIONS
        INVALID_PARAMETER_COMBINATION = 1
        PROGRAM_ERROR                 = 2
        TOO_MANY_LINES                = 3
        others                        = 4
            .
    IF SY-SUBRC <> 0.
    ENDIF.



    CALL METHOD GRID_R->REFRESH_TABLE_DISPLAY
*  EXPORTING
*    IS_STABLE      =
*    I_SOFT_REFRESH =
*  EXCEPTIONS
*    FINISHED       = 1
*    others         = 2
            .
    IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.


  endif.
ENDMODULE.

*-------------------------------------------------------------------
*       MODULE USER_COMMAND_0100 INPUT
*
*-------------------------------------------------------------------
*       ........
*
*-------------------------------------------------------------------
MODULE USER_COMMAND_0100 INPUT.

  case ok_code.
    when 'CANCEL'.
      leave screen .
  endcase.

ENDMODULE.
