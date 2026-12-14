*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Modulpool         YCRM01_CASES_COMPARER
**&
*
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


**** data definitions and selection screen *****************************
include YCRM01_cases_comparertop                .                      "




*At Selection-screen *************************************************

at selection-screen on value-request for s_group-low.
  perform get_groups using   s_group-low.

at selection-screen on value-request for s_group-high.
  perform get_groups using   s_group-high.

at selection-screen on value-request for s_rule.
  perform get_rule using   s_rule.




*getting the time stamp according to user selection

initialization.
  move text-005 to tickall.

at selection-screen.
  case sy-ucomm.
    when 'TICK'.
      if aon eq 1.
        dochd = 'X'. val = 'X'. rem = 'X'.
        settle = 'X'. docdt = 'X'. par = 'X'.
        inv = 'X'. rel = 'X'. act = 'X'. obj = 'X'.
        move text-005 to tickall. aon = 0.
      else.
        clear: dochd, val, rem, settle, docdt, par, inv,rel,act,obj.
        move text-004 to tickall. aon = 1.
      endif.
  endcase.


**** program logic *****************************************************
* read cases from group definitions

start-of-selection.
*****************
  perform get_cases.

end-of-selection.
*****************

*turn log on
  perform record_start changing lv_handle.

* do the compare for each read case
  loop at it_case.

*getting the header message for each case
    perform record_mssg using it_case-case_id
                              it_case-import_year
                              it_case-case_vers
                              gc_space.

    call function 'CACS_LOG_DETLEVEL_CHG'
      EXPORTING
        i_changelevel = '+'.


    call function 'YCRM01_CASE_COMPARE'
      EXPORTING
        i_case                      = it_case
        i_use_new_time              = time_stamp
        i_dochd                     = dochd
        i_val                       = val
        i_rem                       = rem
        i_docdt                     = docdt
        i_settle                    = settle
        i_par                       = par
        i_inv                       = inv
        i_rel                       = rel
        i_act                       = act
        i_obj                       = obj
        i_rule                      = s_rule
      CHANGING
        c_log_handle                = lv_handle
      EXCEPTIONS
        no_comparison_of_documents  = 1               "SN894167
        invalid_commission_case     = 2
        others                      = 3.
    if sy-subrc <> 0.
      perform exception_message_send.
    endif.

    call function 'CACS_LOG_DETLEVEL_CHG'
      EXPORTING
        i_changelevel = '-'.

  endloop.

* Turn the log off
  perform record_end.

*Display the log
  perform display_log using lv_handle.


**** subroutine definitions ********************************************

  include YCRM01_cases_comparerf01.

  include YCRM01_cases_comparerf02.

  include YCRM01_cases_comparerf03.

  include YCRM01_cases_comparerf04.

  include YCRM01_cases_comparerf05.

  include YCRM01_cases_comparerf06.

  include YCRM01_cases_comparerf07.

  INCLUDE YCRM01_CASES_COMPARERF08.
