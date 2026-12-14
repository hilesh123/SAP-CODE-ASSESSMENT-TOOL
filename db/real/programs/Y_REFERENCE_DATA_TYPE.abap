REPORT Y_REFERENCE_DATA_TYPE.

data: gv_num type i value 200,
      gr_num type ref to i.

start-of-selection.
get reference of gv_num into gr_num.
write: /'original value:',gv_num.
write: /'reference value:',gr_num->*.
gr_num->* = 300.
write: /'update value:',gv_num.
