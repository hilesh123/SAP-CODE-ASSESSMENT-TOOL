REPORT ZBAT0002 MESSAGE-ID 28 LINE-SIZE 132.
***********************************************************************
*                                                                     *
* REPORT ZBAT0002    : Journal postings via batch run of trans.F-02   *
*                      for ZZ001A special ledger entries for foreign  *
*                      currency postings.                             *
*                      Document date, posting date, document type     *
*                      are used in the posted documents.              *
*                      Selection parameters are:-                     *
*                      company codes, account numbers, cost centres   *
* ------------------------------------------------------------------- *
* AUTHOR : K.Dorin     May 1997                                       *
* ------------------------------------------------------------------- *
* ------------------------------------------------------------------- *
* HISTORY :                                                           *
* AUTHOR/DATE  DESCRIPTION                                            *
* -----------  -----------                                            *
*                                                                     *
*                                                                     *
***********************************************************************

***********************************************************************
* Tables definition                                                   *
***********************************************************************
TABLES:  BKPF,                         "Document headers
         BSEG,                         "Document lines
         CSKS,                         "Cost center master
         GLT0,                         "G/L Account Master Record
         SKAT,                         "G/L accounts - texts
         SKB1,                         "G/L accounts
         T001,                         "Company codes
         T003,                         "Document types
         T881,                         "FI-SL Ledger
         T889,                         "FI-SL Document Types
         TSTC,                         "Transaction definitions
         ZZ001A.                       "Special ledger totals

***********************************************************************
* Data definition                                                     *
***********************************************************************
                                       "constants part
CONSTANTS:
       D_ENTER(3)   VALUE '/0',        "Enter command
       D_BACK(3)    VALUE '/3',        "Back command
       D_NEWITEM(3) VALUE '/8',        "New item
       D_CREATE(3)  VALUE '/6',        "Create command
       D_NEWDOC(3) VALUE '/5',         "New document command
       D_SAVE(3)    VALUE '/11',       "Save command
       D_SELALL(3)  VALUE '/9',        "Select all
       YES        VALUE 'X',
       NO         VALUE ' '.
                                       "variables part
DATA : BEGIN OF D_SCREEN,
         LAST(3),
       END OF D_SCREEN,

       D_TCODE  LIKE TSTC-TCODE value 'FB01',       "Transaction Code
       D_LOC_CURR   LIKE TCURR-TCURR,  "local currency code
       D_RVERS     LIKE ZZ001A-RVERS VALUE '001', "default version
       D_DOCUMENTS  TYPE I,            "count of documents
       D_COUNT      TYPE I,            "counter
       D_KTOPL      LIKE SKAT-KTOPL    "chart of accounts for text
                    VALUE 'CAF1',
       D_BDC_OPEN,                     "X=BDC session open
       D_LINE_ITEMS TYPE I,            "count of line items
       D_ERRS      TYPE I,             "count of unbalanced documents
       D_LINE(80)  TYPE C,             "output line for messages
       D_BLDAT(10),                    "doc.date - display
       D_BUDAT(10),                    "posting date - display
       D_BALANCE   LIKE BSEG-WRBTR,    "balance of items
       D_INITABAP  LIKE TSTC-PGMNA,    "initial transaction ABAP
       D_INITSCRN  LIKE TSTC-DYPNO,    "initial transaction screen
       D_RESPONSE LIKE SY-SUBRC,       "Return Code
       D_TODAY(10),                    "todays date dd.mm.yyyy
       D_LEN        TYPE I,            "for lengths
       D_POS        TYPE I.            "position counter for d_line

*----------------------------------------------------------------------*
* Internal Tables                                                      *
*----------------------------------------------------------------------*
* Batch Input Table
DATA: BEGIN OF I_BDCDATA OCCURS 0.
        INCLUDE STRUCTURE BDCDATA.
DATA: END OF I_BDCDATA.

* ZZ001A recs.selected
DATA: BEGIN OF I_ZZ001A OCCURS 0.
        INCLUDE STRUCTURE ZZ001A.
DATA: END OF I_ZZ001A.

* totalled foreign currencies
DATA: BEGIN OF I_BALS OCCURS 0,
        RACCT     LIKE GLT0-RACCT,   "account
        KOSTL     LIKE CSKS-KOSTL,   "cost centre
        RTCUR     LIKE GLT0-RTCUR,   "currency
        DRCRK     LIKE GLT0-DRCRK,   "debit/credit S/H
        TSL       LIKE ZZ001A-TSL,   "trans.amount
        HSL       LIKE ZZ001A-HSL,   "local amount
      END OF I_BALS.

* account text
DATA: BEGIN OF I_ACTXT OCCURS 50,
        RACCT    LIKE GLT0-RACCT,  "account code
        TXT      LIKE SKAT-TXT20,  "account text
      END OF I_ACTXT.

***********************************************************************
* Field Symbols                                                       *
***********************************************************************
FIELD-SYMBOLS: <FIELD>.    "for getting documentation key

***********************************************************************
* Parameters definition                                               *
***********************************************************************
* data selection
SELECTION-SCREEN BEGIN OF BLOCK SELECT WITH FRAME TITLE TEXT-001.
  PARAMETERS:     P_RLDNR  LIKE T881-RLDNR MEMORY ID RLD  "ledger
                           OBLIGATORY,
                  P_RVERS  LIKE GLT0-RVERS MEMORY ID VER  "version
                           OBLIGATORY,
                  P_RRCTY  LIKE GLT0-RRCTY MEMORY ID RTY  "rec.type
                           OBLIGATORY,
                  P_BUKRS  LIKE T001-BUKRS MEMORY ID BUK. "company
  SELECT-OPTIONS: S_BUDAT  FOR  BKPF-BUDAT,               "posting date
                  S_CPUDT  FOR  BKPF-CPUDT,               "doc.date
                  S_BELNR  FOR  BKPF-BELNR MEMORY ID BEL, "doc.number
                  S_RACCT  FOR  GLT0-RACCT MEMORY ID ACT, "accounts
                  S_KOSTL  FOR  BSEG-KOSTL MEMORY ID KST. "cost centre
* parameters:     p_gjahr  like bkpf-gjahr memory id fyr  "fiscal year
*                          obligatory,
*                 p_rpmax  like glt0-rpmax memory id per. "period
SELECTION-SCREEN END   OF BLOCK SELECT.
* posting data
SELECTION-SCREEN BEGIN OF BLOCK POST WITH FRAME TITLE TEXT-002.
  PARAMETERS:     P_BLDAT  LIKE BKPF-BLDAT MEMORY ID BLD, "document date
                  P_BUDAT  LIKE BKPF-BUDAT MEMORY ID BUD, "posting date
                  P_BLART  LIKE T003-BLART MEMORY ID TYP, "doc.type
                  P_KOSTL  LIKE CSKS-KOSTL MEMORY ID KS1  "cost centre
                           MATCHCODE OBJECT KOST,
*                  account to be used when acct.curr. ne loc.curr.
                  P_RACCT  LIKE GLT0-RACCT MEMORY ID RCT. "account
SELECTION-SCREEN END   OF BLOCK POST.
* listing options
SELECTION-SCREEN BEGIN OF BLOCK LIST WITH FRAME TITLE TEXT-003.
  PARAMETERS:     P_SUMRY  RADIOBUTTON GROUP DTL,    "list summary
                  P_DETAIL RADIOBUTTON GROUP DTL     "list detail
                                       DEFAULT 'X'.
SELECTION-SCREEN END   OF BLOCK LIST.
* batch session params
SELECTION-SCREEN BEGIN OF BLOCK BAT WITH FRAME TITLE TEXT-004.
PARAMETERS:  P_GROUP  LIKE APQI-GROUPID MEMORY ID GRP OBLIGATORY,
             P_KEEP   AS CHECKBOX MEMORY ID HLD,
             P_HLDDTE LIKE SY-DATUM MEMORY ID DTE.
  SELECTION-SCREEN SKIP.
  PARAMETERS:     P_TEST   AS CHECKBOX MEMORY ID TST.
SELECTION-SCREEN END OF BLOCK BAT.

***********************************************************************
* Set defaults                                                        *
***********************************************************************
INITIALIZATION.
*  this gives documentation button
  SET PF-STATUS 'MAIN'.
*  defaults for selection params
  GET PARAMETER ID 'RLD' FIELD P_RLDNR    .   "default ledger
  IF P_RLDNR = SPACE. P_RLDNR = 'Z1'. ENDIF.
  GET PARAMETER ID 'BUK' FIELD P_BUKRS.       "default company
  IF P_BUKRS = SPACE. P_BUKRS = '0002'. ENDIF.
  GET PARAMETER ID 'RTY' FIELD P_RRCTY.       "default record type
  IF P_RRCTY = SPACE. P_RRCTY = '0'. ENDIF.
  GET PARAMETER ID 'VER' FIELD P_RVERS.       "default version
  IF P_RVERS = SPACE. P_RVERS = '001'. ENDIF.
  GET PARAMETER ID 'ACT' FIELD S_RACCT.       "accounts
  IF S_RACCT-LOW NE SPACE AND S_RACCT-SIGN CA 'IE'.
    APPEND S_RACCT.
  ENDIF.
  GET PARAMETER ID 'KST' FIELD S_KOSTL.       "cost centres
  IF S_KOSTL-LOW NE SPACE AND S_KOSTL-SIGN CA 'IE'.
    APPEND S_KOSTL.
  ENDIF.
  GET PARAMETER ID 'BUD' FIELD S_BUDAT.       "posting date
  IF S_BUDAT-LOW CN '0' AND S_BUDAT-SIGN CA 'IE'.
    APPEND S_BUDAT.
*   s_budat-low = sy-datum. s_budat-sign = 'I'.  s_budat-option = 'EQ'.
  ENDIF.
  GET PARAMETER ID 'CDT' FIELD S_CPUDT.       "document date
  IF S_CPUDT-LOW CN '0' AND S_CPUDT-SIGN CA 'IE'.
    APPEND S_CPUDT.
*   s_cpudt-low = sy-datum. s_cpudt-sign = 'I'.  s_cpudt-option = 'EQ'.
  ENDIF.
* get parameter id 'FYR' field p_gjahr.       "fiscal year default
* if p_gjahr = space. p_gjahr = sy-datum. endif.
*  defaults for output document params
  GET PARAMETER ID 'BLD' FIELD P_BLDAT.       "document date
  IF P_BLDAT CO '0'. P_BLDAT = SY-DATUM. ENDIF.
  GET PARAMETER ID 'BUD' FIELD P_BUDAT.       "posting date
  IF P_BUDAT CO '0'. P_BUDAT = SY-DATUM. ENDIF.
*  batch session params
  GET PARAMETER ID 'GRP' FIELD P_GROUP.       "batch session id.
  IF P_GROUP = SPACE. P_GROUP = 'F-02-001'. ENDIF.

***********************************************************************
* Check PF keys and parameters                                        *
***********************************************************************
AT SELECTION-SCREEN.
*  check for DOKU documentation request
  ASSIGN ('sscrfields-ucomm') TO <FIELD>.
  CASE <FIELD>.
    WHEN 'DOKU'. PERFORM DISPLAY_DOKU.
  ENDCASE.
*  Ledger
  SELECT SINGLE * FROM T881 WHERE RLDNR = P_RLDNR.
  IF SY-SUBRC NE 0.
    SET CURSOR FIELD 'P_RLDNR'.
    MESSAGE E999 WITH 'Ledger' P_RLDNR 'not defined in T881.'.
  ENDIF.
*  G/L accounts
  SELECT * FROM SKB1 WHERE BUKRS = P_BUKRS
                       AND SAKNR IN S_RACCT.
    EXIT.
  ENDSELECT.
  IF SY-SUBRC NE 0.
    SET CURSOR FIELD 'S_RLDNR-LOW'.
    MESSAGE E999 WITH 'No G/L accounts defined by given selection'
                      'for co.' P_BUKRS.
  ENDIF.
*  G/L account to be used if a/c curr. ne local curr.
  IF P_RACCT IS INITIAL.
    SET CURSOR FIELD 'P_RACCT'.
    MESSAGE E999 WITH 'Selldown account must be given.'.
  ENDIF.
  SELECT SINGLE * FROM SKB1 WHERE BUKRS = P_BUKRS
                              AND SAKNR = P_RACCT.
  IF SY-SUBRC NE 0.
    SET CURSOR FIELD 'P_RACCT'.
    MESSAGE E999 WITH 'Selldown a/c' P_RACCT 'not defined for co.'
                      P_BUKRS.
  ENDIF.
*  Company
  SELECT SINGLE * FROM T001 WHERE BUKRS = P_BUKRS.
  IF SY-SUBRC NE 0.
    SET CURSOR FIELD 'P_BUKRS'.
    MESSAGE E999 WITH 'Company code' P_BUKRS 'not defined.'.
  ENDIF.
*  Period 1-16
* if p_rpmax < 1 or p_rpmax > 16.
*   message e999 with 'Period range must be within 1-16.'.
* endif.
*  Document type
  IF P_BLART = SPACE.
    SET CURSOR FIELD 'P_BLART'.
    MESSAGE E999 WITH 'Document type must be given.'.
  ENDIF.
  SELECT SINGLE * FROM T003 WHERE BLART = P_BLART.
  IF SY-SUBRC NE 0.
    SET CURSOR FIELD 'P_BLART'.
    MESSAGE E999 WITH 'Document type' P_BLART 'not defined in T003.'.
  ENDIF.
*  Cost Centre
  IF P_KOSTL = SPACE.
    SET CURSOR FIELD 'P_KOSTL'.
    MESSAGE E999 WITH 'Treasury cost centre must be entered.'.
  ENDIF.
  SELECT * FROM CSKS WHERE KOSTL = P_KOSTL
                       AND DATAB LE SY-DATUM
                       AND DATBI GE SY-DATUM
                       AND BUKRS = P_BUKRS.
    EXIT.
  ENDSELECT.
  IF SY-SUBRC NE 0.
    SET CURSOR FIELD 'P_KOSTL'.
    MESSAGE E999 WITH
           'Cost centre undefined for date/company (CSKS).'.
  ENDIF.
*  save param.values
  SET PARAMETER ID 'ACT' FIELD S_RACCT.       "accounts
  SET PARAMETER ID 'KST' FIELD S_KOSTL.       "cost centres
  SET PARAMETER ID 'PDT' FIELD S_BUDAT.       "posting date
  SET PARAMETER ID 'CPD' FIELD S_CPUDT.       "doc.date
  SET PARAMETER ID 'BEL' FIELD S_BELNR.       "doc.number

***********************************************************************
* main process                                                        *
***********************************************************************
START-OF-SELECTION.
*  list parameters
  PERFORM LIST_PARAMS.
  PERFORM WRITE_HEAD. "only writes headings if detail list required
*  put dates into display format for screen
  WRITE P_BLDAT TO D_BLDAT DD/MM/YYYY.
  TRANSLATE D_BLDAT USING '/.'.
  WRITE P_BUDAT TO D_BUDAT DD/MM/YYYY.
  TRANSLATE D_BUDAT USING '/.'.
*  get initial screen to call
  SELECT SINGLE * FROM TSTC WHERE TCODE = D_TCODE.
  IF SY-SUBRC NE 0.
    MESSAGE E004 WITH 'Transaction' D_TCODE 'not in TSTC.'.
  ENDIF.
  D_INITABAP = TSTC-PGMNA.
  D_INITSCRN = TSTC-DYPNO.
*   get local currency for company
  SELECT SINGLE * FROM T001 WHERE BUKRS = P_BUKRS.
  D_LOC_CURR = T001-WAERS.
*  build todays date
  WRITE SY-DATUM TO D_TODAY DD/MM/YYYY.
*  select required records into i_ZZ001A
  SELECT * FROM ZZ001A INTO TABLE I_ZZ001A
                WHERE RBUKRS = P_BUKRS     "company
                  AND RLDNR  = P_RLDNR     "ledger
                  AND RRCTY  = P_RRCTY     "record type
                  AND RVERS  = P_RVERS     "version
                  AND BUDAT IN S_BUDAT     "posting dates
                  AND CPUDT IN S_CPUDT     "doc.dates
                  AND REFDOCNR IN S_BELNR  "document numbers
                  AND RACCT IN S_RACCT     "accounts
                  AND RCNTR IN S_KOSTL     "cost centres
                  AND RTCUR NE D_LOC_CURR. "not local currency
  IF SY-SUBRC NE 0.
    MESSAGE E999 WITH 'No documents selected for given parameters.'.
  ENDIF.
*  sum selected recs by a/c, currency, cr/dr
  LOOP AT I_ZZ001A.
    ZZ001A = I_ZZ001A.
*    if detail report required, get account text
    IF P_DETAIL NE SPACE.
      READ TABLE I_ACTXT WITH KEY ZZ001A-RACCT.
      IF SY-SUBRC NE 0.
        CLEAR I_ACTXT.
        SELECT SINGLE * FROM SKAT WHERE SPRAS = SY-LANGU
                                    AND KTOPL = D_KTOPL
                                    AND SAKNR = ZZ001A-RACCT.
        I_ACTXT-TXT = SKAT-TXT20.
        I_ACTXT-RACCT = ZZ001A-RACCT. APPEND I_ACTXT.
      ENDIF.
    ENDIF.
*    sum currencies bvy a/c, cost centre, foreign currency
    I_BALS-RACCT = ZZ001A-RACCT.
    I_BALS-KOSTL = ZZ001A-RCNTR.
    I_BALS-RTCUR = ZZ001A-RTCUR.
    IF ZZ001A-TSL GE 0. I_BALS-DRCRK = 'H'.
    ELSE.               I_BALS-DRCRK = 'S'. ENDIF.
    I_BALS-TSL   = ABS( ZZ001A-TSL ).
    I_BALS-HSL   = ABS( ZZ001A-HSL ).
    COLLECT I_BALS.
    ADD 1 TO D_COUNT.
  ENDLOOP.
*  post all unbalanced entries in foreign currency
  CLEAR D_COUNT.
  LOOP AT I_BALS WHERE TSL NE 0
                    OR HSL NE 0.
    CLEAR D_BALANCE. "to check balance of line items=0
*    build the batch session for foreign currency
    PERFORM BUILD_BDC USING I_BALS-RACCT I_BALS-KOSTL I_BALS-RTCUR
                            I_BALS-DRCRK I_BALS-TSL I_BALS-HSL.
*    if not test open (if not open) & insert BDC session
    IF P_TEST = NO.
      PERFORM INSERT_BDC.
    ENDIF.
*    build the batch session for local currency
*    if account curr. ne local currency, use default G/L account
    SELECT SINGLE * FROM SKB1 WHERE BUKRS = P_BUKRS
                                AND SAKNR = I_BALS-RACCT.
    IF SY-SUBRC NE 0 OR SKB1-WAERS NE D_LOC_CURR.
      I_BALS-RACCT = P_RACCT.
    ENDIF.
    PERFORM BUILD_BDC USING I_BALS-RACCT I_BALS-KOSTL D_LOC_CURR
                            I_BALS-DRCRK I_BALS-HSL 0.
*    if not test open (if not open) & insert BDC session
    IF P_TEST = NO.
      PERFORM INSERT_BDC.
    ENDIF.
    ADD 1 TO D_COUNT.
    ADD 1 TO D_DOCUMENTS.
  ENDLOOP.
  IF D_BDC_OPEN = YES.
*    close BDC session
    PERFORM BDC_CLOSE
      CHANGING D_RESPONSE.
  ENDIF.
*  report counts
  FORMAT COLOR 3.
  IF D_DOCUMENTS = 0.
    WRITE: /,/ 'No documents found for given parameters.',
                 'BDC session not created.'.
  ELSE.
    WRITE: /,/ D_DOCUMENTS, 'documents processed.'.
    IF P_TEST = YES.
      WRITE: /,/ 'Test mode - no BDC session created.'.
    ENDIF.
  ENDIF.

END-OF-SELECTION.

***********************************************************************
* top-of-page definition                                              *
***********************************************************************
TOP-OF-PAGE.
  IF SY-PAGNO = 1. EXIT. ENDIF.
  PERFORM WRITE_HEAD.

***********************************************************************
* Form LIST_PARAMS - list all parameters                              *
***********************************************************************
FORM LIST_PARAMS.

  FORMAT COLOR COL_HEADING.
  WRITE: / 'ABAP is using the following parameters:', /.
  FORMAT COLOR OFF.
*  ledger
  WRITE: / 'Ledger', 22 P_RLDNR.
*  version
  WRITE: / 'Version', 22 P_RVERS.
*  company
  IF P_BUKRS NE SPACE.
    WRITE: / 'Company code', 22 P_BUKRS.
  ELSE.
    WRITE: / 'All company codes.'.
  ENDIF.
*  actual/plan
  WRITE: / 'Actual/Plan', 22 P_RRCTY.
*  posting date
  READ TABLE S_BUDAT.
  IF SY-SUBRC NE 0.
    WRITE: / 'All posting dates.'.
  ELSE.
    WRITE: / 'Posting dates'.
    PERFORM LIST_SELOPT TABLES S_BUDAT
                        USING  S_BUDAT-LOW  S_BUDAT-HIGH
                               S_BUDAT-SIGN S_BUDAT-OPTION.
  ENDIF.
*  doc.date
  READ TABLE S_CPUDT.
  IF SY-SUBRC NE 0.
    WRITE: / 'All document dates.'.
  ELSE.
    WRITE: / 'Document dates'.
    PERFORM LIST_SELOPT TABLES S_CPUDT
                        USING  S_CPUDT-LOW  S_CPUDT-HIGH
                               S_CPUDT-SIGN S_CPUDT-OPTION.
  ENDIF.
*  doc.nr.
  READ TABLE S_BELNR.
  IF SY-SUBRC NE 0.
    WRITE: / 'All document numbers.'.
  ELSE.
    WRITE: / 'Document numbers'.
    PERFORM LIST_SELOPT TABLES S_BELNR
                        USING  S_BELNR-LOW  S_BELNR-HIGH
                               S_BELNR-SIGN S_BELNR-OPTION.
  ENDIF.
*  accounts
  READ TABLE S_RACCT.
  IF SY-SUBRC NE 0.
    WRITE: / 'All accounts.'.
  ELSE.
    WRITE: / 'Accounts'.
    PERFORM LIST_SELOPT TABLES S_RACCT
                        USING  S_RACCT-LOW  S_RACCT-HIGH
                               S_RACCT-SIGN S_RACCT-OPTION.
  ENDIF.
*  cost centres
  READ TABLE S_KOSTL.
  IF SY-SUBRC NE 0.
    WRITE: / 'All cost-centres.'.
  ELSE.
    WRITE: / 'Cost centres.'.
    PERFORM LIST_SELOPT TABLES S_KOSTL
                        USING  S_KOSTL-LOW  S_KOSTL-HIGH
                               S_KOSTL-SIGN S_KOSTL-OPTION.
  ENDIF.
*  year
* if p_gjahr ne space.
*   write: / 'Fiscal Year', 22 p_gjahr.
* else.
*   write: / 'All fiscal years.'.
* endif.
*  period
* write: / 'Period', 22 p_rpmax.

ENDFORM.

***********************************************************************
* Form LIST_SELOPT - list values of given select option               *
***********************************************************************
FORM LIST_SELOPT TABLES PARAM
                 USING  PARAM-LOW PARAM-HIGH PARAM-SIGN PARAM-OPTION.

  LOOP AT PARAM.
    IF PARAM-OPTION = 'BT'.
      WRITE: 22 PARAM-LOW, '-', PARAM-HIGH.
    ELSE.
      WRITE: 22 PARAM-OPTION, PARAM-LOW.
    ENDIF.
    IF PARAM-SIGN = 'E'. WRITE: 36 'Excluded'. ENDIF.
    NEW-LINE.
  ENDLOOP.

ENDFORM.

***********************************************************************
* Form WRITE_HEAD - write column heading                              *
***********************************************************************
FORM WRITE_HEAD.

  IF P_DETAIL NE SPACE.
    FORMAT COLOR COL_HEADING.
    WRITE: /,/ 'Account    Text', 34 'Cost Cntr. Cur. S/H',
            57 'Tran.Amount', 72 'Local Amount'.
    FORMAT COLOR OFF.
  ENDIF.

ENDFORM.

***********************************************************************
* Form BUILD_BDC - builds F-02 batch session for given line item      *
* Parameters                                                          *
* --> RACCT    - account                                              *
* --> KOSTL    - cost centre                                          *
* --> RTCUR    - currency                                             *
* --> DRCRK    - Credit/Debit indicator                               *
* --> TRN_AMT  - transaction (foreign) amount                         *
* --> LOC_AMT  - local amount                                         *
***********************************************************************
FORM BUILD_BDC USING VALUE(RACCT) VALUE(KOSTL) VALUE(RTCUR)
                     VALUE(DRCRK) VALUE(TRN_AMT) VALUE(LOC_AMT).

  DATA: L_ITEMS   TYPE I,  "count of items in document
        L_DRCRK.           "reverse of drcrk for printing only

*  build BDC session
  PERFORM INITIAL_SCREEN USING RACCT RTCUR DRCRK.
*  list if required
  IF P_DETAIL NE SPACE.
    READ TABLE I_ACTXT WITH KEY RACCT.
    WRITE: / RACCT, (21) I_ACTXT-TXT, KOSTL, RTCUR, DRCRK,
             (16) TRN_AMT, (16) LOC_AMT.
    IF DRCRK = 'S'. L_DRCRK = 'H'. ELSE. L_DRCRK = 'S'. ENDIF.
    WRITE: / RACCT, (21) I_ACTXT-TXT, P_KOSTL, RTCUR, L_DRCRK,
             (16) TRN_AMT, (16) LOC_AMT.
  ENDIF.
*  item 1 dr/cr
  PERFORM ITEM_SCREEN USING '1' RACCT KOSTL DRCRK TRN_AMT LOC_AMT.
*  item 2 cr/dr
  PERFORM ITEM_SCREEN USING '2' RACCT P_KOSTL DRCRK TRN_AMT LOC_AMT.

ENDFORM.                               "Form BUILD_BDC

***********************************************************************
* Form SELECT_SCREENS :                                               *
***********************************************************************
***********************************************************************
* Form INITIAL_SCREEN                                                *
* Parameters                                                         *
*  --> RACCT      - account                                          *
*  --> RTCUR      - currency                                         *
*  --> DRCRK      - Debit/Credit indicator                           *
***********************************************************************
FORM INITIAL_SCREEN USING VALUE(RACCT) VALUE(RTCUR) VALUE(DRCRK).

  DATA: L_PSTKY(2).      "40=debit, 50=credit

  PERFORM BDC_DYNPRO USING D_INITABAP D_INITSCRN.

*  set first item to be DR/CR
  IF DRCRK = 'H'. L_PSTKY = '50'.
  ELSE. L_PSTKY = '40'. ENDIF.
  PERFORM BDC_FIELD USING: 'BKPF-BLDAT'  D_BLDAT,      "doc.date
                           'BKPF-BUDAT'  D_BUDAT,      "posting date
                           'BKPF-BLART'  P_BLART,      "doc.type
                           'BKPF-BUKRS'  P_BUKRS,      "company code
                           'BKPF-WAERS'  RTCUR,        "trn.currency
                           'RF05A-NEWBS' L_PSTKY,      "debit/credit
                           'RF05A-NEWKO' RACCT,        "account
*                          'RF05A-NEWKO' '18300',      "next item a/c
                           'BDC_OKCODE'  D_ENTER.

ENDFORM.                               "Form INITIAL_SCREEN

***********************************************************************
* Form ITEM_SCREEN                                                   *
* Parameters                                                         *
*  --> ITEM       - indicates item 1 or 2 being posted               *
*  --> RACCT      - account                                          *
*  --> KOSTL      - cost centre                                      *
*  --> DRCRK      - Debit/Credit indicator                           *
*  --> TRN_AMT    - transaction amount to be posted                  *
*  --> LOC_AMT    - local amount to be posted                        *
***********************************************************************
FORM ITEM_SCREEN USING VALUE(ITEM) VALUE(RACCT) VALUE(KOSTL)
                       VALUE(DRCRK) VALUE(TRN_AMT) VALUE(LOC_AMT).

  DATA: L_TRN_AMT(21),  "for screen trans.amount field
        L_LOC_AMT(21),  "for screen local amount field
        L_PSTKY(2).     "40=debit, 50=credit

  PERFORM BDC_DYNPRO USING D_INITABAP '0300'.

  WRITE TRN_AMT TO L_TRN_AMT USING EDIT MASK 'RR_____________.__'.
  WRITE LOC_AMT TO L_LOC_AMT USING EDIT MASK 'RR_____________.__'.
*  2 documents must balance
  IF ITEM = '1'.
*    item 1
*    set second item to be opposite of first
    IF DRCRK = 'H'. L_PSTKY = '40'.
    ELSE. L_PSTKY = '50'. ENDIF.
    PERFORM BDC_FIELD USING: 'BSEG-WRBTR'  L_TRN_AMT,    "trans. amount
                             'BSEG-DMBTR'  L_LOC_AMT,    "local amount
                             'BSEG-VALUT'  D_BLDAT,      "value date
                             'RF05A-NEWBS' L_PSTKY,      "credit/debit
                             'RF05A-NEWKO' RACCT,        "next item a/c
*                            'RF05A-NEWKO' '18300',      "next item a/c
                             'BDC_OKCODE'  D_NEWITEM.
  ELSE.
*    item 2 - post
    PERFORM BDC_FIELD USING: 'BSEG-WRBTR'  L_TRN_AMT,    "trans. amount
                             'BSEG-DMBTR'  L_LOC_AMT,    "local amount
                             'BSEG-VALUT'  D_BLDAT,      "value date
                             'BDC_OKCODE'  D_SAVE.
  ENDIF.
*  enter cost centre into coding block
  PERFORM BDC_DYNPRO USING 'SAPLKACB' '0002'.
  PERFORM BDC_FIELD USING: 'COBL-KOSTL'  KOSTL,
                           'BDC_OKCODE'  D_ENTER.

ENDFORM.                               "Form ITEM_SCREEN

***********************************************************************
* Form insert_bdc - open, insert and close batch session              *
* Parameters                                                          *
***********************************************************************
FORM INSERT_BDC.

  IF D_BDC_OPEN = NO.
*    open
    PERFORM BDC_OPEN
      CHANGING D_RESPONSE.
    IF D_RESPONSE NE 0.
      MESSAGE E004 WITH 'BDC_OPEN_GROUP' D_RESPONSE.
    ENDIF.
    D_BDC_OPEN = YES.
  ENDIF.
*  insert
  PERFORM BDC_INSERT
       USING    D_TCODE
       CHANGING D_RESPONSE.
  IF D_RESPONSE NE 0.
    MESSAGE E004 WITH 'BDC_INSERT' D_RESPONSE.
  ENDIF.

ENDFORM.

***********************************************************************
* Form BDC_OPEN :                                                     *
***********************************************************************
FORM BDC_OPEN
  CHANGING L_RESULT TYPE I.

  CLEAR L_RESULT.

  CALL FUNCTION 'BDC_OPEN_GROUP'
       EXPORTING
            CLIENT              = SY-MANDT
*           DEST                = FILLER8
            GROUP               = P_GROUP
            HOLDDATE            = P_HLDDTE
            KEEP                = P_KEEP
            USER                = SY-UNAME
       EXCEPTIONS
            CLIENT_INVALID      = 1
            DESTINATION_INVALID = 2
            GROUP_INVALID       = 3
            GROUP_IS_LOCKED     = 4
            HOLDDATE_INVALID    = 5
            INTERNAL_ERROR      = 6
            QUEUE_ERROR         = 7
            RUNNING             = 8
            SYSTEM_LOCK_ERROR   = 9
            USER_INVALID        = 10
            OTHERS              = 11.

  IF SY-SUBRC NE 0.
    MOVE SY-SUBRC TO L_RESULT.
  ENDIF.
ENDFORM.                               "Form BDC_OPEN


***********************************************************************
* Form BDC_INSERT :                                                   *
***********************************************************************
FORM BDC_INSERT
     USING VALUE(L_TCODE) LIKE TSTC-TCODE
  CHANGING L_RESULT TYPE I.

  CLEAR L_RESULT.

  CALL FUNCTION 'BDC_INSERT'
       EXPORTING
            TCODE          = L_TCODE
       TABLES
            DYNPROTAB      = I_BDCDATA
       EXCEPTIONS
            INTERNAL_ERROR = 1
            NOT_OPEN       = 2
            QUEUE_ERROR    = 3
            TCODE_INVALID  = 4
            OTHERS         = 5.

  IF SY-SUBRC NE 0.
    MOVE SY-SUBRC TO L_RESULT.
  ENDIF.

  REFRESH I_BDCDATA. CLEAR I_BDCDATA.
ENDFORM.                               "Form BDC_INSERT


***********************************************************************
* Form BDC_CLOSE :                                                    *
***********************************************************************
FORM BDC_CLOSE
  CHANGING L_RESULT TYPE I.

  CLEAR L_RESULT.

  CALL FUNCTION 'BDC_CLOSE_GROUP'
       EXCEPTIONS
            NOT_OPEN    = 1
            QUEUE_ERROR = 2
            OTHERS      = 3.

  IF SY-SUBRC NE 0.
    MOVE SY-SUBRC TO L_RESULT.
  ENDIF.
ENDFORM.                               "Form BDC_CLOSE


***********************************************************************
* Form BDC_DYNPRO :                                                   *
***********************************************************************
FORM BDC_DYNPRO
  USING L_PROGRAM
        L_SCREEN.

  CLEAR I_BDCDATA.

  I_BDCDATA-PROGRAM  = L_PROGRAM.
  I_BDCDATA-DYNPRO   = L_SCREEN.
  I_BDCDATA-DYNBEGIN = 'X'.

  APPEND I_BDCDATA.
ENDFORM.                               "Form BDC_DYNPRO


***********************************************************************
* Form BDC_FIELD :                                                    *
***********************************************************************
FORM BDC_FIELD
  USING L_FIELD
        L_VALUE.

  CLEAR I_BDCDATA.

  I_BDCDATA-FNAM = L_FIELD.
  I_BDCDATA-FVAL = L_VALUE.

  APPEND I_BDCDATA.
ENDFORM.                               "Form BDC_FIELD

***********************************************************************
* Form DISPLAY_DOKO - display documentation                           *
* Maintained with SE61 - document maintenance                         *
***********************************************************************
FORM DISPLAY_DOKU.

 DATA: D_TITLE(80) VALUE ' ',
        L_RESULT(1).

  CALL FUNCTION 'POPUP_DISPLAY_TEXT'
      EXPORTING
           POPUP_TITLE = TEXT-010
           START_ROW = 1
           TEXT_OBJECT = 'ZBAT0002'
      IMPORTING
           CANCELLED   = L_RESULT
      EXCEPTIONS
           TEXT_NOT_FOUND = 4.

ENDFORM.
