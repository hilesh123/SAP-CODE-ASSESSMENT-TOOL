REPORT YY_DOCTYPE_TEXT .

parameters: Dokart type toav0-ar_object.

Tables: toasp.

Data: i_toasp type table of toasp.
Data: wa_toasp type toasp.
Data: i_ar_object type toav0-ar_object.
Data: i_objecttext  type toasp-objecttext.

select * from toasp into table i_toasp where language = sy-langu.

loop at i_toasp into wa_toasp.
  if i_ar_object = wa_toasp-ar_object.
    i_objecttext = wa_toasp-objecttext.
  endif.
endloop.

write: / i_objecttext.
