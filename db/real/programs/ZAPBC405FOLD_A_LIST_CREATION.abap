*&---------------------------------------------------------------------*
*& Report  SAPBC405FOLD_A_LIST_CREATION                                *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  SAPBC405FOLD_A_LIST_CREATION .

DATA: WA_SPFLI LIKE SPFLI.

SELECT CARRID CONNID CITYFROM CITYTO
       INTO CORRESPONDING FIELDS OF WA_SPFLI FROM SPFLI.

WRITE: / WA_SPFLI-CARRID, WA_SPFLI-CONNID,
         WA_SPFLI-CITYFROM, WA_SPFLI-CITYTO.

ENDSELECT.
