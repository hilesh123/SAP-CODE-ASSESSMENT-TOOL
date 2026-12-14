*&---------------------------------------------------------------------*
*& Report  ZBM_ADJUST_USER
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
* ZSU01 REPORT ZUSER_CREATE_ALL, function ZIDES_USER_CREATE.

REPORT  ZBM_ADJUST_USER.
TABLES: USR02.
data: z_usr02 like usr02 occurs 0 with header line.

selection-screen begin of block 1 with frame title text-100.
select-options: s_bname for usr02-bname.
selection-screen end of block 1.

PARAMETERS: ZTEST TYPE C DEFAULT 'X'.

select * from usr02 into table z_usr02 where bname in s_bname.

loop at z_usr02.
  select single * from usr02 where   bname eq z_usr02-bname.
  WRITE: / 'before changes: ', USR02-BNAME, 'last logon', USR02-ltime.

  IF ZTEST EQ ' '. " i.e. we're not testing...
    update  usr02 set ltime  =  sy-uzeit where bname = z_usr02-bname.
  ENDIF.

  select single * from usr02 where   bname eq z_usr02-bname.
  WRITE: / 'after changes: ', USR02-BNAME, 'last logon', USR02-ltime.
endloop.
