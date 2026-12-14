report ZBDC_PROGRAM
       no standard page heading line-size 255.

*include bdcrecx1.


DATA:   BDCDATA LIKE BDCDATA    OCCURS 0 WITH HEADER LINE.
TYPES: BEGIN OF TY_BANK,
   BANKS TYPE BNKA-BANKS,
   BANKL TYPE BNKA-BANKL,
   BANKA TYPE BNKA-BANKA,
   END OF TY_BANK.
DATA: WA_BANK TYPE TY_BANK,
  IT_BANK TYPE TABLE OF TY_BANK.

START-OF-SELECTION.
  CALL FUNCTION 'UPLOAD'
    EXPORTING
      filename = 'C:\Users\phani\OneDrive\Desktop\bank.txt'
      FILETYPE = 'DAT'
    TABLES
      DATA_TAB = IT_BANK.

  LOOP AT IT_BANK INTO WA_BANK.


*perform open_group.

perform bdc_dynpro      using 'SAPMF02B' '0100'.
perform bdc_field       using 'BDC_CURSOR'
                              'BNKA-BANKS'.
perform bdc_field       using 'BDC_OKCODE'
                              '/00'.
perform bdc_field       using 'BNKA-BANKS'
                              'IN'.
perform bdc_field       using 'BNKA-BANKL'
                              'ktkbank'.
perform bdc_dynpro      using 'SAPMF02B' '0110'.
perform bdc_field       using 'BDC_CURSOR'
                              'BNKA-ORT01'.
perform bdc_field       using 'BDC_OKCODE'
                              '=UPDA'.
perform bdc_field       using 'BNKA-BANKA'
                              'karnataka bank'.
*perform bdc_transaction using 'FI01'.

*perform close_group.

CALL TRANSACTION 'FI01' USING BDCDATA MODE 'A'.
    REFRESH BDCDATA.
  ENDLOOP.

FORM BDC_DYNPRO USING PROGRAM DYNPRO.
  CLEAR BDCDATA.
   BDCDATA-PROGRAM  = PROGRAM.
  BDCDATA-DYNPRO   = DYNPRO.
  BDCDATA-DYNBEGIN = 'X'.
  APPEND BDCDATA.
ENDFORM.
FORM BDC_FIELD USING FNAM FVAL.
  CLEAR BDCDATA.
  BDCDATA-FNAM = FNAM.
  BDCDATA-FVAL = FVAL.
  APPEND BDCDATA.
ENDFORM.
