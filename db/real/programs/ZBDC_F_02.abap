*&---------------------------------------------------------------------*
*& Report  ZBDC_F_02
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBDC_F_02.
TYPES: BEGIN OF TY_ITAB,
        DOC_DATE(10)    TYPE C,
        POST_DATE(10)   TYPE C,
        DOC_TYPE(2)     TYPE C,
        POST_KEY1(2)    TYPE C,
        ACCOUNT1(17)    TYPE C,
        AMOUNT1(15)     TYPE C,
        POST_KEY2(2)    TYPE C,
        ACCOUNT2(17)    TYPE C,
        COST_CENTER(10) TYPE C,
        PRCTR(10)       TYPE C,
    END OF TY_ITAB.

TYPES:  BEGIN OF TY_BAPIRET,
          MESSAGE TYPE  BAPI_MSG,
        END OF TY_BAPIRET.

DATA: IT_MESSTAB TYPE TABLE OF BDCMSGCOLL,
      WA_MESSTAB TYPE BDCMSGCOLL.
DATA: IT_RAW TYPE TRUXS_T_TEXT_DATA.

DATA: TA_ITAB TYPE TABLE OF TY_ITAB,
      WA_ITAB TYPE TY_ITAB,
      LT_ITAB TYPE TABLE OF TY_ITAB,
      LA_ITAB TYPE TY_ITAB.
*      TMP_ITAB TYPE TABLE OF TY_ITAB,
*      LMP_ITAB TYPE TY_ITAB.

DATA: W_MSG1(51),
      TA_BAPIRET TYPE TABLE OF TY_BAPIRET,
      WA_BAPIRET TYPE TY_BAPIRET.


DATA: BEGIN OF BDC_TAB OCCURS 0.
        INCLUDE STRUCTURE BDCDATA.
DATA: END OF BDC_TAB.

DATA: BEGIN OF MESSTAB OCCURS 0.
        INCLUDE STRUCTURE BDCMSGCOLL.
DATA: END OF MESSTAB.

SELECTION-SCREEN BEGIN OF BLOCK SELECT WITH FRAME TITLE TITLE1.
PARAMETERS: FILENAME LIKE RLGRAP-FILENAME
                  DEFAULT 'c:\Journal voucher.XLS'
                  LOWER CASE.
PARAMETERS: MODE  MODIF ID DBG DEFAULT 'A'.
SELECTION-SCREEN END   OF BLOCK SELECT.

*Initialisation
INITIALIZATION.
  TITLE1 = 'Selections'.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR FILENAME.
  CALL FUNCTION 'WS_FILENAME_GET'
    EXPORTING
      DEF_FILENAME     = 'Namoie.xls'
      DEF_PATH         = 'C:\'
      MASK             = ',*.xls ,*.xls.'
      MODE             = 'O'
      TITLE            = 'Please locate the Excel spreadsheet on your PC ...'
    IMPORTING
      FILENAME         = FILENAME
*     RC               =
    EXCEPTIONS
      INV_WINSYS       = 1
      NO_BATCH         = 2
      SELECTION_CANCEL = 3
      SELECTION_ERROR  = 4
      OTHERS           = 5.


START-OF-SELECTION.

  PERFORM GET_SPREADSHEET_DATA.
  PERFORM DISPLAY_MESS.



*---------------------------------------------------------------------*
*       FORM get_spreadsheet_data                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM GET_SPREADSHEET_DATA.

  CALL FUNCTION 'TEXT_CONVERT_XLS_TO_SAP'
    EXPORTING
*     I_FIELD_SEPERATOR    =
      I_LINE_HEADER        = 'X'
      I_TAB_RAW_DATA       = IT_RAW       " WORK TABLE
      I_FILENAME           = FILENAME        "p_file
    TABLES
      I_TAB_CONVERTED_DATA = LT_ITAB    "ACTUAL DATA
    EXCEPTIONS
      CONVERSION_FAILED    = 1
      OTHERS               = 2.
*  EXIT.
  LOOP AT LT_ITAB INTO LA_ITAB.
    IF LA_ITAB-DOC_TYPE = 'SA'.
      PERFORM BDC_SA.
    ELSEIF LA_ITAB-DOC_TYPE = 'DA'.
      PERFORM BDC_DA.
    ELSEIF LA_ITAB-DOC_TYPE = 'KA'.
      PERFORM BDC_KA.
    ENDIF.

  ENDLOOP.
*  PERFORM BDC.



ENDFORM.                    "GET_SPREADSHEET_DATA

*&---------------------------------------------------------------------*
*&      Form  BDC_SA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BDC_SA .
  DATA: I TYPE N.

  PERFORM DYNPRO USING:
        'X'   'SAPMF05A'    '0100',
        ' '   'BDC_CURSOR'  'RF05A-NEWKO',
        ' '   'BDC_OKCODE'  '/00',
        ' '   'BKPF-BLDAT'  LA_ITAB-DOC_DATE,   "'31.01.2012',
        ' '   'BKPF-BLART'  LA_ITAB-DOC_TYPE,   "'DA',
        ' '   'BKPF-BUKRS'  '3000',
        ' '   'BKPF-BUDAT'  LA_ITAB-POST_DATE,    "'31.01.2012',
        ' '   'BKPF-WAERS'  'USD',
        ' '   'FS006-DOCID'	'*',
        ' '   'RF05A-NEWBS'	LA_ITAB-POST_KEY1,    "'01',
        ' '   'RF05A-NEWKO'	LA_ITAB-ACCOUNT1,     "'3007',
        ' '   'BDC_SUBSCR'  'SAPMF05A',
        ' '   'BDC_SUBSCR'  'SAPLSEXM',

        'X'   'SAPMF05A'    '0300',
        ' '   'BDC_CURSOR'  'RF05A-NEWKO',
        ' '   'BDC_OKCODE'  '/00',
        ' '   'BSEG-WRBTR'  LA_ITAB-AMOUNT1,    "'1000',
*          ' '   'RF05A-NEWBS' LA_ITAB-POST_KEY2,   "'50',
*          ' '   'RF05A-NEWKO'  LA_ITAB-ACCOUNT2,             "'416300',
        ' '   'DKACB-FMORE'	'X',

        'X'   'SAPLKACB'    '0002',
        ' '   'BDC_CURSOR'  'COBL-PERNR',
        ' '   'BDC_OKCODE'  '=ENTE',
        ' '   'COBL-KOSTL'  LA_ITAB-COST_CENTER,            "6_1000
        ' '   'COBL-FKBER'  ' '  ,

        ' '   'BDC_CURSOR'  'COBL-PRCTR',
        ' '   'BDC_OKCODE'  '=ENTE',
        ' '   'COBL-PRCTR'  LA_ITAB-PRCTR,                  "6_1000
        ' '   'COBL-FKBER'  ' '  ,

        'X'   'SAPMF05A'    '0300',
        ' '   'BDC_CURSOR'  'BSEG-WRBTR',
        ' '   'BDC_OKCODE'  '/00',
        ' '   'BSEG-WRBTR'  LA_ITAB-AMOUNT1,    "'1000',
        ' '   'DKACB-FMORE'	'X',
********Added by Prabhu.Pole dated 27.09.2012**********
        ' '   'RF05A-NEWBS'  LA_ITAB-POST_KEY2,    "'01',
        ' '   'RF05A-NEWKO'  LA_ITAB-ACCOUNT2,     "'3007',
        ' '   'BDC_SUBSCR'  'SAPMF05A',
        ' '   'BDC_SUBSCR'  'SAPLSEXM',

        'X'   'SAPLKACB'    '0002',
*        ' '   'BDC_CURSOR'  'COBL-KOSTL',
         ' '   'BDC_CURSOR'  'COBL-GSBER',
        ' '   'BDC_OKCODE'  '=ENTE',
*          ' '   'COBL-GSBER'	'9900',
        ' '   'COBL-KOSTL'  LA_ITAB-COST_CENTER,            "'6_1000',
        ' '   'COBL-PRCTR'  LA_ITAB-PRCTR,
        ' '   'BDC_SUBSCR' 'SAPLKACB'.
  if LA_ITAB-POST_KEY2 = '01'.
    PERFORM DYNPRO USING:
         'X'   'SAPMF05A'    '0301',
         ' '   'BDC_CURSOR'  'BSEG-WRBTR',
         ' '   'BDC_OKCODE'  '=AB',
         ' '   'BSEG-WRBTR'  '*', "'1.000,00',
         ' '   'BDC_SUBSCR'  'SAPLKACB',
         ' '   'DKACB-FMORE'  'X'.
  endif.
  if LA_ITAB-POST_KEY2 = '40' or LA_ITAB-POST_KEY2 = '50'.
    PERFORM DYNPRO USING:
    'X'   'SAPMF05A'    '0300',
           ' '   'BDC_CURSOR'  'BSEG-WRBTR',
           ' '   'BDC_OKCODE'  '=AB',
           ' '   'BSEG-WRBTR'  '*', "'1.000,00',
           ' '   'BDC_SUBSCR'  'SAPLKACB',
           ' '   'DKACB-FMORE'  'X',

           'X'   'SAPLKACB'    '0002',
*        ' '   'BDC_CURSOR'  'COBL-GSBER',
           ' '   'BDC_CURSOR'  'COBL-PRCTR',
           ' '   'BDC_OKCODE'  '=ENTE',
*          ' '   'COBL-GSBER'  '9900',
           ' '   'COBL-KOSTL'  LA_ITAB-COST_CENTER,         "'6_1000',
           ' '   'COBL-PRCTR'  LA_ITAB-PRCTR,
*        ' '   'COBL-FKBER'  '0400',
           ' '   'BDC_SUBSCR'  'SAPLKACB'.
  endif.
  PERFORM DYNPRO USING:
          'X'   'SAPMF05A'    '0700',
          ' '   'BDC_CURSOR'  'RF05A-NEWBS',
          ' '   'BDC_OKCODE'  '=BU'.

  CALL TRANSACTION 'F-02' USING BDC_TAB MODE 'A' UPDATE 'A'
           MESSAGES INTO MESSTAB.
  refresh  BDC_TAB[].
  LOOP AT MESSTAB WHERE MSGTYP EQ 'S' OR MSGTYP EQ 'E'.
    APPEND MESSTAB TO IT_MESSTAB.
    CLEAR: MESSTAB. "WA_BAPIRET,W_MSG1.
  ENDLOOP.
  CLEAR LA_ITAB.
*  ENDLOOP.

  LOOP AT TA_BAPIRET INTO WA_BAPIRET.
    WRITE / WA_BAPIRET-MESSAGE.
  ENDLOOP.


ENDFORM.                    " BDC_SA


*&---------------------------------------------------------------------*
*&      Form  BDC_DA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BDC_DA .
  DATA: I TYPE N.






  PERFORM DYNPRO USING:
        'X'   'SAPMF05A'    '0100',
        ' '   'BDC_CURSOR'  'RF05A-NEWKO',
        ' '   'BDC_OKCODE'  '/00',
        ' '   'BKPF-BLDAT'  LA_ITAB-DOC_DATE,   "'31.01.2012',
        ' '   'BKPF-BLART'  LA_ITAB-DOC_TYPE,   "'DA',
        ' '   'BKPF-BUKRS'  '3000',
        ' '   'BKPF-BUDAT'  LA_ITAB-POST_DATE,    "'31.01.2012',
        ' '   'BKPF-WAERS'  'USD',
        ' '   'FS006-DOCID'	'*',
        ' '   'RF05A-NEWBS'	LA_ITAB-POST_KEY1,    "'01',
        ' '   'RF05A-NEWKO'	LA_ITAB-ACCOUNT1,     "'3007',
        ' '   'BDC_SUBSCR'  'SAPMF05A',
        ' '   'BDC_SUBSCR'  'SAPLSEXM',
        'X'   'SAPMF05A'    '0301',
        ' '   'BDC_CURSOR'  'RF05A-NEWKO',
        ' '   'BDC_OKCODE'  '=AB',
        ' '   'BSEG-WRBTR'  LA_ITAB-AMOUNT1,    "'2000',
        ' '   'RF05A-NEWBS'	LA_ITAB-POST_KEY2,   "'50',
        ' '   'RF05A-NEWKO'	LA_ITAB-ACCOUNT2,               "'416300',
        'X'   'SAPMF05A'    '0300',
        ' '   'BDC_CURSOR'  'BSEG-WRBTR',
        ' '   'BDC_OKCODE'  '=AB',
        ' '   'BSEG-WRBTR'  '*',
        ' '   'BDC_SUBSCR'  'SAPLKACB',
        ' '   'DKACB-FMORE' 'X',
        'X'   'SAPLKACB'    '0002',
        ' '   'BDC_CURSOR'  'COBL-KOSTL',
        ' '   'BDC_OKCODE'  '=ENTE',
        ' '   'COBL-KOSTL'  LA_ITAB-COST_CENTER,            "'6_1000',
        ' '   'BDC_SUBSCR'  'SAPLKACB',
        'X'   'SAPMF05A'    '0700',
        ' '   'BDC_CURSOR'  'RF05A-NEWBS',
        ' '   'BDC_OKCODE'  '=BU'.

  CALL TRANSACTION 'F-02' USING BDC_TAB MODE 'A' UPDATE 'A'
           MESSAGES INTO MESSTAB.

  refresh  BDC_TAB[].
  LOOP AT MESSTAB WHERE MSGTYP EQ 'S' OR MSGTYP EQ 'E'.
    APPEND MESSTAB TO IT_MESSTAB.
    CLEAR: MESSTAB. "WA_BAPIRET,W_MSG1.
  ENDLOOP.
  CLEAR LA_ITAB.
*  ENDLOOP.

  LOOP AT TA_BAPIRET INTO WA_BAPIRET.
    WRITE / WA_BAPIRET-MESSAGE.
  ENDLOOP.


ENDFORM.                    " BDC_DA

*&---------------------------------------------------------------------*
*&      Form  BDC_KA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM BDC_KA .
  DATA: I TYPE N.




*  LOOP AT LT_ITAB INTO LA_ITAB.

  PERFORM DYNPRO USING:
        'X'   'SAPMF05A'    '0100',
        ' '   'BDC_CURSOR'  'RF05A-NEWKO',
        ' '   'BDC_OKCODE'  '/00',
        ' '   'BKPF-BLDAT'  LA_ITAB-DOC_DATE,   "'31.01.2012',
        ' '   'BKPF-BLART'  LA_ITAB-DOC_TYPE,   "'DA',
        ' '   'BKPF-BUKRS'  '3000',
        ' '   'BKPF-BUDAT'  LA_ITAB-POST_DATE,    "'31.01.2012',
        ' '   'BKPF-WAERS'  'USD',
        ' '   'FS006-DOCID'	'*',
        ' '   'RF05A-NEWBS'	LA_ITAB-POST_KEY1,    "'01',
        ' '   'RF05A-NEWKO'	LA_ITAB-ACCOUNT1,     "'3007',
        ' '   'BDC_SUBSCR'  'SAPMF05A',
        ' '   'BDC_SUBSCR'  'SAPLSEXM',

        'X'   'SAPMF05A'    '0302',
        ' '   'BDC_CURSOR'  'RF05A-NEWKO',
        ' '   'BDC_OKCODE'  '/00',
        ' '   'BSEG-WRBTR'  LA_ITAB-AMOUNT1,    "'1000',
        ' '   'RF05A-NEWBS'	LA_ITAB-POST_KEY2,      "'40',
        ' '   'RF05A-NEWKO'	LA_ITAB-ACCOUNT2,               "'416300',

        'X'   'SAPMF05A'    '0300',
        ' '   'BDC_CURSOR'  'BSEG-WRBTR',
        ' '   'BDC_OKCODE'  '/00',
        ' '   'BSEG-WRBTR'  '*',
        ' '   'BDC_SUBSCR'  'SAPLKACB',
        ' '   'DKACB-FMORE'	'X',

        'X'   'SAPLKACB'    '0002',
        ' '   'BDC_CURSOR'  'COBL-KOSTL',
        ' '   'BDC_OKCODE'  '=ENTE',
        ' '   'COBL-KOSTL'  LA_ITAB-COST_CENTER,            "'6_1000',
        ' '   'BDC_SUBSCR'  'SAPLKACB',

        'X'   'SAPMF05A'    '0300',
        ' '   'BDC_CURSOR'  'BSEG-WRBTR',
        ' '   'BDC_OKCODE'  '=AB',
*          ' '   'BSEG-WRBTR'	'1.000,00',
        ' '   'BDC_SUBSCR'  'SAPLKACB',
        ' '   'DKACB-FMORE'	'X',

        'X'   'SAPLKACB'    '0002',
        ' '   'BDC_CURSOR'  'COBL-GSBER',
        ' '   'BDC_OKCODE'  '=ENTE',
*          ' '   'COBL-KOSTL'	'6_1000',
        ' '   'BDC_SUBSCR'  'SAPLKACB',

        'X'   'SAPMF05A'    '0700',
        ' '   'BDC_CURSOR'  'RF05A-NEWBS',
        ' '   'BDC_OKCODE'  '=BU'.


  CALL TRANSACTION 'F-02' USING BDC_TAB MODE 'A' UPDATE 'A'
           MESSAGES INTO MESSTAB.

  refresh  BDC_TAB[].
  LOOP AT MESSTAB WHERE MSGTYP EQ 'S' OR MSGTYP EQ 'E'.
    APPEND MESSTAB TO IT_MESSTAB.
    CLEAR: MESSTAB. "WA_BAPIRET,W_MSG1.
  ENDLOOP.
  CLEAR LA_ITAB.
*  ENDLOOP.

  LOOP AT TA_BAPIRET INTO WA_BAPIRET.
    WRITE / WA_BAPIRET-MESSAGE.
  ENDLOOP.


ENDFORM.                    " BDC)KA

*&---------------------------------------------------------------------*
*&      Form  DYNPRO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->DYNBEGIN   text
*      -->NAME       text
*      -->VALUE      text
*----------------------------------------------------------------------*
FORM DYNPRO  USING    DYNBEGIN NAME VALUE.

  IF DYNBEGIN = 'X'.
    CLEAR BDC_TAB.
    MOVE:  NAME TO BDC_TAB-PROGRAM,
           VALUE TO BDC_TAB-DYNPRO,
           'X'  TO BDC_TAB-DYNBEGIN.
    APPEND BDC_TAB.
  ELSE.
    CLEAR BDC_TAB.
    MOVE:  NAME TO BDC_TAB-FNAM,
           VALUE TO BDC_TAB-FVAL.
    APPEND BDC_TAB.
  ENDIF.

ENDFORM.                    "DYNPRO
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_MESS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM DISPLAY_MESS .


  DATA: I_S_LOG TYPE  BAL_S_LOG,
        E_LOG_HANDLE  TYPE  BALLOGHNDL,
        MSG TYPE  BAL_S_MSG.

  I_S_LOG-EXTNUMBER = 'MY Log'.
  I_S_LOG-ALUSER    = SY-UNAME.
  I_S_LOG-ALPROG = SY-REPID.  "'Z_FI_UTIL_EXCEL2FB60_TEST1'.

  CALL FUNCTION 'BAL_LOG_CREATE'
    EXPORTING
      I_S_LOG                 = I_S_LOG
    IMPORTING
      E_LOG_HANDLE            = E_LOG_HANDLE
    EXCEPTIONS
      LOG_HEADER_INCONSISTENT = 1
      OTHERS                  = 2.
  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.
  LOOP AT IT_MESSTAB INTO WA_MESSTAB.

*I_S_MSG-MSGV1 = wa_bapiret-MESSAGE.

    MSG-MSGTY     = WA_MESSTAB-MSGTYP.
    MSG-MSGID     = WA_MESSTAB-MSGID.
    MSG-MSGNO     = WA_MESSTAB-MSGNR.
    MSG-MSGV1     = WA_MESSTAB-MSGV1.
    MSG-MSGV2     = WA_MESSTAB-MSGV2.
    MSG-MSGV3     = WA_MESSTAB-MSGV3.
    MSG-MSGV4     = WA_MESSTAB-MSGV4.
* l_high        = 1.
* msg-probclass = l_high.

    CALL FUNCTION 'BAL_LOG_MSG_ADD'
      EXPORTING
        I_LOG_HANDLE = E_LOG_HANDLE
        I_S_MSG      = MSG.
    IF SY-SUBRC <> 0.
* Implement suitable error handling here
    ENDIF.

*CALL FUNCTION 'BAL_DB_SAVE'
* EXPORTING
*   I_SAVE_ALL                 = 'X'
*
*          .
*IF SY-SUBRC <> 0.
** Implement suitable error handling here
*ENDIF.

  ENDLOOP.
  CALL FUNCTION 'BAL_DSP_LOG_DISPLAY' .

  IF SY-SUBRC <> 0.
* Implement suitable error handling here
  ENDIF.


ENDFORM.                    " DISPLAY_MESS
