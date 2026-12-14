*&---------------------------------------------------------------------*
*& Report  ZBMLFB1
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBMLFB1.
TABLES: LFB1.
DATA:   ZLFB1 TYPE LFB1.
PARAMETERS: ZLIFNR like LFB1-LIFNR.
SELECT * FROM LFB1 where LIFNR EQ ZLIFNR.
MOVE LFB1 to ZLFB1.
WRITE: / ZLFB1-LIFNR, ZLFB1-BUKRS.
ENDSELECT.
