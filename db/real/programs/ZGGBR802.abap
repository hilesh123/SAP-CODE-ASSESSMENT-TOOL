PROGRAM ZGGBR802 .
*---------------------------------------------------------------------*
*                                                                     *
*   Rules: Validation/Substitution user exits for IDES                *
*                                                                     *
*                                                                     *
*                                                                     *
*---------------------------------------------------------------------*
INCLUDE ZGGBGD00.               "Data types
TYPE-POOLS: GB002.
TABLES: BKPF,
        BSEG,
        COBL,
        GLU1.

*----------------------------------------------------------------------*
*       FORM GET_EXIT_TITLES                                           *
*----------------------------------------------------------------------*
*       returns name and title of all available standard-exits         *
*       every exit in this formpool has to be added to this form       *
*----------------------------------------------------------------------*
*  -->  EXIT_TAB  table with exit-name and exit-titles                 *
*                 structure: NAME(5), PARAM(1), TITEL(60)
*----------------------------------------------------------------------*
FORM GET_EXIT_TITLES TABLES ETAB.

  DATA: BEGIN OF EXITS OCCURS 50,
          NAME(5)   TYPE C,
          PARAM     LIKE C_EXIT_PARAM_NONE,
          TITLE(60) TYPE C,
        END OF EXITS.

  EXITS-NAME  = 'U100'.
  EXITS-PARAM = C_EXIT_PARAM_NONE.
  EXITS-TITLE = TEXT-100.
  APPEND EXITS.

  EXITS-NAME  = 'U101'.
  EXITS-PARAM = C_EXIT_PARAM_CLASS.
  EXITS-TITLE = TEXT-101.
  APPEND EXITS.


  EXITS-NAME  = 'U102'.
  EXITS-PARAM = C_EXIT_PARAM_CLASS.
  EXITS-TITLE = TEXT-102.
  APPEND EXITS.

  EXITS-NAME  = 'U103'.
  EXITS-PARAM = C_EXIT_PARAM_CLASS.
  EXITS-TITLE = TEXT-103.
  APPEND EXITS.

  REFRESH ETAB.
  LOOP AT EXITS.
    ETAB = EXITS.
    APPEND ETAB.
  ENDLOOP.

ENDFORM.

*eject
*----------------------------------------------------------------------*
*       FORM U100                                                      *
*----------------------------------------------------------------------*
*       Example of an exit for a boolean rule                          *
*       This exit can be used in FI for callup points 1,2 or 3.        *
*----------------------------------------------------------------------*
*  <--  B_RESULT    T = True  F = False                                *
*----------------------------------------------------------------------*
FORM U100  USING B_RESULT.

  IF SY-DATUM = BKPF-BUDAT.
    B_RESULT  = B_TRUE.
  ELSE.
    B_RESULT  = B_FALSE.
  ENDIF.

ENDFORM.

*eject
*----------------------------------------------------------------------*
*       FORM U101                                                      *
*----------------------------------------------------------------------*
*       Matrix validation                                              *
*       If one line item uses account 400000, the account in the       *
*       balancing entry has to be 399999                               *
*                                                                      *
*----------------------------------------------------------------------*
*  -->  BOOL_DATA   The complete posting data.                         *
*  <--  B_RESULT    T = True  F = False                                *
*----------------------------------------------------------------------*
FORM U101 USING    BOOL_DATA TYPE GB002_015
          CHANGING B_RESULT.
  DATA: B_ACC_400000_USED LIKE D_BOOL VALUE 'F'.

  B_RESULT = B_TRUE.

* Has account 400000 been used?
  LOOP AT BOOL_DATA-BSEG INTO BSEG
                 WHERE HKONT  = '0000400000'.
     B_ACC_400000_USED = B_TRUE.
     EXIT.
  ENDLOOP.

* Check that account 400000 has been used.
  CHECK B_ACC_400000_USED = B_TRUE.

  B_RESULT = B_FALSE.
  LOOP AT BOOL_DATA-BSEG INTO BSEG
                 WHERE HKONT  = '0000399999'.
     B_RESULT = B_TRUE.
     EXIT.
  ENDLOOP.

ENDFORM.


*eject
*----------------------------------------------------------------------*
*       FORM U102                                                      *
*----------------------------------------------------------------------*
*       Matrix validation                                              *
*       If the first line item uses cost center 1000,                  *
*       the second entry has to use business area 2000                 *
*                                                                      *
*----------------------------------------------------------------------*
*  -->  BOOL_DATA   The complete posting data.                         *
*  <--  B_RESULT    T = True  F = False                                *
*----------------------------------------------------------------------*
FORM U102 USING    BOOL_DATA TYPE GB002_015
          CHANGING B_RESULT.

  DATA: B_CCTR_1000_USED LIKE D_BOOL VALUE 'F'.
  DATA: LINE_COUNTER TYPE I. "document line counter

  B_RESULT = B_TRUE.
  LINE_COUNTER = 0.
* Has cost center 1000 been used in line item 1?
  LOOP AT BOOL_DATA-BSEG INTO BSEG.

  LINE_COUNTER = LINE_COUNTER + 1.
  IF LINE_COUNTER EQ 1.
     IF BSEG-KOSTL = '0000001000'.
     B_CCTR_1000_USED = B_TRUE.
     EXIT.
     ENDIF.
  ENDIF.

  ENDLOOP.

* Check that the first line item uses cost center 1000
  CHECK B_CCTR_1000_USED = B_TRUE.

  B_RESULT = B_FALSE.
  LINE_COUNTER = 0.
  LOOP AT BOOL_DATA-BSEG INTO BSEG.
  LINE_COUNTER = LINE_COUNTER + 1.
     IF LINE_COUNTER EQ 2.
        IF BSEG-GSBER EQ '2000'.
           B_RESULT = B_TRUE.
           EXIT.
        ENDIF.
     ENDIF.
  ENDLOOP.

ENDFORM.
*eject
*----------------------------------------------------------------------*
*       FORM U103                                                      *
*----------------------------------------------------------------------*
*       Matrix validation                                              *
*       First line:cost center 4100, second line:cost center 4110,     *
*       third line:cost center 4120 --> distribution of the amount     *
*       must be 50%, 30%, 20%                                          *
*----------------------------------------------------------------------*
*  -->  BOOL_DATA   The complete posting data.                         *
*  <--  B_RESULT    T = True  F = False                                *
*----------------------------------------------------------------------*
FORM U103 USING    BOOL_DATA TYPE GB002_015
          CHANGING B_RESULT.

  DATA: B_CCTR_4100_USED LIKE D_BOOL VALUE 'F'.
  DATA: B_CCTR_4110_USED LIKE D_BOOL VALUE 'F'.
  DATA: B_CCTR_4120_USED LIKE D_BOOL VALUE 'F'.

  DATA: DMBTR_4100 LIKE BSEG-DMBTR.
  DATA: DMBTR_4110 LIKE BSEG-DMBTR.
  DATA: DMBTR_4120 LIKE BSEG-DMBTR.
  DATA: DMBTR_ALL  LIKE BSEG-DMBTR.

  DATA: FIFTY    TYPE F.     " fifty  percent
  DATA: THIRTY   TYPE F.     " thirty percent
  DATA: TWENTY   TYPE F.     " twenty percent
  DATA: VARIANCE TYPE F.     " variance: 0.01

  DATA: FIFTY_DELTA  TYPE F. " variance to fifty  percent of cc 4100
  DATA: THIRTY_DELTA TYPE F. " variance to thirty percent of cc 4110
  DATA: TWENTY_DELTA TYPE F. " variance to twenty percent of cc 4120

  DATA: LINE_COUNTER TYPE I. "document line counter

  B_RESULT = B_TRUE.
  LINE_COUNTER = 0.

* CC4100 in line item 1?, CC 4110 in line item 2?, CC4120 in line item 3

  LOOP AT BOOL_DATA-BSEG INTO BSEG.

  LINE_COUNTER = LINE_COUNTER + 1.
  IF LINE_COUNTER EQ 1.
     IF BSEG-KOSTL = '0000004100'.
     B_CCTR_4100_USED = B_TRUE.
     DMBTR_4100 = BSEG-DMBTR.

     ENDIF.
  ENDIF.
  IF LINE_COUNTER EQ 2.
     IF BSEG-KOSTL = '0000004110'.
     B_CCTR_4110_USED = B_TRUE.
     DMBTR_4110 = BSEG-DMBTR.
     ENDIF.
  ENDIF.

  IF LINE_COUNTER EQ 3.
     IF BSEG-KOSTL = '0000004120'.
     B_CCTR_4120_USED = B_TRUE.
     DMBTR_4120 = BSEG-DMBTR.
     ENDIF.
  ENDIF.
  ENDLOOP.

*-----------------------------------------------------------------------
* Check that the cost centers have been used
  CHECK B_CCTR_4100_USED = B_TRUE.

  CHECK B_CCTR_4110_USED = B_TRUE.

  CHECK B_CCTR_4120_USED = B_TRUE.

  B_RESULT = B_FALSE.


*-----------------------------------------------------------------------
CLEAR DMBTR_ALL.
DMBTR_ALL = DMBTR_4100 + DMBTR_4110 + DMBTR_4120.
CHECK: DMBTR_ALL NE 0.

  DMBTR_4100 = DMBTR_4100 / DMBTR_ALL.
  DMBTR_4110 = DMBTR_4110 / DMBTR_ALL.
  DMBTR_4120 = DMBTR_4120 / DMBTR_ALL.

  FIFTY    = 50 / 100.
  THIRTY   = 30 / 100.
  TWENTY   = 20 / 100.
  VARIANCE = 1  / 100.           "variance is necessary because of
                                 "roundings
  IF FIFTY GE DMBTR_4100.
     FIFTY_DELTA = FIFTY - DMBTR_4100.
  ELSE.
     FIFTY_DELTA = DMBTR_4100 - FIFTY.
  ENDIF.

  CHECK FIFTY_DELTA LE VARIANCE.


  IF THIRTY GE DMBTR_4110.
     THIRTY_DELTA = THIRTY - DMBTR_4110.
  ELSE.
     THIRTY_DELTA = DMBTR_4110 - THIRTY.
  ENDIF.

  CHECK THIRTY_DELTA LE VARIANCE.

  IF TWENTY GE DMBTR_4120.
     TWENTY_DELTA = TWENTY - DMBTR_4120.
  ELSE.
     TWENTY_DELTA = DMBTR_4120 - TWENTY.
  ENDIF.

  CHECK TWENTY_DELTA LE VARIANCE.

  B_RESULT = B_TRUE.


ENDFORM.
