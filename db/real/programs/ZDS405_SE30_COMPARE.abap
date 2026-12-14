*&---------------------------------------------------------------------*
*& Report  ZDS405_SE30_COMPARE                                         *
*&                                                                     *
*&---------------------------------------------------------------------*
*  Problem:                                                            *
*     Compare Runtimes of 2 SE30 traces
*     Expert-Version
*
*  Date: 2002.07.19
*----------------------------------------------------------------------*
REPORT  ZDS405_SE30_COMPARE  LINE-SIZE 300 .

* type definitions:
types: begin of st_file,
         cline(200)    type c,
       end of st_file,
       tab_file type st_file   occurs 0.

* trace basic
types: begin of st_trace,
        typ(5)       type c,               " functionality type
        funct(50)    type c,               " Function
        caller(32)   type c,               " calling function
        execs        type i,               " no of execuions
        gross        type i,               " gross time
        net          type i,               " net time
        pr_g         type p decimals 1,    " precentage gross time
        pr_n         type p decimals 1,    " percentage net time
        syst(4)      type c,               " system
        db(20)       type c,               " db
      end of st_trace,
      tab_trace type  st_trace  occurs 0.

* trace compare 2
types: begin of st_both,
         typ(5)       type c,              " functionality type
         funct(50)    type c,              " Function
         caller(32)   type c,              " calling function
         extra        type i,
         gross2d1     type p decimals 2,
         gross2m1     type i,
         gross2       type i,
         gross1       type i,
         net2d1       type p decimals 2,
         net2m1       type i,
         net2         type i,
         net1         type i,
         execs2d1     type p decimals 2,
         execs2m1     type i,
         execs1       type i,
         execs2       type i,
       end of st_both,
       tab_both type  st_both occurs 0.

* trace basic
types: begin of st_over,
         text1(15)    type c,
         sum1         type i,
         text2(15)    type c,
         sum2         type i,
         text3(15)    type c,
         sum3         type i,
         text4(15)    type c,
         sum4         type i,
         text5(15)    type c,
         sum5         type i,
         text6(15)    type c,
         sum6         type i,
         text7(15)    type c,
         sum7         type i,
         text8(15)    type c,
         sum8         type i,
         text9(15)    type c,
         sum9         type i,
         text10(15)   type c,
         sum10        type i,
         text11(15)   type c,
         sum11        type i,
       end of st_over,
       tab_over type  st_over  occurs 0.



* data:-----------------------------------------------------------------
data:
  file_tab1    type  tab_file,
  file_tab2    type  tab_file,
  over1        type  st_over,
  over2        type  st_over,
  trace1       type  tab_trace,
  trace2       type  tab_trace,
  in_both      type  tab_both,
  tabix1       like  sy-tabix,
  tabix2       like  sy-tabix,
  cline(200)   type  c,            " Hilfsvariable fuer read dataset,
  aggregat(4)  type  c.

* Parameter:------------------------------------------------------------
* Input-file:

parameters:
  locfile1     like  rlgrap-filename
               default 'C:\sb_share\trace2_10.txt',
  locfile2     like  rlgrap-filename
               default 'C:\sb_share\trace4_1000.txt'.
*   default '',
*  release1(3)  type  c
*               default '',
*  release2(3)  type  c
*               default ''.

* Filter:
parameters:
* ignore in detailed check:
* functions
   no_func  as checkbox default '',
* forms
   no_form  as checkbox default '',
* methods
   no_meth  as checkbox default '',
* internal tables
   no_itab  as checkbox default 'X',
* rfc
   no_rfc   as checkbox default 'X',
* db
   no_sql   as checkbox default 'X',
* syst
   no_syst  as checkbox default 'X',
* etc
   no_etc   as checkbox default 'X',

* function or caller filter:
   filter_f(50)    type c,
   filter_c(32)    type c.

* Output:
parameters:
  x_sort(10)      type  c  default 'Net 2/1',
  x_type(10)      type  c  default 'Equi',
  x_execs         type  i  default '1',
  x_net           type  i  default '1',
  threshld        type  i  default '10',
  sys_type(3)     type  c  default '4.7'.


* Unterschied in Netto-Zeiten wird nur
* bei Ueberschreitung der Schwelle angezeigt und gezaehlt


end-of-selection.
*-----------------------------------------------------------------------
* Init: read file 1 and convert
  perform  read_local_file
           tables  file_tab1
           using   locfile1.

  perform  convert_file
           tables  file_tab1     trace1
           using   over1.


* Init: read file 2 and convert
  perform  read_local_file
           tables  file_tab2
           using   locfile2.


  perform  convert_file
           tables  file_tab2   trace2
           using   over2.


** output:
  perform  write_overview
           using   over1  over2
                   'Total overview'.


** Compare files:-------------------------------
  perform  compare_traces
           tables  trace1   trace2  in_both
           using   over1    over2.


** output:
  perform  write_overview
           using   over1  over2
                   'Selected for Compare'.

  perform  write_in_both
           tables  in_both
           using   'in both'
                    x_sort  x_type  x_net  x_execs.


  perform  write_in_one_only
           tables  trace1
           using   '1'   locfile1.

  perform  write_in_one_only
           tables  trace2
           using   '2'   locfile2.


*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Form  compare_traces
*&---------------------------------------------------------------------*
*  Abgleich mit folgendem Ziel:
*  ITRAC2 enthaelt nur noch Caller, die nur in Trace 2 vorkommen.
*  ITRAC1-Eintraege mit only_in_1 ='X' entsprechen Caller die nur in
*  Trace 1 vorkommen.
*  ITRAC1-Eintraege mit only_in_1 =' ' entsprechen gemeinsamen Callern
*
*----------------------------------------------------------------------*
form compare_traces
     tables  trace1   type  tab_trace
             trace2   type  tab_trace
             in_both  type  tab_both
     using   over1    type  st_over
             over2    type  st_over.

  data:
    new_trace        type  tab_trace,
    wa               type  st_trace,
    fdummy1          type  f,
    fdummy           type  f,
    execs            type  i.

  clear over1.
  clear over2.
* collect of duplicates is necessary!!
  loop at trace1 into wa.
    collect wa into new_trace.
  endloop..
  sort new_trace by typ funct caller.

*  break-point.
  refresh trace1[].  trace1[] = new_trace[].
  refresh new_trace[].

  loop at trace2 into wa.
    collect wa into new_trace.
  endloop..
  sort new_trace by typ funct caller.

*  break-point.
  refresh trace2[].  trace2[] = new_trace[].
  refresh new_trace[].

* now we can do the compare!!
  loop at trace1.
    over1-sum10 = over1-sum10 + trace1-net.

    if ( trace1-typ ne 'ITAB' ).
      tabix1 = sy-tabix.
      read table trace2
           with key typ    = trace1-typ
                    funct  = trace1-funct
                    caller = trace1-caller
           binary search.

* Identischer Caller in beiden Traces vorhanden
      if sy-subrc eq 0.
        over1-sum1 = over1-sum1 + trace1-net.
        over2-sum1 = over2-sum1 + trace2-net.

        tabix2 = sy-tabix.

        in_both-typ     = trace1-typ.
        in_both-funct   = trace1-funct.
        in_both-caller  = trace1-caller.

        in_both-execs1     = trace1-execs.
        in_both-execs2     = trace2-execs.
        if ( trace1-net gt '0' ).
          fdummy           = trace2-execs / trace1-execs.
          in_both-execs2d1 = fdummy.
        else.
          in_both-execs2d1 = fdummy1.
        endif.
        fdummy             = trace2-execs - trace1-execs.
        in_both-execs2m1   = fdummy.

        in_both-net1       = trace1-net.
        in_both-net2       = trace2-net.
        if ( trace1-net gt '0' ).
          fdummy1          = trace2-net / trace1-net.
          in_both-net2d1   = fdummy1.
        else.
          in_both-net2d1   = 0.
        endif.
        fdummy             = trace2-net - trace1-net.
        in_both-net2m1     = fdummy.

        in_both-gross1     = trace1-gross.
        in_both-gross2     = trace2-gross.
        if ( trace1-gross gt '0' ).
          fdummy           = trace2-gross / trace1-gross.
          in_both-gross2d1 = fdummy.
        else.
          in_both-gross2d1 = 0.
        endif.
        fdummy             = trace2-gross - trace1-gross.
        in_both-gross2m1   = fdummy.

        fdummy          = trace1-net
                        * fdummy1 * fdummy1 * fdummy1.
        if ( fdummy lt '100000000' ).
          in_both-extra   = fdummy.
        else.
          in_both-extra = '99999999'.
        endif.


        append in_both.
        delete trace2 index tabix2.
      else.
        over1-sum2 = over1-sum2 + trace1-net.
        append trace1 to new_trace.
      endif.

    else.
      over1-sum2 = over1-sum2 + trace1-net.
      append trace1 to new_trace.


    endif.
  endloop.
  refresh trace1[].
  trace1[] = new_trace[].
  refresh new_trace[].


  loop at trace2.
    over2-sum2 = over2-sum2 + trace2-net.
    append trace2 to new_trace.
  endloop.

  refresh trace2[].
  trace2[] = new_trace[].
  refresh new_trace[].
  sort trace1   by net   descending.
  sort trace2   by net   descending.



  over2-sum10 = over2-sum1 + over2-sum2.

  over1-text10 = 'after filtering:'.
  over2-text10 = 'after filtering:'.
  over1-text2  = 'not in both    :'.
  over2-text2  = 'not in both    :'.

  over1-text1  = 'in both        :'.
  over2-text1  = 'in both        :'.


endform.                                             "COMPARE_TRACES

*&---------------------------------------------------------------------*
*&      Form  CONVERT_FILE
*&---------------------------------------------------------------------*
*       Convert file to internal table
*       Release dependent file
*----------------------------------------------------------------------*
form convert_file
     tables  file       type  tab_file
             trace      type  tab_trace
     using   over       type  st_over.

  data:
    type         like aggregat,
    o1           type i,
    o2           type i,
    o3           type i,
    o4           type i,
    o5           type i,
    o6           type i,
    o7           type i,
    o8           type i,
    o9           type i,
    o10          type i,
    o11          type i,
    l1           type i,
    l2           type i,
    l3           type i,
    l4           type i,
    l5           type i,
    l6           type i,
    l7           type i,
    l8           type i,
    l9           type i,
    l10          type i,
    l11          type i,
    func_trace   type tab_trace,
    form_trace   type tab_trace,
    meth_trace   type tab_trace,
    itab_trace   type tab_trace,
    rfc_trace    type tab_trace,
    sql_trace    type tab_trace,
    syst_trace   type tab_trace,
    etc_trace    type tab_trace,
    no_execs(6)  type c,
    no_gross(14) type c,
    no_net(14)   type c,
    no_pr_g(5)   type c,
    no_pr_n(5)   type c,
    numbers(35)  type c,
    filter1      type c   value 'X',
    filter2      type c   value 'X'.

  clear over.

* filter
  if not ( filter_f is initial ).
    replace '*' with '' into filter_f.
    replace '*' with '' into filter_f.
    clear filter1.
  endif.
  if not ( filter_c is initial ).
    clear filter2.
    replace '*' with '' into filter_c.
    replace '*' with '' into filter_c.
  endif.

  clear type.
  loop at file into cline.

    if ( cline+3(5) eq '-----' ).

    else.

      if ( type is initial ).
        perform search_offsets
                using  o1 o2 o3 o4 o5 o6 o7 o8 o9 o10 o11
                       l1 l2 l3 l4 l5 l6 l7 l8 l9 l10 l11
                       cline
                       type.
      endif.
      aggregat = type.

* no aggregated traces:  aufruf in first column
      if ( aggregat eq 'NOT' ).
        move cline+o1(l2)   to trace-funct.
        move cline+o2(l3)   to no_execs.
        move cline+o3(l4)   to no_gross.
*         move cline+o4(l5)   to no_net.
        move cline+o5(l6)   to no_net.
*         move cline+o6(l7)   to no_pr_g.
*         move cline+o7(l8)   to no_pr_n.
        move cline+o8(l9)   to trace-caller.
        move cline+o9(l10)  to trace-syst.
        move cline+o10(l11) to trace-db.

* fully rest is body with data but release-dependent layout
      elseif ( aggregat eq 'FULL' ).
        move cline+o1(l2)   to no_execs.
        move cline+o2(l3)   to no_gross.
        move cline+o3(l4)   to no_net.
        move cline+o4(l5)   to trace-funct.
        move cline+o5(l6)   to trace-caller.
        move cline+o6(l7)   to trace-syst.
        move cline+o7(l8)   to trace-db.
      endif.


* filter:

      if ( trace-funct cs filter_f or filter1 eq 'X' ).
        if ( trace-caller cs filter_c or filter2 eq 'X' ).

* test:
          replace '.' with '' into no_execs.
          replace '.' with '' into no_gross.
          replace '.' with '' into no_gross.
          replace '.' with '' into no_net.
          replace '.' with '' into no_net.
          condense  no_execs no-gaps.
          condense  no_gross no-gaps.
          condense  no_net   no-gaps.

          concatenate  no_execs  no_gross
                       no_net    no_pr_g   no_pr_n
                       into numbers.

          if ( numbers co ' 0123456789.,' ).
            if ( no_execs = '0' ).
              break-point.
            endif.

            move no_execs       to trace-execs.
            move no_gross       to trace-gross.
            move no_net         to trace-net.
            move no_pr_g        to trace-pr_g.
            move no_pr_n        to trace-pr_n.

            over-sum11 = over-sum11 + trace-net.

* functionality class:
            if     ( trace-funct(10) eq 'Call Func.' ).
              trace-funct = trace-funct+11.
              trace-typ   = 'FUNC'.
              over-sum1   = over-sum1 + trace-net.
              append trace to func_trace.
            elseif ( trace-funct(8)  eq 'Function' ).
              trace-funct = trace-funct+9.
              trace-typ   = 'FUNC'.
              over-sum1   = over-sum1 + trace-net.
              append trace to func_trace.
* Forms
            elseif ( trace-funct(7)  eq 'Perform' or
                     trace-funct(7)  eq 'PERFORM' ).
              if ( trace-funct+8(3) eq 'Ext' or
                   trace-funct+8(3) eq 'EXT' ).
                trace-funct = trace-funct+13.
                trace-typ   = 'FORMX'.
              else.
                trace-funct = trace-funct+8.
                trace-typ   = 'FORM'.
              endif.
              over-sum2   = over-sum2 + trace-net.
              append trace to form_trace.
* Call metods:
            elseif ( trace-funct(7)  eq 'Call M.' ).
              trace-funct = trace-funct+8.
              trace-typ   = 'METH'.
              over-sum3   = over-sum3 + trace-net.
              append trace to meth_trace.

            elseif ( trace-funct(11) eq 'Call method' ).
              trace-funct = trace-funct+12.
              trace-typ   = 'METH'.
              over-sum3   = over-sum3 + trace-net.
              append trace to meth_trace.

* others
            elseif (  trace-funct(6) eq 'Append'
                   or trace-funct(7) eq 'Collect'
                   or trace-funct(6) eq 'Delete'
                   or trace-funct(6) eq 'Insert'
                   or trace-funct(6) eq 'Modify'
                   or trace-funct(7) eq 'Loop at'
                   or trace-funct(10) eq 'Read Table'
                   or trace-funct(4) eq 'Sort'
                   or trace-funct(6) eq 'Append' ).
              trace-typ = 'ITAB'.
              over-sum4 = over-sum4 + trace-net.
              append trace to itab_trace.
            elseif ( trace-syst(2)   eq 'DB' ).
              trace-typ = 'SQL'.
              over-sum5 = over-sum5 + trace-net.
              append trace to sql_trace.
            elseif ( trace-syst(4)   eq 'Syst' or
                     trace-syst(4)   eq 'Sys.' ).
              if ( trace-funct cs 'Runtime analysis' ).
                over-sum9 = over-sum9 + trace-net.
              else.
                trace-typ = 'SYST'.
                over-sum6 = over-sum6 + trace-net.
                append trace to syst_trace.
              endif.
            elseif ( trace-funct(3)  eq 'Rfc'
                  or trace-funct(3)  eq 'RFC'
                  or trace-funct(12) eq 'Wait for RFC' ).
              trace-typ = 'RFC'.
              over-sum7 = over-sum7 + trace-net.
              append trace to rfc_trace.
            else.
              trace-typ = ' '.
              over-sum8   = over-sum8 + trace-net.
              append trace to etc_trace.
            endif.

          endif.
        endif.
      endif.
    endif.
  endloop.


* Sums
  over-text1  = 'Functions  :'.
  over-text2  = 'Form       :'.
  over-text3  = 'Methods    :'.
  over-text4  = 'Itabs      :'.
  over-text5  = 'Database   :'.
  over-text6  = 'System     :'.
  over-text7  = 'RFC        :'.
  over-text8  = 'ETC        :'.
  over-text9  = 'Runtime    :'.
  over-text10 = 'Sum        :'.
  over-text11 = 'Check      :'.


  over-sum10 = over-sum1 + over-sum2 + over-sum3
             + over-sum4 + over-sum5 + over-sum6
             + over-sum7 + over-sum8.
  over-sum11 = over-sum11 - over-sum10.


  sort etc_trace by funct.

  if ( no_func is initial ).
    append lines of func_trace to trace[].
  endif.

  if ( no_form is initial ).
    append lines of form_trace to trace[].
  endif.

  if ( no_meth is initial ).
    append lines of meth_trace to trace[].
  endif.

  if ( no_itab is initial ).
    append lines of itab_trace to trace[].
  endif.

  if ( no_rfc is initial ).
    append lines of rfc_trace to trace[].
  endif.

  if ( no_sql is initial ).
    append lines of sql_trace to trace[].
  endif.

  if ( no_syst is initial ).
    append lines of syst_trace to trace[].
  endif.

  if ( no_etc is initial ).
    append lines of etc_trace to trace[].
  endif.

endform.                                               "CONVERT_FILE
*&---------------------------------------------------------------------*
*&      Form  SEARCH_OFFSETS
*&---------------------------------------------------------------------*
*       Searches the OFFEST
*----------------------------------------------------------------------*
form search_offsets
     using  o1 o2 o3 o4 o5 o6 o7 o8 o9 o10 o11
            l1 l2 l3 l4 l5 l6 l7 l8 l9 l10 l11
            cline
            type.

  data:
    off       type i,
    c2(60)    type c,
    c3(60)    type c,
    c4(60)    type c,
    c5(60)    type c,
    c6(60)    type c,
    c7(60)    type c,
    c8(60)    type c,
    c9(60)    type c,
    c10(60)   type c,
    c11(60)   type c.

  off = 1.
* search for offsets:
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o1 = sy-fdpos + off.
    off = o1 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o2 = sy-fdpos + off.
    off = o2 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o3 = sy-fdpos + off.
    off = o3 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o4 = sy-fdpos + off.
    off = o4 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o5 = sy-fdpos + off.
    off = o5 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o6 = sy-fdpos + off.
    off = o6 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o7 = sy-fdpos + off.
    off = o7 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o8 = sy-fdpos + off.
    off = o8 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o9 = sy-fdpos + off.
    off = o9 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o10 = sy-fdpos + off.
    off = o10 + 1.
  endif.
  search cline for '|' starting at off.
  if sy-subrc eq 0.
    o11 = sy-fdpos + off.
    off = o11 + 1.
  endif.


* length:
  l2   = o2   - o1  - 1.
  l3   = o3   - o2  - 1.
  l4   = o4   - o3  - 1.
  l5   = o5   - o4  - 1.
  l6   = o6   - o5  - 1.
  l7   = o7   - o6  - 1.
  l8   = o8   - o7  - 1.
  l9   = o9   - o8  - 1.
  l10  = o10  - o9  - 1.
  l11  = o11  - o10 - 1.


*test:
  if ( l2 gt 0 ).
    move cline+o1(l2)   to c2.
  endif.
  if ( l3 gt 0 ).
    move cline+o2(l3)   to c3.
  endif.
  if ( l4 gt 0 ).
    move cline+o3(l4)   to c4.
  endif.
  if ( l5 gt 0 ).
    move cline+o4(l5)   to c5.
  endif.
  if ( l6 gt 0 ).
    move cline+o5(l6)   to c6.
  endif.
  if ( l7 gt 0 ).
    move cline+o6(l7)   to c7.
  endif.
  if ( l8 gt 0 ).
    move cline+o7(l8)   to c8.
  endif.
  if ( l9 gt 0 ).
    move cline+o8(l9)   to c9.
  endif.
  if ( l10 gt 0 ).
    move cline+o9(l10)  to c10.
  endif.
  if ( l11 gt 0 ).
    move cline+o10(l11) to c11.
  endif.


* type:
  if ( c2 cs 'Anz' or c2 cs 'No.' ).
    type = 'FULL'.
  elseif ( c2 cs 'Aufruf' or c2 cs 'Call' ).
    type = 'NOT'.
  else.
* this layout can not be recognized
    break-point.
  endif.


** 46c no aggregated:
*        if    p_release cp '46C'..
*          move cline+1(50)    to trace-funct.
*          move cline+52(5)    to no_execs.
*          move cline+58(10)   to no_gross.
*          move cline+71(10)   to no_net.
**        move cline+82(5)    to no_pr_g.
**        move cline+89(5)    to no_pr_n.
*          move cline+96(39)   to trace-caller.
*          move cline+129(4)   to trace-syst.
*          move cline+134(20)  to trace-db.
*
** 46c fully aggregated:
*        elseif p_release cp '46D'.
*          move cline+1(50)    to trace-funct.
*          move cline+52(6)    to no_execs.
*          move cline+59(11)   to no_gross.
*          move cline+73(9)   to no_net.
**        move cline+82(5)    to no_pr_g.
**        move cline+89(5)    to no_pr_n.
*          move cline+98(32)   to trace-caller.
*          move cline+131(4)   to trace-syst.
*          move cline+136(20)  to trace-db.
*
*
*        elseif p_release cp 'XXX'.
*          move cline+1(50)    to trace-funct.
*          move cline+52(5)    to no_execs.
*          move cline+58(10)   to no_gross.
*          move cline+71(8)    to no_net.
**        move cline+82(5)    to no_pr_g.
**        move cline+89(5)    to no_pr_n.
*          move cline+94(32)   to trace-caller.
*          move cline+127(4)   to trace-syst.
*          move cline+132(20)  to trace-db.
*
*        elseif p_release cp 'YYY'.
*          move cline+1(50)    to trace-funct.
*          move cline+52(6)    to no_execs.
*          move cline+59(12)   to no_gross.
*          move cline+74(10)   to no_net.
**        move cline+82(5)    to no_pr_g.
**        move cline+89(5)    to no_pr_n.
*          move cline+99(32)   to trace-caller.
*          move cline+132(4)   to trace-syst.
*          move cline+137(20)  to trace-db.
*        else.
*
*
*
*        if     p_release cp '46B'..
*          move cline+1(5)     to no_execs.
*          move cline+7(14)    to no_gross.
*          move cline+22(14)   to no_net.
*          move cline+37(95)   to trace-funct.
*          move cline+137(32)  to trace-caller.
*          move cline+166(4)   to trace-syst.
*          move cline+171(23)  to trace-db.
*        elseif p_release cp '62B'.
*          move cline+1(5)     to no_execs.
*          move cline+7(14)    to no_gross.
*          move cline+22(14)   to no_net.
*          move cline+37(50)   to trace-funct.
*          move cline+133(32)  to trace-caller.
*          move cline+166(4)   to trace-syst.
*          move cline+171(20)  to trace-db.
*        elseif p_release cp '63A'.
*          move cline+2(5)     to no_execs.
*          move cline+8(14)    to no_gross.
*          move cline+23(14)   to no_net.
*          move cline+38(50)   to trace-funct.
*          move cline+134(32)  to trace-caller.
*          move cline+167(4)   to trace-syst.
*          move cline+172(20)  to trace-db.
*        else.

endform.                                           "Search_offsets
*&---------------------------------------------------------------------*
*&      Form  WRITE_IN_ONE_ONLY
*&---------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
form  write_in_one_only
      tables  trace  type tab_trace
      using   no     type c
              locfile.

  data:
      x1(5)   type c  value 'Type ',
      x2(50)  type c  value 'Call   ',
      x3(32)  type c  value 'Caller ',
      x4(11)  type c  value 'Execs  ',
      x5(11)  type c  value 'Net    ',
      x6(11)  type c  value 'Gross  '.


* Compare entries which are in both traces
  write: / 'Only in Trace No:', no,
           '        location:'          , locfile.
  skip.

* Prozessiere alle Caller, die in beiden Traces vorkommen
  format intensified on.
  format color col_key.

  uline at 1(139).
  write at /1  '|'.
  write:    x1,'|'
           ,x2,'|'
           ,x3,'|'
           ,x4,'|'
           ,x5,'|'
           ,x6,'|'
           .

  format intensified off.
  format color off.
*  uline at 1(139).

* data from table
  loop at trace.
    write: /
             '|', at 3 trace-typ  color col_key
            ,'|', trace-funct   under x2 color col_key
            ,'|', trace-caller  under x3 color col_key
            ,'|', trace-execs   under x4 color col_normal
            ,'|', trace-net     under x5 color col_total
            ,'|', trace-gross   under x6 color col_group
            ,'|'.
  endloop.
  uline at 1(139).
  skip 3.
  write: / '.'.

endform.                                           "WRITE_IN_ONE_ONLY
*&---------------------------------------------------------------------*
*&      Form  WRITE_IN_BOTH
*&---------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
form  write_in_both
      tables  in_both  type tab_both
      using   title    type c
              x_sort   type c
              x_type   type c
              x_net    type i
              x_execs  type i.

  data:
      flag_write    type c,
      c_execs2d1(8) type c,
      c_net2d1(8)   type c,
      c_gross2d1(8) type c,
      c_extra(11)   type c,
      exec_min      type p  decimals 2,
      exec_max      type p  decimals 2,
      net_min       type p  decimals 2,
      net_max       type p  decimals 2,
      t1(5)         type c  value 'Type',
      t2(50)        type c  value 'Call        ',
      t3(8)         type c  value 'Net 2/1',
      t4(11)        type c  value 'Net 2    ',
      t5(11)        type c  value 'Net 1    ',
      t6(11)        type c  value 'Net 2-1  ',
      t7(8)         type c  value 'Exec 2/1',
      t8(11)        type c  value 'Exec 2   ',
      t9(11)        type c  value 'Exec 1   ',
      t10(11)       type c  value 'Exec 2-1 ',
      t11(8)        type c  value 'Gros 2/1',
      t12(11)       type c  value 'Gross 2  ',
      t13(11)       type c  value 'Gross 1  ',
      t14(11)       type c  value 'Gross 2-1',
      t15(11)       type c  value 'Extrapol.',
      t16(32)       type c  value 'Caller      '.

* sort:
  if     ( x_sort cs 'Net 2/1'  ).
    sort in_both by net2d1 descending.
  elseif ( x_sort cs 'Net 2-1' ).
    sort in_both by net2m1 descending.
  elseif ( x_sort cs 'Exec 2/1' ).
    sort in_both by execs2d1 descending.
  elseif ( x_sort cs 'Gross 2/1' ).
    sort in_both by gross2d1 descending.
  elseif ( x_sort cs 'Extra' ).
    sort in_both by extra descending.
  else.
    sort in_both by net2d1 descending.
  endif.

*
  if     ( x_type cs 'E' ).
    exec_min =  99 / 100.
    exec_max = 101 / 100.
    net_min  =  90 / 100.
    net_max  = 110 / 100.
  elseif ( x_type cs 'S' ).
    exec_min =  99 / 100.
    exec_max = 101 / 100.
    net_min  = 0.
    net_max  = x_net.
  elseif ( x_type cs 'N' ).
    exec_min = 0.
    exec_max = x_execs.
    net_min  = 0.
    net_max  = x_net.
  else.
    exec_min = 0.
    exec_max = 100.
    net_min  = 0.
    net_max  = 100.
  endif.

  read table in_both index 1.

* Compare entries which are in both traces
  write: / 'Comparsion of calls found in both traces'.
  skip 3.

* Prozessiere alle Caller, die in beiden Traces vorkommen
  format intensified on.
  format color col_key.

  uline at 1(270).
  write at /1 '|'.
  write:
   t1,  '|'
  ,t2,  '|'
  ,t3,  '|'
  ,t4,  '|'
  ,t5,  '|'
  ,t6,  '|'
  ,t7,  '|'
  ,t8,  '|'
  ,t9,  '|'
  ,t10, '|'
  ,t11, '|'
  ,t12, '|'
  ,t13, '|'
  ,t14, '|'
  ,t15, '|'
  ,t16, '|'  .

*  uline at 1(296).

  format intensified off.
  format color off.

* data from table
  loop at in_both.

    flag_write = 'X'.
   if ( in_both-execs2d1 gt exec_min and in_both-execs2d1 lt exec_max ).
      if ( in_both-net1 lt threshld or in_both-net2 lt threshld ).
        clear flag_write.
      else.
        if ( in_both-net2d1 gt net_min and in_both-net2d1 lt net_max ).
          clear flag_write.
        endif.
      endif.
    endif.

* write:
    if ( flag_write eq 'X' ).
      c_execs2d1 = in_both-execs2d1.
      c_net2d1   = in_both-net2d1.
      c_gross2d1 = in_both-gross2d1.
      c_extra    = in_both-extra.

      write: /
            '|', at 3 in_both-typ                color col_key
           ,'|', in_both-funct     under t2      color col_key.
      if ( in_both-net2d1 > net_max or in_both-net2d1 < net_min ).
        write: '|', c_net2d1  under t3     color col_negative.
      else.
        write: '|', c_net2d1  under t3     color col_total.
      endif.
      write:
             '|', in_both-net2      under t4    color col_total
            ,'|', in_both-net1      under t5    color col_total
            ,'|', in_both-net2m1    under t6    color col_total.
      if ( in_both-execs2d1 > exec_max or in_both-execs2d1 < exec_min ).
        write: '|', c_execs2d1  under t7   color col_negative.
      else.
        write: '|', c_execs2d1  under t7   color col_normal.
      endif.
      write:
            '|', in_both-execs2    under t8    color col_normal
           ,'|', in_both-execs1    under t9    color col_normal
           ,'|', in_both-execs2m1  under t10   color col_normal
           ,'|', c_gross2d1        under t11   color col_group
           ,'|', in_both-gross2    under t12   color col_group
           ,'|', in_both-gross1    under t13   color col_group
           ,'|', in_both-gross2m1  under t14   color col_group
           ,'|', c_extra           under t15   color col_positive
           ,'|', in_both-caller    under t16   color col_key

           ,'|'.
    endif.
  endloop.

  uline at 1(270).
  skip 3.
  write: / '.'.

endform.                                               "WRITE_IN_BOTH
*&---------------------------------------------------------------------*
*&      Form  WRITE_OVERVIEW
*&---------------------------------------------------------------------*
*   Overview for both traces
*
*----------------------------------------------------------------------*
form write_overview
     using   over1  type  st_over
             over2  type  st_over
             title  type  c.

  data:
    perc_ref        type i,
    norm            type p decimals 2,
    header1(25)     type c,
    header2(25)     type c,
    header0(15)     type c,
    header1a(11)    type c,
    header1b(11)    type c,
    header2a(11)    type c,
    header2b(11)    type c,
    header3(11)     type c,
    perc1_1         like perc_ref,
    perc1_2         like perc_ref,
    perc1_3         like perc_ref,
    perc1_4         like perc_ref,
    perc1_5         like perc_ref,
    perc1_6         like perc_ref,
    perc1_7         like perc_ref,
    perc1_8         like perc_ref,
    perc1_9         like perc_ref,
    perc1_10        like perc_ref,
    perc2_1         like perc_ref,
    perc2_2         like perc_ref,
    perc2_3         like perc_ref,
    perc2_4         like perc_ref,
    perc2_5         like perc_ref,
    perc2_6         like perc_ref,
    perc2_7         like perc_ref,
    perc2_8         like perc_ref,
    perc2_9         like perc_ref,
    perc2_10        like perc_ref,
    perc12_1        like perc_ref,
    perc12_2        like perc_ref,
    perc12_3        like perc_ref,
    perc12_4        like perc_ref,
    perc12_5        like perc_ref,
    perc12_6        like perc_ref,
    perc12_7        like perc_ref,
    perc12_8        like perc_ref,
    perc12_9        like perc_ref,
    perc12_10       like perc_ref.

  norm = 100.



* percentages:

*  perc1_2   = over1-sum2  / over1-sum10 * norm.
*  perc1_3   = over1-sum3  / over1-sum10 * norm.
*  perc1_4   = over1-sum4  / over1-sum10 * norm.
*  perc1_5   = over1-sum5  / over1-sum10 * norm.
*  perc1_6   = over1-sum6  / over1-sum10 * norm.
*  perc1_7   = over1-sum7  / over1-sum10 * norm.
*  perc1_8   = over1-sum8  / over1-sum10 * norm.
*  perc1_9   = over1-sum9  / over1-sum10 * norm.
*  perc1_10  = over1-sum10 / over1-sum10 * norm.
*
*
*  perc2_2   = over2-sum2  / over2-sum10 * norm.
*  perc2_3   = over2-sum3  / over2-sum10 * norm.
*  perc2_4   = over2-sum4  / over2-sum10 * norm.
*  perc2_5   = over2-sum5  / over2-sum10 * norm.
*  perc2_6   = over2-sum6  / over2-sum10 * norm.
*  perc2_7   = over2-sum7  / over2-sum10 * norm.
*  perc2_8   = over2-sum8  / over2-sum10 * norm.
*  perc2_9   = over2-sum9  / over2-sum10 * norm.
*  perc2_10  = over2-sum10 / over2-sum10 * norm.
*
*
*  perc12_2  = over2-sum2  / over1-sum2  * norm.
*  perc12_3  = over2-sum3  / over1-sum3  * norm.
*  perc12_4  = over2-sum4  / over1-sum4  * norm.
*  perc12_5  = over2-sum5  / over1-sum5  * norm.
*  perc12_6  = over2-sum6  / over1-sum6  * norm.
*  perc12_7  = over2-sum7  / over1-sum7  * norm.
*  perc12_8  = over2-sum8  / over1-sum8  * norm.
*  perc12_9  = over2-sum9  / over1-sum9  * norm.
*  perc12_10 = over2-sum10 / over2-sum10 * norm.


* Header:
  header1  = 'Trace1'.
  header2  = 'Trace2'.
  header0  = '                      '.
  header1a = 'Net time1'.
  header1b = 'Percentage1'.
  header2a = 'Net time2'.
  header2b = 'Percentage 2'.
  header3  = 'Ratio 2-1   '.

* write: output
  format reset.
  skip 2.
  write: / title.
  skip.

  format intensified on.
  format color col_key.
  uline at 1(89).
  write: at /1 '|'.
  write:   '                |',
           header2, '|',
           header1, '|             |'.

  write at /1 '|'.
  write:   header0 ,'|',
           header1a,'|',
           header1b,'|',
           header2a,'|',
           header2b,'|',
           header3 ,'|'.

*  uline at 1(87).
  format intensified off.


  if ( over1-sum10 le '0' ).
    over1-sum10 = 1.
  endif.
  if ( over2-sum10 le '0' ).
    over2-sum10 = 1.
  endif.


* 10. Block:
  format color col_total.
  if ( over1-sum10 > 0  or over2-sum10 > 0 ).
    perc1_10   = over1-sum10  / over1-sum10 * norm.
    perc2_10   = over2-sum10  / over2-sum10 * norm.
    if (  over1-sum10 > 0 ).
      perc12_10  = over2-sum10  / over1-sum10  * norm.
    endif.

    write  at /1  '|'.
    write:         over1-text10 under header0,
              '|', over2-sum10  under header1a,
              '|', perc2_10     under header1b,
              '|', over1-sum10  under header2a,
              '|', perc1_10     under header2b,
              '|', perc12_10    under header3,
              '|'.
  endif.

  format color col_key.
* 1. Block:
  if ( over1-sum1 > 0  or over2-sum1 > 0 ).
    perc1_1   = over1-sum1  / over1-sum10 * norm.
    perc2_1   = over2-sum1  / over2-sum10 * norm.
    if (  over1-sum1 > 0 ).
      perc12_1  = over2-sum1  / over1-sum1  * norm.
    endif.
    write: /  '|', over1-text1  under header0,
              '|', over2-sum1   under header1a,
              '|', perc2_1      under header1b,
              '|', over1-sum1   under header2a,
              '|', perc1_1      under header2b,
              '|', perc12_1     under header3,
              '|'.
  endif.

* 2. Block:
  if ( over1-sum2 > 0  or over2-sum2 > 0 ).
    perc1_2   = over1-sum2  / over1-sum10 * norm.
    perc2_2   = over2-sum2  / over2-sum10 * norm.
    if (  over1-sum2 > 0 ).
      perc12_2  = over2-sum2  / over1-sum2  * norm.
    endif.
    write: /  '|', over1-text2  under header0,
              '|', over2-sum2   under header1a,
              '|', perc2_2      under header1b,
              '|', over1-sum2   under header2a,
              '|', perc1_2      under header2b,
              '|', perc12_2     under header3,
              '|'..
  endif.

* 3. Block:
  if ( over1-sum3 > 0  or over2-sum3 > 0 ).
    perc1_3   = over1-sum3  / over1-sum10 * norm.
    perc2_3   = over2-sum3  / over2-sum10 * norm.
    if (  over1-sum3 > 0 ).
      perc12_3  = over2-sum3  / over1-sum3  * norm.
    endif.
    write: /  '|', over1-text3  under header0,
              '|', over2-sum3   under header1a,
              '|', perc2_3      under header1b,
              '|', over1-sum3   under header2a,
              '|', perc1_3      under header2b,
              '|', perc12_3     under header3,
              '|'.
  endif.

* 4. Block:
  if ( over1-sum4 > 0  or over2-sum4 > 0 ).
    perc1_4   = over1-sum4  / over1-sum10 * norm.
    perc2_4   = over2-sum4  / over2-sum10 * norm.
    if (  over1-sum4 > 0 ).
      perc12_4  = over2-sum4  / over1-sum4  * norm.
    endif.
    write: /  '|',  over1-text4  under header0,
              '|', over2-sum4   under header1a,
              '|', perc2_4      under header1b,
              '|', over1-sum4   under header2a,
              '|', perc1_4      under header2b,
              '|', perc12_4     under header3,
              '|'.
  endif.

* 5. Block:
  if ( over1-sum5 > 0  or over2-sum5 > 0 ).
    perc1_5   = over1-sum5  / over1-sum10 * norm.
    perc2_5   = over2-sum5  / over2-sum10 * norm.
    if (  over1-sum5 > 0 ).
      perc12_5  = over2-sum5  / over1-sum5  * norm.
    endif.
    write: /  '|', over1-text5  under header0,
              '|', over2-sum5   under header1a,
              '|', perc2_5      under header1b,
              '|', over1-sum5   under header2a,
              '|', perc1_5      under header2b,
              '|', perc12_5     under header3,
              '|'.
  endif.

* 6. Block:
  if ( over1-sum6 > 0  or over2-sum6 > 0 ).
    perc1_6   = over1-sum6  / over1-sum10 * norm.
    perc2_6   = over2-sum6  / over2-sum10 * norm.
    if (  over1-sum6 > 0 ).
      perc12_6  = over2-sum6  / over1-sum6  * norm.
    endif.
    write: / '|', over1-text6  under header0,
             '|', over2-sum6   under header1a,
             '|', perc2_6      under header1b,
             '|', over1-sum6   under header2a,
             '|', perc1_6      under header2b,
             '|', perc12_6     under header3,
             '|'.
  endif.


* 7. Block:
  if ( over1-sum7 > 0  or over2-sum7 > 0 ).
    perc1_7   = over1-sum7  / over1-sum10 * norm.
    perc2_7   = over2-sum7  / over2-sum10 * norm.
    if (  over1-sum7 > 0 ).
      perc12_7  = over2-sum7  / over1-sum7  * norm.
    endif.

    write: /  '|', over1-text7  under header0,
              '|', over2-sum7   under header1a,
              '|', perc2_7      under header1b,
              '|', over1-sum7   under header2a,
              '|', perc1_7      under header2b,
              '|', perc12_7     under header3,
              '|'.
  endif.

* 8. Block:
  if ( over1-sum8 > 0  or over2-sum8 > 0 ).
    perc1_8   = over1-sum8  / over1-sum10 * norm.
    perc2_8   = over2-sum8  / over2-sum10 * norm.
    if (  over1-sum8 > 0 ).
      perc12_8  = over2-sum8  / over1-sum8  * norm.
    endif.

    write: /  '|', over1-text8  under header0,
              '|', over2-sum8   under header1a,
              '|', perc2_8      under header1b,
              '|', over1-sum8   under header2a,
              '|', perc1_8      under header2b,
              '|', perc12_8     under header3,
              '|'.
  endif.

* 9. Block:
  if ( over1-sum9 > 0  or over2-sum9 > 0 ).
    perc1_9   = over1-sum9  / over1-sum10 * norm.
    perc2_9   = over2-sum9  / over2-sum10 * norm.
    if (  over1-sum9 > 0 ).
      perc12_9  = over2-sum9  / over1-sum9  * norm.
    endif.

    format color col_background.
    write at /1 '|'.
    write:        over1-text9  under header0,
             '|', over2-sum9   under header1a,
             '|', perc2_9      under header1b,
             '|', over1-sum9   under header2a,
             '|', perc1_9      under header2b,
             '|', perc12_9     under header3,
             '|'.
  endif.



* 11. Block:
  if ( over1-sum3 > 0  or over2-sum3 > 0 ).
    perc1_3   = over1-sum3  / over1-sum10 * norm.
    perc2_3   = over2-sum3  / over2-sum10 * norm.
    if (  over1-sum3 > 0 ).
      perc12_3  = over2-sum3  / over1-sum3  * norm.
    endif.
    format color col_background.
    write at /1  '|'.
    write:         over1-text11 under header0,
              '|', over2-sum11  under header1a,
              '|'               under header1b,
              '|', over1-sum11  under header2a,
              '|'               under header2b,
              '|'               under header3,
              '|'.
  endif.
  format reset.


  uline at 1(89).
  skip 3.
  write: / '.'.

endform.                                               "WRITE_OVERVIEW
*&---------------------------------------------------------------------*
*&      Form  WRITE_IN_BOTH
*&---------------------------------------------------------------------*
*
**----------------------------------------------------------------------
*
*form  output
*      tables  in_both  type tab_both
*      using   auto     type c
*              over1    type st_over
*              over2    type st_over.
*
*  data:
*    in_both1         type  tab_both   with header line,
*    too_many_exec    type  tab_both   with header line,
*    too_few_exec     type  tab_both   with header line,
*    nonlinear1       type  tab_both   with header line,
*    strange_exec     type  tab_both   with header line,
*    nonlinear2       type  tab_both   with header line,
*
*    new_trace        type  tab_trace,
*    wa               type  st_trace,
*    f_exec_high      type  f,
*    f_exec_low       type  f,
*    f_net_high       type  f,
*    f_net_low        type  f,
*    fdummy1          type  f,
*    fdummy           type  f,
*    execs            type  i.
*
*
**  SPECIAL OUTPUT:------------------------------------------------
**  check for nonlinearity
**
*  if ( auto eq 'NONLINEAR' ).
*    f_exec_high = ( 11 * r_execs  ) / 10.
*    f_exec_low  = (  9 * r_execs )  / 10.
*
*    over1-text3 = 'Too many executions:'.
*    over2-text3 = 'Too many executions:'.
*    over1-text4 = 'Nonlinear1         :'.
*    over2-text4 = 'Nonlinear1         :'.
*    over1-text5 = 'Nonlinear1b        :'.
*    over2-text5 = 'Nonlinear1b        :'.
*    over1-text6 = 'Strange No executions:'.
*    over2-text6 = 'Strange No executions:'.
*    over1-text7 = 'Nonlinear2         :'.
*    over2-text7 = 'Nonlinear2         :'.
*    over1-text8 = 'Nonlinear2b        :'.
*    over2-text8 = 'Nonlinear2b        :'.
*
** compare number of executions:
*    loop at in_both.
*      execs = in_both-execs2d1.
*
** too many executions !!!!
*      if   ( execs gt f_exec_high ).
*        append in_both to too_many_exec.
*        over1-sum3  = over1-sum3 + in_both-net1.
*        over2-sum3  = over2-sum3 + in_both-net2.
*
** executions increased by factor of r_execs,
*      elseif ( execs ge f_exec_low and execs le f_exec_high ).
*        if ( in_both-net2d1 gt r_net ).
*          append in_both to nonlinear1.
*          over1-sum4 = over1-sum4 + in_both-net1.
*          over2-sum4 = over2-sum4 + in_both-net2.
*        else.
*          over1-sum5 = over1-sum5 + in_both-net1.
*          over2-sum5 = over2-sum5 + in_both-net2.
*        endif.
*
** executions between 1 and r_ratio, why ??
*      elseif ( execs ge 2 and execs le f_exec_low ).
*        append in_both to strange_exec.
*        over1-sum6 = over1-sum6 + in_both-net1.
*        over2-sum6 = over2-sum6 + in_both-net2.
*
** executions not increased,
*      elseif ( execs lt 2 ).
*        if ( in_both-net2d1 gt r_net ).
*          append in_both to nonlinear2.
*          over1-sum7 = over1-sum7 + in_both-net1.
*          over2-sum7 = over2-sum7 + in_both-net2.
*        else.
*          over1-sum8 = over1-sum8 + in_both-net1.
*          over2-sum8 = over2-sum8 + in_both-net2.
*        endif.
*      endif.
*    endloop.
*    over1-sum9 = 1.
*    over2-sum9 = 1.
*
**    perform write_overview
**            using   over1   over2
**                    'Filter: nonlinear'.
*
*    sort too_many_exec by execs2d1 descending.
*    perform  write_in_both
*             tables  too_many_exec
*             using   'No of execs higher than r_execs'.
*
*    sort nonlinear1 by net2d1 descending.
*    perform  write_in_both
*             tables  nonlinear1
*             using   'No of execs increased linear, time nonlinear'.
*
*    sort strange_exec by execs2d1 descending.
*    perform  write_in_both
*             tables  strange_exec
*             using 'Strange number of executions'.
*
*    sort nonlinear2 by net2d1 descending.
*    perform  write_in_both
*             tables  nonlinear2
*             using   'No of execs unchanged, t nonlinearly increased'.
*
** test for equivalence:
*-------------------------------------------------
**
*  elseif ( auto eq 'EQUI' ).
*    f_exec_high = ( 101 * r_execs ) / 100.
*    f_exec_low  = (  99 * r_execs ) / 100.
*    f_net_high  = ( 120 * r_net   ) / 100.
*    f_net_low   = (  80 * r_net   ) / 100.
*
*    over1-text3 = 'Too many executions:'.
*    over2-text3 = 'Too many executions:'.
*    over1-text4 = 'Equal but expensive:'.
*    over2-text4 = 'Equal but expensive:'.
*    over1-text5 = 'Equal not expensive:'.
*    over2-text5 = 'Equal not expensive:'.
*    over1-text6 = 'Less executions    :'.
*    over2-text6 = 'Less executions    :'.
*
*
** compare number of executions:
*    loop at in_both.
*      execs = in_both-execs2d1.
*
** too many executions !!!!
*      if   ( execs gt f_exec_high ).
*        append in_both to too_many_exec.
*        over1-sum3 = over1-sum3 + in_both-net1.
*        over2-sum3 = over2-sum3 + in_both-net2.
*
** executions increased by factor of r_execs,
*      elseif ( execs ge f_exec_low and execs le f_exec_high ).
*        if ( in_both-net2d1 gt f_net_high or
*             in_both-net2d1 lt f_net_low  ).
*          append in_both to nonlinear1.
*          over1-sum4 = over1-sum4 + in_both-net1.
*          over2-sum4 = over2-sum4 + in_both-net2.
*        else.
*          over1-sum5 = over1-sum5 + in_both-net1.
*          over2-sum5 = over2-sum5 + in_both-net2.
*        endif.
*
** executions between 1 and r_ratio, why ??
*      elseif ( execs le f_exec_low ).
*        append in_both to too_few_exec.
*        over1-sum6 = over1-sum6 + in_both-net1.
*        over2-sum6 = over2-sum6 + in_both-net2.
*      endif.
*    endloop.
*
*    over1-sum7 = 1.
*    over2-sum7 = 1.
*    over1-sum8 = 1.
*    over2-sum8 = 1.
*    over1-sum9 = 1.
*    over2-sum9 = 1.
*
**    perform  write_overview
**             using over1  over2
**                   'Filter:  equivalent'.
*
*    sort too_many_exec by execs2d1 descending.
*    perform  write_in_both
*             tables  too_many_exec
*             using   'No of execs increased'.
*
*    sort nonlinear1 by net2d1 descending.
*    perform  write_in_both
*             tables  nonlinear1
*             using   'No of execs unchanged, time increased'.
*
*    sort too_few_exec by execs2d1 ascending.
*    perform  write_in_both
*             tables  too_few_exec
*             using 'Number of executions decreased'.
*
**
** default output:------------------------------------------------------
**
*  else.
*    loop at in_both.
*      if ( in_both-net2d1 gt r_net ).
*        append in_both to in_both1.
*      endif.
*    endloop.
*    sort in_both1 by extra descending.
*
**    perform write_overview
**            using  over1  over2.
*
*    perform  write_in_both
*            tables  in_both1
*            using   ' '.
*
*  endif.
*endform.                                             "OUTPUT
*&---------------------------------------------------------------------*
*&      Form  READ_LOCAL_FILE
*&---------------------------------------------------------------------*
*       Read datafile from local PC file:
*       NOTE the function allows quite a few types in the interface
*       BUT  only ASC ... is programed !!!!
*
*       WK1: spreadsheet format !!
*----------------------------------------------------------------------*
form read_local_file
     tables   file_tab    type  tab_file
     using    p_file      type  rlgrap-filename.

data:
  s_file   type  string.
DATA l_fname TYPE STRING.

  if ( sys_type eq '4.6' ).

    l_fname = p_file.
    CALL METHOD cl_gui_frontend_services=>gui_upload
         EXPORTING
           filename = l_fname
           filetype = 'ASC'
         CHANGING
           data_tab = file_tab[]
         EXCEPTIONS
           others = 8.

*  call function 'WS_UPLOAD'
*   exporting
**     CODEPAGE                      = ' '
*      filename                      = p_file
*      filetype                      = 'ASC'
**     HEADLEN                       = ' '
**     LINE_EXIT                     = ' '
**     TRUNCLEN                      = ' '
**     USER_FORM                     = ' '
**     USER_PROG                     = ' '
**     DAT_D_FORMAT                  = ' '
**   IMPORTING
**     FILELENGTH                    =
*    tables
*      data_tab                      =  file_tab
**   EXCEPTIONS
**     CONVERSION_ERROR              = 1
**     FILE_OPEN_ERROR               = 2
**     FILE_READ_ERROR               = 3
**     INVALID_TYPE                  = 4
**     NO_BATCH                      = 5
**     UNKNOWN_ERROR                 = 6
**     INVALID_TABLE_WIDTH           = 7
**     GUI_REFUSE_FILETRANSFER       = 8
**     CUSTOMER_ERROR                = 9
**     OTHERS                        = 10
*     .

    if sy-subrc <> 0.
    endif.
  else.
    s_file = p_file.
    l_fname = s_file.
    CALL METHOD cl_gui_frontend_services=>gui_upload
         EXPORTING
           filename = l_fname
           filetype = 'ASC'
         CHANGING
           data_tab = file_tab[]
         EXCEPTIONS
           others = 8.
*
*    CALL FUNCTION 'GUI_UPLOAD'
*      EXPORTING
*        FILENAME                  = s_file
**   FILETYPE                      = 'ASC'
**   HAS_FIELD_SEPARATOR           = ' '
**   HEADER_LENGTH                 = 0
**   READ_BY_LINE                  = 'X'
**   DAT_MODE                      = ' '
** IMPORTING
**   FILELENGTH                    =
**   HEADER                        =
*      TABLES
*        DATA_TAB                  = file_tab
** EXCEPTIONS
**   FILE_OPEN_ERROR               = 1
**   FILE_READ_ERROR               = 2
**   NO_BATCH                      = 3
**   GUI_REFUSE_FILETRANSFER       = 4
**   INVALID_TYPE                  = 5
**   NO_AUTHORITY                  = 6
**   UNKNOWN_ERROR                 = 7
**   BAD_DATA_FORMAT               = 8
**   HEADER_NOT_ALLOWED            = 9
**   SEPARATOR_NOT_ALLOWED         = 10
**   HEADER_TOO_LONG               = 11
**   UNKNOWN_DP_ERROR              = 12
**   ACCESS_DENIED                 = 13
**   DP_OUT_OF_MEMORY              = 14
**   DISK_FULL                     = 15
**   DP_TIMEOUT                    = 16
**   OTHERS                        = 17
              .
    IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

  endif.
endform.                    "read_local_file
*&---------------------------------------------------------------------*
*&      Form  READ_FILE
*&---------------------------------------------------------------------*
*       Read data from application server
*----------------------------------------------------------------------*
*      -->P_FILE1  text                                                *
*----------------------------------------------------------------------*
*form read_file
*     using    p_file1
*     tables   file_tab.
*
*  open dataset p_file1 in text mode.
*  if sy-subrc <> 0.
*    write: / 'File', p_file1, 'not found'.
*  endif.
*
*endform.
*&---------------------------------------------------------------------*
