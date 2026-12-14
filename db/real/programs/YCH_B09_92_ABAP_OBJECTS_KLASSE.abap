REPORT  ych_b09_92_abap_objects_klasse MESSAGE-ID ychmsg.
*       ABAP-Objects, Beispiel mit Klasse
*================================================================
*GUI-Schnittselle
PARAMETERS  wert1    TYPE ychde_wert1    DEFAULT '7'.
PARAMETERS  operator TYPE ychde_operator DEFAULT '+'.
PARAMETERS  wert2    TYPE ychde_wert2    DEFAULT '2'.

*Arbeitsfelder
DATA        antwort  TYPE ychde_antwort.
DATA        ergebnis TYPE ychde_ergebnis.

*Objektdefinition
DATA        rechner  TYPE REF TO ychclass_rechner.

*================================================================
LOAD-OF-PROGRAM.
  CREATE OBJECT rechner.
*----------------------------------------------------------------
AT SELECTION-SCREEN.
  CALL METHOD rechner->eingabe          "Codierung mittels Muster
    EXPORTING
      xwert1    = wert1
      xoperator = operator
      xwert2    = wert2
    IMPORTING
      xantwort  = antwort.
  CASE antwort.
    WHEN 1. MESSAGE e000 WITH 'Operator ung ltig'.
    WHEN 2. MESSAGE e000 WITH 'Division durch Null'.
  ENDCASE.
*----------------------------------------------------------------
START-OF-SELECTION.
  CALL METHOD rechner->rechnung.        "Codierung mittels Muster
*----------------------------------------------------------------
END-OF-SELECTION.
  CALL METHOD rechner->ausgabe          "Codierung mittels Muster
    IMPORTING
      xergebnis = ergebnis.
  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
