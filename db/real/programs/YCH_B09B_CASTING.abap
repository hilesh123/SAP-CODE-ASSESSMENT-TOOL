REPORT  ych_b09b_casting MESSAGE-ID ychmsg.
*
*Situation=======================================================
* Ein Softwareanwender setzt das Softwareprodukt "Rechner" ein.
* Er verwendet die Anwendungsfunktionen "Addition" und
* "Subtraktion" ohne spezielle Anpassung (Customizing).
*
* Bei der Codierung wird das Casting-Verfahren angewandt, bei dem
* der Codieraufwand geringer ist.
*
* Das Programm leistet das Gleiche wie das aus Lernbeispiel B08A.

*Datendefinitionen===============================================
SELECTION-SCREEN BEGIN OF SCREEN 1001.
PARAMETERS       aufgabe  TYPE ychde_aufgabe   DEFAULT 'ENDE'.
PARAMETERS       wert1    TYPE ychde_wert1.
PARAMETERS       wert2    TYPE ychde_wert2.
SELECTION-SCREEN END OF   SCREEN 1001.

*Objektdefinition================================================
DATA rechner     TYPE REF TO ychcl_b08a_1rechner.

*Verarbeitungsanweisungen========================================
LOAD-OF-PROGRAM.
  CALL METHOD ychcl_b08a_1rechner=>summe_loeschen.


START-OF-SELECTION.
  DO.
    CALL SELECTION-SCREEN 1001.

    CASE aufgabe.
      WHEN 'ENDE'.
        EXIT.

      WHEN others.
        CALL METHOD rechner->rechnen.
        CALL METHOD rechner->ausgeben.

    ENDCASE.
    MESSAGE s000 WITH 'SY-INDEX:' sy-index.
  ENDDO.


AT SELECTION-SCREEN.
  CASE aufgabe.
    WHEN 'ENDE'.
      EXIT.

    WHEN 'PLUS'.
      CREATE OBJECT rechner TYPE ychcl_b08a_2addition.

    WHEN 'MINUS'.
      CREATE OBJECT rechner TYPE ychcl_b08a_2subtraktion.

    WHEN OTHERS.
      MESSAGE e000 WITH 'Aufgabe ung ltig'.
  ENDCASE.

  CALL METHOD rechner->eingeben
    EXPORTING
      xwert1           = wert1
      xwert2           = wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.


END-OF-SELECTION.
  CALL METHOD ychcl_b08a_1rechner=>summe_ausgeben.
