*&---------------------------------------------------------------------*
*& Report  ZCHECK
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZCHECK.

data lt type standard table of bseg.
select manst from bseg  client specified into corresponding fields of table lt WHERE mandt = '777'
  and koart = 'D'..

  break-POINT.
