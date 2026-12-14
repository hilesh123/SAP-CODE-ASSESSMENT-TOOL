report ZBDC_XK01_FI01
       no standard page heading line-size 255.

TYPES: BEGIN OF TY_VEN,
       LIFNR TYPE LFA1-LIFNR,
       NAME1 TYPE LFA1-NAME1,
       SORTL TYPE LFA1-SORTL,
       END OF TY_VEN.
DATA: WA_VEN TYPE TY_VEN,
      IT_VEN TYPE TABLE OF TY_VEN.

TYPES: BEGIN OF TY_CUS,
       KUNNR TYPE KNA1-KUNNR,
       NAME1 TYPE KNA1-NAME1,
       SORTL TYPE KNA1-SORTL,
       STRAS TYPE KNA1-STRAS,
       END OF TY_CUS.
DATA: WA_CUS TYPE TY_CUS,
      IT_CUS TYPE TABLE OF TY_CUS.

START-OF-SELECTION.
  CALL FUNCTION 'UPLOAD'
    EXPORTING
      FILETYPE = 'DAT'
    TABLES
      DATA_TAB = IT_VEN.
  CALL FUNCTION 'UPLOAD'
    EXPORTING
      FILETYPE = 'DAT'
    TABLES
      DATA_TAB = IT_CUS.

  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
      GROUP    = 'DARLING2'
*     HOLDDATE = FILLER8
      KEEP     = 'X'
      USER     = SY-UNAME.
  LOOP AT IT_VEN INTO WA_VEN.
    perform bdc_dynpro      using 'SAPMF02K' '0100'.
    perform bdc_field       using 'BDC_CURSOR'
                                  'RF02K-KTOKK'.
    perform bdc_field       using 'BDC_OKCODE'
                                  '/00'.
    perform bdc_field       using 'RF02K-LIFNR'
                                  WA_VEN-LIFNR.
    perform bdc_field       using 'RF02K-KTOKK'
                                  '0004'.
    perform bdc_dynpro      using 'SAPMF02K' '0110'.
    perform bdc_field       using 'BDC_CURSOR'
                                  'LFA1-LAND1'.
    perform bdc_field       using 'BDC_OKCODE'
                                  '=UPDA'.
 perform bdc_field       using 'LFA1-NAME1'
                                  WA_VEN-NAME1.
    perform bdc_field       using 'LFA1-SORTL'
                                  WA_VEN-SORTL.
    perform bdc_field       using 'LFA1-LAND1'
                                  'KW'.
    CALL FUNCTION 'BDC_INSERT'
      EXPORTING
        TCODE     = 'XK01'
      TABLES
        DYNPROTAB = BDCDATA.
    REFRESH BDCDATA.
  ENDLOOP.

  LOOP AT IT_CUS INTO WA_CUS.
    perform bdc_dynpro      using 'SAPMF02D' '0100'.
    perform bdc_field       using 'BDC_CURSOR' 'RF02D-KTOKD'.
    perform bdc_field       using 'BDC_OKCODE' '/00'.
    perform bdc_field       using 'RF02D-KUNNR' WA_CUS-KUNNR.
    perform bdc_field       using 'RF02D-KTOKD' '0004'.
    perform bdc_dynpro      using 'SAPMF02D' '0110'.
    perform bdc_field       using 'BDC_CURSOR' 'KNA1-SPRAS'.
    perform bdc_field       using 'BDC_OKCODE' '=UPDA'.
    perform bdc_field       using 'KNA1-NAME1' WA_CUS-NAME1.
    perform bdc_field       using 'KNA1-SORTL' WA_CUS-SORTL.
    perform bdc_field       using 'KNA1-STRAS' WA_CUS-STRAS.
    perform bdc_field       using 'KNA1-LAND1' 'IN'.
    perform bdc_field       using 'KNA1-SPRAS' 'EN'.

    CALL FUNCTION 'BDC_INSERT'
      EXPORTING
        TCODE     = 'XD01'
      TABLES
        DYNPROTAB = BDCDATA.
    REFRESH BDCDATA.
  ENDLOOP.
  CALL FUNCTION 'BDC_CLOSE_GROUP'.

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
