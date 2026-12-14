REPORT  ych_b07_81_uebung_form MESSAGE-ID ychmsg.
*       Kapitel 7,  bung 1: FORM-Routinen
*Aufgabenstellung================================================
*  Analysieren Sie das vorliegende Rumpfprogramm.
*  Es soll zu einem Rechenprogramm f r die vier Grundrechenarten
*  erweitert werden (z.B: wert1 - wert2 = ergebnis).
*
*  Rufen Sie im Ereignisblock "AT SELECTION-SCREEN" eine
*  FORM-Routine auf, in der Sie die Eingabedaten aus dem
*  Selektionsbild auf g ltigen Operator und auf Division durch
*  Null pr fen. Geben Sie die Fehlermeldung nicht in der
*  FORM-Routine sondern im Ereignisblock aus.
*
*  Rufen Sie im Ereignisblock "START-OF-SELECTION" eine
*  FORM-Routine auf, in der Sie in Abh ngigkeit vom Operator
*  die vier Grundrechenarten ausprogrammieren.
*
*Datendefinitionen===============================================
*GUI-Schnittselle
PARAMETERS  wert1     TYPE ychde_wert1     DEFAULT '7'.
PARAMETERS  operator  TYPE ychde_operator  DEFAULT '+'.
PARAMETERS  wert2     TYPE ychde_wert2     DEFAULT '2'.

*Arbeitsfelder
DATA        antwort   TYPE ychde_antwort.
DATA        ergebnis  TYPE ychde_ergebnis.

*Ereignisbl cke==================================================
AT SELECTION-SCREEN.


*----------------------------------------------------------------
START-OF-SELECTION.


*----------------------------------------------------------------
END-OF-SELECTION.
  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.


*FORM-Routinen===================================================
