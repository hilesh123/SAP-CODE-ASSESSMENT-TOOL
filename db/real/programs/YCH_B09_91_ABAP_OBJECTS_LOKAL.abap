REPORT  ych_b09_91_abap_objects_lokal MESSAGE-ID ychmsg..
*       ABAP-Objects, Beispiel programmlokal
****************************************************************
*Klassenprogrammierung
****************************************************************
CLASS yrechner DEFINITION.
  PUBLIC SECTION.
*   Methoden
    METHODS eingabe  IMPORTING xwert1    TYPE ychde_wert1
                               xoperator TYPE ychde_operator
                               xwert2    TYPE ychde_wert2
                     EXPORTING xantwort  TYPE ychde_antwort.
    METHODS rechnung.
    METHODS ausgabe  EXPORTING xergebnis TYPE ychde_ergebnis.

  PRIVATE SECTION.
*   Daten
    DATA    ywert1     TYPE ychde_wert1.
    DATA    yoperator  TYPE ychde_operator.
    DATA    ywert2     TYPE ychde_wert2.
    DATA    yergebnis  TYPE ychde_ergebnis.
ENDCLASS.
*===========================================================
CLASS yrechner IMPLEMENTATION.
  METHOD eingabe.
    IF xoperator CN '+-*/'.
      xantwort  = 1.
    ELSEIF xoperator = '/' AND xwert2 = 0.
      xantwort  = 2.
    ELSE.
      xantwort  = 0.
      ywert1    = xwert1.
      yoperator = xoperator.
      ywert2    = xwert2.
      yergebnis = 0.
    ENDIF.
  ENDMETHOD.
*-----------------------------------------------------------
  METHOD rechnung.
    CASE yoperator.
      WHEN '+'. yergebnis = ywert1 + ywert2.
      WHEN '-'. yergebnis = ywert1 - ywert2.
      WHEN '*'. yergebnis = ywert1 * ywert2.
      WHEN '/'. yergebnis = ywert1 / ywert2.
    ENDCASE.
  ENDMETHOD.
*-----------------------------------------------------------
  METHOD ausgabe.
    xergebnis = yergebnis..
  ENDMETHOD.
ENDCLASS.

****************************************************************
*Anwendungsprogrammierung
****************************************************************
*GUI-Schnittselle
PARAMETERS  wert1    TYPE ychde_wert1    DEFAULT '7'.
PARAMETERS  operator TYPE ychde_operator DEFAULT '+'.
PARAMETERS  wert2    TYPE ychde_wert2    DEFAULT '2'.

*Arbeitsfelder
DATA        antwort  TYPE ychde_antwort.
DATA        ergebnis TYPE ychde_ergebnis.

*Objektdefinition
DATA        rechner  TYPE REF TO yrechner.

*===============================================================
LOAD-OF-PROGRAM.
  CREATE OBJECT rechner.
*---------------------------------------------------------------
AT SELECTION-SCREEN.
  CALL METHOD    rechner->eingabe
       EXPORTING xwert1    = wert1
                 xoperator = operator
                 xwert2    = wert2
       IMPORTING xantwort  = antwort.
  CASE antwort.
    WHEN 1. MESSAGE e000 WITH 'Operator ung ltig'.
    WHEN 2. MESSAGE e000 WITH 'Division durch Null'.
  ENDCASE.
*---------------------------------------------------------------
START-OF-SELECTION.
  CALL METHOD    rechner->rechnung.
*---------------------------------------------------------------
END-OF-SELECTION.
  CALL METHOD    rechner->ausgabe
       IMPORTING xergebnis = ergebnis.
  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
