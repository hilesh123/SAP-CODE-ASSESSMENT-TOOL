REPORT  ych_e13a_abap_objects_ohne MESSAGE-ID ychmsg.
*       ABAP Objects: Beispiel procedural
*========================================================
*GUI-Schnittselle
PARAMETERS  wert1    TYPE ychde_wert1    DEFAULT '7'.
PARAMETERS  operator TYPE ychde_operator DEFAULT '+'.
PARAMETERS  wert2    TYPE ychde_wert2    DEFAULT '2'.

*Arbeitsfeld
DATA        ergebnis TYPE ychde_ergebnis.
*=========================================================
AT SELECTION-SCREEN.
  PERFORM eingabe.
*--------------------------------------------------------
START-OF-SELECTION.
  PERFORM rechnung.
  PERFORM ausgabe.
*--------------------------------------------------------
FORM eingabe.
  IF operator NE '+' AND operator NE '-' AND
     operator NE '*' AND operator NE '/'.
    MESSAGE e000 WITH 'Operator ung ltig'.
  ELSEIF  operator = '/' AND wert2 = 0.
    MESSAGE e000 WITH 'Division durch Null'.
  ENDIF.
ENDFORM.
*--------------------------------------------------------
FORM rechnung.
  CASE operator.
    WHEN '+'. ergebnis = wert1 + wert2.
    WHEN '-'. ergebnis = wert1 - wert2.
    WHEN '*'. ergebnis = wert1 * wert2.
    WHEN '/'. ergebnis = wert1 / wert2.
  ENDCASE.
ENDFORM.
*--------------------------------------------------------
FORM ausgabe.
  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
ENDFORM.
