*&---------------------------------------------------------------------*
*& Report  ZDS400_TOOLS_ABAP                                           *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
REPORT  ZDS400_TOOLS_ABAP .

types:
  begin of st_tab,
    keyfield(30)   type n,
    c              type n,
    ctext(2000)    type c,
  end of st_tab.

types:
  i_tab    type standard table of st_tab  with        key keyfield c,
  s_tab    type sorted   table of st_tab  with unique key keyfield c,
  h_tab    type hashed   table of st_tab  with unique key keyfield c.

data:
   itab        type  i_tab,
   sort        type  s_tab,
   hash        type  h_tab.

data:
   start       type i,
   stop        type i,
   xx          type c,
   tt          type p decimals 1,
   i_float     type f.

data:
   i           type i,
   i_inc       type i,
   n1          type i,
   s           type f,
   x1          type c,
   x2          type c,
   x3          type c,
   sum1        type i,
   sum2        type i,
   sum3        type i,
   t1          type p decimals 1,
   t2          type p decimals 1,
   t3          type p decimals 1,
   t1_avg      type p decimals 1,
   t2_avg      type p decimals 1,
   t3_avg      type p decimals 1.


*-----------------------------------------------------------------------
* Parameter:
Parameters:   n            type i   default '10000'.
Parameters:   s_loops      type i   default '10'.
Parameters:   i_loops      type i   default '10'.

*-----------------------------------------------------------------------
  i_float = i_loops.
  s       = s_loops.
  clear i.
  clear n1.
  clear sum1.
  clear sum2.
  clear sum3.

* fill internal tables:
    perform  fill_itab  using n.

* different locations:
      i_inc = n / s.
      while ( i < s_loops ).
        i = i + 1.
        n1 = 1 + i_inc * ( i - 1 ).

          perform  test1.
          t1 = tt.
          x1 = xx.

          perform  test2.
          t2 = tt.
          x2 = xx.

          perform  test3.
          t3 = tt.
          x3 = xx.

        if ( x1 ne 'Y' or x2 ne 'Y' or x3 ne 'Y' ).
          break-point.
        endif.

* average over locations:
        sum1 = sum1 + t1.
        sum2 = sum2 + t2.
        sum3 = sum3 + t3.
      endwhile.

   t1_avg = sum1 / s.
   t2_avg = sum2 / s.
   t3_avg = sum3 / s.

* output:-------------
  write: / '  Table size: number of records:', n.
  write: / '  test1    avg_time            :', t1_avg.
  write: / '  test2    avg_time            :', t2_avg.
  write: / '  test3    avg_time            :', t3_avg.

*-----------------------------------------------------------------------
*  fill_itab: fills standard table
*     note the filled table should have no special order
*
*-----------------------------------------------------------------------
form fill_itab
     using   n        type i.

  data:
     ltab        type i_tab,
     n_itab      type i_tab,
     c10(10)     type c     value'0123456789',
     count       type i,
     text1(100)  type c,
     text2(1000) type c,
     text3(2000) type c,
     wa1         type st_tab.


  concatenate    c10 c10 c10 c10 c10
                 c10 c10 c10 c10 c10
                 into text1.

  concatenate    text1  text1  text1  text1  text1
                 text1  text1  text1  text1  text1
                 into text2.

  concatenate    text2  text2
                 into text3.

  clear    wa1.
  clear    count.
*------------------------------------------------
* itab is build sorted !
  do n times.
    count        = count + 1.

    wa1-keyfield = count.
    wa1-c        = count.
    wa1-ctext    = text3.
    append wa1 to ltab.
  enddo.

* s_itab is a standard table sorted by keyfield
  sort[] = ltab[].

* sort by c ( which is last digit) gives random
* and might build up an index for itab
  sort ltab by c.

* n_itab should have random order and no index
  n_itab[] = ltab[].

  itab[] = n_itab[].
  hash[] = n_itab[].

endform.
*-----------------------------------------------------------------------
*  test1:  read standard table with table key (no binary search)
*-----------------------------------------------------------------------
form  test1.

  data:
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    t           type  i.

  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.

*-----------------------------------------
  get run time field start.
  do i_loops times.
    read table itab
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
    tt = t / i_float.
  endif.
endform.
*-----------------------------------------------------------------------
*  test2:  read sorted table with table key
*-----------------------------------------------------------------------
form  test2.

  data:
    wa1         type  st_tab,
    k1          type  st_tab-keyfield,
    c1          type  st_tab-c,
    t           type  i.

  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.

*------------------------------------
  get run time field start.
  do i_loops times.
    read table sort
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
    tt = t / i_float.
  endif.
endform.
*-----------------------------------------------------------------------
*  test3:  read hashed table with table key
*-----------------------------------------------------------------------
form  test3.

  data:
   wa1         type  st_tab,
   k1          type  st_tab-keyfield,
   c1          type  st_tab-c,
   t           type  i.

  clear     wa1.
  k1      = n1.
  c1      = n1.
  xx      = 'N'.

*--------------------------------
  get run time field start.
  do i_loops times.
    read table hash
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
    tt = t / i_float.
  endif.
endform.
*&---------------------------------------------------------------------*
