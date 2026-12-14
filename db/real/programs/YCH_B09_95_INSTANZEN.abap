REPORT  ych_b09_95_instanzen MESSAGE-ID ychmsg.
*       ABAP-Objects, mehrere Instanzen einer Klasse
*================================================================
*GUI-Schnittselle
SELECTION-SCREEN BEGIN OF  BLOCK a WITH FRAME TITLE text-001.
PARAMETERS       wert11    TYPE ychde_wert1    DEFAULT '7'.
PARAMETERS       operat1   TYPE ychde_operator DEFAULT '+'.
PARAMETERS       wert12    TYPE ychde_wert2    DEFAULT '2'.
SELECTION-SCREEN END OF    BLOCK a.

SELECTION-SCREEN BEGIN OF  BLOCK b WITH FRAME TITLE text-002.
PARAMETERS       wert21    TYPE ychde_wert1    DEFAULT '13'.
PARAMETERS       operat2   TYPE ychde_operator DEFAULT '-'.
PARAMETERS       wert22    TYPE ychde_wert2    DEFAULT '8'.
SELECTION-SCREEN END OF    BLOCK b.

*Arbeitsfelder
DATA        antwort1  TYPE ychde_antwort.
DATA        ergebnis1 TYPE ychde_ergebnis.

DATA        antwort2  TYPE ychde_antwort.
DATA        ergebnis2 TYPE ychde_ergebnis.

*Objektdefinition
DATA        instanz1  TYPE REF TO ychclass_rechner.
DATA        instanz2  TYPE REF TO ychclass_rechner.

*================================================================
LOAD-OF-PROGRAM.
  CREATE OBJECT instanz2.
  CREATE OBJECT instanz1.
*----------------------------------------------------------------
AT SELECTION-SCREEN.
  CALL METHOD instanz1->eingabe
    EXPORTING xwert1    = wert11
              xoperator = operat1
              xwert2    = wert12
    IMPORTING xantwort  = antwort1.
  CASE antwort1.
    WHEN 1. MESSAGE e000 WITH 'Operator ung ltig'.
    WHEN 2. MESSAGE e000 WITH 'Division durch Null'.
  ENDCASE.

  CALL METHOD instanz2->eingabe
    EXPORTING xwert1    = wert21
              xoperator = operat2
              xwert2    = wert22
    IMPORTING xantwort  = antwort2.
  CASE antwort2.
    WHEN 1. MESSAGE e000 WITH 'Operator ung ltig'.
    WHEN 2. MESSAGE e000 WITH 'Division durch Null'.
  ENDCASE.
*----------------------------------------------------------------
START-OF-SELECTION.
  CALL METHOD instanz2->rechnung.
  CALL METHOD instanz1->rechnung.
*----------------------------------------------------------------
END-OF-SELECTION.
  CALL METHOD instanz1->ausgabe
    IMPORTING xergebnis = ergebnis1.
  WRITE:/ 'Instanz 1:', wert11, operat1, wert12, ' = ', ergebnis1.

  CALL METHOD instanz2->ausgabe
    IMPORTING xergebnis = ergebnis2.
  WRITE:/ 'Instanz 2:', wert21, operat2, wert22, ' = ', ergebnis2.
