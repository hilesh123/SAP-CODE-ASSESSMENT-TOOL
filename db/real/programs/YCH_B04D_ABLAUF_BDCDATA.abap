REPORT    ych_b04d_ablauf_bdcdata  MESSAGE-ID ychmsg.
*         Ablauf Dialogprogramm mittels BDC-Tabelle
*==========================================================
DATA      itab     TYPE TABLE OF bdcdata.
DATA      aber     LIKE LINE OF itab.

CONSTANTS progname TYPE  bdc_prog
                   VALUE 'YCH_B04N_DIALOGPROGRAMM1'.

*==========================================================
START-OF-SELECTION.
  PERFORM fuellen_itab.

  CALL TRANSACTION 'YCHTRAN_B04N' USING itab.  "Zusatz MODE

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
  aber-fnam     = 'YCHSTRUK_spfli-CARRID'.
  aber-fval     = 'AA'.
  APPEND aber TO itab.
  aber-fnam     = 'YCHSTRUK_spfli-CONNID'.
  aber-fval     = '0017'.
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
  aber-fnam     = 'YCHSTRUK_SPFLI-CARRID'.
  aber-fval     = 'LH'.
  APPEND aber TO itab.
  aber-fnam     = 'YCHSTRUK_SPFLI-CONNID'.
  aber-fval     = '0400'.
  APPEND aber TO itab.
  aber-fnam     = 'BDC_OKCODE'.
  aber-fval     = 'ZEIG'.
  APPEND aber TO itab.

  LOOP AT itab INTO aber.
    WRITE:/ aber-program(24), aber-dynpro(4), aber-dynbegin,
            aber-fnam(25), aber-fval(20).
  ENDLOOP.
ENDFORM.
