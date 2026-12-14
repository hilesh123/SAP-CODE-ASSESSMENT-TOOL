REPORT  ych_b03_81_uebung_zahlen MESSAGE-ID ychmsg.
*       Kapitel 03,  bung 1: Zahlenverarbeitung
*Aufgabenstellung================================================
*Machen Sie sich mit dem untenstehenden Programm vertraut.
*Testen Sie es.
*Modifizieren Sie das Programm, indem Sie mit unterschiedlichen
*Datentypen arbeiten:
*
*Fall1: Wert1 =    Ganzzahl
*       Wert2 =    Ganzzahl
*       Ergebnis = Festkommazahl mit 10 Vor- / 2 Nachkommastellen
*
*Fall2: Wert1 =    Ganzzahl
*       Wert2 =    Ganzzahl
*       Ergebnis = Gleitkommazahl
*
*Fall3: Wert1 =    Festkommazahl mit  2 Vor- / 5 Nachkommastellen
*       Wert2 =    Festkommazahl mit  3 Vor- / 3 Nachkommastellen
*       Ergebnis = Festkommazahl mit 12 Vor- / 4 Nachkommastellen
*
*Definitionen====================================================
*GUI-Schnittstelle
PARAMETERS   wert1        TYPE i.
PARAMETERS   operator(3)  TYPE c.
PARAMETERS   wert2        TYPE i.

*Arbeitsfelder
DATA         ergebnis     TYPE i.


*Anweisungen=====================================================
*Eingabeteil
AT SELECTION-SCREEN.
  IF     operator NE '+'   AND operator NE '-'   AND
         operator NE '*'   AND operator NE '/'   AND
         operator NE 'DIV' AND operator NE 'MOD' AND
         operator NE '**'.
    MESSAGE e000 WITH 'Operator ung ltig'.
  ELSEIF ( operator = '/' OR operator = 'DIV' OR operator = 'MOD' )
         AND wert2 = 0.
    MESSAGE e000 WITH 'Division durch Null'.
  ENDIF.

*Verarbeitungsteil
START-OF-SELECTION.
  CASE operator.
    WHEN '+'.    ergebnis =  wert1  +  wert2.
    WHEN '-'.    ergebnis =  wert1  -  wert2.
    WHEN '*'.    ergebnis =  wert1  *  wert2.
    WHEN '/'.    ergebnis =  wert1  /  wert2.
    WHEN 'DIV'.  ergebnis =  wert1 DIV wert2.
    WHEN 'MOD'.  ergebnis =  wert1 MOD wert2.
    WHEN '**'.   ergebnis =  wert1 **  wert2.
  ENDCASE.

*Ausgabeteil
END-OF-SELECTION.
  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
