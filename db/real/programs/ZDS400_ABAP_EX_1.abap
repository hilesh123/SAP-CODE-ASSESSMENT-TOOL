*&---------------------------------------------------------------------*
*& Report  ZDS400_ABAP_EX_1                                            *
*&---------------------------------------------------------------------*
*  Problem:                                                            *
*     Runtimes for access of internal tables                           *
*----------------------------------------------------------------------*
REPORT ZDS400_ABAP_EX_1    line-size 220.

types:
  begin of st_tab,
    keyfield(30)   type n,
    c              type n,
    ctext(2000)    type c,
  end of st_tab.

types:
  tab      type standard table of st_tab  with        key keyfield c,
  sort     type sorted   table of st_tab  with unique key keyfield c,
  hash     type hashed   table of st_tab  with unique key keyfield c.

data:
   n_itab      type  tab,
   s_itab      type  tab.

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
   sum         type i,
   div         type i,
   t_min       type i,
   nc1         type n,
   nc2         type n,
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
   t1_min      type p decimals 1,
   t2_min      type p decimals 1,
   t3_min      type p decimals 1,
   t4_min      type p decimals 1,
   t5_min      type p decimals 1,
   t6_min      type p decimals 1,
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
   t1_sum      type p decimals 2,
   t2_sum      type p decimals 2,
   t3_sum      type p decimals 2,
   t4_sum      type p decimals 2,
   t5_sum      type p decimals 2,
   t6_sum      type p decimals 2,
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
*----------------------------------------------------------------------
* Parameter:
Parameters:   test1(3)     type c   default '1-1'.
Parameters:   test2(3)     type c   default '1-2'.
Parameters:   test3(3)     type c   default '1-3'.
Parameters:   test4(3)     type c   default '2-1'.
Parameters:   test5(3)     type c   default '2-2'.
Parameters:   test6(3)     type c   default '3-2'.

Parameters:   n_init       type i   default '0'.
Parameters:   n_inc        type i   default '100'.
Parameters:   n_loops      type i   default '10'.
Parameters:   min_avg(3)   type c   default 'min'.
Parameters:   s_loops      type i   default '5'.
Parameters:   i_loops      type i   default '10'.

Parameters:   detail_1     type c   default ''.
Parameters:   detail_2     type c   default ' '.
Parameters:   detail_3     type c   default 'X'.
*----------------------------------------------------------------------
start-of-selection.

  perform do_write.

  if ( min_avg is initial ).
    min_avg = 'min'.
  endif.

  c3 = s_loops.

  nc1 = test1(1).  nc2 = test1+2(1).  form1 = ( nc1 - 1 ) * 3 + nc2.
  nc1 = test2(1).  nc2 = test2+2(1).  form2 = ( nc1 - 1 ) * 3 + nc2.
  nc1 = test3(1).  nc2 = test3+2(1).  form3 = ( nc1 - 1 ) * 3 + nc2.
  nc1 = test4(1).  nc2 = test4+2(1).  form4 = ( nc1 - 1 ) * 3 + nc2.
  nc1 = test5(1).  nc2 = test5+2(1).  form5 = ( nc1 - 1 ) * 3 + nc2.
  nc1 = test6(1).  nc2 = test6+2(1).  form6 = ( nc1 - 1 ) * 3 + nc2.

*-----------------------------------------------------------------------
*-----------------------------------------------------------------------
  clear n_i.
  do n_loops times.
* multiplicative
*    n_i   = n_i + 1.
*    n_inc = n_inc * 10.
*    n     = n_init * n_inc.
* additive:
    n_i   = n_i + 1.
    n     = n_init + n_inc * n_i.

* fill internal tables:
    perform  fill_itab  using n.

    t1_min = '9999999.9'.
    t2_min = '9999999.9'.
    t3_min = '9999999.9'.
    t4_min = '9999999.9'.
    t5_min = '9999999.9'.
    t6_min = '9999999.9'.

    clear  t1_sum.    clear  t2_sum.     clear  t3_sum.
    clear  t4_sum.    clear  t5_sum.     clear  t6_sum.
    clear  s.

* for statistics:
    do s_loops times.
      s = s + 1.
      clear i.
      clear n1.
      clear sum1.        clear sum2.        clear sum3.
      clear sum4.        clear sum5.        clear sum6.

* different locations:
      i_inc = n / 10.
      while ( i < 10 ).
        i = i + 1.
        n1 = 1 + i_inc * ( i - 1 ).

        if not ( test1 is initial ).
          perform  form1 of  test1a   test1b  test1c
                             test2a   test2b  test2c
                             test3a   test3b  test3c
                             test4a   test4b  test4c
                             test5a   test5b  test5c.



          t1 = tt.
          x1 = xx.
        endif.
        if not ( test2 is initial ).
          perform  form2 of  test1a   test1b  test1c
                             test2a   test2b  test2c
                             test3a   test3b  test3c
                             test4a   test4b  test4c
                             test5a   test5b  test5c.

          t2 = tt.
          x2 = xx.
        endif.
        if not ( test3 is initial ).
          perform  form3 of  test1a   test1b  test1c
                             test2a   test2b  test2c
                             test3a   test3b  test3c
                             test4a   test4b  test4c
                             test5a   test5b  test5c.
          .
          t3 = tt.
          x3 = xx.
        endif.
        if not ( test4 is initial ).
          perform  form4 of  test1a   test1b  test1c
                             test2a   test2b  test2c
                             test3a   test3b  test3c
                             test4a   test4b  test4c
                             test5a   test5b  test5c.

          t4 = tt.
          x4 = xx.
        endif.
        if not ( test5 is initial ).
          perform  form5 of  test1a   test1b  test1c
                             test2a   test2b  test2c
                             test3a   test3b  test3c
                             test4a   test4b  test4c
                             test5a   test5b  test5c.
          .
          t5 = tt.
          x5 = xx.
        endif.
        if not ( test6 is initial ).
          perform  form6 of  test1a   test1b  test1c
                             test2a   test2b  test2c
                             test3a   test3b  test3c
                             test4a   test4b  test4c
                             test5a   test5b  test5c.

          t6 = tt.
          x6 = xx.
        endif.

        if ( detail_1 eq 'X' ).
          if ( s eq s_loops ).
            format color col_total.
            write: / n.
            write at  13 '0'.
*            write at  14 s.
            write at  17 n1.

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
            format reset.
          endif.
        endif.

* average over locations:
        sum1 = sum1 + t1.
        sum2 = sum2 + t2.
        sum3 = sum3 + t3.
        sum4 = sum4 + t4.
        sum5 = sum5 + t5.
        sum6 = sum6 + t6.
      endwhile.

      if ( detail_1 eq 'X' and s eq s_loops ).
        write: / cline.
      endif.

* averaged result:---------
      t1_m = sum1 / 10.
      t2_m = sum2 / 10.
      t3_m = sum3 / 10.
      t4_m = sum4 / 10.
      t5_m = sum5 / 10.
      t6_m = sum6 / 10.

      if ( detail_2 eq 'X' and s_loops gt 1 ).
        format color col_positive.
        write: / n.
        write at  13 '1'.
        write at  14 s.
*        write at  20 .
        write at  44 t1_m.
        write at  60 t2_m.
        write at  76 t3_m.
        write at  92 t4_m.
        write at 108 t5_m.
        write at 124 t6_m.
        format reset.
        if ( detail_1 eq 'X'
             or  ( detail_3 eq 'X' and s eq s_loops ) ).
          write: / cline.
        endif.

      endif.

      if ( min_avg eq 'avg' ).
        t1_sum = t1_sum + t1_m.
        t2_sum = t2_sum + t2_m.
        t3_sum = t3_sum + t3_m.
        t4_sum = t4_sum + t4_m.
        t5_sum = t5_sum + t5_m.
        t6_sum = t6_sum + t6_m.
      else.
        if ( t1_m < t1_min ). t1_min = t1_m. endif.
        if ( t2_m < t2_min ). t2_min = t2_m. endif.
        if ( t3_m < t3_min ). t3_min = t3_m. endif.
        if ( t4_m < t4_min ). t4_min = t4_m. endif.
        if ( t5_m < t5_min ). t5_min = t5_m. endif.
        if ( t6_m < t6_min ). t6_min = t6_m. endif.
      endif.
    enddo.
* overall average:---------
    if ( min_avg eq 'avg' ).
      t1_x = t1_sum / s_loops.
      t2_x = t2_sum / s_loops.
      t3_x = t3_sum / s_loops.
      t4_x = t4_sum / s_loops.
      t5_x = t5_sum / s_loops.
      t6_x = t6_sum / s_loops.
    else.
      t1_x = t1_min.
      t2_x = t2_min.
      t3_x = t3_min.
      t4_x = t4_min.
      t5_x = t5_min.
      t6_x = t6_min.
    endif.

    if ( detail_3 eq 'X' ).
      format color col_negative.
      write: /  n.
      write at  13   '2'.
*      write at  20   text22.
      write at  44   t1_x.
      write at  60   t2_x.
      write at  76   t3_x.
      write at  92   t4_x.
      write at 108   t5_x.
      write at 124   t6_x.
      format reset.

      if ( detail_1 eq 'X' or detail_2 eq 'X' ).
        write: / cline.
      endif.
    endif.
  enddo.
  write: / cline.
*-----------------------------------------------------------------------
*  do_write:
*-----------------------------------------------------------------------
form do_write.


data:
  nn(4)    type c,
  sel(20)  type c,
  tx(140)  type c,
  ty(51)   type c,
  tz(76)   type c,
  text0    like tx,
  text11   like tx,
  text12   like tx,
  text13   like tx,
  text21   like tx,
  text22   like tx,
  text23   like tx,
  text31   like tx,
  text32   like tx,
  text33   like tx,
  text41   like tx,
  text42   like tx,
  text43   like tx,
  text99   like tx,
  text101  like tx,
  text102  like tx,
  text103  like ty,
  text104  like ty,
  text105  like ty,
  text106  like ty,
  text107  like tx,
  text108  like ty,
  text109  like tx,
  text110  like ty,
  text201  like tx,
  text202  like tx,
  text203  like tx,
  text204  like tx,
  text301  like tx,
  text302  like tx,
  text206(88)  type c.


* Selected Routines
  text0     = 'Selected Routines'.
  text11    = '  1-1: Standard Table  Read with index'.
  text12    = '  1-2: Standard Table'.
  text12+21 = '  Read with table key (no binary seach)'.
  text13 = '  1-3: Standard Table  Read with key       binary search'.
  text21 = '  2-1: Sorted Table    Read with index'.
  text22 = '  2-2: Sorted Table    Read with table key'.
  text23 = '  2-3: Sorted Table    Read with key'.
  text31 = '  3-1: Hashed Table    No index read !!!'.
  text32 = '  3-2: Hashed Table    Read with table key'.
  text33 = '  3-3: Hashed Table    Read with key'.
  text41 = '  4-1: Loop at where   Standard Table !!!'.
  text42 = '  4-2: Loop at where   Sorted Table'.
  text43 = '  4-3: Loop at where   Read and Loop from index, exit'.


  concatenate test1 ' ' test2 ' ' test3 ' ' test4 ' ' test5 ' '
              test6 into sel.

* Selected Parameter
  text101 = 'Chosen Parameters:'.
  text102 = '  Internal Table Size N:'.
  text103 = '    Initital size                     N_init  ='.
  text104 = '    Increment                         N_inc   ='.
  text105 = '    Increment-steps                   N_loops ='.
  text106 = '                                   => N       ='.

  text107 = '  Statistical settings: '.
  text108 = '    Repeats for better measurement    i_loops ='.
  text109 = '    Read position in table                     '.
  text110 = '    Statistical repeats:              s_loops ='.

  text201 = '  Detail-levels:                               '.
  text202 = '    D-level = 0 : different positions in table    '.
  text203 = '    D-level = 1 : average over different positions'.
  text204 = '    D-level = 2 : average over statistical repeats'.


  text301     = '     TOTAL'.
  text301+30  = 'X'.
  text301+57  = 'RUNTIMES'.
  text302     = '         n'.
  text302+13  = 'D-level  S  n_i'.
  text302+30  = '1 2 3 4 5 6'.
  text302+57  = test1.
  text302+73  = test2.
  text302+89  = test3.
  text302+105 = test4.
  text302+121 = test5.
  text302+137 = test6.

  clear text206.
  nn = n_init.
  do n_loops times.
    nn = nn + n_inc.
    concatenate text206 nn ',  ' into text206.
  enddo.

  concatenate 'Selected Order: '
   test1 '  ' test2 '  ' test3 '  '
   test4 '  ' test5 '  ' test6 '  '
   into text99.

* write selected routines:
  format color col_normal.
  write: / cline.
  write: / text0     color col_key.
  write: / cline.

  if ( sel cs '1-1' ).
    write: / text11  color col_group.
  else.
    write: / text11 color col_normal.
  endif.
  if ( sel cs '1-2' ).
    write: / text12  color col_group.
  else.
    write: / text12  color col_normal.
  endif.
  if ( sel cs '1-3' ).
    write: / text13  color col_group.
  else.
    write: / text13  color col_normal.
  endif.
  if ( sel cs '2-1' ).
    write: / text21  color col_group.
  else.
    write: / text21  color col_normal.
  endif.
  if ( sel cs '2-2' ).
    write: / text22  color col_group.
  else.
    write: / text22  color col_normal.
  endif.
  if ( sel cs '2-3' ).
    write: / text23  color col_group.
  else.
    write: / text23  color col_normal.
  endif.
    if ( sel cs '3-1' ).
    write: / text31  color col_group.
  else.
    write: / text31  color col_normal.
  endif.
  if ( sel cs '3-2' ).
    write: / text32  color col_group.
  else.
    write: / text32  color col_normal.
  endif.
  if ( sel cs '3-3' ).
    write: / text33  color col_group.
  else.
    write: / text33  color col_normal.
  endif.
   if ( sel cs '4-1' ).
    write: / text41  color col_group.
  else.
    write: / text41  color col_normal.
  endif.
  if ( sel cs '4-2' ).
    write: / text42  color col_group.
  else.
    write: / text42  color col_normal.
  endif.
  if ( sel cs '4-3' ).
    write: / text43  color col_group.
  else.
    write: / text43  color col_normal.
  endif.
*  write: / text99   color col_normal.
  skip.

  write: / cline.
  write: / text101  color col_key.
  write: / cline.
  write: / text102  color col_key.
  write: / text103, n_init,  tz.
  write: / text104, n_inc,   tz.
  write: / text105, n_loops, tz.
  write: / text106, text206.
  skip.
  write: / text107  color  col_key.
  write: / text108, i_loops, tz.
  write: / text109.
  write: / text110, s_loops, tz.
  skip.
  write: / text201  color  col_key.
  format reset.
  write: / text202  color  col_total.
  write: / text203  color  col_positive.
  write: / text204  color  col_negative.
  skip.

  write: / cline.
  write: / text301 color col_key.
  write: / text302 color col_key.
  format reset.
  write: / cline.
  write: / cline.
endform.
*-----------------------------------------------------------------------
*  fill_itab: fills standard table
*     ote the filled table should have no special order
*
*-----------------------------------------------------------------------
form fill_itab
     using   n        type i.

  data:
     itab        type tab,
     c10(10)     type c     value'0123456789',
     count       type i,
     cc(8)       type n,
     text0(50)   type c,
     text1(100)  type c,
     text2(1000) type c,
     text3(2000) type c,
     wa1         type st_tab.


  concatenate    c10 c10 c10 c10 c10
                 into text0.

  concatenate    c10 c10 c10 c10 c10
                 c10 c10 c10 c10 c10
                 into text1.
  concatenate    text1  text1  text1  text1  text1
                 text1  text1  text1  text1  text1
                 into text2.

  concatenate    text2  text2
                 into text3.



  refresh  itab.
  refresh  n_itab.
  refresh  s_itab.
  clear    wa1.
  clear    count.
*------------------------------------------------
* itab is buidl sorted !
  do n times.
    count        = count + 1.

    wa1-keyfield = count.
    wa1-c        = count.
    wa1-ctext    = text3.
    append wa1 to itab.
  enddo.

* s_itab is a standard table sorted by keyfield
  s_itab[] = itab[].

* sort by c ( which is last digit) gives random
* and might build up an index for itab
  sort itab by c.

* n_itab should have random order and no index
  n_itab[] = itab[].
  refresh itab[].

endform.
*-----------------------------------------------------------------------
*  test1a: read standard table (unsorted) with index
*-----------------------------------------------------------------------
form  test1a.

  data:
    itab1       type  tab,
    wa1         type  st_tab,
    index1      like  sy-tabix,
    t           type  i.

  itab1[] = n_itab[].
  clear     wa1.
  index1  = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*-------------------------------------
  get run time field start.
  do i_loops times.
    read table itab1
         index index1
         into wa1.
  enddo.
  get run time field stop.
*-------------------------------------
  t = stop - start.

  if ( sy-subrc eq 0 ).
    sum = sum + t.
    div = div + 1.
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test1b:  read standard table with table key (no binary search)
*-----------------------------------------------------------------------
form  test1b.

  data:
    itab1       type  tab,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    cc(4)       type  c,
    t           type  i.

  itab1[] = n_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*-----------------------------------------
  get run time field start.
  do i_loops times.
    read table itab1
         with  table key keyfield = k1 c = c1
         into wa1.
  enddo.
  get run time field stop.
*-----------------------------------------
  t  = stop - start.

  if (   sy-subrc    eq 0
     and wa1-keyfield = k1
     and wa1-c        = c1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test1c:  read standard table with key
*           (sorted with binary search)
*-----------------------------------------------------------------------
form  test1c
.
  data:
    itab1       type  tab,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    t           type  i.

  itab1[] = s_itab[].
  clear     wa1.
  k1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*---------------------------------------
  get run time field start.
  do i_loops times.
    read table itab1
         with key keyfield = k1
         binary search
         into wa1.
  enddo.
  get run time field stop.
*---------------------------------------
  t  = stop - start.

  if ( sy-subrc eq 0 and wa1-keyfield = k1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test2a: read sorted table with index
*-----------------------------------------------------------------------
form  test2a.
  data:
    sort1       type  sort,
    wa1         type  st_tab,
    index1      like  sy-tabix,
    t           type  i.

  sort1[] = s_itab[].
  clear     wa1.
  index1  = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*--------------------------------------
  get run time field start.
  do i_loops times.
    read table sort1
         index index1
         into wa1.
  enddo.
  get run time field stop.
*--------------------------------------
  t = stop - start.

  if ( sy-subrc eq 0 and wa1-keyfield = n1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test2b:  read sorted table with table key
*-----------------------------------------------------------------------
form  test2b.

  data:
    sort1       type  sort,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    t           type  i.


  sort1[] = s_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*------------------------------------
  get run time field start.
  do i_loops times.
    read table sort1
         with table key keyfield = k1 c = c1
         into wa1.
  enddo.
  get run time field stop.
*------------------------------------
  t = stop - start.

  if ( sy-subrc    eq 0  and
       wa1-keyfield = k1 and
       wa1-c        = c1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test2c:  read sorted table with key
*-----------------------------------------------------------------------
form  test2c.

  data:
    sort1       type  sort,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    t           type  i.

  sort1[] = s_itab[].
  clear     wa1.
  k1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*------------------------------------
  get run time field start.
  do i_loops times.
    read table sort1
         with  key keyfield = k1
          into wa1.
  enddo.
  get run time field stop.
*------------------------------------
  t = stop - start.

  if ( sy-subrc eq 0 and wa1-keyfield = k1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test3a:  read hashed table with index
*  => impossible
*-----------------------------------------------------------------------
form  TEST3a.

  xx = 'N'.
  tt = 0.

endform.
*-----------------------------------------------------------------------
*  test3b:  read hashed table with table key
*-----------------------------------------------------------------------
form  test3b.

  data:
   hash1       type  hash,
   wa1         type  st_tab,
   k1          type  st_tab-keyfield,
   c1          type  st_tab-c,
   t           type  i.

  hash1[] = n_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*--------------------------------
  get run time field start.
  do i_loops times.
    read table hash1
         with table key keyfield = k1  c = c1
         into wa1.
  enddo.
  get run time field stop.
*---------------------------------
  t  = stop - start.

  if ( sy-subrc    eq 0  and
       wa1-keyfield = k1 and
       wa1-c        = c1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test3c:  read hashed table with key
*-----------------------------------------------------------------------
form  test3c.

  data:
   hash1       type  hash,
   wa1         type  st_tab,
   k1          type  st_tab-keyfield,
   t           type  i.

  hash1[] = n_itab[].
  clear     wa1.
  k1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*--------------------------------
  get run time field start.
  do i_loops times.
    read table hash1
         with  key keyfield = k1
         into wa1.
  enddo.
  get run time field stop.
*---------------------------------
  t  = stop - start.

  if ( sy-subrc eq 0 and wa1-keyfield = k1 ).
    xx = 'Y'.
    tt = t / i_loops..
  endif.
endform.
*-----------------------------------------------------------------------
*  test4a:  loop at where  standard table not sorted
*-----------------------------------------------------------------------
form  test4a.

  data:
    itab1       type  tab,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    cc(4)       type  c,
    t           type  i.

  itab1[] = n_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*-----------------------------------------
  get run time field start.
  do i_loops times.
    loop at itab1 into wa1
         where keyfield = k1 and c = c1.
      xx = 'N'.
    endloop.
  enddo.
  get run time field stop.
*-----------------------------------------
  t  = stop - start.

  if (   sy-subrc    eq 0
     and wa1-keyfield = k1
     and wa1-c        = c1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test4b:  loop at where with sorted table with table key
*-----------------------------------------------------------------------
form  test4b.

  data:
    sort1       type  sort,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    t           type  i.

  sort1[] = s_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.
*------------------------------------
  get run time field start.
  do i_loops times.
    loop at sort1 into wa1
         where keyfield = k1 and c = c1.
      xx = 'N'.
    endloop.
  enddo.
  get run time field stop.
*------------------------------------
  t = stop - start.

  if ( sy-subrc    eq 0  and
       wa1-keyfield = k1 and
       wa1-c        = c1 ).
    xx = 'Y'.
    tt = t / i_loops.
  endif.
endform.
*-----------------------------------------------------------------------
*  test4c: loop at where -> read and loop from index!
*-----------------------------------------------------------------------
form  test4c.

  data:
    itab1       type  tab,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    cc(4)       type  c,
    t           type  i,
    index1      like  sy-tabix.

  itab1[] = s_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.
  clear tt.

*-----------------------------------------
  get run time field start.
  do i_loops times.
    read table itab1 transporting no fields
         with key keyfield = k1 c = c1
         binary search.

    index1 = sy-tabix - 1.

    loop at itab1 into wa1
         from index1.
      if ( wa1-keyfield eq k1 and wa1-c eq c1 ).
        xx = 'N'.
      else.
        exit.
      endif.
    endloop.
  enddo.
  get run time field stop.
*-----------------------------------------
  t  = stop - start.

  xx = 'Y'.
  tt = t / i_loops.
endform.

*-----------------------------------------------------------------------
*  test5a:  sort
*-----------------------------------------------------------------------
form  test5a.

  data:
    itab1       type  tab,
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    ii_loops    type  i  value '1',
    t           type  i.


  itab1[] = n_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*------------------------------------
  get run time field start.
  do ii_loops times.
    sort itab1 by keyfield c.
  enddo.
  get run time field stop.
*------------------------------------
  t = stop - start.

  xx = 'Y'.
  tt = t / ii_loops.

endform.
*-----------------------------------------------------------------------
*  test5b:  sort
*-----------------------------------------------------------------------
form  test5b.

  data:
     itab1       type  tab,
     wa1         type  st_tab,
     k1          type  st_tab-keyfield,
     c1          type  st_tab-c,
     ii_loops    type  i  value '1',
     t           type  i.


  itab1[] = n_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*------------------------------------
  get run time field start.
  loop at itab1 into wa1.

  endloop.
  get run time field stop.
*------------------------------------
  t = stop - start.

  xx = 'Y'.
  tt = t / ii_loops.

endform.
*-----------------------------------------------------------------------
*  test5c:  sort
*-----------------------------------------------------------------------
form  test5c.

  data:
     itab1       type  tab,
     wa1         type  st_tab,
     k1          type  st_tab-keyfield,
     c1          type  st_tab-c,
     ii_loops    type  i  value '1',
     t           type  i.

  field-symbols: <fs>.

  itab1[] = n_itab[].
  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.
  clear sum.
  clear div.

*------------------------------------
  get run time field start.
  loop at itab1 assigning <fs>.

  endloop.
  get run time field stop.
*------------------------------------
  t = stop - start.

  xx = 'Y'.
  tt = t / ii_loops.

endform.
*-----------------------------------------------------------------------
