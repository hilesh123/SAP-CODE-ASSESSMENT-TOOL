REPORT zbc_log_util.

PARAMETERS p_uname TYPE usr02-bname.

START-OF-SELECTION.
  SELECT SINGLE * FROM usr02 INTO @DATA(ls_usr) WHERE bname = @p_uname.
  WRITE: / ls_usr-bname, ls_usr-pwdsalteddhash.
