*********************************************************************
*                                                                   *
*      This file has been generated. Never change it manually!      *
*                                                                   *
*********************************************************************

*&---------------------------------------------------------------------*
*& Report  YCRM01_UPDATE_VAR
*
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

report  YCRM01_update_var   .

include cacs_globdef.

data: lwa_var_cas like YCRM01_b_var_cas.


select * from YCRM01_b_var_cas into lwa_var_cas
                               where status_work = ' ' or
                                     status_version = ' '.
  if lwa_var_cas-status_work is initial.
    lwa_var_cas-status_work = statuswork_unknown.
  endif.

  if lwa_var_cas-status_version is initial.
    lwa_var_cas-status_version = statusvers_unknown.
  endif.

  update YCRM01_b_var_cas from lwa_var_cas.

endselect.


message i140(cacsib_bdti).
