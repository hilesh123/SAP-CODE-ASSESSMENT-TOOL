*&---------------------------------------------------------------------*
*& Report  ZBMDSDVSO
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBMDSDVSO.
parameters: ONOROFF(3) TYPE C DEFAULT 'OFF'.
TABLES: /VSO/M_VSO_SETUP, /DSD/RP_SETUP, syST.
DATA:   HELP1 like /DSD/RP_SETUP-DSD_ACTIVE,
        HELP2 like /VSO/M_VSO_SETUP-VSO_ACTIVE.

If sy-sysid = 'ID3'.
* switch off / switch on.
  move 'X'       to /DSD/RP_SETUP-DSD_ACTIVE.
  move 'X'       to /VSO/M_VSO_SETUP-VSO_ACTIVE.
  move syst-mandt to /VSO/M_VSO_SETUP-MANDT.
  move syst-mandt to /DSD/RP_SETUP-MANDT.

  modify /VSO/M_VSO_SETUP.
  modify /DSD/RP_SETUP.
  Write : / 'DSD and VSO switches are now on!'.
Else.
Endif.
