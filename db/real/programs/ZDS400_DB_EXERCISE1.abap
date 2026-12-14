REPORT ZDS400_EXERCISE1 .

************************************************************************
************************************************************************
********************************EXERCISE 1 (Slide 11)*******************
************************************************************************
************************************************************************
*************Practical exercise for 8 different query types*************
************************************************************************
*************Which columns of an index can be used for the queries?*****
************************************************************************
************************************************************************
*************Used table: ZDS400_TAB1************************************
*************Table columns: LNAME, FNAME, CITY_CODE, CITY, STREET, PHONE
*************Index columns: LNAME, CITY, STREET*************************
************************************************************************
************************************************************************


*******1.
*******SELECT * from ...
*******where lname = 'MEIER' and street = 'TURNVATERJAHNSTRASSE'.

*******2.
*******SELECT * from ...
*******where city = 'KOELN' and street = 'TURNVATERJAHNSTRASSE'.

*******3.
*******SELECT * from ...
*******where lname = 'MEIER' and city = 'KOELN'.

*******4.
*******SELECT * from ...
*******where lname = 'MEIER' and city in ('KOELN', 'MAINZ', 'FRANKFURT',
*******'BERLIN') and
*******street = 'TURNVATERJAHNSTRASSE'.

*******5.
*******SELECT * from ...
*******where lname = 'MEIER' and city between 'KOELN' and 'MAINZ' and
*******street = 'TURNVATERJAHNSTRASSE'.

*******6.
*******SELECT * from ...
*******where lname = 'MEIER' and city like 'K%' and street =
*******'TURNVATERJAHNSTRASSE'.

*******7.
*******SELECT * from ...
*******where lname = 'MEIER' and city in ('KOELN', 'MAINZ', 'FRANKFURT',
*******'BERLIN')
*******and street in ('KARLSTRASSE', 'SACKGASSE', 'EINBAHNSTRASSE',
*******'TURNVATERJAHNSTRASSE').

*******8.
*******SELECT * from ...
*******where lname = 'MEIER' and city <> 'WASHINGTON' and street =
*******'TURNVATERJAHNSTRASSE'.


tables: ZDS400_TAB1.

data: time1 like sy-tabix, time2 like sy-tabix, dbcnt like sy-dbcnt.




*******1.
perform mess_start.
SELECT * from ZDS400_TAB1
where lname = 'MEIER' and street = 'TURNVATERJAHNSTRASSE'.
endselect.
perform mess_stop using 'SELECT 1'.

*******2.
perform mess_start.
SELECT * from ZDS400_TAB1
where city = 'KOELN' and street = 'TURNVATERJAHNSTRASSE'.
endselect.
perform mess_stop using 'SELECT 2'.

*******3.
perform mess_start.
SELECT * from ZDS400_TAB1
where lname = 'MEIER' and city = 'KOELN'.
endselect.
perform mess_stop using 'SELECT 3'.

*******4.
perform mess_start.
SELECT * from ZDS400_TAB1
where lname = 'MEIER' and city in ('KOELN', 'MAINZ', 'FRANKFURT',
'BERLIN') and
street = 'TURNVATERJAHNSTRASSE'.
endselect.
perform mess_stop using 'SELECT 4'.

*******5.
perform mess_start.
SELECT * from ZDS400_TAB1
where lname = 'MEIER' and city between 'KOELN' and 'MAINZ' and
street = 'TURNVATERJAHNSTRASSE'.
endselect.
perform mess_stop using 'SELECT 5'.

*******6.
perform mess_start.
SELECT * from ZDS400_TAB1
where lname = 'MEIER' and city like 'K%' and street =
'TURNVATERJAHNSTRASSE'.
endselect.
perform mess_stop using 'SELECT 6'.

*******7.
perform mess_start.
SELECT * from ZDS400_TAB1
where lname = 'MEIER' and city in ('KOELN', 'MAINZ', 'FRANKFURT',
'BERLIN')
and street in ('KARLSTRASSE', 'SACKGASSE', 'EINBAHNSTRASSE',
'TURNVATERJAHNSTRASSE').
endselect.
perform mess_stop using 'SELECT 7'.

*******8.
perform mess_start.
SELECT * from ZDS400_TAB1
where lname = 'MEIER' and city <> 'WASHINGTON' and street =
'TURNVATERJAHNSTRASSE'.
endselect.
perform mess_stop using 'SELECT 8'.



form mess_start.
***start time measurement
  get run time field time1.
endform.



form mess_stop using string.
data: time_per_row like sy-tabix.

***end time measurement
  get run time field time2.
  dbcnt = sy-dbcnt.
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
