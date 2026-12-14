REPORT ZEXCE046 USING DATABASE CFK MESSAGE-ID KX LINE-SIZE 255.
*-CF046-standard-display-programm--------------------------------------*
SELECTION-SCREEN SKIP 1.
PARAMETERS: DISP DEFAULT 'X' AS CHECKBOX.
SELECTION-SCREEN SKIP 1.
INCLUDE RKCCM046.                      "common part aspect 046
*-local-data-----------------------------------------------------------*
DATA : SUBRC       LIKE SY-SUBRC.      "returncode
DATA : OK-CODE(4).                     "set function code
*-program-name-for-OPEN_EIS_POOL--------------------------------------*
DATA : REPID LIKE SY-REPID.
*-record-length-for-conversion----------------------------------------*
DATA : RLENG LIKE T242S-FLENG.         "sender record length (binary)
DATA : CLENG LIKE T242S-FLENG.         "sender record length (character)
*-authority-check-for-user-defined-fields-----------------------------*
TABLES: RKB1X, TKES1, CFBPR01, CFBSE01, CEDST .

DATA: BEGIN OF PRINT OCCURS 100.
        INCLUDE STRUCTURE CFBPR01.
DATA: END OF PRINT.

DATA: BEGIN OF SEIG  OCCURS 100.
        INCLUDE STRUCTURE CFBSE01.
DATA: END OF SEIG.

DATA: BEGIN OF SELTAB OCCURS 100.
        INCLUDE STRUCTURE CEDST.
DATA: END OF SELTAB.


*-receiver-structure--------------------------------------------------*
DATA : BEGIN OF R OCCURS 50,
         VERSO LIKE CF046-VERSO,
         YEARB LIKE CF046-YEARB,
         PERDE LIKE CF046-PERDE,
         BRAND LIKE CF046-BRAND,
         BRFAM LIKE CF046-BRFAM,
         MANUF LIKE CF046-MANUF,
         REGII LIKE CF046-REGII,
         AREA LIKE CF046-AREA,
         CHANN LIKE CF046-CHANN,
         VALTY LIKE CF046-VALTY,
         VOLUM LIKE CF046-VOLUM,
         VALUE LIKE CF046-VALUE,
         CONMA LIKE CF046-CONMA,
       END OF R.

START-OF-SELECTION.
  RECTY = 0.
  RKB1X-ASPET = '046'.
  ASPECT = RKB1X-ASPET .

  TKES1-TABNAME = 'CF046' .
  TKES1-APPLCLASS = 'KC'.

  PRINT-FEMS = 0 .
  PRINT-QUELL = '1'.
  PRINT-FZWERT = '*'.
  APPEND PRINT.

  SELTAB-LFDNR = 0 .

  PERFORM APPEND_BRAND_CEDST(RKCMDEXE) TABLES BRAND SELTAB.
  PERFORM APPEND_BRFAM_CEDST(RKCMDEXE) TABLES BRFAM SELTAB.
  PERFORM APPEND_MANUF_CEDST(RKCMDEXE) TABLES MANUF SELTAB.
  PERFORM APPEND_REGII_CEDST(RKCMDEXE) TABLES REGII SELTAB.
  PERFORM APPEND_AREA_CEDST(RKCMDEXE) TABLES AREA SELTAB.
  PERFORM APPEND_CHANN_CEDST(RKCMDEXE) TABLES CHANN SELTAB.

  PERFORM CRIT_AUTHORITY_CHECK(SAPDBCFK) TABLES
                                             SELTAB
                                             PRINT
                                             SEIG
                                          USING
                                             RKB1X
                                             TKES1-TABNAME
                                             TKES1-APPLCLASS .

  IF SY-SUBRC GT 0 .
    EXIT.
  ENDIF.


  REPID = SY-REPID.
  PERFORM OPEN_EIS_POOL(SAPFKCIM) USING REPID 'SELEC' SUBRC.
  IF SUBRC <> 0.
    WRITE : /
           '--> Initialisierung der Daten bertragung mi lungen'(ER2).
    CASE SUBRC.
      WHEN 1.
        WRITE: / 'Senderstruktur ist nicht definiert'(SDR).
      WHEN 3.
        WRITE: / 'Aspekt ist nicht aktiv'(NAA).
      WHEN 5.
        WRITE: / 'Das Verdichtungsprogramm ist nicht generiert'(NVD),
               / 'Bitte Senderstruktur generieren'(BSG).
      WHEN 7.
        WRITE: / 'Die Senderstruktur ist nicht definiert'(SND).
    ENDCASE.
    EXIT.
  ENDIF.

GET CFHDR.
  IF CF046-RECTY <> SPACE AND DISP = 'X'.
    RESERVE 2 LINES.
    SUMMARY.
    WRITE : /
              CF046-VERSO,
              CF046-YEARB,
              CF046-PERDE,
              CF046-BRAND,
              CF046-BRFAM,
              CF046-MANUF,
              CF046-REGII,
              CF046-AREA,
              CF046-CHANN,
              CF046-VALTY.
    DETAIL.
    WRITE : /
              CF046-VOLUM,
              CF046-VALUE,
              CF046-CONMA.
  ENDIF.
  MOVE-CORRESPONDING CF046 TO R.
  PERFORM TRANSFER_EIS_SENDER(SAPFKCIM) USING R.

END-OF-SELECTION.
*-close-EIS-pool-:-data-mapping-and-update-----------------------------*
  PERFORM CLOSE_EIS_POOL(SAPFKCIM) USING SUBRC.
  IF SUBRC <> 0.
    WRITE : / '--> Verdichtung und Verbuchung mi lungen'(ER4).
    CASE SUBRC.
      WHEN 2.
        WRITE: / 'Die Empf ngerstruktur ist nicht im DDIC'(EDI).
      WHEN 4.
        WRITE: / 'Der Feldkatalog ist inkonsistent'(FKI).
      WHEN 6.
        WRITE: / 'Ein Empf ngerfeld ist nicht mehr im DDIC'(FND),
               / '--> Daten bertragungsregeln reorganisieren'(DRR).
      WHEN 8.
        WRITE: / 'Bitte  bertragungsregeln pflegen'(RPF).
      WHEN 12.
        WRITE: / 'Bitte Protokoll anschauen'(BPA).
      WHEN 32.
        WRITE: / 'Kennzahlformel ist nicht korrekt definiert'(KKF).
    ENDCASE.
  ELSE.
    WRITE: / 'Aspekt verdichtet'(ASV).
  ENDIF.
*-statistics-----------------------------------------------------------*
  SUMMARY. ULINE. DETAIL.
  WRITE : / TEXT-RCT, REC_COUNT.
  WRITE : / TEXT-ACT, AUT_COUNT.
  SUMMARY. ULINE.

TOP-OF-PAGE.
  SY-TVAR0 = VERSO.

