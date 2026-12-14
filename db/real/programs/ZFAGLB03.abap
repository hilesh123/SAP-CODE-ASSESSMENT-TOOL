*&---------------------------------------------------------------------*
*& Report  ZFAGLB03
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZFAGLB03.

PARAMETERS: ACC_NO TYPE RACCT,
            C_CODE TYPE BUKRS,
            FISL_YR TYPE GJAHR ,
            BUS_AREA TYPE GSBER .

CALL FUNCTION 'ZFM_FAGLB03'
 EXPORTING
   ACC_NO          = ACC_NO
   COMP_CODE       = C_CODE
   FISCAL_YR       = FISL_YR
   BUS_AREA        =  BUS_AREA
          .
