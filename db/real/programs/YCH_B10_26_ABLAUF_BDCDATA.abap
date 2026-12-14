REPORT  ych_b10_26_ablauf_bdcdata  MESSAGE-ID ychmsg.
*       Ablauf Dialogprogramm mittels BDC-Tabelle
*==========================================================
DATA  itab  TYPE TABLE OF bdcdata.
DATA  aber  LIKE LINE OF itab.

CONSTANTS progname TYPE  bdc_prog
                   VALUE 'YCH_B10_73_DIALOGPROGRAMM'.

*==========================================================
START-OF-SELECTION.
  PERFORM fuellen_itab.

  CALL TRANSACTION 'YCH_B10_DIALOG' USING itab.  "Zusatz MODE

  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Kein Erfolg'.
  ENDIF.

*==========================================================
FORM fuellen_itab.
  CLEAR aber.
  aber-program  = progname.
  aber-dynpro   = '0100'.
  aber-dynbegin = 'X'.
  APPEND aber TO itab.
  CLEAR aber.
  aber-fnam     = 'YCHSTRUK-CARRID'.
  aber-fval     = 'AA'.
  APPEND aber TO itab.
  aber-fnam     = 'YCHSTRUK-CONNID'.
  aber-fval     = '0017'.
  APPEND aber TO itab.
  aber-fnam     = 'YCHSTRUK-FLDATE'.
  aber-fval     = '26.04.2001'.
  APPEND aber TO itab.
  aber-fnam     = 'BDC_OKCODE'.
  aber-fval     = 'ZEIG'.
  APPEND aber TO itab.

  CLEAR aber.
  aber-program  = progname.
  aber-dynpro   = '0200'.
  aber-dynbegin = 'X'.
  APPEND aber TO itab.
  CLEAR aber.
  aber-fnam     = 'BDC_OKCODE'.
  aber-fval     = 'RUECK'.
  APPEND aber TO itab.

  CLEAR aber.
  aber-program  = progname.
  aber-dynpro   = '0100'.
  aber-dynbegin = 'X'.
  APPEND aber TO itab.
  CLEAR aber.
  aber-fnam     = 'YCHSTRUK-CARRID'.
  aber-fval     = 'LH'.
  APPEND aber TO itab.
  aber-fnam     = 'YCHSTRUK-CONNID'.
  aber-fval     = '0400'.
  APPEND aber TO itab.
  aber-fnam     = 'YCHSTRUK-FLDATE'.
  aber-fval     = '01.12.2001'.
  APPEND aber TO itab.
  aber-fnam     = 'BDC_OKCODE'.
  aber-fval     = 'ZEIG'.
  APPEND aber TO itab.

  LOOP AT itab INTO aber.
    WRITE:/ aber-program(24), aber-dynpro(4), aber-dynbegin,
            aber-fnam(20), aber-fval(20).
  ENDLOOP.
ENDFORM.
