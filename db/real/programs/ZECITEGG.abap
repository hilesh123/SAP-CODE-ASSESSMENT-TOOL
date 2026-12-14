REPORT ZECITEGG
       USING DATABASE CFK MESSAGE-ID KX LINE-SIZE 255.

TYPE-POOLS: KCDU, KCSL.
TABLES: TRDIR.
*-CF709-standard-display-programm--------------------------------------*
SELECTION-SCREEN SKIP 1.
PARAMETERS: DISP  DEFAULT 'X' AS CHECKBOX.
PARAMETERS: MDELE DEFAULT SPACE AS CHECKBOX.

SELECTION-SCREEN SKIP 1.
INCLUDE RKCDVDAT.

*-Include-for-variables-----------------------------------------------*
INCLUDE RKCDVOPT .

INCLUDE RKCCM709.                      "common part aspect 709

DATA : REPID TYPE KCDU_REPID.
DATA : BNDLE LIKE KCDBNS-BNDLE.
DATA : IPARVL TYPE KCSL_PARVL_WA OCCURS 100 WITH HEADER LINE.

* macros
DEFINE APPEND_IPARVL.
  CLEAR IPARVL.
  LOOP AT &2.
    IPARVL-PARNM = &1.
    IPARVL-SIGN  = &2-SIGN.
    IPARVL-OPTIO = &2-OPTION.
    IPARVL-LOW   = &2-LOW.
    IPARVL-HIGH  = &2-HIGH.
    IF &2 <> SPACE.
      APPEND IPARVL.
    ENDIF.
  ENDLOOP.
END-OF-DEFINITION.

*-authority-check-for-user-defined-fields-----------------------------*
TABLES: RKB1X.

DATA: TABNM LIKE TKES1-TABNAME,
      APPLC LIKE TKES1-APPLCLASS,
      KEYID LIKE RKB1T-CHARACTER,
       BEGIN OF ICQINFO OCCURS 1000,
         RFTAB LIKE CDIFIE-RFTAB,      "currency reference table
         RFFIE LIKE CDIFIE-RFFIE,      "currency reference field
         KEYID LIKE RKB1T-CHARACTER,   "keyid of receiver object
         CQVAL LIKE CDIFIE-CUKY0,      "currency or quantity
       END OF ICQINFO.

*-receiver-structure--------------------------------------------------*
DATA : BEGIN OF R,
         VERSIO LIKE CF709-VERSIO,
         PLACTI LIKE CF709-PLACTI,
         YEARB LIKE CF709-YEARB,
         PERDE LIKE CF709-PERDE,
         BUNIT LIKE CF709-BUNIT,
         BUPTR LIKE CF709-BUPTR,
         CGPER LIKE CF709-CGPER,
         CGYEA LIKE CF709-CGYEA,
         CONGR LIKE CF709-CONGR,
         DIMEN LIKE CF709-DIMEN,
         DOCTY LIKE CF709-DOCTY,
         ITCLG LIKE CF709-ITCLG,
         ITEM LIKE CF709-ITEM,
         RVERS LIKE CF709-RVERS,
         SITEM LIKE CF709-SITEM,
         SITYP LIKE CF709-SITYP,
         COUNTR LIKE CF709-COUNTR,
         RYEAR LIKE CF709-RYEAR,
         PLEVL LIKE CF709-PLEVL,
         TF164_CURR LIKE CF709-TF164_CURR,
         HB3GC LIKE CF709-HB3GC,
         HB2LC LIKE CF709-HB2LC,
       END OF R.

*-initialization-of-variables-at-the-first-time------------------------*
INITIALIZATION.
  REPID = SY-REPID.
  INCLUDE RKCDVOUT.

*-initialization-of-variables-at-every-user-command--------------------*
AT SELECTION-SCREEN OUTPUT.
  INCLUDE RKCDVOUT.

  INCLUDE RKCDVSCS.

START-OF-SELECTION.
  PERFORM CHECK_GENERATION.
  RKB1X-ASPET = '709'.
  ASPECT = RKB1X-ASPET .

  TABNM = 'CF709' .
  APPLC = 'KC'.

  PRINT-FEMS = 0 .
  PRINT-QUELL = '1'.
  PRINT-FZWERT = '*'.
  APPEND PRINT.

  SELTAB-LFDNR = 0.

  SET EXTENDED CHECK OFF.
  PERFORM APPEND_BUNIT_CEDST(RKCMDEXC) TABLES BUNIT SELTAB.
  PERFORM APPEND_BUPTR_CEDST(RKCMDEXC) TABLES BUPTR SELTAB.
  PERFORM APPEND_CGPER_CEDST(RKCMDEXC) TABLES CGPER SELTAB.
  PERFORM APPEND_CGYEA_CEDST(RKCMDEXC) TABLES CGYEA SELTAB.
  PERFORM APPEND_CONGR_CEDST(RKCMDEXC) TABLES CONGR SELTAB.
  PERFORM APPEND_DIMEN_CEDST(RKCMDEXC) TABLES DIMEN SELTAB.
  PERFORM APPEND_DOCTY_CEDST(RKCMDEXC) TABLES DOCTY SELTAB.
  PERFORM APPEND_ITCLG_CEDST(RKCMDEXC) TABLES ITCLG SELTAB.
  PERFORM APPEND_ITEM_CEDST(RKCMDEXC) TABLES ITEM SELTAB.
  PERFORM APPEND_RVERS_CEDST(RKCMDEXC) TABLES RVERS SELTAB.
  PERFORM APPEND_SITEM_CEDST(RKCMDEXC) TABLES SITEM SELTAB.
  PERFORM APPEND_SITYP_CEDST(RKCMDEXC) TABLES SITYP SELTAB.
  PERFORM APPEND_COUNTR_CEDST(RKCMDEXC) TABLES COUNTR SELTAB.
  PERFORM APPEND_RYEAR_CEDST(RKCMDEXC) TABLES RYEAR SELTAB.
  PERFORM APPEND_PLEVL_CEDST(RKCMDEXC) TABLES PLEVL SELTAB.

  SET EXTENDED CHECK ON.
  PERFORM CRIT_AUTHORITY_CHECK(SAPDBCFK) TABLES
                                             SELTAB
                                             PRINT
                                             SEIG
                                          USING
                                             RKB1X
                                             TABNM
                                             APPLC .

  IF SY-SUBRC GT 0 .
    EXIT.
  ENDIF.

  CALL FUNCTION 'KCD_MAPPING_INIT'
       EXPORTING
            REPID                 = REPID
            GRPID                 = 'SELEC'
       EXCEPTIONS
            INITIALIZATION_FAILED = 1.

  IF SY-SUBRC <> 0.
    WRITE : /
           '--> Initialisierung der Daten bertragung mi lungen'(ER2).
    IF SY-BATCH <> SPACE.
* Initialisierung der Daten bertragung mi lungen
      MESSAGE A049(DU).
    ENDIF.
    EXIT.
  ENDIF.
  PERFORM INIT_CURRENCY_INFO.

  APPEND_IPARVL 'VERSIO' VERSIO.
  APPEND_IPARVL 'PLACTI' PLACTI.
  APPEND_IPARVL 'YEARB' YEARB.
  APPEND_IPARVL 'PERDE' PERDE.
  APPEND_IPARVL 'BUNIT' BUNIT.
  APPEND_IPARVL 'BUPTR' BUPTR.
  APPEND_IPARVL 'CGPER' CGPER.
  APPEND_IPARVL 'CGYEA' CGYEA.
  APPEND_IPARVL 'CONGR' CONGR.
  APPEND_IPARVL 'DIMEN' DIMEN.
  APPEND_IPARVL 'DOCTY' DOCTY.
  APPEND_IPARVL 'ITCLG' ITCLG.
  APPEND_IPARVL 'ITEM' ITEM.
  APPEND_IPARVL 'RVERS' RVERS.
  APPEND_IPARVL 'SITEM' SITEM.
  APPEND_IPARVL 'SITYP' SITYP.
  APPEND_IPARVL 'COUNTR' COUNTR.
  APPEND_IPARVL 'RYEAR' RYEAR.
  APPEND_IPARVL 'PLEVL' PLEVL.


  CALL FUNCTION 'SLICE_INIT'
       EXPORTING
            MDELE   = MDELE
       TABLES
            PARVL   = IPARVL[].

GET CFHDR.
  IF CF709-TF164_CURR = SPACE.
    CLEAR KEYID.
    PERFORM SET_CQINFO USING CF709-TF164_CURR
'TF164_CURR'
'TF164'
'CURR'
KEYID.
  ENDIF.


  IF DISP = 'X'.
    RESERVE 2 LINES.
    SUMMARY.
    WRITE : /
              CF709-VERSIO,
              CF709-PLACTI,
              CF709-YEARB,
              CF709-PERDE,
              CF709-BUNIT,
              CF709-BUPTR,
              CF709-CGPER,
              CF709-CGYEA,
              CF709-CONGR,
              CF709-DIMEN,
              CF709-DOCTY,
              CF709-ITCLG,
              CF709-ITEM,
              CF709-RVERS,
              CF709-SITEM,
              CF709-SITYP,
              CF709-COUNTR,
              CF709-RYEAR,
              CF709-PLEVL.
    DETAIL.
    WRITE : /
              CF709-TF164_CURR,
              CF709-HB3GC,
              CF709-HB2LC.
  ENDIF.
  MOVE-CORRESPONDING CF709 TO R.

  CALL FUNCTION 'KCD_SENDER_SET_TRANSFER'
       EXPORTING
            SENDER_SET = R.

END-OF-SELECTION.
  PERFORM SET_VARTAB.
*-close-EIS-pool-:-data-mapping-and-update-----------------------------*

  CALL FUNCTION 'KCD_MAPPING_EXECUTE'
       TABLES
            VARVL         = VAR_TAB[]
       EXCEPTIONS
            ERROR_OCCURED = 1.

  IF SY-SUBRC <> 0.
    WRITE : / '--> Verdichtung und Verbuchung mi lungen'(ER4).
    IF SY-BATCH <> SPACE.
* Ein Fehler trat auf. Bitte  berpr fen Sie das Protokoll
      MESSAGE I040(UC).
    ENDIF.
  ELSE.
    WRITE: / 'Aspekt verdichtet'(ASV).
    IF SY-BATCH <> SPACE.
* Daten bertragung ohne Fehler beendet
      MESSAGE S050(DU).
    ENDIF.
  ENDIF.
*-statistics-----------------------------------------------------------*
  SUMMARY. ULINE. DETAIL.
  WRITE : / TEXT-RCT, REC_COUNT.
  WRITE : / TEXT-ACT, AUT_COUNT.
  SUMMARY. ULINE.

TOP-OF-PAGE.
  SY-TVAR0 = VERSIO.

*---------------------------------------------------------------------*
*       FORM CHECK_GENERATION                                         *
*---------------------------------------------------------------------*
*       makes an error message if the aspet is younger than the       *
*       program.                                                      *
*---------------------------------------------------------------------*
FORM CHECK_GENERATION.
  DATA: CFNAME LIKE CDITHE-TABNM VALUE 'CF709',
        ICDITHE LIKE CDITHE.

  CALL FUNCTION 'RKC_TBHD_GET'
       EXPORTING
            TABNM            = CFNAME
       IMPORTING
            CDITHE           = ICDITHE
       EXCEPTIONS
            HEADER_NOT_FOUND = 1
            HEADER_ERROR     = 2
            OTHERS           = 3.

  IF SY-SUBRC <> 0.
*-Aspekt-&1-ist-nicht-aktiv-------------------------------------------*
    MESSAGE A102(KX) WITH '709'.
  ENDIF.
  SELECT SINGLE * FROM TRDIR WHERE NAME = SY-REPID.
  CHECK SY-SUBRC = 0.
  IF TRDIR-UDAT < ICDITHE-CHDAT.
* Der Aspekt wurde ver ndert, nachdem das Programm generiert wurde
    MESSAGE W740(KX).
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM SET_CQINFO                                               *
*---------------------------------------------------------------------*
FORM SET_CQINFO USING UNIT_WAERS TYPE C
                      VALUE(WAERSF) LIKE CDIFIE-TABNM
                      VALUE(RFTAB) LIKE CDIFIE-RFTAB
                      VALUE(RFFIE) LIKE CDIFIE-RFFIE
                      VALUE(KEYID) TYPE C.

  READ TABLE ICQINFO WITH KEY RFTAB = RFTAB
                              RFFIE = RFFIE
                              KEYID = KEYID.
  IF SY-SUBRC = 0.
    UNIT_WAERS = ICQINFO-CQVAL.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM INIT_CURRENCY_INFO                                       *
*---------------------------------------------------------------------*
FORM INIT_CURRENCY_INFO.
  DATA: ICDIDEP LIKE CDIDEP   OCCURS 100 WITH HEADER LINE,
        ICDIFIE LIKE CDIFIE   OCCURS 100 WITH HEADER LINE,
        UNICUR  LIKE CFUNICUR OCCURS 100 WITH HEADER LINE,
        ICDIFIE_WA LIKE CDIFIE.

  CALL FUNCTION 'RKC_FDEP_GET'
       TABLES
            FDEP_TAB = ICDIDEP.

  CALL FUNCTION 'RKC_FTAB_GET'
       EXPORTING
            USG_SEL         = 'BU'
            TABNM           = 'CF709'
            FUNC            = 'FCAT'
       TABLES
            FIELD_TAB       = ICDIFIE
       EXCEPTIONS
            NO_INFO         = 1
            SELECTION_ERROR = 2
            FTAB_EMPTY      = 3
            OTHERS          = 4.
  IF SY-SUBRC <> 0.
* Keine Information aus Feldkatalog erhalten
    MESSAGE E049(KX).
  ENDIF.
  LOOP AT ICDIFIE INTO ICDIFIE_WA WHERE USGFL = 'U'.
    READ TABLE ICDIFIE WITH KEY DSRFF = ICDIFIE_WA-FIENM.
    CHECK: SY-SUBRC = 0.
    CHECK: ICDIFIE-RFTAB <> ICDIFIE-TABNM.
    REFRESH UNICUR.
    CLEAR UNICUR.
    CALL FUNCTION 'RKC_GET_UNIT_CURR_FOR_CHAR_VAL'
         EXPORTING
              GU_RFTAB        = ICDIFIE-RFTAB
              GU_RFFIE        = ICDIFIE-RFFIE
         TABLES
              GU_FDEP_TAB     = ICDIDEP
              GU_REF_UNICUR   = UNICUR
         EXCEPTIONS
              NO_UNIT_CUKY    = 1
              ENTRY_NOT_FOUND = 2
              OTHERS          = 3.
    IF SY-SUBRC <> 0.
* Die W hrungsinfo im Feld &1 der Tabelle &2 kann nicht gelesen werden
      MESSAGE E023(UC) WITH ICDIFIE-RFFIE ICDIFIE-RFTAB.
    ENDIF.
    LOOP AT UNICUR.
      ICQINFO-RFTAB = ICDIFIE-RFTAB.
      ICQINFO-RFFIE = ICDIFIE-RFFIE.
      ICQINFO-KEYID = UNICUR-CHARACTER.
      IF ICDIFIE-CQMRK = 'C'.
        ICQINFO-CQVAL = UNICUR-CUKY.
      ELSE.
        ICQINFO-CQVAL = UNICUR-UNIT.
      ENDIF.
      COLLECT ICQINFO.
    ENDLOOP.
  ENDLOOP.
  SORT ICQINFO.
ENDFORM.
