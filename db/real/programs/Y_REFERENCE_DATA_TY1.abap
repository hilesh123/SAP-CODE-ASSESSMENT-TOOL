REPORT Y_REFERENCE_DATA_TY1.


data: lr_num type ref to i.

create data lr_num.

assign lr_num->* to field-symbol(<lv_num>).

<lv_num> = 200.

write: /'value store via_reference:',<lv_num>.
