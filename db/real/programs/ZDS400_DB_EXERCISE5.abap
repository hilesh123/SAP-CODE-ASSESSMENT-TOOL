REPORT ZDS400_EXERCISE5.

parameters: rows type i default 1000.

************************************************************************
************************************************************************
************************EXERCISE 5 (Slide 41, rule 3)*******************
************************************************************************
************************************************************************
*******Compare Single **************************************************
*********Single Selects ************************************************
*********FOR ALL ETRIES ************************************************
*********Ranges*********************************************************
************************************************************************
************************************************************************
*******Table used for select : ZDS400_TAB2******************************
************************************************************************
************************************************************************
************************************************************************







tables: zds400_tab2.

data: zds400_tab2_tab like zds400_tab2 occurs 0 with header line,
      begin of guid_tab occurs 0,
         guid like SYSUUID-C22,
      end of guid_tab,
      time1 like sy-tabix,
      time2 like sy-tabix,
      dbcnt like sy-tabix.

ranges: guid_range for SYSUUID-C22.





************************************************************************
********SINGLE-SELECT***************************************************
************************************************************************


*select some guid which were are later searching for
perform get_guids using rows.

***start time measurement
perform mess_start.


dbcnt = 0.
loop at guid_tab.

  select single * from zds400_tab2 where guid = guid_tab-guid.

  dbcnt = dbcnt + sy-dbcnt.

endloop.


***end time measurement
perform mess_stop using
'***SINGLE SELECT:*******************************************'.









************************************************************************
***********FOR ALL ENTRIES**********************************************
************************************************************************

*select some guid which were are later searching for
perform get_guids using rows.


***start time measurement
perform mess_start.



***read data using FOR ALL ENTRIES

select * from zds400_tab2 for all entries in guid_tab
where guid = guid_tab-guid
*  and guid = guid_tab-guid.  "this would force an "or"
%_hints oracle '&max_in_blocking_factor 40&'.
*problem if kernel prefers in instead of or
*due to a to high default value for max_in_blocking_factor of 1000
*you can see from the ranges further down what happens if the statement
*gets a to big ranges

*Concerning the hint
*hopefully the for all entries hint does not cause a dump in other syst.
*note 48230 does not sound very promising
*if the hint dumps then try this one
*%_hints oracle '&prefer_in_itab_opt 1&&max_in_blocking_factor 40&'.
*or try that one
*%_hints oracle '&prefer_in_itab_opt 0&'.
*else change the where-clause in a way that it contains more than one
*column of the for-all-entries tab, e.g.
*where guid = guid_tab-guid and
*      guid = guid_tab-guid.

endselect.

dbcnt = sy-dbcnt.


perform mess_stop using
'***FOR ALL ENTRIES:*****************************************'.









************************************************************************
************************************************************************
********RANGE-SELECT****************************************************
************************************************************************
************************************************************************



*select some guid which were are later searching for
perform get_guids using rows.


*fill range tgable for range select.
dbcnt = 0.
loop at guid_tab.
  guid_range-low = guid_tab-guid.
  guid_range-sign = 'I'.
  guid_range-option = 'EQ'.
  append guid_range.
endloop.

***start time measurement
perform mess_start.

select * from zds400_tab2 where guid in guid_range.
endselect.

dbcnt = sy-dbcnt.


***end time measurement
perform mess_stop using
'***RANGE SELECT:*******************************************'.






*&---------------------------------------------------------------------*
*&      Form  get_guids
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_guids using how_many.

  select guid from zds400_tab2 into table guid_tab up to how_many rows.

ENDFORM.                    " get_guids


*---------------------------------------------------------------------*
*       FORM mess_start                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form mess_start.
  get run time field time1.
endform.


*---------------------------------------------------------------------*
*       FORM mess_stop                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  STRING                                                        *
*---------------------------------------------------------------------*
form mess_stop using string.

  data: time_per_row like sy-tabix.


  get run time field time2.
  time2 = time2 - time1.




  if dbcnt = 0. dbcnt = 1. endif.
  time_per_row = time2 / dbcnt.

write: / '------------------------------------------------------------'.
write: / '************************************************************'.
  write: / string.
write: / '************************************************************'.
write: / '************************************************************'.
  write: / '***Rows selected:        ', dbcnt.
  write: / '***Ellapse time (us):    ', time2.
  write: / '***Ellapse time row (us):', time_per_row.
write: / '************************************************************'.
write: / '------------------------------------------------------------'.



endform.
