REPORT  ych_b03_91_loesung_zahlen MESSAGE-ID ychmsg.
*       Kapitel 03, L sung 1: Zahlenverarbeitung

*Aufgabenstellung================================================
*Machen Sie sich mit dem untenstehenden Programm vertraut.
*Testen Sie es.
*Modifizieren Sie das Programm, indem Sie mit unterschiedlichen
*Datentypen arbeiten:
*
*Fall1:  Wert1 =    Ganzzahl
*        Wert2 =    Ganzzahl
*        Ergebnis = Festkommazahl mit 10.2
*
*Fall2:  Wert1 =    Ganzzahl
*        Wert2 =    Ganzzahl
*        Ergebnis = Gleitkommazahl
*
*Fall3:  Wert1 =    Festkommazahl mit 2.5
*        Wert2 =    Festkommazahl mit 3.3
*        Ergebnis = Festkommazahl mit 12.4
*
*Definitionen====================================================
*GUI-Schnittstelle
PARAMETERS   wert1(4)     TYPE p decimals 5.
PARAMETERS   operator(3)  TYPE c.
PARAMETERS   wert2(4)     TYPE p decimals 3.

*Arbeitsfelder
DATA         ergebnis(9)  TYPE p decimals 4.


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
