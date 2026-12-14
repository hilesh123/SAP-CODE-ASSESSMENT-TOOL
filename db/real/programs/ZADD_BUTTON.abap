*&---------------------------------------------------------------------*
*& Report  ZADD_BUTTON
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zadd_button.

TABLES: VBAP, KLAH, sscrfields.

SELECT-OPTIONS: s_plant for vbaP-werks,
                s_class for klah-clint.

SELECTION-SCREEN: FUNCTION KEY 1,
                  FUNCTION KEY 2,
                  FUNCTION KEY 3.


INITIALIZATION.
DATA: functxt TYPE smp_dyntxt.

CLEAR functxt.
functxt-text = 'Display'.
SSCRFIELDS-functxt_01 = functxt.

CLEAR functxt.
functxt-text = 'Change'.
SSCRFIELDS-functxt_02 = functxt.
