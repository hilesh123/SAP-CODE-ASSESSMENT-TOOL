REPORT ZDS400_RUNTIME_ANALYSIS .

data: gt_dd02l like dd02l occurs 0 with header line.
data: gt_dd03l like dd03l occurs 0 with header line.
* Aim : -> Where is the time lost(ABAP/DB?)
*       -> estimate rest of runtime
*       -> how long does a loop last

data: choice(1).
parameter: mt_carlo radiobutton group one.
parameter: db_probl radiobutton group one.
parameter: ab_probl radiobutton group one.
parameter: slowdown radiobutton group one.

parameter: amount type i default 100.


data: nr_objects type i.
tables: dd02l,dd02t,dd03l,dd09l, t000, t001.

if mt_carlo = 'X'.
  amount = amount * 10.
  do amount times.
    perform 10_percent.
    perform 90_percent.
  enddo.
else.
* 1 -> Time lost on DB
* 2 -> time lost in ABAP
* 3 -> Program is getting slower
  if db_probl = 'X'.
    choice = 1.
  endif.
  if ab_probl = 'X'.
    choice = 2.
  endif.
  if slowdown = 'X'.
    choice = 3.
  endif.

  get time. write: / 'Start Initialisierung ',sy-uzeit.
  perform form_init.
  get time. write: / 'Start Loop            ',sy-uzeit.
  perform form_loop.
  get time. write: / 'Start Endverarbeitung ',sy-uzeit.
  perform form_ende.
  get time. write: / 'Programmende          ',sy-uzeit.
endif.

form 10_percent.
  do 100000 times.
  enddo.
endform.

form 90_percent.
  do 900000 times.
  enddo.
endform.

form form_init.

select * from dd02l into table gt_dd02l up to amount rows.

endform.

form form_loop.
data: l_calc type i.

describe table gt_dd02l lines nr_objects.
if sy-batch = 'X'.
  MESSAGE I398(00) WITH  'Amount of objects found ' nr_objects.
*   & & & &
else.
  get time.
  write: / sy-uzeit, 'Amount of objects found ', nr_objects.
endif.
if nr_objects > 50.
  nr_objects = nr_objects / 20.
endif.
 loop at gt_dd02l.
   l_calc = sy-tabix mod nr_objects.
   if l_calc = 0.
    if sy-batch = 'X'.
      MESSAGE I398(00) WITH  'Amount of objects processed ' sy-tabix.
*   & & & &
     get time.
     write: / sy-uzeit, 'Amount of objects processed ', sy-tabix.
    endif.

   endif.
   perform object_begin using gt_dd02l-tabname.
   perform db_lesen using gt_dd02l-tabname.
   perform abap_verarbeitung.
   if sy-batch = 'X'.
*    just for demo: show batch joblog immediately
     commit work.
   endif.
 endloop.
  if sy-batch = 'X'.
    MESSAGE I398(00) WITH  'All objects processed '.
*   & & & &
    get time.
    write: / sy-uzeit, 'All objects processed '.
  endif.
endform.



form form_ende.
* write: / 'Jetzt ist ALV dran'.
endform.

form object_begin using tabname like dd02l-tabname.

 call function 'RFC_PING' destination 'NONE'.
  select * from dd02l
   where tabname = tabname
   and   as4local = 'A'
   and   as4vers  = '000'.
 endselect.
 if sy-subrc = 0.
  select * from dd02t
   where tabname = dd02l-tabname
   and   ddlanguage = sy-langu
   and   as4local = 'A'
   and   as4vers  = '000'.
 endselect.
  select * from dd09l
   where tabname = dd02l-tabname
   and   as4local = 'A'
   and   as4vers  = '000'.
 endselect.
 endif.

endform.


form db_lesen using tabname like dd02l-tabname.

data: begin of lt_tabname occurs 0,
         tabname like dd02l-tabname,
      end of lt_tabname.
case choice.

when 1.
* forget to fill objtab
   select tabname from dd03l
   into corresponding fields of gt_dd03l
   for all entries in lt_tabname
      where tabname = lt_tabname-tabname and
            as4local = 'A' and
            as4vers  = '000'.
   endselect.


when others.
  lt_tabname-tabname = tabname. append lt_tabname.
   select tabname from dd03l
   into corresponding fields of gt_dd03l
   for all entries in lt_tabname
      where tabname = lt_tabname-tabname and
            as4local = 'A' and
            as4vers  = '000'.
   endselect.
endcase.

endform.

form abap_verarbeitung.
 perform sub_nothing.
 perform sub1.
endform.

form sub1.
  perform sub_nothing.
  perform sub2.
endform.

form sub2.
data: tmp type i.
statics: begin of itab occurs 0,
            line(200),
         end of itab.

*further reduction by buffer trace
select single * from t000.
case choice.
 when 1.
     refresh itab.
     tmp = 10.
 when 2.
     refresh itab.
     tmp = 200000.
 when 3.
     tmp = 10000.

endcase.

  do tmp times.
    append itab.
 enddo.
 do 5 times.
 loop at itab.
   perform sub_nothing.
 endloop.
 enddo.
*furhter reduction by buffer trace
 select single * from t001 where bukrs = '0001'.
endform.

form sub_nothing.
endform.
