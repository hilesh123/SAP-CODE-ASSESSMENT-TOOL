REPORT ZEVENTS1 line-count 10(1) no STANDARD PAGE HEADING.
tables:t001.
selection-screen begin of block b1 with frame title text-001.
select-options: s_bukrs for t001-bukrs.
parameters:p_dis as checkbox default 'X',
           p_nondis as checkbox.
selection-screen end of block b1.

types: begin of ty_t001,
       bukrs type t001-bukrs,
       butxt type t001-butxt,
       ort01 type t001-ort01,
       end of ty_t001.

data: it_t001 type table of ty_t001,
      wa_t001 type ty_t001.

start-of-SELECTION.
select bukrs butxt ort01 from t001 into table it_t001 where bukrs in s_bukrs.

end-of-selection.

if p_dis = 'X'.
   loop at it_t001 into wa_t001.
    write:/ wa_t001-bukrs, wa_t001-butxt, wa_t001-ort01.
   endloop.
else.
   MESSAGE i000(zmessage1) with 'select the display checkbox'.
endif.
do 12 times.
write:/ 'testing the footer'.
enddo.
TOP-OF-PAGE.
  write:/'events are using' color 5.
end-of-page.
  write:'all events are used'.
