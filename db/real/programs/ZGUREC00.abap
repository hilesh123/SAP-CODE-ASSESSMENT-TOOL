REPORT RGUREC00  MESSAGE-ID GI.
***********************************************************************
* This is a programming example for reading data from a sequential
* file (e.g. created from a legacy system) and posting these data
* directly into a customer defined special ledger
* Please copy this program to a customer defined program and
* modify it
* Additional help for developers:
* For creating test data you can use RGUREC01
***********************************************************************

*Input parameters
PARAMETERS: P_FILE LIKE RLGRAP-FILENAME OBLIGATORY DEFAULT
            'C:\Temp\zgurec00',
*activity GLU1 is the standard for posting external data to FI-SL
*If you need another activity you have to add another in the customizing
            P_ACTIV LIKE GLU1-ACTIV OBLIGATORY DEFAULT 'GLU1',
            P_LIST AS CHECKBOX   DEFAULT 'X',  "list records
            P_ZERO AS CHECKBOX DEFAULT 'X',   "check if balance = 0
            P_TEST AS CHECKBOX DEFAULT 'X'.   "test run

*SAP-Variables needed
TABLES RLGRAP.
INCLUDE MGBUKD10.                      "posting interface

DATA: H_UPDATE(1)   TYPE C    VALUE ' '.

DATA: H_PERIOD             LIKE SIDATA-POPER,
      H_RECORDS_FOUND(1) TYPE C,         "records found
      H_COUNTER     LIKE SY-TABIX,       "nbr of records in TAB_BKPF
      H_FILELENGTH TYPE P.

*Customer defined data
*Internal table for data that are stored on the file and will be posted
DATA: BEGIN OF T_FILE OCCURS 0.
DATA:   BUDAT LIKE SIDATA-GLX_BUDAT,
        POPER LIKE SIDATA-POPER,
        RYEAR  LIKE SIDATA-RYEAR,
        GLX_BUDAT LIKE SIDATA-GLX_BUDAT,
        BUKRS  LIKE SIDATA-BUKRS,
        DOCTY LIKE SIDATA-DOCTY,
        DOCNR LIKE SIDATA-DOCNR,
        DOCLN LIKE SIDATA-DOCLN,
        REFDOCNR LIKE SIDATA-REFDOCNR,
        USNAM  LIKE SIDATA-USNAM,
        DRCRK  LIKE SIDATA-DRCRK,
        RTCUR  LIKE SIDATA-RTCUR,
* company code currency
        LCURR LIKE SIDATA-LCURR,
        RUNIT  LIKE SIDATA-RUNIT,
        SGTXT  LIKE SIDATA-SGTXT,
        RACCT  LIKE SIDATA-RACCT,
        RBUSA LIKE SIDATA-RBUSA,
        RCNTR LIKE SIDATA-RCNTR,
        TSL   LIKE E1GLPER-TSL,
        HSL   LIKE E1GLPER-HSL,
        MSL   LIKE E1GLPER-MSL,
END OF T_FILE.

******************Start of processing**********************************
START-OF-SELECTION.

*Import data from sequential file
*(In UNIX environment you have to work with 'READ DATASET')
    RLGRAP-FILENAME = P_FILE.
    RLGRAP-FILETYPE = 'ASC'.
    CALL FUNCTION 'WS_UPLOAD'
         EXPORTING
              FILENAME            = RLGRAP-FILENAME
              FILETYPE            = RLGRAP-FILETYPE
         IMPORTING
              FILELENGTH          = H_FILELENGTH
         TABLES
              DATA_TAB            = T_FILE.

*Set update mode
  IF P_TEST = ' '.
    H_UPDATE = 'X'.
  ELSE.
    H_UPDATE = ' '.
  ENDIF.

*Process sequential file
  LOOP AT T_FILE.
    CLEAR SIDATA.
    SIDATA-RCLNT = SY-MANDT.
    SIDATA-ACTIV = P_ACTIV.         "Activity (normally GLU1)
    SIDATA-RRCTY = '0'.
    SIDATA-RVERS = '001'.
    SIDATA-DOCCT = 'L'.             "Local SL documents
    SIDATA-DOCTY = T_FILE-DOCTY.
    SIDATA-BUDAT = T_FILE-BUDAT.
    SIDATA-POPER = T_FILE-POPER.
    SIDATA-RYEAR = T_FILE-RYEAR.
    SIDATA-GLX_BUDAT = T_FILE-GLX_BUDAT.
    SIDATA-BUKRS = T_FILE-BUKRS.
*Document number and document line have to be passed by this program
*and will not be found automatically in the integration manager!
*Take care of duplicate records because of identical document numbers!
    SIDATA-DOCNR    = T_FILE-DOCNR.
    SIDATA-DOCLN    = T_FILE-DOCLN.
    SIDATA-REFDOCNR = T_FILE-REFDOCNR.
    SIDATA-USNAM  = T_FILE-USNAM.
    SIDATA-DRCRK  = T_FILE-DRCRK.
    SIDATA-RTCUR  = T_FILE-RTCUR.
    SIDATA-LCURR  = T_FILE-LCURR.
    SIDATA-RUNIT  = T_FILE-RUNIT.
    SIDATA-SGTXT  = T_FILE-SGTXT.
    SIDATA-RACCT  = T_FILE-RACCT.
    SIDATA-RBUSA  = T_FILE-RBUSA.
    SIDATA-RCNTR  = T_FILE-RCNTR.
    SIDATA-TSL    = T_FILE-TSL.
    SIDATA-HSL    = T_FILE-HSL.
    SIDATA-MSL    = T_FILE-MSL.

*    H_PERIOD = T_FILE-POPER.           "Posting period
*Call integration manager
    PERFORM E10_EXT_TABLE(SAPFGUBT) USING P_LIST P_ZERO
                                          H_UPDATE SIDATA.
*Set commit after 100 records
    H_RECORDS_FOUND = 'X'.
    ADD 1 TO H_COUNTER.
    IF H_COUNTER GE 100.
      CLEAR H_COUNTER.
      COMMIT WORK.
    ENDIF.
  ENDLOOP.
*End processing
  IF H_RECORDS_FOUND = 'X'.
    PERFORM F80_SET_END_DOCNR(SAPFGUBT).
    PERFORM F30_ZERO_CHECK(SAPFGUBT)  USING P_ZERO.
    PERFORM F40_UPDATE(SAPFGUBT)  USING H_UPDATE P_LIST.
  ELSE.
    MESSAGE S708.
  ENDIF.
*Commit work for last record
  COMMIT WORK.
