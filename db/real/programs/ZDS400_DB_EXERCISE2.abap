REPORT ZDS400_EXERCISE2 .

************************************************************************
************************************************************************
********************************EXERCISE 2 (Slide 14)*******************
************************************************************************
************************************************************************
*************Comparison of *********************************************
************************************************************************
*************SELECT .. ENDSELECT   and   SELECT INTO TABLE**************
************************************************************************
************************************************************************
************************************************************************
************************************************************************


tables: zds400_tab1.

data: zds400_tab1_tab like zds400_tab1 occurs 0 with header line,
      time1 like sy-tabix, time2 like sy-tabix, dbcnt like sy-dbcnt.


**************SELECT without use of into table*************************
perform mess_start.
select * from zds400_tab1.
  append zds400_tab1 to zds400_tab1_tab.
endselect.
dbcnt = sy-dbcnt.
perform mess_stop using 'SELECT/ENDSELECT'.
refresh zds400_tab1_tab.




**************SELECT with use of into table*************************

perform mess_start.
select * from zds400_tab1 into table zds400_tab1_tab.
dbcnt = sy-dbcnt.
perform mess_stop using 'SELECT INTO TABLE'.


form mess_start.
***start time measurement
  get run time field time1.
endform.



form mess_stop using string.
data: time_per_row like sy-tabix.

***end time measurement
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
