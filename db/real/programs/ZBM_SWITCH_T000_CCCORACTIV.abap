*&---------------------------------------------------------------------*
*& Report  ZBM_SWITCH_T000_CCCORACTIV
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT  ZBM_SWITCH_T000_CCCORACTIV.

TABLES: SYST.
TABLES: T000.

PARAMETERS: HELP2 like T000-CCCORACTIV DEFAULT '1',
* 1 = have transports, blank = have none recorded
            UPDATE(1) type c default 'N'.

IF SYST-SYSID EQ 'ID3'. " Not in the master
  IF SYST-UNAME NE 'MICHALSKY'. " unless MICHALSKY says
    EXIT.
  ENDIF.
ENDIF.

WRITE: / TEXT-001.
ULINE.

DATA:   HELP1 like T000-CCCORACTIV.

select single * from T000
     where MANDT = '800'.
MOVE T000-CCCORACTIV to HELP1.

WRITE: / 'Settings before Update; T000-CCCORACTIV:', HELP1.
WRITE: / 'Settings before Update; T000-CCCATEGORY:', T000-CCCATEGORY.

select single * from T000 where MANDT = '800'.

* Usual settings in client 800 IDES ERP
If HELP2 EQ '1'.
*
  MOVE '1' to T000-CCCORACTIV.
  MOVE 'C' to T000-CCCATEGORY. " customizing
  IF UPDATE EQ 'Y'.
  DELETE T000.
  INSERT T000.
*
    WRITE: / 'T000 Updated to accomodate usual IDES ERP.'.
  ENDIF.
ENDIF.

* Settings to accomodate eCATTs.
If HELP2 EQ ' '.
 MOVE ' ' to T000-CCCORACTIV.
 MOVE 'T' to T000-CCCATEGORY. " test client
 IF UPDATE EQ 'Y'.
  DELETE T000.
  INSERT T000.
   WRITE: / 'T000 Updated to accomodate eCATTs.'.
 ENDIF.
ENDIF.

WRITE: / 'T000-CCCORACTIV', T000-CCCORACTIV.
WRITE: / 'T000-CCCATEGORY', T000-CCCATEGORY.
