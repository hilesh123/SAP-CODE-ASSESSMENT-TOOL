REPORT  ych_b09_82_abap_objects_klasse MESSAGE-ID ychmsg.
*       ABAP-Objects, Beispiel mit Klasse (Vorlage)
*===============================================================
*GUI-Schnittselle
PARAMETERS  wert1    TYPE ychde_wert1    DEFAULT '7'.
PARAMETERS  operator TYPE ychde_operator DEFAULT '+'.
PARAMETERS  wert2    TYPE ychde_wert2    DEFAULT '2'.

*Arbeitsfelder
DATA        antwort  TYPE ychde_antwort.
DATA        ergebnis TYPE ychde_ergebnis.

*Objektdefinition


*===============================================================
LOAD-OF-PROGRAM.

*---------------------------------------------------------------
AT SELECTION-SCREEN.

*---------------------------------------------------------------
START-OF-SELECTION.

*---------------------------------------------------------------
END-OF-SELECTION.

  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
