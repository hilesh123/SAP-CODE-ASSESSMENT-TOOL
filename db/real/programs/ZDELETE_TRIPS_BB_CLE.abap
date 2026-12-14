*&---------------------------------------------------------------------*
*& Report  ZDELETE_TRIPS_BB_CLE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zdelete_trips_bb_cle.



************************************************
* Hole die Personalnummer vom angemeldeten User
************************************************
DATA: lv_uname LIKE sy-uname.
DATA: lv_personnel_number TYPE bapiusr01-employeeno.
lv_uname = 'BB_CLE'.
CALL FUNCTION 'BAPI_USR01DOHR_GETEMPLOYEE'
  EXPORTING
    id             = lv_uname
  IMPORTING
    employeenumber = lv_personnel_number.

* get all trips for this user by his personell number
DATA: trips TYPE TABLE OF ptrv_head.
SELECT * FROM  ptrv_head
         INTO  TABLE trips
         WHERE pernr = lv_personnel_number.

*******************************************************
* delete all trips for this user by his personell number
********************************************************
DELETE FROM  ptrv_head
         WHERE pernr = lv_personnel_number.

* get all trips for this user by his personell number
SELECT * FROM  ptrv_head
         INTO  TABLE trips
         WHERE pernr = lv_personnel_number.
