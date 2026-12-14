
report zgh_l1.

*----------------------------------------------
* declaration
*----------------------------------------------

data: ok_code type sy-ucomm.

data: begin of name,
        nana(40) type c,
        vona(40) type c,
      end of name.

tables: pernr,
        t549q,
        t512t,
        m_premw.


infotypes: 0001,
           0002,
           0003.

data: rgdir like table of pc261 with header line,
      wa_rgdir like pc261,
      result_tab type hrpay99_tab_of_results,
      result type pay99_result,
      rt_header type line of hrpay99_rt,
      country like t001p-molga.

data:   it_lvc_t_fcat type LVC_T_FCAT,
        wa_lvc_s_fcat type lvc_s_fcat,
        wa_LVC_S_LAYO type LVC_S_LAYO,
        container_r type ref to cl_gui_custom_container,
        grid_r type ref to cl_gui_alv_grid,
        it_sort type LVC_T_SORT,
        wa_sort type lvc_s_sort.



types: begin of st_latxt,
         lgart like t512t-lgart,
         lgtxt like t512t-lgtxt,
         kztxt like t512t-kztxt,
       end of st_latxt.

data: wa_list type zgh_l1,
      it_list type table of zgh_l1,
      wa_latxt type st_latxt,
      it_latxt type sorted table of st_latxt with unique key lgart.

select-options: lga01 for t512t-lgart.

*----------------------------------------------
* start-of selection.
*----------------------------------------------
start-of-selection.

  select lgart lgtxt kztxt
    from t512t
    into corresponding fields of table it_latxt
    where    sprsl  = sy-langu and    molga  = '03'.

get pernr.

  rp_provide_from_last p0001 space pn-begda pn-endda.
  rp_provide_from_last p0002 space pn-begda pn-endda.
  read table p0003 index 1.
  if p0003-abrdt < pn-begda.
    reject.
  endif.

  call function 'CU_READ_RGDIR'
       EXPORTING
            persnr          = pernr-pernr
       IMPORTING
            molga           = country
       TABLES
            in_rgdir        = rgdir
       EXCEPTIONS
            no_record_found = 1
            others          = 2.
  case sy-subrc.
    when 1.
    when 2.
      write:/ 'Fehler beim Einlesen der RGDIR f r Pernr:', pernr-pernr,
           p0002-nachn(15), p0002-vorna(15).
      reject.
  endcase.

  loop at rgdir into wa_rgdir where srtza = 'A'
    and fpend <= pn-endda
    and fpend >= pn-begda.

    CALL FUNCTION 'PYXX_READ_PAYROLL_RESULT'
      EXPORTING
        CLUSTERID                          = 'RA'
        EMPLOYEENUMBER                     = pernr-pernr
        SEQUENCENUMBER                     = wa_rgdir-seqnr
*   READ_ONLY_BUFFER                   = ' '
        READ_ONLY_INTERNATIONAL            = 'X'
        CHECK_READ_AUTHORITY               = 'X'
*   FILTER_CUMULATIONS                 = 'X'
*   CLIENT                             =
* IMPORTING
*   VERSION_NUMBER_PAYVN               =
*   VERSION_NUMBER_PCL2                =
      CHANGING
        PAYROLL_RESULT                     = result
      EXCEPTIONS
       ILLEGAL_ISOCODE_OR_CLUSTERID       = 1
       ERROR_GENERATING_IMPORT            = 2
       IMPORT_MISMATCH_ERROR              = 3
       SUBPOOL_DIR_FULL                   = 4
       NO_READ_AUTHORITY                  = 5
       NO_RECORD_FOUND                    = 6
       VERSIONS_DO_NOT_MATCH              = 7
       OTHERS                             = 8
              .
    IF SY-SUBRC <> 0.
    ENDIF.


    wa_list-pernr = pernr-pernr.
    name-nana = p0002-nachn.
    name-vona = p0002-vorna.
    condense name.
    wa_list-name = name.
    wa_list-fpper = result-inter-versc-fpper.
    loop at result-inter-rt into rt_header where lgart in lga01.
      move-corresponding rt_header to wa_list.
      move: result-inter-versc-waers to wa_list-rte_curr,
            result-inter-versc-waers to wa_list-amt_curr.
      read table it_latxt with key lgart = wa_list-lgart
        into wa_latxt.
      move-corresponding wa_latxt to wa_list.
      append wa_list to it_list.
    endloop.

  endloop.            "result_tab



*----------------------------------------------
* end-of-selection
*----------------------------------------------
end-of-selection.

  sort it_list.
  call screen 100.

*  loop at it_list into wa_list.
*    write: / ,
*        wa_list-pernr,
*        wa_list-name,
*        wa_list-fpper,
*        wa_list-lgart,
*        wa_list-lgtxt,
*        wa_list-kztxt,
*        wa_list-betpe,
*        wa_list-anzhl,
*        wa_list-betrg.


* endloop.
*&---------------------------------------------------------------------
*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------
*
*       text
*----------------------------------------------------------------------
*
MODULE STATUS_0100 OUTPUT.
  SET PF-STATUS '01'.
  SET TITLEBAR '01'.

  clear ok_code.
  if container_r is initial.
    CREATE OBJECT CONTAINER_R
      EXPORTING
        CONTAINER_NAME              = 'ALV'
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

    clear wa_lvc_s_layo.
    wa_LVC_S_LAYO-CWIDTH_OPT = 'X'.


    clear it_sort[].
    clear wa_sort.

    wa_sort-spos = 1.
    wa_sort-fieldname = 'PERNR'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    wa_sort-subtot = ' '.
    append wa_sort to it_sort.
    clear wa_sort.

    wa_sort-spos = 2.
    wa_sort-fieldname = 'NAME'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    wa_sort-subtot = ' '.
    append wa_sort to it_sort.
    clear wa_sort.


    wa_sort-spos = 3.
    wa_sort-fieldname = 'FPPER'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    wa_sort-subtot = ' '.
    append wa_sort to it_sort.
    clear wa_sort.

    wa_sort-spos = 4.
    wa_sort-fieldname = 'LGART'.
    wa_sort-up = 'X'.
    wa_sort-down = ' '.
    wa_sort-subtot = ' '.
    append wa_sort to it_sort.
    clear wa_sort.



    clear it_LVC_t_FCAT[].
    clear wa_LVC_S_FCAT.


    CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
     EXPORTING
*   I_BUFFER_ACTIVE              =
       I_STRUCTURE_NAME             = 'zgh_l1'
*   I_CLIENT_NEVER_DISPLAY       = 'X'
*   I_BYPASSING_BUFFER           =
      CHANGING
        CT_FIELDCAT                  = it_lvc_t_fcat
* EXCEPTIONS
*   INCONSISTENT_INTERFACE       = 1
*   PROGRAM_ERROR                = 2
*   OTHERS                       = 3
              .
    IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    read table it_lvc_t_fcat index 1 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-key = 'X'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 1.

    read table it_lvc_t_fcat index 2 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-coltext = 'Name'.
    wa_lvc_s_fcat-key = 'X'.
    wa_lvc_s_fcat-seltext = 'Name'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 2.

    read table it_lvc_t_fcat index 3 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-emphasize = 'C210'.
    wa_lvc_s_fcat-coltext = 'Periode'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 3.

    read table it_lvc_t_fcat index 4 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-no_merging = 'X'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 4.


    read table it_lvc_t_fcat index 6 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-no_out = 'X'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 6.

    read table it_lvc_t_fcat index 7 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-cfieldname = 'RTE_CURR'.
    wa_lvc_s_fcat-no_zero = 'X'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 7.

    read table it_lvc_t_fcat index 8 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-no_out = 'X'.
    wa_lvc_s_fcat-seltext = 'W hr. Betrag/Einh'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 8.

    read table it_lvc_t_fcat index 9 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-no_zero = 'X'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 9.


    read table it_lvc_t_fcat index 10 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-emphasize = 'C410'.
    wa_lvc_s_fcat-cfieldname = 'AMT_CURR'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 10.

    read table it_lvc_t_fcat index 11 into wa_lvc_s_fcat.
    wa_lvc_s_fcat-no_out = 'X'.
    wa_lvc_s_fcat-seltext = 'W hr. Betrag'.
    modify it_lvc_t_fcat from wa_lvc_s_fcat index 11.


    CALL METHOD GRID_R->SET_TABLE_FOR_FIRST_DISPLAY
      EXPORTING
*    I_BYPASSING_BUFFER            =
*    I_BUFFER_ACTIVE               =
*    I_CONSISTENCY_CHECK           =
        I_STRUCTURE_NAME              = 'ZGH_L1'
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
        IT_OUTTAB                     = it_list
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


ENDMODULE.                 " STATUS_0100  OUTPUT

*---------------------------------------------------------------------*
*       MODULE USER_COMMAND_0100 INPUT                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
MODULE USER_COMMAND_0100 INPUT.
  case ok_code.
    when 'BACK'.
      leave screen.
    when 'CANCEL'.
      exit.
  endcase.
ENDMODULE.
