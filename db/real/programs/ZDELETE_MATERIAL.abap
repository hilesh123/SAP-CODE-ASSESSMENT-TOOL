*&---------------------------------------------------------------------*
*& Report  ZDELETE_MATERIAL
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZDELETE_MATERIAL.

start-of-selection.

data : wa_mara type mara.


select single * from mara into wa_mara where matnr = 'CH-1000'.

IF SY-SUBRC EQ 0.



DELETE MARA CLIENT SPECIFIED FROM WA_MARA.
IF SY-SUBRC EQ 0.
WRITE : 'FOUND'.
WRITE : / WA_MARA-MATNR , 'DELETED'.
ENDIF.
ENDIF.
