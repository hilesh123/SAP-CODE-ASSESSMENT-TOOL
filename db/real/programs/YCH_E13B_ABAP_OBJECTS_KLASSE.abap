REPORT  ych_e13b_abap_objects_klasse MESSAGE-ID ychmsg.
*       ABAP Objects: Beispiel mit Klasse
*===============================================================
*GUI-Schnittselle
PARAMETERS  wert1    TYPE ychde_wert1    DEFAULT '7'.
PARAMETERS  operator TYPE ychde_operator DEFAULT '+'.
PARAMETERS  wert2    TYPE ychde_wert2    DEFAULT '2'.

*Arbeitsfelder
DATA        ergebnis TYPE ychde_ergebnis.
DATA        antwort  TYPE ychde_antwort.

*Objektdefinition
DATA        aufgabe  TYPE REF TO ychclass_rechner.

*===============================================================
LOAD-OF-PROGRAM.
  CREATE OBJECT aufgabe.

*---------------------------------------------------------------
AT SELECTION-SCREEN.
  CALL METHOD aufgabe->eingabe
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

*---------------------------------------------------------------
START-OF-SELECTION.
  CALL METHOD aufgabe->rechnung.

*---------------------------------------------------------------
END-OF-SELECTION.
  CALL METHOD aufgabe->ausgabe
    IMPORTING
      xergebnis = ergebnis.
  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
