REPORT Y_REFERENCE_DATATYPE.

data:lr_num type ref to i.

create data lr_num.

assign lr_num->* to field-symbol(<lv_num>).

<lv_num> = 100.

write:/'value stored via referencea;',<lv_num>.
