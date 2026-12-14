REPORT ZCLASS_PGM.

TABLES: vbrp.

PARAMETERS: p_vbeln TYPE vbrp-vbeln.

DATA: gv_cust TYPE vbrk-kunrg,
      it_output TYPE TABLE OF ZVBRPSTR.

START-OF-SELECTION.

DATA: lo_obj TYPE REF TO ZCL_MY_second_CLASS.

CREATE OBJECT lo_obj.

BREAK-POINT.
CALL METHOD LO_OBJ->GET_DATA
  EXPORTING
    P_VBELN  = p_vbeln
  IMPORTING
    IT_VBRP  = it_output
    GV_KUNRG = gv_cust
  EXCEPTIONS
    NO_DATA  = 1
    others   = 2
        .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.

CALL METHOD ZCL_MY_second_CLASS=>GETDATA
  EXPORTING
    P_VBELN  = p_vbeln
  IMPORTING
    IT_VBRP  = it_output
    GV_KUNRG = gv_cust
  EXCEPTIONS
    NO_DATA  = 1
    others   = 2
        .
IF SY-SUBRC <> 0.
* Implement suitable error handling here
ENDIF.


BREAK-POINT.
