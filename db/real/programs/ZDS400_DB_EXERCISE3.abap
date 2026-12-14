REPORT ZDS400_EXERCISE3 .

************************************************************************
************************************************************************
********************************EXERCISE 3 (Slide 28)*******************
************************************************************************
************************************************************************
*************Comparison of *********************************************
************************************************************************
*************SELECT *  and   *******************************************
*************SELECT <index column> and**********************************
*************SELECT <table column>**************************************
************************************************************************
************************************************************************



tables: zds400_tab1.

data: mylname like zds400_tab1-lname, "variable for select lname
      myphone like zds400_tab1-phone, "variable for select phone
      time1 like sy-tabix,            "variables for time measurements
      time2 like sy-tabix.



************************************************************************
************************************************************************
**********Compare different selects, look for the runtime***************
**********and look for the difference in the SQL-Trace (ST05)***********
************************************************************************
************************************************************************
**********Look at the SELECT below and do the same for 2 other**********
**********SELECTs which are shown in comments
************************************************************************
************************************************************************


************************************************************************
****Select *      ******************************************************
************************************************************************

*start time measurement
perform mess_start.

SELECT * from ZDS400_tab1 where lname like 'A%'.
endselect.

perform mess_stop using 'SELECT *   '.



************************************************************************
****Select LNAME  ******************************************************
************************************************************************

*start time measurement
perform mess_start.

SELECT LNAME into mylname from ZDS400_tab1 where lname like 'A%'.
endselect.

perform mess_stop using 'SELECT LNAME'.




************************************************************************
****Select LNAME  ******************************************************
************************************************************************

*start time measurement
perform mess_start.

SELECT phone into myphone from ZDS400_tab1 where lname like 'A%'.
endselect.


perform mess_stop using 'SELECT PHONE'.






form mess_start.
***start time measurement
  get run time field time1.
endform.



form mess_stop using string.
data: time_per_row like sy-tabix,
      dbcnt like sy-tabix.

***end time measurement
  get run time field time2.
  time2 = time2 - time1.
  dbcnt = sy-dbcnt.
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
