REPORT  ych_adx_rechenmaschine MESSAGE-ID ychmsg..
*       Grundwortschatz,  bung Rechenmaschine
*========================================================
*DB-Schnittstelle

*GUI-Schnittselle
PARAMETERS  wert1        TYPE i.
PARAMETERS  operator(1)  TYPE c.
PARAMETERS  wert2        TYPE i.

*Arbeitsfelder
DATA        ergebnis(15) TYPE p DECIMALS 2.

*=========================================================
AT SELECTION-SCREEN.
*Eingabe
  IF     operator NE '+' AND operator NE '-' AND
         operator NE '*' AND operator NE '/'.
    MESSAGE e000 WITH 'Operator falsch'.
  ELSEIF operator = '/' AND wert2 = 0.
    MESSAGE e000 WITH 'Division durch Null'.
  ENDIF.

START-OF-SELECTION.
*Verarbeitung
  CASE operator.
    WHEN '+'.
      ergebnis = wert1 + wert2.
    WHEN '-'.
      ergebnis = wert1 - wert2.
    WHEN '*'.
      ergebnis = wert1 * wert2.
    WHEN '/'.
      ergebnis = wert1 / wert2.
  ENDCASE.

*Ausgabe
  NEW-LINE.
  WRITE wert1.
  WRITE operator.
  WRITE wert2.
  WRITE ' = '.
  WRITE ergebnis.
