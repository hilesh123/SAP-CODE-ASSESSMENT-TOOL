*&---------------------------------------------------------------------*
*& Report  ZDS400_ABAP_EX_2                                            *
*&---------------------------------------------------------------------*
*  Problem:                                                            *
*  Run time measurement for filling internal tables                    *
*    see Exercise 2 in ABAP training of ZDS400                         *
*----------------------------------------------------------------------*
REPORT ZDS400_ABAP_EX_2.

types:
  begin of st_tab,
    keyfield(30)  type n,
    c             type c,
    ctext(100)    type c,
  end of st_tab.

types:
  itab         type standard table of st_tab,
  sort         type sorted table of st_tab with unique key keyfield,
  hash         type hashed table of st_tab with unique key keyfield.

data:
   s_itab      type  itab,
   n_itab      type  itab,
   wa1         type  st_tab.

data:
   s           type i,
   start       type i,
   stop        type i,
   n           type i,
   nn          type i,
   n_i         type i,
   n1          type i,
   i           type i,
   i_inc       type i,
   count       type i.

* statistics:
data:
   t0          type p decimals 2,
   t1          type p decimals 2,
   t2          type p decimals 2,
   t3          type p decimals 2,
   t0_m        type p decimals 2,
   t1_m        type p decimals 2,
   t2_m        type p decimals 2,
   t3_m        type p decimals 2,
   t0_sum      type p decimals 2,
   t1_sum      type p decimals 2,
   t2_sum      type p decimals 2,
   t3_sum      type p decimals 2,
   t0_x        type p decimals 2,
   t1_x        type p decimals 2,
   t2_x        type p decimals 2,
   t3_x        type p decimals 2,
   x0          type c,
   x1          type c,
   x2          type c,
   x3          type c,
   sum0        type p decimals 2,
   sum1        type p decimals 2,
   sum2        type p decimals 2,
   sum3        type p decimals 2.


* text:
data:
  cl(10)       type c   value'----------',
  cline(120)   type c,
  c10(10)      type c     value'1234567890',
  c(8)         type n,
  text(100)    type c.

concatenate    c10 c10 c10 c10 c10 c10 c10 c10 c10 c10 into text.
* concatenate     c10 c10 c10 c10 c10 into text.
concatenate cl cl cl cl cl cl cl cl cl cl cl cl into cline.
*----------------------------------------------------------------------
* Parameter:

Parameters:   n_init       type i   default '10'.
Parameters:   n_inc        type i   default '100'.
Parameters:   n_loops      type i   default '10'.
Parameters:   s_loops      type i   default '2'.
Parameters:   i_loops      type i   default '10'.


Parameters:   detail_0     type c   default 'X'.
Parameters:   detail_1     type c   default ' '.
Parameters:   detail_2     type c   default 'X'.

*----------------------------------------------------------------------
start-of-selection.

  perform do_write.

* start calculation-----------------------------------------------------
  clear n_i.
  do n_loops times.
    n_i = n_i + 1.
    n   = n_init + n_inc * ( n_i - 1 ).
    nn  = n + 1.

    perform  fill_itab  using  n.

    perform  app_itab     using  '5' x0 t0.
    perform  insert_itab  using  '5' x1 t1.
    perform  insert_sort  using  '5' x2 t2.
    perform  insert_hash  using  '5' x3 t3.

*-----------------------------------------------------------
    clear  t0_sum.
    clear  t1_sum.
    clear  t2_sum.
    clear  t3_sum.
    clear  s.
    do s_loops times.
      s = s + 1.
      clear i.
      clear n1.
      clear sum0.
      clear sum1.
      clear sum2.
      clear sum3.

* on standard tables:------------------------------------------
* not for statistics:
* for statistics:
      while ( i < 10 ).
        i  = i + 1.
        n1 = n * i + 5.

        clear t0.  clear t1.  clear t2.  clear t3.

        perform  app_itab     using  n1  x0  t0.
        perform  insert_itab  using  n1  x1  t1.
        perform  insert_sort  using  n1  x2  t2.
        perform  insert_hash  using  n1  x3  t3.

        sum0 = sum0 + t0.
        sum1 = sum1 + t1.
        sum2 = sum2 + t2.
        sum3 = sum3 + t3.

        if ( detail_0 eq 'X' ).
          if ( s eq s_loops ).
            write: / n.
            write at  13 '0'.
            write at  14 s.
            write at  29 n1.
            write at  50 x0.
            write at  53 x1.
            write at  56 x2.
            write at  59 x3.
            write at  60 t0.
            write at  75 t1.
            write at  90 t2.
            write at 105 t3.
          endif.
        endif.
      endwhile.
      if ( detail_0 eq 'X' and s eq s_loops ).
        write: / cline.
      endif.

* not for statistics:

* averaged result:------------------------------------------------------

      t0_m = sum0 / i.
      t1_m = sum1 / i.
      t2_m = sum2 / i.
      t3_m = sum3 / i.
      t0_sum = t0_sum + t0_m.
      t1_sum = t1_sum + t1_m.
      t2_sum = t2_sum + t2_m.
      t3_sum = t3_sum + t3_m.
      if ( detail_1 eq 'X' and s_loops gt '1' ).
        write: / n.
        write at  13 '1'.
        write at  14 s.
        write at  60 t0_m.
        write at  75 t1_m.
        write at  90 t2_m.
        write at 105 t3_m.
        if ( detail_0 eq 'X' ).
          write: / cline.
        endif.
      endif.
    enddo.

    t0_x = t0_sum / s_loops.
    t1_x = t1_sum / s_loops.
    t2_x = t2_sum / s_loops.
    t3_x = t3_sum / s_loops.
    if ( detail_2 eq 'X' ).
      if ( detail_1 eq 'X' and detail_0 ne 'X' ).
        write: / cline.
      endif.
      write: /  n.
      write at  13   '2'.
      write at  14   s_loops.
      write at  60   t0_x.
      write at  75   t1_x.
      write at  90   t2_x.
      write at 105   t3_x.
      if ( detail_0 eq 'X' or detail_1 eq 'X' ).
        write: / cline.
      endif.
    endif.
  enddo.
  write: / cline.

*-----------------------------------------------------------------------
*  do_write: write
*-----------------------------------------------------------------------
form do_write.

  write: / 'Measured Times:  '.
  write: / 't0: append to standard table'.
  write: / 't1: insert into standard table'.
  write: / 't2: insert into sorted table'.
  write: / 't3: insert into hashed table'.
  write: / cline.
  write: / 'Parameters: '.
  write: / 'Initial size      N_init  =', n_init.
  write: / 'Increment         N_inc   =', n_inc.
  write: / 'Loops to increase N_loops =', n_loops.
  write: / 'Statistics        s_loops =', s_loops.
  write: / 'Repetitions       i_loops =', i_loops.

  write: / 'Details (all Locations)   =', detail_0.
  write: / 'Details (average Loc  )   =', detail_1.
  write: / 'Details (total min    )   =', detail_2.

  write: / cline.
  write: / '     TOTAL'.
  write at 71 'RUNTIMES'.

  write: / '         n'.
  write at  13  'D-level'.
  write at  23  'S-count'.
  write at  37  'n1'.
  write at  50  'x0 x1 x2 x3'.
  write at  72  't0'.
  write at  86  't1'.
  write at 101  't2'.
  write at 115  't3'.
  write: / cline.

endform.
*-----------------------------------------------------------------------
*  fill_itab: fills itab with n entries
*-----------------------------------------------------------------------
form fill_itab
     using   n    type i.

  data:
     itab        type  itab,
     wa1         type  st_tab.



  clear    count.
  refresh  itab.
*-------------------------------
  do n times.
    count        = count + 10.
    wa1-keyfield = count.
    wa1-c        = count.
    wa1-ctext    = text.
    append wa1 to itab.
  enddo.
*-------------------------------
* itab is sorted
  s_itab[] = itab[].

* itab sorted by c shuffels keyfield quite randomly
  sort itab by c.
  n_itab[] = itab[].
endform.
*-----------------------------------------------------------------------
*  app_itab: appends one line to standard table
*-----------------------------------------------------------------------
form app_itab
     using   n1    type i
             xx    type c
             tt    type p.

  data:
    itab1       type  itab,
    wa1         type  st_tab,
    m           type  i,
    t           type  i,
    sum         type  i,
    div         type  i.

  xx           = 'N'.
  clear div.
  clear sum.

  do i_loops times.
    itab1[]      = n_itab[].
    wa1-keyfield = n1.
    wa1-c        = n1.
    wa1-ctext    = text.
*-------------------------------
    get run time field start.
    append wa1 to itab1.
    get run time field stop.
*-------------------------------
    t  = stop - start.
    describe table itab1 lines m.

    if ( m eq nn ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  if ( div eq i_loops ).
    tt = sum / div.
    xx = 'Y'.
  endif.
endform.
*-----------------------------------------------------------------------
*  insert_itab: inserts one line into standard table
*-----------------------------------------------------------------------
form insert_itab
     using   n1    type i
             xx    type c
             tt    type p.

  data:
    itab1       type  itab,
    wa1         type  st_tab,
    index1      like  sy-tabix,
    m           type  i,
    t           type  i,
    sum         type  i,
    div         type  i.

  xx           = 'N'.
  clear div.
  clear sum.

  do i_loops times.
    itab1[]      = s_itab[].
    wa1-keyfield = n1.
    wa1-c        = n1.
    wa1-ctext    = text.
*---------------------------------
    get run time field start.
    read table itab1
       transporting no fields
       with key keyfield = wa1-keyfield
       binary search.
    index1 = sy-tabix.
    insert wa1 into itab1 index index1.
    get run time field stop.
*-------------------------------
    t  = stop - start.
    describe table itab1 lines m.

    if ( m eq nn ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  if ( div eq i_loops ).
    tt = sum / div.
    xx = 'Y'.
  endif.
endform.
*-----------------------------------------------------------------------
*  insert_sort: inserts one line into sorted-table
*-----------------------------------------------------------------------
form insert_sort
     using   n1   type i
             xx   type c
             tt   type p.

  data:
    sort1       type  sort,
    wa1         type  st_tab,
    t           type  i,
    m           type  i,
    sum         type  i,
    div         type  i.

  xx           = 'N'.
  clear div.
  clear sum.

  do i_loops times.
    sort1[]      = s_itab[].
    wa1-keyfield = n1.
    wa1-c        = n1.
    wa1-ctext    = text.
*-------------------------------
    get run time field start.
    insert wa1 into table sort1.
    get run time field stop.
*-------------------------------
    t  = stop - start.
    describe table sort1 lines m.
    if ( m eq nn ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  if ( div eq i_loops ).
    tt = sum / div.
    xx = 'Y'.
  endif.
endform.
*-----------------------------------------------------------------------
*  insert_hash: one insert into a hash table
*-----------------------------------------------------------------------
form insert_hash
     using   n1     type i
             xx     type c
             tt     type p.

  data:
    hash1       type  hash,
    wa1         type  st_tab,
    m           type  i,
    t           type  i,
    sum         type  i,
    div         type  i.


  xx           = 'N'.
  clear div.
  clear sum.

  do i_loops times.
    hash1[]        = n_itab[].
    wa1-keyfield   = n1.
    wa1-c          = n1.
    wa1-ctext      = text.
*-------------------------------
    get run time field start.
    insert wa1 into table hash1.
    get run time field stop.
*-------------------------------
    t  = stop - start.
    describe table hash1 lines m.

    if ( m eq nn ).
      sum = sum + t.
      div = div + 1.
    endif.
  enddo.

  if ( div eq i_loops ).
    tt = sum / div.
    xx = 'Y'.
  endif.
endform.
*-----------------------------------------------------------------------
