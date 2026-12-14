*&---------------------------------------------------------------------*
*& Report  ZAR_TEST02
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zar_test02.

DATA lt_sgu_con TYPE STANDARD TABLE OF /mrss/c_sgu_con.

SELECT * FROM /mrss/c_sgu_con CLIENT SPECIFIED INTO TABLE lt_sgu_con.

BREAK-POINT.
