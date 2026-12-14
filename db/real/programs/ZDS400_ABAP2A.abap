*&---------------------------------------------------------------------*
*& Report  ZDS400_ABAP2A                                               *
*&---------------------------------------------------------------------*
*  Problem:
*  From 2 internal tables the corresponding entries have to processed
*
*  Real Life problem:
*  table 1 is the extisting version and table 2 refects the
*  updated version
*  table 1 can have inputs no table 2, and table 2 some not in table 1
*  and corresponding entries can be changed.
*
*  For fast database update, it can make sense, to create 3 table
*  ins_tab: entries in table 2 but not in table 1, i.e. on DB
*  del_tab: entries not in table 2 but in table 1, i.e. DB
*  upd_tab: entries in both table with different content
*
*  Problem for internal table processing:
*  what is the fastest way to compare two large internal tables
*
*  Example program:
*  the 2 tables are filled, the key is just a counter, the datafield
*  just a long character field
*  they are different as every n1 line is not itab1, every n2 line
*  not in itab2, and every n12 line has different data.
*  they are not sorted.
*
*  test the runtime for 3 access types and figure out which is the
*  fastest
*
*----------------------------------------------------------------------*
REPORT ZDS400_ABAP2A.

types:
  begin of st_tab,
    keyfield(8)  type n,
    c2(2)        type c,
    ctext(100)   type c,
  end of st_tab.
types:
  tab      type st_tab                 occurs 0.

data:
   itab1       type  tab,
   itab2       type  tab,
   ins_tab     type  tab,
   del_tab     type  tab,
   upd_tab     type  tab,
   wa1         type  st_tab,
   wa2         type  st_tab,
   n           type i,
   n1          type i,
   n2          type i,
   n3          type i,
   t1          type i,
   index1      like sy-tabix,
   index2      like sy-tabix,
   start       type i,
   stop        type i,
   m1          type i,
   m2          type i,
   m3          type i.

data:
  cl(10)       type c   value'----------',
  cline(100)   type c.
concatenate cl cl cl cl cl cl cl cl cl cl into cline.

data:
  text1(30)    type  c value'initial table size n_init:',
  text2(30)    type  c value'multiplicative increment :',
  text3(30)    type  c value'loops to increase n       ',
  text4(30)    type  c value'repetitions='.
*----------------------------------------------------------------------
* Parameter:

Parameters:   n_init       type i   default '1'.
Parameters:   n_loops      type i   default '3'.
Parameters:   n_inc        type i   default '10'.
Parameters:   s_loops      type i   default '2'.

Parameters:   i1           type i   default '10000'..
Parameters:   i2           type i   default '10000'.
Parameters:   i3           type i   default '10000'.

*----------------------------------------------------------------------
start-of-selection.
  write: /  'Parameters: '.
  write: /  text1, n_init.
  write: /  text2, n_inc.
  write: /  text3, n_loops.
  write: /  text4, s_loops.


  write: / 'Results'.
  write: / cline.
*----------------------------------------------------------------------
  n = 0.
  while ( n = 1 ).
    n = n.
  endwhile.

  write: / '         N                  theory            ',
           '                measure                run-time'.

  write: / '                   upd         ins         del',
                      '        upd         ins         del'.
  write: / cline.

  n = n_init.
  do n_loops times.
    n = n * n_inc.

*-----------------------------------------------------------
    do s_loops times.
      perform  fill_itab  using n  i1 i2 i3  m1  m2  m3.
      perform  test1      using    n1 n2 n3 t1.
      write: /  n,m1,m2,m3,n1,n2,n3,t1.

    enddo.
    write: / cline.

    do s_loops times.
      perform  fill_itab  using n  i1 i2 i3  m1  m2  m3.
      perform  test2      using n1 n2 n3 t1.
      write: /  n,m1,m2,m3,n1,n2,n3,t1.
    enddo.
    write: / cline.

  enddo.

*-----------------------------------------------------------------------
*  fill_itab: fills standard table
*
*  note the filled table should have no special order
*
*-----------------------------------------------------------------------
form fill_itab
     using   n        type i
             i1       type i
             i2       type i
             i3       type i
             m1       type i
             m2       type i
             m3       type i.

  data:
     c10(10)     type c     value'0123456789',
     b10(10)     type c     value'1111111111',
     count       type i,
     count1      type i,
     count2      type i,
     count3      type i,
     m1_i        type i,
     m2_i        type i,
     m3_i        type i.

  data:
     c(8)        type n,
     text1(100)  type c,
     text2(100)  type c,
     wa1         type st_tab,
     wa2         type st_tab.

  concatenate    c10 c10 c10 c10 c10
                 c10 c10 c10 c10 c10
                 into text1.
  concatenate    c10 b10 c10 b10 c10
                 c10 b10 c10 b10 c10
                 into text2.

  clear    count.
  clear    count1.
  clear    count2.
  clear    count3.
  refresh  itab1.
  refresh  itab2.
  clear    m1.
  clear    m2.
  clear    m3.
*------------------------------------------------

  do n times.
    count  = count  + 1.
    count1 = count1 + 1.
    count2 = count2 + 1.
    count3 = count3 + 1.

    c      = count.
    wa1-c2 = c(2).
    wa2-c2 = c+2(2).
    wa1-keyfield = count.
    wa2-keyfield = count.
    wa1-ctext    = text1.
    wa2-ctext    = text1.
* different data:
    if ( count1 lt i1 ).
      wa2-ctext = text1.
      m1_i      = 0.
    else.
      clear count1.
      wa2-ctext = text2.
      m1_i      = 1.
    endif.

* missing in itab1
    if ( count2 lt i2 ).
      append wa1 to itab1.
      m2_i = 0.
    else.
      clear count2.
      m2_i = 1.
      m1_i = 0.
    endif.

* missing in itab2
    if ( count3 lt i3 ).
      append wa2 to itab2.
      m3_i = 0.
    else.
      clear count3.
      m3_i = 1.
      m1_i = 0.
    endif.

* entries deteled from both itabs are irrelevant
    if ( m3_i = 0 ).
      m2 = m2 + m2_i.
    endif.
    if ( m2_i = 0 ).
      m3 = m3 + m3_i.
    endif.

    m1 = m1 + m1_i.
  enddo.

  sort itab1 by c2.
  sort itab2 by c2.
endform.
*-----------------------------------------------------------------------
*  test1: 1. approach
*    loop and read on unsorted standard tables
*-----------------------------------------------------------------------
form  test1
      using  n1     type  i
             n2     type  i
             n3     type  i
             t1     type  i.
  refresh  ins_tab.
  refresh  del_tab.
  refresh  upd_tab.
*--------------------------------------

  get run time field start.

* compare itab1 (master) and itab2 (copy)
* entries in itab2 but not in itab1        : in ins_tab
* ...........itab1 .......... itab2        : in del_tab
* ...........itab1 and itab2, but different: in upd_tab



*-----------------------------------------
  get run time field stop.
  t1 = stop - start.



  describe table upd_tab lines n1.
  describe table ins_tab lines n2.
  describe table del_tab lines n3.

endform.
*-----------------------------------------------------------------------
*  test2:
*-----------------------------------------------------------------------
form  test2
      using  n1   type i
             n2   type i
             n3   type i
             t1   type i.

  refresh  ins_tab.
  refresh  del_tab.
  refresh  upd_tab.
*--------------------------------------

  get run time field start.

* compare itab1 (master) and itab2 (copy)
* entries in itab2 but not in itab1        : in ins_tab
* ...........itab1 .......... itab2        : in del_tab
* ...........itab1 and itab2, but different: in upd_tab



*-----------------------------------------
  get run time field stop.
  t1 = stop - start.

  describe table upd_tab lines n1.
  describe table ins_tab lines n2.
  describe table del_tab lines n3.

endform.
