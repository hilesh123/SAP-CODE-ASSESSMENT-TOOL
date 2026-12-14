REPORT ZDS400_TOOLS_DB .

data:
  lt_dd02l   like dd02l  occurs 0,
  lt_dd03l   like dd03l  occurs 0,
  lv_dd02l   like dd02l.


data:
  no_rec     type i,
  start      type i,
  stop       type i,
  diff       type i.


perform test1.
perform test2.
perform test3.
perform test4.
perform test5.
perform test6.
perform test7.
perform test8.
perform test9.


*-----------------------------------------------------------------------
*  test1:   select single
*-----------------------------------------------------------------------
form test1.

  get run time field start.
  select single * from dd02l
         into lv_dd02l
         where tabname  = 'TSTC'
         and   as4local = 'A'
         and   as4vers  = '0000'.
  get run time field stop.
  diff = stop - start.
  if not ( lv_dd02l is initial ).
    no_rec = 1.
  endif.

  write: / ' Time for index unique scan:', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
* test2: index range scan
*-----------------------------------------------------------------------
form test2.

  get run time field start.
  select * from dd02l
         into table lt_dd02l
         where tabname  like 'TS%'
         and   as4local = 'A'
         and   as4vers  = '0000'.
  get run time field stop.
  diff = stop - start.
  describe table lt_dd02l lines no_rec.

  write: / ' Time for index range scan :', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
* test3: full table scan
*-----------------------------------------------------------------------
form test3.
  get run time field start.
  select * from dd02l
         into table lt_dd02l
         where tabname  <> 'A*'
         and   as4local =  'A'
         and   as4vers  =  '0000'.
  get run time field stop.
  diff = stop - start.
  describe table lt_dd02l lines no_rec.

  write: / ' Time for full table scan  :', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
* test4: index full scan
*-----------------------------------------------------------------------
form test4.

  get run time field start.
  select tabname as4local as4vers from dd02l
         into table lt_dd02l
         where tabname  like '%A%'
         and   as4local =    'A'
         and   as4vers  =    '0000'
         order by primary key.
  get run time field stop.
  diff = stop - start.
  describe table lt_dd02l lines no_rec.

  write: / ' Time for index full scan  :', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
*  test5: up to 10 rows
*-----------------------------------------------------------------------
form test5.

  get run time field start.
  select *
         into table lt_dd02l
         from dd02l
         up to 10 rows
         where tabname  <> 'A*'
         and   as4local =  'A'
         and   as4vers  =  '0000'.
  get run time field stop.
  diff = stop - start.

  describe table lt_dd02l lines no_rec.

  write: / ' Time for 10 rows          :', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
*  test6:  concatenate
*-----------------------------------------------------------------------
form test6.

  get run time field start.
  select *
         into table lt_dd02l
         from dd02l
         where tabname  in ('ABAP', 'ABDBG', 'ABMSG', 'ABUZ')
         and   as4local =  'A'
         and   as4vers  =  '0000'
         %_hints oracle 'rule'.

  get run time field stop.
  diff = stop - start.

  describe table lt_dd02l lines no_rec.

  write: / ' Time for concatenate      :', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
*  test7: inlist iterator
*-----------------------------------------------------------------------
form test7.

  get run time field start.
  select *
         into table lt_dd02l
         from dd02l
         where tabname  in ('ABAP', 'ABDBG', 'ABMSG', 'ABUZ')
         and   as4local =  'A'
         and   as4vers  =  '0000'.
  get run time field stop.
  diff = stop - start.

  describe table lt_dd02l lines no_rec.

  write: / ' Time for inlist           :', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
* Joins/Views etc.
* test8: simple join
*-----------------------------------------------------------------------
form test8.

  get run time field start.
  select a~tabname a~as4local a~as4vers
         into table lt_dd02l
         from dd02l as a
         inner join dd02t as b
         on  a~tabname  = b~tabname
         and a~as4local = b~as4local
         and a~as4vers  = b~as4vers
         where a~tabname    like 'A%'
           and b~ddlanguage =    'EN'
           and a~as4local   =    'A'
           and a~as4vers    =    '0000'.

  get run time field stop.
  diff = stop - start.
  describe table lt_dd02l lines no_rec.

  write: / ' Time for simple join      :', diff,
           '  records found:', no_rec.

endform.
*-----------------------------------------------------------------------
*  test9: complicated join
*-----------------------------------------------------------------------
form test9.

  get run time field start.
  select c~tabname c~fieldname
         c~as4local c~as4vers c~position
         into table lt_dd03l
         from  ( dd02l as a inner join dd02t as b
                 on  a~tabname  = b~tabname
                 and a~as4local = b~as4local
                 and a~as4vers  = b~as4vers )
               inner join dd03l as c
               on  a~tabname  = c~tabname
               and a~as4local = c~as4local
               and a~as4vers  = c~as4vers
         where a~buffered   = 'X'
           and b~ddlanguage = 'EN'
           and c~fieldname  = 'CLIENT'
 %_hints oracle 'merge join'.


  get run time field stop.
  diff = stop - start.
  describe table lt_dd03l lines no_rec.

  write: / ' Time for compl join       :', diff,
           '  records found:', no_rec.

endform.
*----------------------------------------------------------------------
