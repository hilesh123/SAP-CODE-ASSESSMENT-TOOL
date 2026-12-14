REPORT  zah_ref_bound.

DATA dref TYPE REF TO DATA.

START-OF-SELECTION.

PERFORM check_bound_or_initial.

PERFORM test.

PERFORM check_bound_or_initial.

*---------------------------------------------------------------------*
FORM test.
  DATA int TYPE I.
  GET REFERENCE OF int INTO dref.

  PERFORM check_bound_or_initial.
ENDFORM.                    "CREATE

*----------------------------------------------------------------------*
FORM check_bound_or_initial .
  IF dref IS BOUND.
    WRITE / 'Bound'.
  ELSE.
    WRITE / 'Unbound'.
  ENDIF.

  IF dref IS INITIAL.
    WRITE / 'initial'.
  ELSE.
    WRITE / 'not initial'.
  ENDIF.

  ULINE.
ENDFORM.                    " check_bound_or_initial
