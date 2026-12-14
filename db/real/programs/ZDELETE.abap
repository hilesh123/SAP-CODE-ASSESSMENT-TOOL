REPORT ZDELETE  USING DATABASE CFK MESSAGE-ID KX LINE-SIZE 255.
*-CF045-standard-display-programm--------------------------------------*
SELECTION-SCREEN SKIP 1.
PARAMETERS: DISP DEFAULT 'X' AS CHECKBOX.
SELECTION-SCREEN SKIP 1.
INCLUDE RKCCM045.                      "common part aspect 045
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
         VERSO LIKE CF045-VERSO,
         YEARB LIKE CF045-YEARB,
         PERDE LIKE CF045-PERDE,
         EKUNNR LIKE CF045-EKUNNR,
         ESPART LIKE CF045-ESPART,
         EVKORG LIKE CF045-EVKORG,
         EVTWEG LIKE CF045-EVTWEG,
         MATNR LIKE CF045-MATNR,
         VALTY LIKE CF045-VALTY,
         KUNNR LIKE CF045-KUNNR,
         AEMENG LIKE CF045-AEMENG,
         AENETW LIKE CF045-AENETW,
         GUNETW LIKE CF045-GUNETW,
         OAUMEN LIKE CF045-OAUMEN,
         OAUWEN LIKE CF045-OAUWEN,
         RENETW LIKE CF045-RENETW,
         UMNETW LIKE CF045-UMNETW,
         UMMENG LIKE CF045-UMMENG,
         REMENG LIKE CF045-REMENG,
         GUMENG LIKE CF045-GUMENG,
       END OF R.

START-OF-SELECTION.
  RECTY = 0.
  RKB1X-ASPET = '045'.
  ASPECT = RKB1X-ASPET .

  TKES1-TABNAME = 'CF045' .
  TKES1-APPLCLASS = 'KC'.

  PRINT-FEMS = 0 .
  PRINT-QUELL = '1'.
  PRINT-FZWERT = '*'.
  APPEND PRINT.

  SELTAB-LFDNR = 0 .

  PERFORM APPEND_EKUNNR_CEDST(RKCMDEXE) TABLES EKUNNR SELTAB.
  PERFORM APPEND_ESPART_CEDST(RKCMDEXE) TABLES ESPART SELTAB.
  PERFORM APPEND_EVKORG_CEDST(RKCMDEXE) TABLES EVKORG SELTAB.
  PERFORM APPEND_EVTWEG_CEDST(RKCMDEXE) TABLES EVTWEG SELTAB.
  PERFORM APPEND_MATNR_CEDST(RKCMDEXE) TABLES MATNR SELTAB.
  PERFORM APPEND_KUNNR_CEDST(RKCMDEXE) TABLES KUNNR SELTAB.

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
  IF CF045-RECTY <> SPACE AND DISP = 'X'.
    RESERVE 2 LINES.
    SUMMARY.
    WRITE : /
              CF045-VERSO,
              CF045-YEARB,
              CF045-PERDE,
              CF045-EKUNNR,
              CF045-ESPART,
              CF045-EVKORG,
              CF045-EVTWEG,
              CF045-MATNR,
              CF045-VALTY,
              CF045-KUNNR.
    DETAIL.
    WRITE : /
              CF045-AEMENG,
              CF045-AENETW,
              CF045-GUNETW,
              CF045-OAUMEN,
              CF045-OAUWEN,
              CF045-RENETW,
              CF045-UMNETW,
              CF045-UMMENG,
              CF045-REMENG,
              CF045-GUMENG.
  ENDIF.
  MOVE-CORRESPONDING CF045 TO R.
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

