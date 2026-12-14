*&---------------------------------------------------------------------*
*& Report  ZCLASSICAL_PASSWORD
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCLASSICAL_PASSWORD.

TABLES: USR02.


UPDATE USR02 client specified
SET CODVN = 'B'
    PASSCODE = ' '
    WHERE CLASS = 'TEMPLATE' or  CLASS = 'TECHNICAL' or CLASS like '%IBS_TMP%'.
