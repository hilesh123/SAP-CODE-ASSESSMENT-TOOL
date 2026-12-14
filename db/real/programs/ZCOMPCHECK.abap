*&---------------------------------------------------------------------*
*& Report  ZCOMPCHECK
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCOMPCHECK.

data : msg type string.

selection-screen begin of block b1 with frame title t1.

  parameters p_spec type estrh-subid.

  selection-screen end of block b1.

initialization.
t1 = 'Enter Subtance'.

start-of-selection.

CALL FUNCTION 'Z_COMPLIANCE_CHECK_PARAM'
 EXPORTING
   SUBID         = P_SPEC
 importing
   message = msg
          .

if msg is initial.
message i000(8i) with 'Compliance Check triggered. Results will be saved to the specification'.
else.
  message msg type 'E'.
endif.
