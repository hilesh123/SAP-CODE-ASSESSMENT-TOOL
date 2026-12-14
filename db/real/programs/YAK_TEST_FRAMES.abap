*&---------------------------------------------------------------------*
*& Report  SAPBC405FOLD_A_LIST_CREATION                                *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  SAPBC405FOLD_A_LIST_CREATION .

DATA: WA_SPFLI LIKE SPFLI.

WRITE (60) SY-ULINE.
SELECT CARRID CONNID CITYFROM CITYTO
       INTO CORRESPONDING FIELDS OF WA_SPFLI FROM SPFLI.

WRITE: / SY-VLINE, WA_SPFLI-CARRID, SY-VLINE, WA_SPFLI-CONNID,
         SY-VLINE, WA_SPFLI-CITYFROM, SY-VLINE, WA_SPFLI-CITYTO,
         SY-VLINE.

ENDSELECT.

WRITE (60) SY-ULINE.
