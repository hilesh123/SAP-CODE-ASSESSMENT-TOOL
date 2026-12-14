*&---------------------------------------------------------------------*
*& Report  ZCORRECT                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
REPORT ZCORRECT.

PARAMETERS: KOKRS LIKE TKA01-KOKRS.

DATA: OBJ LIKE NRIV-OBJECT VALUE 'RK_BELEG',
      SUB LIKE NRIV-SUBOBJECT.

SUB = KOKRS.

CALL FUNCTION 'NUMBER_RANGE_INTERVAL_INIT'
     EXPORTING
          OBJECT            = OBJ
          SUBOBJECT         = SUB
     EXCEPTIONS
          NO_INTERVAL_FOUND = 1
          OBJECT_NOT_FOUND  = 2.
WRITE: / 'SY-SUBRC', SY-SUBRC.
