REPORT  ych_b09f_referenzauswahl MESSAGE-ID ychmsg.
*
*Situation=======================================================
* Ein Softwareanwender setzt das Softwareprodukt "Rechner" mit
* den Funktionen "Addition", "Subtraktion", "Multiplikation" und
* "Division" ein.
*
* Bei der Codierung wird das Casting-Verfahren angewandt.
*
* Die Referenzen werden w hrend der Eingabe in einer internen
* Referenztabelle gespeichert und bei der Verarbeitung aus der
* Referenztabelle gelesen.
*
* Dabei kann  ber ein Attribut eine Satzauswahl gemacht werden.

*Datendefinitionen===============================================
SELECTION-SCREEN BEGIN OF SCREEN 1001.
PARAMETERS       aufgabe  TYPE ychde_aufgabe DEFAULT 'ENDE'.
PARAMETERS       wert1    TYPE ychde_wert1.
PARAMETERS       wert2    TYPE ychde_wert2.
SELECTION-SCREEN END OF   SCREEN 1001.

*Objektdefinition================================================
DATA referenztab    TYPE TABLE OF REF TO ychcl_b08a_1rechner.
DATA rechner        LIKE LINE OF referenztab.

*Verarbeitungsanweisungen========================================


START-OF-SELECTION.
  DO.
    CALL SELECTION-SCREEN 1001.
    IF aufgabe = 'ENDE'. EXIT. ENDIF.
  ENDDO.

  CALL METHOD ychcl_b08a_1rechner=>summe_loeschen.
  LOOP AT referenztab INTO rechner.
    CHECK rechner->yfunktion = 'SUBTRAKTION'.
    CALL METHOD rechner->rechnen.
    CALL METHOD rechner->ausgeben.
  ENDLOOP.
  CALL METHOD ychcl_b08a_1rechner=>summe_ausgeben.
  ULINE.

AT SELECTION-SCREEN.
  CASE aufgabe.
    WHEN 'ENDE'.
      EXIT.
    WHEN 'PLUS'.
      CREATE OBJECT rechner TYPE ychcl_b08a_2addition.
    WHEN 'MINUS'.
      CREATE OBJECT rechner TYPE ychcl_b08a_2subtraktion.
    WHEN 'MAL'.
      CREATE OBJECT rechner TYPE ychcl_b08b_2multiplikation.
    WHEN 'DIV' OR 'GDIV'.
      CREATE OBJECT rechner TYPE ychcl_b08b_2division.
    WHEN OTHERS.
      MESSAGE e000 WITH 'Operator ung ltig'.
  ENDCASE.

  CALL METHOD rechner->eingeben
    EXPORTING
      xwert1        = wert1
      xwert2        = wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

  APPEND rechner TO referenztab.
  MESSAGE s000 WITH 'SY-INDEX:' sy-index.
