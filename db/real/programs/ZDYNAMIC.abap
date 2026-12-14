REPORT ZDYNAMIC.
tables:vbak,mara,kna1,t001w.
selection-screen begin of block b1 with frame title text-001.
select-options:so_vbeln for vbak-vbeln,
                so_erdat for vbak-erdat.
selection-screen skip.
parameters:r_mat radiobutton group rad1 user-command uc default 'X',
           r_werks radiobutton group rad1,
           r_cur radiobutton group rad1.
selection-screen end of block b1.

selection-screen begin of block b2 with frame title text-002.
select-options:so_matnr for mara-matnr modif id mat obligatory,
so_mtart for mara-mtart modif id mat.
selection-screen end of block b2.
selection-screen skip.

selection-screen begin of block b3 with frame title text-003.
select-options:so_werks for t001w-werks modif id wer,
               so_land1 for t001w-land1 modif id wer.
selection-screen end of block b3.

selection-screen skip.
selection-screen begin of block b4 with frame title text-004.
select-options:so_kunnr for kna1-kunnr modif id cus,
               so_regio for kna1-kunnr modif id cus.
selection-screen end of block b4.
at selection-screen output.
loop at screen.
if r_mat is not initial.
if screen-group1 = 'wer' or
   screen-group1 = 'cus'.
screen-invisible = 1.
screen-input = 0.
modify screen.
clear screen.
endif.
if screen-name = 'so_matnr-high'.
screen-required = 1.
modify screen.
clear screen.
endif.
elseif r_werks is not initial.
if screen-group1 = 'mat' or
   screen-group1 = 'cus'.
screen-invisible = 1.
screen-input = 0.
modify screen.
clear screen.
endif.

elseif r_cur is not initial.
if screen-group1 = 'mat' or
   screen-group1 = 'wer'.
screen-invisible = 1.
screen-input = 0.
modify screen.
clear screen.
endif.
endif.
endloop.
