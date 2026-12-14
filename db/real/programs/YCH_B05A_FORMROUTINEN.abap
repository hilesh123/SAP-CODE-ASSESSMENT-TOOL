REPORT  ych_b05a_formroutinen MESSAGE-ID ychmsg.
*       ABAP Objects, FORM-Routinen


*OBJEKT==================================================
*Datenkern
DATA    ywert1    TYPE ychde_wert1.
DATA    ywert2    TYPE ychde_wert2.
DATA    yoperator TYPE ychde_operator.
DATA    yergebnis TYPE ychde_ergebnis.

*Methoden------------------------------------------------
FORM eingeben USING xwert1 xwert2.
  IF xwert1 = 0 OR xwert2 = 0.
    sy-subrc = 1.
  ELSE.
    sy-subrc = 0.
    ywert1 = xwert1.
    ywert2 = xwert2.
    CLEAR: yoperator, yergebnis.
  ENDIF.
ENDFORM.                    "eingeben
*--------------------------------------------------------
FORM addieren.
  yoperator = '+'.
  yergebnis = ywert1 + ywert2.
ENDFORM.                    "addieren
*--------------------------------------------------------
FORM subtrahieren.
  yoperator = '-'.
  yergebnis = ywert1 - ywert2.
ENDFORM.                    "subtrahieren
*--------------------------------------------------------
FORM ausgeben.
  WRITE:/ ywert1, yoperator, ywert2, ' =', yergebnis.
ENDFORM.                    "ausgeben
*========================================================



*ANWENDUNG===============================================
*Datendefinitionen
PARAMETERS  wert1     TYPE ychde_wert1     DEFAULT 7.
PARAMETERS  wert2     TYPE ychde_wert2     DEFAULT 2.

*Verarbeitungsanweisungen--------------------------------
AT SELECTION-SCREEN.
  PERFORM eingeben USING wert1 wert2.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Wert1 oder Wert2 ist Null'.
  ENDIF.

START-OF-SELECTION.
  PERFORM addieren.
  PERFORM ausgeben.
  PERFORM subtrahieren.
  PERFORM ausgeben.
*========================================================
