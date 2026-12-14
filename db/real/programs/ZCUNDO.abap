report zcundo line-size 0 .

data: t_zc005 like zc005 occurs 0 with header line.


select * from zc005 into table t_zc005.
write:/ sy-dbcnt, 'entries'.
uline.
sort t_zc005 by type tabname zcaction.
loop at t_zc005.

  write: / t_zc005-type,
           t_zc005-counter,
           t_zc005-tabname,
           t_zc005-zcaction,
           t_zc005-length,
           t_zc005-content(t_zc005-length) color col_group.
endloop.

