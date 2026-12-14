REPORT  ych_d10a_klasse_methoden MESSAGE-ID ychmsg.
*       ABAP-Objects, Klasse und Methoden aufrufen

*Datendefinitionen=======================================
PARAMETERS  wert1     TYPE ychde_wert1     DEFAULT 7.
PARAMETERS  wert2     TYPE ychde_wert2     DEFAULT 2.

*Arbeitsfelder
DATA        awert1    TYPE ychde_wert1.
DATA        aoperator TYPE ychde_operator.
DATA        awert2    TYPE ychde_wert2.
DATA        aergebnis TYPE ychde_ergebnis.

*Klassenaufruf===========================================
DATA        rechner  TYPE REF TO ychcl_d10a_rechner.


*Verarbeitungsanweisungen================================
LOAD-OF-PROGRAM.
  CREATE OBJECT rechner.

AT SELECTION-SCREEN.
  CALL METHOD rechner->eingeben
    EXPORTING xwert1 = wert1
              xwert2 = wert2
    EXCEPTIONS
       wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Wert1 oder Wert2 ist Null'.
  ENDIF.

START-OF-SELECTION.
  CALL METHOD rechner->addieren.
  CALL METHOD rechner->ausgeben
    IMPORTING
      xwert1    = awert1
      xwert2    = awert2
      xoperator = aoperator
      xergebnis = aergebnis.
  WRITE:/ awert1, aoperator, awert2, ' =', aergebnis.


  CALL METHOD rechner->subtrahieren.
  CALL METHOD rechner->ausgeben
    IMPORTING
      xwert1    = awert1
      xwert2    = awert2
      xoperator = aoperator
      xergebnis = aergebnis.
  WRITE:/ awert1, aoperator, awert2, ' =', aergebnis.
