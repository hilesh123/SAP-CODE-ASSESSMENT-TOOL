REPORT ZCOMBINE USING DATABASE CFK MESSAGE-ID KX LINE-SIZE 255.
*-CF048-standard-display-programm--------------------------------------*
SELECTION-SCREEN SKIP 1.
PARAMETERS: DISP DEFAULT 'X' AS CHECKBOX.
SELECTION-SCREEN SKIP 1.
INCLUDE RKCCM048.                      "common part aspect 048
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
         VERSO LIKE CF048-VERSO,
         YEARB LIKE CF048-YEARB,
         PERDE LIKE CF048-PERDE,
         BUKRS1 LIKE CF048-BUKRS1,
         CNTRY LIKE CF048-CNTRY,
         EKUNNR LIKE CF048-EKUNNR,
         ESPART LIKE CF048-ESPART,
         MATNR LIKE CF048-MATNR,
         DISTRI LIKE CF048-DISTRI,
         VALTY LIKE CF048-VALTY,
         COGOSO LIKE CF048-COGOSO,
         MOVERH LIKE CF048-MOVERH,
         ADMINO LIKE CF048-ADMINO,
         SALESO LIKE CF048-SALESO,
         DISTCO LIKE CF048-DISTCO,
         PRODCO LIKE CF048-PRODCO,
         RESDEV LIKE CF048-RESDEV,
         REVENU LIKE CF048-REVENU,
         QUANTI LIKE CF048-QUANTI,
       END OF R.

START-OF-SELECTION.
  RECTY = 0.
  RKB1X-ASPET = '048'.
  ASPECT = RKB1X-ASPET .

  TKES1-TABNAME = 'CF048' .
  TKES1-APPLCLASS = 'KC'.

  PRINT-FEMS = 0 .
  PRINT-QUELL = '1'.
  PRINT-FZWERT = '*'.
  APPEND PRINT.

  SELTAB-LFDNR = 0 .

  PERFORM APPEND_BUKRS1_CEDST(RKCMDEXE) TABLES BUKRS1 SELTAB.
  PERFORM APPEND_CNTRY_CEDST(RKCMDEXE) TABLES CNTRY SELTAB.
  PERFORM APPEND_EKUNNR_CEDST(RKCMDEXE) TABLES EKUNNR SELTAB.
  PERFORM APPEND_ESPART_CEDST(RKCMDEXE) TABLES ESPART SELTAB.
  PERFORM APPEND_MATNR_CEDST(RKCMDEXE) TABLES MATNR SELTAB.
  PERFORM APPEND_DISTRI_CEDST(RKCMDEXE) TABLES DISTRI SELTAB.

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
  IF CF048-RECTY <> SPACE AND DISP = 'X'.
    RESERVE 2 LINES.
    SUMMARY.
    WRITE : /
              CF048-VERSO,
              CF048-YEARB,
              CF048-PERDE,
              CF048-BUKRS1,
              CF048-CNTRY,
              CF048-EKUNNR,
              CF048-ESPART,
              CF048-MATNR,
              CF048-DISTRI,
              CF048-VALTY.
    DETAIL.
    WRITE : /
              CF048-COGOSO,
              CF048-MOVERH,
              CF048-ADMINO,
              CF048-SALESO,
              CF048-DISTCO,
              CF048-PRODCO,
              CF048-RESDEV,
              CF048-REVENU,
              CF048-QUANTI.
  ENDIF.
  MOVE-CORRESPONDING CF048 TO R.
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

