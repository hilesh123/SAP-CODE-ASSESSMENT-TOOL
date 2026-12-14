*&---------------------------------------------------------------------*
*& Report  ZDS400_DB_nestedloop_x                                     *
*&---------------------------------------------------------------------*
*  Problem:                                                            *
*     Runtimes for select                                              *
*----------------------------------------------------------------------*
REPORT ZDS400_db_nestedloop_x.

tables: DD03T, DD03L.

types:
  begin of st_join,
    tabname    like  DD03L-tabname,
    fieldname  like  DD03L-fieldname,
    as4local   like  DD03L-as4local,
    as4vers    like  DD03L-as4vers,
    position   like  DD03L-position,
  end of st_join,
  tab_join type st_join occurs 0.

data:
   gs_join     type st_join,
   gt_join     type tab_join,
   no          type  i,
   length      type  i   value'149'.


data:
  text1(50)    type  c,
  text2(50)    type  c,
  text3(50)    type  c,
  text4(50)    type  c,
  text5(50)    type  c,
  text6(70)    type  c,
  text7(70)    type  c,
  text8(70)    type  c,
  text9(70)    type  c,
  text10(70)   type  c,
  text11(70)   type  c,
  text12(70)   type  c,
  text13(70)   type  c,
  text22(15)   type  c.



data:
   form1       type i,
   form2       type i,
   form3       type i,
   form4       type i,
   form5       type i,
   form6       type i,
   c3(3)       type c,
   s           type i,
   start       type i,
   stop        type i,
   n           type i,
   n_i         type i,
   i           type i,
   i_inc       type i,
   n1          type i.

data:
   nc1         type n,
   nc2(2)         type n,
   xx          type c,
   tt          type p decimals 1,
   x1          type c,
   x2          type c,
   x3          type c,
   x4          type c,
   x5          type c,
   x6          type c,
   sum1        type i,
   sum2        type i,
   sum3        type i,
   sum4        type i,
   sum5        type i,
   sum6        type i,
   t1          type p decimals 1,
   t2          type p decimals 1,
   t3          type p decimals 1,
   t4          type p decimals 1,
   t5          type p decimals 1,
   t6          type p decimals 1,
   t1_m        type p decimals 1,
   t2_m        type p decimals 1,
   t3_m        type p decimals 1,
   t4_m        type p decimals 1,
   t5_m        type p decimals 1,
   t6_m        type p decimals 1,
   t1_min      type p decimals 2,
   t2_min      type p decimals 2,
   t3_min      type p decimals 2,
   t4_min      type p decimals 2,
   t5_min      type p decimals 2,
   t6_min      type p decimals 2,
   t1_x        type p decimals 1,
   t2_x        type p decimals 1,
   t3_x        type p decimals 1,
   t4_x        type p decimals 1,
   t5_x        type p decimals 1,
   t6_x        type p decimals 1.


data:
  cl(10)       type c   value'----------',
  cline(140)   type c.
concatenate cl cl cl cl cl cl cl cl cl cl cl cl cl cl into cline.

text4  = 'Repetitions for statistics   : s_loops ='.
text5  = 'Number of lines in internal table'.
*----------------------------------------------------------------------
* Parameter:
Parameters:   gv_table(8)     type c   default 'A%        '.
Parameters:   test1(1)        type c   default '1'.
Parameters:   test2(1)        type c   default '2'.
Parameters:   test3(1)        type c   default '3'.
Parameters:   test4(1)        type c   default '4'.
Parameters:   test5(1)        type c   default '5'.
Parameters:   test6(1)        type c   default '6'.


Parameters:   detail_1    type c   default 'X'.
Parameters:   detail_2    type c   default 'X'.
Parameters:   s_loops     type i   default '2'.
Parameters:   i_loops     type i   default '1'.


*----------------------------------------------------------------------
start-of-selection.


  write: /  'Selected: ', test1,'  ', test2,'  ',
                          test3,'  ', test4,'  ',
                          test5,'  ', test6.
  write: /  text5.

  write: /  cline.
  write: / 'Parameters  '.
  write: /  text4, s_loops.
  perform test0.

  write: /  text5, length.
  write: / cline.

  write: / '     TOTAL'.
  write at 57   'RUNTIMES'.

  write: / '         n'.
  write at  13   'D'.
*  write at  23  'S'.
*  write at  37  'n1'.
  write at  30  '1 2 3 4 5 6'.
  write at  57  test1.
  write at  73  test2.
  write at  89  test3.
  write at 105  test4.
  write at 121  test5.
  write at 137  test6.
  write: / cline.

  c3 = s_loops.

  nc1 = test1(1).  nc2 = test1.  form1 = nc2.
  nc1 = test2(1).  nc2 = test2.  form2 = nc2.
  nc1 = test3(1).  nc2 = test3.  form3 = nc2.
  nc1 = test4(1).  nc2 = test4.  form4 = nc2.
  nc1 = test5(1).  nc2 = test5.  form5 = nc2.
  nc1 = test6(1).  nc2 = test6.  form6 = nc2.

  concatenate 'Av. over 10 *' c3 into text22.
*-----------------------------------------------------------------------
*-----------------------------------------------------------------------
  t1_min = t2_min = t3_min = t4_min = t5_min = t6_min = 999999999.
  clear  s.

* for statistics:
  do s_loops times.
    s = s + 1.

    if not ( test1 is initial ).
      perform  form1 of  test1   test2   test3  test4  test5  test6.
      t1 = tt.
      x1 = xx.
    endif.
    if not ( test2 is initial ).
      perform  form2 of  test1   test2   test3  test4  test5  test6.
      t2 = tt.
      x2 = xx.
    endif.
    if not ( test3 is initial ).
      perform  form3 of  test1   test2   test3  test4  test5  test6.
      t3 = tt.
      x3 = xx.
    endif.
    if not ( test4 is initial ).
      perform  form4 of  test1   test2   test3  test4  test5  test6.
      t4 = tt.
      x4 = xx.
    endif.
    if not ( test5 is initial ).
      perform  form5 of  test1   test2   test3  test4  test5  test6.
      t5 = tt.
      x5 = xx.
    endif.
    if not ( test6 is initial ).
      perform  form6 of  test1   test2   test3  test4  test5  test6.


      t6 = tt.
      x6 = xx.
    endif.

    if ( t1 lt t1_min ).  t1_min = t1. endif.
    if ( t2 lt t2_min ).  t2_min = t2. endif.
    if ( t3 lt t3_min ).  t3_min = t3. endif.
    if ( t4 lt t4_min ).  t4_min = t4. endif.
    if ( t5 lt t5_min ).  t5_min = t5. endif.
    if ( t6 lt t6_min ).  t6_min = t6. endif.

    if ( detail_1 eq 'X' ).

      write: / s.
      write at  13 '0'.

      write at  30 x1.
      write at  32 x2.
      write at  34 x3.
      write at  36 x4.
      write at  38 x5.
      write at  40 x6.

      write at  44 t1.
      write at  60 t2.
      write at  76 t3.
      write at  92 t4.
      write at 108 t5.
      write at 124 t6.

    endif.
  enddo.

* overall average:---------
  t1_x = t1_min / ( length ).
  t2_x = t2_min / ( length ).
  t3_x = t3_min / ( length ).
  t4_x = t4_min / ( length ).
  t5_x = t5_min / ( length ).
  t6_x = t6_min / ( length ).


  if ( detail_1 eq 'X' ).
    write: / cline.
  endif.

  if ( detail_2 eq 'X' ).
    write: /  n.
    write at  13   '2'.
    write at  20   text22.
    write at  44   t1_x.
    write at  60   t2_x.
    write at  76   t3_x.
    write at  92   t4_x.
    write at 108   t5_x.
    write at 124   t6_x.
  endif.

  if ( detail_1 eq 'X' ).
    write: / cline.
  endif.
*-----------------------------------------------------------------------
*  test0:  determine number of found entries
*-----------------------------------------------------------------------
form  test0.

  refresh gt_join.
  SELECT b~tabname b~fieldname b~as4local b~as4vers b~position
       into table gt_join
       from DD03T as a inner join DD03L as b
       on    a~tabname    =    b~tabname
        and  a~fieldname  =    b~fieldname
        and  a~as4local   =    b~as4local
       where a~tabname    like gv_table
         and a~ddlanguage =    'EN'.

  describe table gt_join lines length.
endform.
*-----------------------------------------------------------------------
*  test1: nested select
*-----------------------------------------------------------------------
form  test1.

  data:
    ls_DD03T  like DD03T,
    t         type i,
    sum       type i,
    div       type i.

  do i_loops times.
    refresh  gt_join.
    xx = 'N'.
*-------------------------------------
    get run time field start.
    SELECT * from DD03T
           into ls_DD03T
           where tabname    like gv_table
           and   ddlanguage  = 'EN'.


      SELECT tabname fieldname as4local as4vers position
             into gs_join
             from DD03L
             where tabname   = ls_DD03T-tabname
               and fieldname = ls_dd03T-fieldname
               and as4local  = ls_DD03T-as4local.
        if ( sy-subrc eq 0 ).
          append gs_join to gt_join.
        endif.
      endselect.
    endselect.
    get run time field stop.
*-------------------------------------
    t = stop - start.

    describe table gt_join lines no.
    if ( no eq length ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  tt = sum / div.
  if ( div = i_loops ).
    xx = 'Y'.
  endif.
endform.
*-----------------------------------------------------------------------
*  test2:  select into table   loop at table
*-----------------------------------------------------------------------
form  test2.

  data:
    lt_DD03T  like DD03T  occurs 0,
    ls_DD03T  like DD03T,
    ls_DD03L  like DD03L,
    t         type i,
    sum       type i,
    div       type i.

  do i_loops times.
    refresh gt_join.
    xx = 'N'.
*-------------------------------------
    get run time field start.
    SELECT * from DD03T
           into table lt_DD03T
           where tabname    like gv_table
           and   ddlanguage =    'EN'.

    loop at lt_DD03T into ls_DD03T.
      SELECT tabname fieldname as4local as4vers position
           appending table gt_join
           from DD03L
           where tabname   = ls_DD03T-tabname
             and fieldname = ls_dd03T-fieldname
             and as4local  = ls_DD03T-as4local.
    endloop.
    get run time field stop.
*-------------------------------------
    t = stop - start.

    describe table gt_join lines no.
    if ( no eq length ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  tt = sum / div.
  if ( div = i_loops ).
    xx = 'Y'.
  endif.
endform.
*-----------------------------------------------------------------------
*  test3:  select into table  select for all entries endselect
*-----------------------------------------------------------------------
form  test3.

  data:
    lt_DD03T  like DD03T  occurs 0,
    ls_join   type st_join,
    t         type i,
    sum       type i,
    div       type i.

  do i_loops times.
    refresh  gt_join.
    xx = 'N'.
*-------------------------------------
    get run time field start.
    SELECT * from DD03T
           into table lt_DD03T
           where tabname    like gv_table
           and   ddlanguage =    'EN'.

    SELECT tabname fieldname as4local as4vers position
           into ls_join
           from DD03L
           for all entries in lt_DD03T
           where tabname   = lt_DD03T-tabname
             and fieldname = lt_dd03T-fieldname
             and as4local  = lt_DD03T-as4local.
      append ls_join to gt_join.
    endselect.
    get run time field stop.
*-------------------------------------
    t = stop - start.

    describe table gt_join lines no.
    if ( no eq length ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  tt = sum / div.
  if ( div = i_loops ).
    xx = 'Y'.
  endif.

endform.
*-----------------------------------------------------------------------
*  test4:  ranges
*-----------------------------------------------------------------------
form  test4.

  data:
    lt_DD03T  like DD03T  occurs 0,
    t         type i,
    sum       type i,
    div       type i.

  do i_loops times.
    refresh  gt_join.
    xx = 'N'.
*-------------------------------------
    get run time field start.
    SELECT * from DD03T
           into table lt_DD03T
           where tabname    like gv_table
           and   ddlanguage =    'EN'.

    SELECT tabname fieldname as4local as4vers position
           into table gt_join
           from DD03L
           for all entries in lt_DD03T
           where tabname   = lt_DD03T-tabname
             and fieldname = lt_dd03T-fieldname
             and as4local  = lt_DD03T-as4local.
    get run time field stop.
*-------------------------------------
    t = stop - start.

    describe table gt_join lines no.
    if ( no eq length ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  tt = sum / div.
  if ( div = i_loops ).
    xx = 'Y'.
  endif.
endform.
*-----------------------------------------------------------------------
*  test5:  view
*-----------------------------------------------------------------------
form  test5.

  data:
    t               type  i,
    sum             type  i,
    div             type  i.

  do i_loops times.
    refresh gt_join.
    xx = 'N'.
*-------------------------------------
    get run time field start.

    SELECT tabname fieldname as4local as4vers position
           into table gt_join
           from zds400_view
           where  tabname    like gv_table
             and  ddlanguage eq   'EN'.
*           %_HINTS ORACLE 'index(DD03L~5)'.
    get run time field stop.
*-------------------------------------
    t = stop - start.

    describe table gt_join lines no.
    if ( no eq length ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  tt = sum / div.
  if ( div = i_loops ).
    xx = 'Y'.
  endif.

endform.

*-----------------------------------------------------------------------
*  test6:  join
*-----------------------------------------------------------------------
form  test6.

  data:
    t         type i,
    sum       type i,
    div       type i.

  do i_loops times.
    refresh gt_join.
    xx = 'N'.
*-------------------------------------
    get run time field start.

    SELECT b~tabname b~fieldname b~as4local b~as4vers b~position
           into table gt_join
           from DD03T as a inner join DD03L as b
           on    a~tabname    =    b~tabname
            and  a~as4local   =    b~as4local
            and  a~fieldname  =    b~fieldname
           where a~tabname    like gv_table
             and a~ddlanguage =    'EN'.
*          %_HINTS ORACLE 'INDEX("T_00" "DD03L~5")'.
*          %_HINTS ORACLE 'Rule'.

    get run time field stop.
*-------------------------------------
    t = stop - start.

    describe table gt_join lines no.
    if ( no eq length ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  tt = sum / div.
  if ( div = i_loops ).
    xx = 'Y'.
  endif.

endform.
*--------------------------------------------------------------
