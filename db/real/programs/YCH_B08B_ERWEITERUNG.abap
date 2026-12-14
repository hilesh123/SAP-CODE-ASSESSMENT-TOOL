REPORT  ych_b08b_erweiterung MESSAGE-ID ychmsg..
*       Erweiterung
*Situation=======================================================
* Ein Softwareanwender setzt das Softwareprodukt "Rechner" ein.
* Er hat die Produkterweiterungen "Multiplikation" und "Division"
* erhalten.
* Er verwendet bereits die Funktionen "Addition" und "Subtraktion".
* Er erweitert seine Anwendung um die Funktionen "Multiplikation"
* nund "Division" ohne spezielle Anpassung (Customizing).
* Der Aufruf der Anwendungsfunktionen erfolgt mit einer
* speziellen Ablaufsteuerung

*DEatendefinitionen==============================================
SELECTION-SCREEN BEGIN OF SCREEN 1001.
PARAMETERS       aufgabe  TYPE ychde_aufgabe DEFAULT 'ENDE'.
PARAMETERS       wert1    TYPE ychde_wert1.
PARAMETERS       wert2    TYPE ychde_wert2 .
SELECTION-SCREEN END OF   SCREEN 1001.

*Objektdefinition================================================
DATA addition       TYPE REF TO ychcl_b08a_2addition.
DATA subtraktion    TYPE REF TO ychcl_b08a_2subtraktion.
DATA multiplikation TYPE REF TO ychcl_b08b_2multiplikation.
DATA division       TYPE REF TO ychcl_b08b_2division.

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
          xwert1        = wert1
          xwert2        = wert2
        EXCEPTIONS
          wert_ist_null = 1.
      IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

    WHEN 'DIV'.
      CREATE OBJECT division.
      CALL METHOD division->eingeben
        EXPORTING
          xwert1        = wert1
          xwert2        = wert2
        EXCEPTIONS
          wert_ist_null = 1.
      IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

    WHEN OTHERS.
      MESSAGE e000 WITH 'Aufgabe ung ltig'.
  ENDCASE.

END-OF-SELECTION.
  CALL METHOD ychcl_b08a_1rechner=>summe_ausgeben.
