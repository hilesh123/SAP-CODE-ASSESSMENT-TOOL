REPORT ZDS400_EXERCISE4 .

************************************************************************
************************************************************************
*************************EXERCISE 4 (Slide 41, rule 3)******************
************************************************************************
************************************************************************
*****************Compare Array-Insert with Single-Insert****************
************************************************************************
************************************************************************
*****************Then compare Array-Insert with 1 index*****************
*****************with Array-Insert with 4 indexes***********************
************************************************************************
************************************************************************
*****************Use GUIDs for uniqueness*******************************
************************************************************************
************************************************************************
*****************Table with one index : ZDS400_TAB2*********************
*****************Table with 3 indexes:  ZDS400_TAB3*********************
************************************************************************
************************************************************************
************************************************************************
************************************************************************






tables: zds400_tab2, zds400_tab3.

data: zds400_tab2_tab like zds400_tab2 occurs 0 with header line,
      zds400_tab3_tab like zds400_tab3 occurs 0 with header line,
      time1 like sy-tabix,
      time2 like sy-tabix,
      dbcnt like sy-tabix,
      how_many_rows like sy-tabix value 500.


************************************************************************
************************************************************************
***********ARRAY-INSERT on table with 1 index***************************
************************************************************************
************************************************************************


*fill internal table with test data.
perform fill_data.


***start time measurement
perform mess_start.


****execute array insert
   insert zds400_tab2 from table zds400_tab2_tab.



dbcnt = sy-dbcnt.
commit work.




***end time measurement
perform mess_stop using
'***ARRAY INSERT on table with 1 index:**********************'.





************************************************************************
************************************************************************
********SINGLE-INSERT on table with 1 index*****************************
************************************************************************
************************************************************************


refresh zds400_tab2_tab.

***Fill table with test_data
perform fill_data.


***start time measurement
perform mess_start.



dbcnt = 0.
loop at zds400_tab2_tab.

   insert zds400_tab2 from zds400_tab2_tab.

   dbcnt = dbcnt + sy-dbcnt.

endloop.
commit work.


***end time measurement
perform mess_stop using
'***SINGLE INSERT on table with 1 index:*********************'.






************************************************************************
************************************************************************
***********ARRAY-INSERT on table with 4 indexes*************************
************************************************************************
************************************************************************


*fill internal table with test data.
perform fill_data.


***start time measurement
perform mess_start.


****execute array insert

insert zds400_tab3 from table zds400_tab2_tab.


dbcnt = sy-dbcnt.
commit work.




***end time measurement
perform mess_stop using
'***ARRAY INSERT on table with 4 indexes:********************'.







************************************************************************
************************************************************************
***********ARRAY-INSERT on table with 1 index with DUPRECS**************
************************************************************************
************************************************************************


*fill internal table with test data.
perform fill_data.



****execute array insert first time to get DUPRECS afterwards
   insert zds400_tab2 from table zds400_tab2_tab.


***start time measurement
perform mess_start.


****execute array insert second time and get DUPRECS
   insert zds400_tab2 from table zds400_tab2_tab
   accepting duplicate keys.


dbcnt = sy-dbcnt.
commit work.


***end time measurement
perform mess_stop using
'***ARRAY INSERT on table with 1 index and DUPRECS:**********'.









************************************************************************
************************************************************************
***********ARRAY-MODIFY ************************************************
************************************************************************
************************************************************************


*fill internal table with test data.
perform fill_data.


***start time measurement
perform mess_start.


****execute array insert

   modify zds400_tab2 from table zds400_tab2_tab.


dbcnt = sy-dbcnt.
commit work.


***end time measurement
perform mess_stop using
'***ARRAY MODIFY ********************************************'.





*---------------------------------------------------------------------*
*       FORM fill_data                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form fill_data.
  data: guid like SYSUUID-C22,
        time_per_row like sy-tabix.

  refresh: zds400_tab2_tab.

***Fill some columns with nonsense data
  zds400_tab2_tab-somedata     = 'SOMETEXTTOBRINGSOMEDATAINCOLUMN'.
  zds400_tab2_tab-somemoredata =
                          'SOMEMORETEXTTOBRINGSOMEDATAINNEXTCOLUMN'.
  zds400_tab2_tab-some_dec     = 1234567890.
  zds400_tab2_tab-some_numc    = '1234567890'.

  do how_many_rows times.

    "generate GUID to fullfill uniqueness constraint

    CALL FUNCTION 'SYSTEM_UUID_C22_CREATE'
         IMPORTING
              UUID_C22 = guid.

    zds400_tab2_tab-guid = guid.
    append zds400_tab2_tab.
  enddo.

endform.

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
  write: / '***Rows inserted:        ', dbcnt.
  write: / '***Ellapse time (us):    ', time2.
  write: / '***Ellapse time row (us):', time_per_row.
write: / '************************************************************'.
write: / '------------------------------------------------------------'.


endform.
...
