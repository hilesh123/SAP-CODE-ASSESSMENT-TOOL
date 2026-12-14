*&---------------------------------------------------------------------*
*& Report  ZBMTBE24
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBMTBE24.
Tables: TBE24.
SELECT SINGLE * from TBE24 where PRDKT EQ 'EIOUT'.
  IF TBE24-AKTIV EQ 'X'.
    WRITE: / TBE24.
    MOVE ' ' to TBE24-AKTIV.
    MODIFY TBE24.
    WRITE: / 'changed: ', TBE24.
  ENDIF.

  ULINE.

SELECT SINGLE * from TBE24 where PRDKT EQ 'EIOUV'.
  IF TBE24-AKTIV EQ 'X'.
    WRITE: / TBE24.
    MOVE ' ' to TBE24-AKTIV.
    MODIFY TBE24.
    WRITE: / 'changed: ', TBE24.
  ENDIF.
