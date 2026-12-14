*&---------------------------------------------------------------------*
*& Report  ZBM_SET_RSEUMOD_ITS_RFCD
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBM_SET_RSEUMOD_ITS_RFCD.
TABLES: RSEUMOD.
DATA:   SAVE_RSEUMOD_ITS_RFCD.
PARAMETERS: USERP LIKE SY-UNAME DEFAULT SY-UNAME.
PARAMETERS: ITSRFCDP LIKE RSEUMOD-ITS_RFCD default 'INTERNAL'.

MOVE SPACE to SAVE_RSEUMOD_ITS_RFCD.

SELECT SINGLE * FROM RSEUMOD WHERE UNAME EQ USERP.

MOVE RSEUMOD-ITS_RFCD to SAVE_RSEUMOD_ITS_RFCD.
IF RSEUMOD-ITS_RFCD NE ITSRFCDP.
  MOVE ITSRFCDP TO RSEUMOD-ITS_RFCD.
   update RSEUMOD.
  WRITE: / 'User Name', RSEUMOD-UNAME, 'publish to: ', RSEUMOD-ITS_RFCD.
ENDIF.
