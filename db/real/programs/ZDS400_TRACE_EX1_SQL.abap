REPORT ZDS400_TRACE_EX1_SQL.
*-----------------------------------------------------------------------
*
*  Practical exercise for 8 different query types*Which columns of an
*  index can be used for the queries?Used table: ZDS400_TAB1
*  Table columns: LNAME, FNAME, CITY_CODE, CITY, STREET, PHONE
*  Index columns: LNAME, CITY, STREET
*
*
*
*-----------------------------------------------------------------------
tables: ZDS400_TAB1.

types:
  begin of st_join,
    tabname    like dd03l-tabname,
    fieldname  like dd03l-fieldname,
    keyflag    like dd03l-keyflag,
    ddtext     like dd03t-ddtext,
  end of st_join,
  tab_join type st_join occurs 0.



data:
     wa             like  zds400_tab1,
     l_zds400_tab1  like  zds400_tab1  occurs 0,
     l_join         type  tab_join.

*-----------------------------------------------------------------------
*1. one record: SELECT SINGLE
SELECT single * from ZDS400_TAB1
       where fname   = 'FRIEDER'
       and   lname   = 'MEIER'
       and city_code = '100'.

*-----------------------------------------------------------------------
*2. one record: SELECT  .... endselect
SELECT * from ZDS400_TAB1
       where fname  = 'FRIEDER'
       and   street = 'TURNVATERJAHNSTRASSE'.
endselect.

*-----------------------------------------------------------------------
*3. one record: SELECT
SELECT * from ZDS400_TAB1
       where lname    = 'MEIER'
       and  city_code = '100'.
endselect.

*-----------------------------------------------------------------------
*4. many records: SELECT into table
SELECT * from ZDS400_TAB1
       into table l_zds400_tab1
       where fname  = 'FRIEDER'.

*-----------------------------------------------------------------------
*5. many records: SELECT into table
SELECT * from ZDS400_TAB1
       into table l_zds400_tab1
       where lname  = 'MEIER'.

*-----------------------------------------------------------------------
*6. many records: SELECT  with inlist
SELECT * from ZDS400_TAB1
       into table l_zds400_tab1
       where fname in ('ANTON', 'BERTA', 'CLAUS', 'DORIS', 'FRIEDER')
       and   lname = 'MEIER'
       and city_code = '10'.

*-----------------------------------------------------------------------
*7. many records: SELECT  for all entries


*-----------------------------------------------------------------------
*8. many records: SELECT  for all entries
    select a~tabname b~fieldname
           into table l_join
           from dd03l as a inner join dd03t as b
             on  a~tabname   = b~tabname
             and a~fieldname = b~fieldname
             and a~as4local  = b~as4local
           where a~tabname like 'A%'
           and   a~fieldname like 'T%'
           and   b~ddlanguage eq 'E'.


*-----------------------------------------------------------------------
*9. many records: SELECT  for all entries
    select a~tabname a~fieldname b~ddtext
           into table l_join
           from dd03l as a inner join dd03t as b
             on  a~tabname   = b~tabname
             and a~fieldname = b~fieldname
             and a~as4local  = b~as4local
           where a~tabname like 'A%'
           and   a~fieldname like 'T%'
           and   b~ddlanguage eq 'E'.



*-----------------------------------------------------------------------
*9. many records: SELECT  for all entries
    select a~tabname a~fieldname a~keyflag b~ddtext
           into table l_join
           from dd03l as a inner join dd03t as b
             on  a~tabname   = b~tabname
             and a~fieldname = b~fieldname
             and a~as4local  = b~as4local
           where a~fieldname like 'T%'
           and   b~ddlanguage eq 'E'.
















write: 'FINISHED'.
