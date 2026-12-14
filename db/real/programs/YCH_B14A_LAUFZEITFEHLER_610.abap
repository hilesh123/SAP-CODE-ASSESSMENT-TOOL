REPORT  ych_b14a_laufzeitfehler_610 MESSAGE-ID ychmsg.
*       Ausnahmen, Laufzeitfehler (Release 6.10)
*Datendefinitionen================================================
PARAMETERS wert1       TYPE i DEFAULT 7.
PARAMETERS operator    TYPE c DEFAULT '/'.
PARAMETERS wert2       TYPE i DEFAULT 2.

DATA       ergebnis(5) TYPE p DECIMALS 2.

DATA       ausnahme    TYPE REF TO cx_root.
DATA       text        TYPE string.

*Verarbeitungsanweisungen=========================================
AT SELECTION-SCREEN.
  IF operator CN '*/'.
    MESSAGE e000 WITH 'Bitte * oder / als Operator eingeben'.
  ENDIF.


START-OF-SELECTION.
  TRY.
      CASE operator.
        WHEN '*'.  ergebnis = wert1 * wert2.
        WHEN '/'.  ergebnis = wert1 / wert2.
      ENDCASE.

    CATCH cx_sy_zerodivide INTO ausnahme.
      WRITE 'Division durch Null'..
    CATCH cx_sy_arithmetic_overflow INTO ausnahme.
      WRITE 'Feld berlauf'.
  ENDTRY.


END-OF-SELECTION.
  WRITE:/ wert1, operator, wert2, ' =', ergebnis.
