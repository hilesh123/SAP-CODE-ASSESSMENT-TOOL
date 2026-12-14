REPORT  ych_b09d_modifikation MESSAGE-ID ychmsg.
*
*Situation=======================================================
* Ein Softwareanwender setzt das Softwareprodukt "Rechner" mit
* den Funktionen "Addition", "Subtraktion", "Multiplikation" und
* "Division" ein.
* Die Funktionen "Multiplikation" und "Division" hat er
* modifiziert ohne die Standardsoftware zu ver ndern, indem er
* zus tzliche Unterklassen angelegt hat.
* Er baut diese Modifikationen in seine Anwendungen ein, indem er
* statt der Standard- die speziellen Unterklassen aufruft und die
* modifizierte Funktionalit t in seiner Anwendungsprogrammierung
* nutzt.
*
* Bei der Codierung wird das Casting-Verfahren angewandt, bei dem
* der Codieraufwand geringer ist.
*
* Das Programm leistet das Gleiche wie das aus Lernbeispiel B08C.

*Datendefinitionen===============================================
SELECTION-SCREEN BEGIN OF SCREEN 1001.
PARAMETERS       aufgabe  TYPE ychde_aufgabe DEFAULT 'ENDE'.
PARAMETERS       wert1    TYPE ychde_wert1.
PARAMETERS       wert2    TYPE ychde_wert2.
SELECTION-SCREEN END OF   SCREEN 1001.

*Objektdefinition================================================
DATA rechner        TYPE REF TO ychcl_b08a_1rechner.
DATA division       TYPE REF TO ychcl_b08c_3division_mod.

*Verarbeitungsanweisungen========================================
LOAD-OF-PROGRAM.
  CALL METHOD ychcl_b08a_1rechner=>summe_loeschen.


START-OF-SELECTION.
  DO.
    CALL SELECTION-SCREEN 1001.

    CASE aufgabe.
      WHEN 'ENDE'.
        EXIT.

      WHEN 'GDIV'.
        MOVE rechner ?TO division.
        CALL METHOD division->rechnen_ganzzahl.
        CALL METHOD division->ausgeben_ganzzahl.

      WHEN OTHERS..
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

    WHEN 'MAL'.
      CREATE OBJECT rechner TYPE ychcl_b08c_3multiplikation_mod.

    WHEN 'DIV' OR 'GDIV'.
      CREATE OBJECT rechner TYPE ychcl_b08c_3division_mod.

    WHEN OTHERS.
      MESSAGE e000 WITH 'Operator ung ltig'.
  ENDCASE.

  CALL METHOD rechner->eingeben
    EXPORTING
      xwert1         = wert1
      xwert2         = wert2
    EXCEPTIONS
      wert_ist_null  = 1
      zusatzausnahme = 2.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.
  IF sy-subrc EQ 2. MESSAGE e000 WITH 'Zahl zu lang'.  ENDIF.


END-OF-SELECTION.
  CALL METHOD ychcl_b08a_1rechner=>summe_ausgeben.
