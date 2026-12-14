REPORT ZCJ_PRHI_REPAIR .

tables:    prhi.
parameter: test default 'X' as checkbox.

data: del_prhi like prhi occurs 0 with header line.

data: n_of_false_entries type p,
      s_posnr(9)         type c,
      s_psphi(9)         type c,
      s_up(9)            type c,
      s_down(9)          type c,
      s_left(9)          type c,
      s_right(9)         type c,
      s_prhi(60)         type c.

select * from prhi
       into corresponding fields of table del_prhi
       where posnr like '999999%'.

if del_prhi[] is initial.
  write: / 'No PRHI entry with POSNR 999999*'.
  exit.
else.
  describe table del_prhi lines n_of_false_entries.
  write: / 'Number of false entries:', n_of_false_entries.
  write: /.
  write: / 'POSNR    PSPHI    UP       DOWN     LEFT     RIGHT'.
  write: /.
  loop at del_prhi.
    s_posnr = del_prhi-posnr.
    s_psphi = del_prhi-psphi.
    s_up    = del_prhi-up.
    s_down  = del_prhi-down.
    s_left  = del_prhi-left.
    s_right = del_prhi-right.
    concatenate s_posnr s_psphi s_up s_down s_left s_right into s_prhi.
    write: / s_prhi.
  endloop.
* not test run -> delete found entries
  if test is initial.
    delete prhi from table del_prhi.
    write: /.
    write: / 'Number of deleted entries:', sy-dbcnt.
  endif.
endif.

