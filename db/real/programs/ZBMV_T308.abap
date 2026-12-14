*&---------------------------------------------------------------------*
*& Report  ZBMV_T308                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZBMV_T308.
parameter: noupdate type c default 'X'.
tables: T308.
write : / 'T308 Before change:'.
select * from T308 where lgnum eq '089' and betyp eq 'C'.
  write / T308.
endselect.
if noupdate eq ' ' and T308-feldl ne 'LVVOR-VORID'.
  move 'LVVOR-VORID' to T308-feldl.
  modify T308.
endif.
if noupdate ne 'X'.
  write : / 'T308 after change:'.
  select * from T308 where lgnum eq '089' and betyp eq 'C'.
    write / T308.
  endselect.
else.
  write : / ' no update done.'.
endif.
