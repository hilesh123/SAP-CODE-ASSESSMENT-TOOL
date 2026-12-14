*&---------------------------------------------------------------------*
*& Report  ZBM_SET_RSEUMOD_ETTIMEOUT_WDY
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBM_SET_RSEUMOD_ETTIMEOUT_WDY.
TABLES: RSEUMOD.
DATA:   SAVE_RSEUMOD_ETTIMEOUT_WDY.
PARAMETERS: USERP LIKE SY-UNAME DEFAULT 'DDIC'.
PARAMETERS: TIMEOUT LIKE RSEUMOD-ETTIMEOUT_WDY default '90'.

MOVE '15' to SAVE_RSEUMOD_ETTIMEOUT_WDY.

SELECT SINGLE * FROM RSEUMOD WHERE UNAME EQ USERP.

MOVE RSEUMOD-ETTIMEOUT_WDY to SAVE_RSEUMOD_ETTIMEOUT_WDY.

IF SAVE_RSEUMOD_ETTIMEOUT_WDY NE TIMEOUT.
  MOVE TIMEOUT TO RSEUMOD-ETTIMEOUT_WDY.
   update RSEUMOD.
  WRITE: / 'User Name', RSEUMOD-UNAME, 'time-out in seconds when playing Web Dynpro ABAP recordings in eCATT: ', RSEUMOD-ETTIMEOUT_WDY.
ENDIF.
