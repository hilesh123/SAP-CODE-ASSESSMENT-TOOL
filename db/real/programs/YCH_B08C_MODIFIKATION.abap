REPORT  ych_b08c_modifikation MESSAGE-ID ychmsg..
*       Modifikation
*Situation=======================================================
* Ein Softwareanwender setzt das Softwareprodukt "Rechner" mit
* den Funktionen "Addition", "Subtraktion", "Multiplikation" und
* "Division" ein.
* Die Funktionen "Multiplikation" und "Division" hat er
* modifiziert ohne die Standardsoftware zu ver ndern, indem er
* zus tzliche Unterklassen angelegt hat.
* Er baut diese Modifikationen in seine Anwendung ein, indem er
* statt der Standard- die speziellen Unterklassen aufruft und die
* modifizierte Funktionalit t in seiner Anwendungsprogrammierung
* nutzt.

*DEatendefinitionen==============================================
SELECTION-SCREEN BEGIN OF SCREEN 1001.
PARAMETERS       aufgabe  TYPE ychde_aufgabe DEFAULT 'ENDE'.
PARAMETERS       wert1    TYPE ychde_wert1.
PARAMETERS       wert2    TYPE ychde_wert2 .
SELECTION-SCREEN END OF   SCREEN 1001.

*Objektdefinition================================================
DATA addition       TYPE REF TO ychcl_b08a_2addition.
DATA subtraktion    TYPE REF TO ychcl_b08a_2subtraktion.
DATA multiplikation TYPE REF TO ychcl_b08c_3multiplikation_mod.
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

      WHEN 'PLUS'.
        CALL METHOD addition->rechnen.
        CALL METHOD addition->ausgeben.

      WHEN 'MINUS'.
        CALL METHOD subtraktion->rechnen.
        CALL METHOD subtraktion->ausgeben.

      WHEN 'MAL'.
        CALL METHOD multiplikation->rechnen.
        CALL METHOD multiplikation->ausgeben.

      WHEN 'DIV'.
        CALL METHOD division->rechnen.
        CALL METHOD division->ausgeben.

      WHEN 'GDIV'.
        CALL METHOD division->rechnen_ganzzahl.
        CALL METHOD division->ausgeben_ganzzahl.

    ENDCASE.
    MESSAGE s000 WITH 'Durchlaufz hler:' sy-index.
    CLEAR: wert1, wert2.
  ENDDO.

AT SELECTION-SCREEN.
  CASE aufgabe.
    WHEN 'ENDE'.
      EXIT.

    WHEN 'PLUS'.
      CREATE OBJECT addition.
      CALL METHOD addition->eingeben
        EXPORTING
          xwert1        = wert1
          xwert2        = wert2
        EXCEPTIONS
          wert_ist_null = 1.
      IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

    WHEN 'MINUS'.
      CREATE OBJECT subtraktion.
      CALL METHOD subtraktion->eingeben
        EXPORTING
          xwert1        = wert1
          xwert2        = wert2
        EXCEPTIONS
          wert_ist_null = 1.
      IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

    WHEN 'MAL'.
      CREATE OBJECT multiplikation.
      CALL METHOD multiplikation->eingeben
        EXPORTING
          xwert1         = wert1
          xwert2         = wert2
        EXCEPTIONS
          wert_ist_null  = 1
          zusatzausnahme = 2.
      IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.
      IF sy-subrc = 2. MESSAGE e000 WITH 'Zahl zu lang'.  ENDIF.

    WHEN 'DIV' OR 'GDIV'.
      CREATE OBJECT division.
      CALL METHOD division->eingeben
        EXPORTING
          xwert1         = wert1
          xwert2         = wert2
        EXCEPTIONS
          wert_ist_null  = 1
          zusatzausnahme = 2.
      IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.
      IF sy-subrc = 2. MESSAGE e000 WITH 'Zahl zu lang'.  ENDIF.

    WHEN OTHERS.
      MESSAGE e000 WITH 'Aufgabe ung ltig'.
  ENDCASE.

END-OF-SELECTION.
  CALL METHOD ychcl_b08a_1rechner=>summe_ausgeben.
