REPORT ZCLASSICAL2 no standard page heading
line-count 49(4) line-size 140.
tables: mara,marc.
types: begin of ty_code,
      matnr type mara-matnr,
      mandt type mara-mandt,
      matkl type mara-matkl,
     pstat type marc-pstat,
      werks type marc-werks,
      mtart type mara-mtart,
end of ty_code.
data: wa_code type ty_code,
     it_code type table of ty_code.
 select-options: so_matnr for mara-matnr,
                so_werks for marc-werks,
               so_mtart for mara-mtart.
initialization.

so_matnr-low = '100'.
append so_matnr.
so_mtart = 'fert'.

 at selection-screen on so_werks.
select single * from marc where werks = so_werks-low.
if sy-subrc is not initial.
write:/ 'the plant is not found'.
endif.

start-of-selection.
select mara~matnr mara~mandt mara~matkl marc~pstat
marc~werks mara~mtart

from mara inner join marc on mara~matnr = marc~matnr into table it_code
where mara~matnr in so_matnr and
      marc~werks in so_werks and
mara~mtart in so_mtart.
if sy-subrc is not initial.
write:/ 'detaills not found'.
endif.

end-of-selection.
loop at it_code into wa_code.
write:/ sy-uline(140).
write:/1 sy-vline,wa_code-matnr,23 sy-vline,wa_code-mandt,46 sy-vline,wa_code-matkl,69
sy-vline,wa_code-pstat,92 sy-vline,wa_code-werks,115  sy-vline,wa_code-mtart ,140 sy-vline.
write:/ sy-uline(140).
endloop.
top-of-page.
write:/ 'material details'.
write:/ sy-uline(140).
write:/1 sy-vline,'material number',23 sy-vline,'client',46 sy-vline,'material group',69
sy-vline,'maintaince',92 sy-vline,'plant',115 sy-vline,'material type',140 sy-vline.
write:/ sy-uline(140).
end-of-page.
skip.
write:/ 'pageno#',sy-pagno.
