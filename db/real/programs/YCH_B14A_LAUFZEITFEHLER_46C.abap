REPORT  YCH_B14A_LAUFZEITFEHLER_46C MESSAGE-ID ychmsg.
*       Ausnahmen, Laufzeitfehler
*Datendefinitionen================================================
PARAMETERS wert1       TYPE i DEFAULT 7.
PARAMETERS operator    TYPE c DEFAULT '/'.
PARAMETERS wert2       TYPE i DEFAULT 2.

DATA       ergebnis(5) TYPE p DECIMALS 2.

*Verarbeitungsanweisungen=========================================
AT SELECTION-SCREEN.
  IF operator CN '*/'.
    MESSAGE e000 WITH 'Bitte * oder / als Operator eingeben'.
  ENDIF.


START-OF-SELECTION.
*  CATCH SYSTEM-EXCEPTIONS
*    bcd_zerodivide       = 1
*    compute_bcd_overflow = 2.

    CASE operator.
      WHEN '*'.  ergebnis = wert1 * wert2.
      WHEN '/'.  ergebnis = wert1 / wert2.
    ENDCASE.

*  ENDCATCH.
*  CASE sy-subrc.
*    WHEN 1.
*      WRITE:/ 'Division durch Null'.
*    WHEN 2.
*      WRITE:/ 'Feld berlauf'.
*  ENDCASE.


END-OF-SELECTION.
  WRITE:/ wert1, operator, wert2, ' =', ergebnis.
