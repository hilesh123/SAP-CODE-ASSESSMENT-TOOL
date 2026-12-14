*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YTEL05_UPDATE_VAR
*
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

report  YTEL05_update_var   .

include cacs_globdef.

data: lwa_var_cas like YTEL05_b_var_cas.


select * from YTEL05_b_var_cas into lwa_var_cas
                               where status_work = ' ' or
                                     status_version = ' '.
  if lwa_var_cas-status_work is initial.
    lwa_var_cas-status_work = statuswork_unknown.
  endif.

  if lwa_var_cas-status_version is initial.
    lwa_var_cas-status_version = statusvers_unknown.
  endif.

  update YTEL05_b_var_cas from lwa_var_cas.

endselect.


message i140(cacsib_bdti).
