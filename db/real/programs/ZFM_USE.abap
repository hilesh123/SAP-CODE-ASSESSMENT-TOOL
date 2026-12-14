REPORT ZFM_USE.
TABLES: vbrk.
PARAMETERS: p_inv TYPE vbrk-vbeln. " selection screen
SELECT-OPTIONS: s_vbeln FOR vbrk-vbeln.

"data declare.
DATA: gv_cust TYPE vbrk-kunrg,
      it_invoice TYPE TABLE OF ZVBRPSTR.  " it_invoice type zvbrptt

START-OF-SELECTION.

BREAK-POINT.
CALL FUNCTION 'ZMY_FIRST_FM'
  EXPORTING
    P_VBELN        = p_inv
    s_vbeln = s_vbeln[]
 IMPORTING
   GV_KUNRG       = gv_cust
   IT_VBRP        = it_invoice
 EXCEPTIONS
   NO_DATA        = 1
   OTHERS         = 2
          .
IF SY-SUBRC <> 0.
MESSAGE e001(ZMY_MSG_CLASS).
ENDIF.
