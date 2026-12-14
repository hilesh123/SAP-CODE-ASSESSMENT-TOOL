report zgh_l1.

*----------------------------------------------
* declaration
*----------------------------------------------

data: ok_code type sy-ucomm.
data: myreport like sy-repid.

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

data: wa_list type zgh_l3,
      it_list type table of zgh_l3,
      wa_latxt type st_latxt,
      it_latxt type sorted table of st_latxt with unique key lgart.

select-options: lga01 for t512t-lgart.
parameter:      dis_var LIKE DISVARIANT-VARIANT.

*----------------------------------------------
* start-of selection.
*----------------------------------------------
start-of-selection.

  myreport = sy-repid.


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
    wa_list-fuper = result-inter-versc-fpper.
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

  CALL FUNCTION 'HR_ALV_LIST_DISPLAY'
    EXPORTING
      DATA_STRUCTURE              = 'zgh_l2'
      CURRENT_REPORT              = myreport
      LIST_TITLE                  = 'Abrechnungsergebnisse'
*   LIST_TITLE2                 =
*   GUI_STATUS                  = ' '
      VARIANT                     = dis_var
*   HR_DISPLAY_ERROR_LIST       = ' '
*   HR_DISPLAY_ERROR_NR         = ' '
*   HR_DISPLAY_STAT_LIST        = ' '
*   CALLBACK_END_OF_LIST        = ' '
*   CALLBACK_BUTTON1            = ' '
*   TEXT_BUTTON1                = ' '
*   CALLBACK_BUTTON2            = ' '
*   TEXT_BUTTON2                = ' '
*   CALLBACK_USER_COMMAND       = ' '
*   MARK_FIELDNAME              = ' '
*   STATUS_FIELDNAME            = ' '
*   SAPSCRIPT_FORM              =
*   SAPSCRIPT_PRINTER           =
*   SAPSCRIPT_COUNT             = '00'
*   SAPSCRIPT_PAGEFEED          =
    TABLES
      DATA_TAB                    = it_list
* EXCEPTIONS
*   PROGRAM_ERROR               = 1
*   OTHERS                      = 2
            .
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR dis_var.
  myreport = sy-repid.

  CALL FUNCTION 'HR_F4_FOR_ALV_VARIANT'
       EXPORTING
            CURRENT_REPORT = myreport
       IMPORTING
            VARIANT        = dis_var.
