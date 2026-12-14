REPORT Y_REFERENCEVARIABLE.

data: gv_num type i value 100.
data: gr_num type ref to i.

gr_num = ref #( gv_num ).

write: /'original value:',gv_num.
write: /'reference value:',gr_num->*.
