*&---------------------------------------------------------------------*
*& Report  YBC405_03_ORDER_OF_EVENTS                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YBC405_03_ORDER_OF_EVENTS     .

NODES: SPFLI, SFLIGHT.
DATA: CHECK TYPE I, STATUS(1).

INITIALIZATION.
  CARRID-LOW = 'AA'.
  CARRID-HIGH = 'LH'.
  CARRID-SIGN = 'I'.
  CARRID-OPTION = 'BT'.
  APPEND CARRID.

AT SELECTION-SCREEN OUTPUT.
  IF CHECK = 0.
    CHECK = 1.
    STATUS = '1'.
  ELSE.
    CHECK = 0.
    STATUS = '0'.
  ENDIF.
  LOOP AT SCREEN.
    SCREEN-INTENSIFIED = STATUS.
    MODIFY SCREEN.
  ENDLOOP.

AT SELECTION-SCREEN.
  READ TABLE CARRID INDEX 1.
  IF CARRID-LOW = 'AA' OR CARRID-HIGH = 'AA'.
    MESSAGE E049(BCTRAIN) WITH CARRID-LOW.
  ENDIF.

START-OF-SELECTION.
  WRITE: /(40) 'START-OF-SELECTION:' COLOR COL_HEADING.
  SKIP.

GET SPFLI.
  FORMAT COLOR COL_HEADING.
  WRITE: / 'GET SPFLI:', SPFLI-CARRID, SPFLI-CONNID.

GET SPFLI LATE.
  WRITE: / 'GET SPFLI LATE!'.

GET SFLIGHT.
  WRITE: /30 'GET SFLIGHT:', SFLIGHT-FLDATE.

END-OF-SELECTION.
  ULINE. SKIP.
  WRITE: / 'END-OF-SELECTION:'.
  WRITE: / 'Datum:', SY-DATUM, / 'Zeit:', SY-UZEIT.
