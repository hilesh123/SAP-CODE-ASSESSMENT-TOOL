REPORT  ych_b08a_vererbung_1 MESSAGE-ID ychmsg..
*       Vererbung 1
*Situation=======================================================
* Ein Softwareanwender setzt das Softwareprodukt "Rechner" ein.
* Er verwendet die Anwendungsfunktionen "Addition" und
* "Subtraktion" ohne spezielle Anpassung (Customizing).
* Der Aufruf der Anwendungsfunktionen erfolgt ohne spezielle
* Ablaufsteuerung

*DEatendefinitionen==============================================
PARAMETERS wert1 TYPE ychde_wert1 DEFAULT '7'.
PARAMETERS wert2 TYPE ychde_wert2 DEFAULT '2'.

*Objektdefinition================================================
DATA addition    TYPE REF TO ychcl_b08a_2addition.
DATA subtraktion TYPE REF TO ychcl_b08a_2subtraktion.

*Verarbeitungsanweisungen========================================
LOAD-OF-PROGRAM.
  CALL METHOD ychcl_b08a_1rechner=>summe_loeschen.

AT SELECTION-SCREEN.
  CREATE OBJECT addition.
  CALL METHOD addition->eingeben
    EXPORTING
      xwert1        = wert1
      xwert2        = wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

  CREATE OBJECT subtraktion.
  CALL METHOD subtraktion->eingeben
    EXPORTING
      xwert1        = wert1
      xwert2        = wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc = 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

START-OF-SELECTION.
  CALL METHOD subtraktion->rechnen.
  CALL METHOD addition->rechnen.

  CALL METHOD addition->ausgeben.
  CALL METHOD subtraktion->ausgeben.

END-OF-SELECTION.
  CALL METHOD ychcl_b08a_1rechner=>summe_ausgeben.
