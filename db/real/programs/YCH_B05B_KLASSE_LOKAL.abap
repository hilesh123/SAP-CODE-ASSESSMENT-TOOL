REPORT  ych_b05b_klasse_lokal MESSAGE-ID ychmsg.
*       ABAP Objects, Klasse lokal


*OBJEKT==========================================================
*Datenkern
CLASS yrechner DEFINITION.
  PUBLIC SECTION.
    METHODS eingeben
            IMPORTING  xwert1  TYPE ychde_wert1
                       xwert2  TYPE ychde_wert2
            EXCEPTIONS wert_ist_null.
    METHODS addieren.
    METHODS subtrahieren.
    METHODS ausgeben.

  PRIVATE SECTION.
    DATA    ywert1     TYPE    ychde_wert1.
    DATA    ywert2     TYPE    ychde_wert2.
    DATA    yoperator  TYPE    ychde_operator.
    DATA    yergebnis  TYPE    ychde_ergebnis.
ENDCLASS.                    "yrechner DEFINITION

*Methoden--------------------------------------------------------
CLASS yrechner IMPLEMENTATION.
  METHOD eingeben.
    IF xwert1 = 0 OR xwert2 = 0.
      RAISE wert_ist_null.
    ELSE.
      ywert1 = xwert1.
      ywert2 = xwert2.
      CLEAR: yoperator, yergebnis.
    ENDIF.
  ENDMETHOD.                    "eingeben
*----------------------------------------------------------------
  METHOD addieren.
    yoperator = '+'.
    yergebnis = ywert1 + ywert2.
  ENDMETHOD.                    "addieren
*----------------------------------------------------------------
  METHOD subtrahieren.
    yoperator = '-'.
    yergebnis = ywert1 - ywert2.
  ENDMETHOD.                    "subtrahieren
*----------------------------------------------------------------
  METHOD ausgeben.
    WRITE:/ ywert1, yoperator, ywert2, ' =', yergebnis.
  ENDMETHOD.                    "ausgeben
ENDCLASS.                    "yrechner IMPLEMENTATION
*================================================================



*ANWENDUNG=======================================================
*Datendefinitionen
PARAMETERS  wert1  TYPE  ychde_wert1  DEFAULT 7.
PARAMETERS  wert2  TYPE  ychde_wert2  DEFAULT 2.

*Objektreferenz--------------------------------------------------
DATA        rechner   TYPE REF TO yrechner.

*Verarbeitungsanweisungen----------------------------------------
LOAD-OF-PROGRAM.
  CREATE OBJECT rechner.

AT SELECTION-SCREEN.
  CALL METHOD rechner->eingeben
    EXPORTING
      xwert1        = wert1
      xwert2        = wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc = 1.
    MESSAGE e000 WITH 'Wert1 oder Wert2 ist Null'.
  ENDIF.


START-OF-SELECTION.
  CALL METHOD rechner->addieren.
  CALL METHOD rechner->ausgeben.

  CALL METHOD rechner->subtrahieren.
  CALL METHOD rechner->ausgeben.
*================================================================
