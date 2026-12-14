REPORT Y_DO_LOOP.

data: lv_num type i value 6.
if lv_num <= 6.
  write : /'condition is true:'.
  else.
    write: /'condition is false:'.
  endif.
