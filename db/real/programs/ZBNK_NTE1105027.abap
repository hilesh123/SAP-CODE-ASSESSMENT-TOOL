REPORT  ZBNK_NTE1105027.
*
* Repair program note 1105027 (selection texts from DDIC)
* Remove wrong batch reference in REGUHM (resubmitted payments)
*
*
* EXAMPLE:
*
* If we merge a payment into a batch, then resubmit it and later merge it into
* another batch (no. 96), we get three entries in table REGUHM:
*
*
* Key date and ID       Merge date and ID     Batchno
**----------------------------------------------------------------------------
* 11.10.2007   RBX04    16.10.2007   INI03B   96        (original payrun)
* 16.10.2007   INI03B   00.00.0000            96        (current merge)
* 11.10.2007   INI03B   00.00.0000            initial   (old merge - resubm)
*
* That picture shows the way it should be. If however (accidentally and as
* shown here) the current and old merge have the same ID (INI03B) then it
* can happen that also the 'old merge' REGUHM entry gets the new batch
* reference '96'. This leads to a dump when SAPFPAYM_MERGE tries to create
* the payment file.
**
TABLES BNK_BATCH_ITEM.

DATA: GT_REGUHM_ERR LIKE REGUHM OCCURS 0 WITH HEADER LINE,
      L_CNT_ERR TYPE SYTFILL.

**
SELECT-OPTIONS:
 S_BTCNO   FOR BNK_BATCH_ITEM-BATCH_NO,
 S_LAUFD   FOR BNK_BATCH_ITEM-LAUFD,
 S_LAUFI   FOR BNK_BATCH_ITEM-LAUFI.

PARAMETERS: P_TEST  LIKE LKO74-TESTLAUF DEFAULT 'X'.

*----------------------------------------------------------------------*
INITIALIZATION.
*----------------------------------------------------------------------*
* Merge-ID restricted to batching
  S_LAUFI-SIGN = 'I'.
  S_LAUFI-OPTION = 'CP'.
  S_LAUFI-LOW = '+++++B'.
  APPEND S_LAUFI.

*----------------------------------------------------------------------*
START-OF-SELECTION.
*----------------------------------------------------------------------*

  IF P_TEST <> SPACE.
    WRITE: 060 'Test Run'(002) COLOR COL_NEGATIVE.
  ELSE.
    WRITE: 060 'Prod Run'(003) COLOR COL_POSITIVE.
  ENDIF.

  SELECT * FROM  REGUHM INTO TABLE GT_REGUHM_ERR
         WHERE  LAUFD    IN S_LAUFD
         AND    LAUFI    IN S_LAUFI
         AND    BATCHNO  IN S_BTCNO
         AND    BATCHNO  <> SPACE.

* Now find the real error line items
  LOOP AT GT_REGUHM_ERR WHERE LAUFI+5(1) = 'B'.

* Check this merge date/ID are no longer linked (indicates resubmission)
    SELECT COUNT(*) FROM  REGUHM
           WHERE  LAUFD_M  = GT_REGUHM_ERR-LAUFD
           AND    LAUFI_M  = GT_REGUHM_ERR-LAUFI
           AND    ZBUKR    = GT_REGUHM_ERR-ZBUKR
           AND    VBLNR    = GT_REGUHM_ERR-VBLNR.

    CHECK SY-DBCNT = 0.

    WRITE: / GT_REGUHM_ERR-LAUFD, GT_REGUHM_ERR-LAUFI, GT_REGUHM_ERR-ZBUKR,
             GT_REGUHM_ERR-VBLNR, GT_REGUHM_ERR-BATCHNO.
    ADD 1 TO L_CNT_ERR.

    CHECK P_TEST = SPACE.

    UPDATE REGUHM SET BATCHNO = SPACE
           WHERE  LAUFD  = GT_REGUHM_ERR-LAUFD
           AND    LAUFI  = GT_REGUHM_ERR-LAUFI
           AND    ZBUKR  = GT_REGUHM_ERR-ZBUKR
           AND    LIFNR  = GT_REGUHM_ERR-LIFNR
           AND    KUNNR  = GT_REGUHM_ERR-KUNNR
           AND    EMPFG  = GT_REGUHM_ERR-EMPFG
           AND    VBLNR  = GT_REGUHM_ERR-VBLNR.

  ENDLOOP.

  SKIP. ULINE.
  WRITE: / 'Number of errors found:', L_CNT_ERR .

  IF P_TEST = SPACE AND L_CNT_ERR <> 0.
    COMMIT WORK.
  ENDIF.
***

*&---------------------------------------------------------------------*
*& Report  ZBNK_NTE1105027
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
