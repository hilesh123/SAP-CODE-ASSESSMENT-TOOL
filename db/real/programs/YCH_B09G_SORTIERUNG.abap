REPORT  ych_b09g_sortierung MESSAGE-ID ychmsg.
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
* Die Referenztabelle kann sortiert werden, wenn in ihr zus tzlich
* zu der Referenz auch Key's gespeichert werden.

*Datendefinitionen===============================================
SELECTION-SCREEN BEGIN OF SCREEN 1001.
PARAMETERS       aufgabe  TYPE ychde_aufgabe DEFAULT 'ENDE'.
PARAMETERS       wert1    TYPE ychde_wert1.
PARAMETERS       wert2    TYPE ychde_wert2.
SELECTION-SCREEN END OF   SCREEN 1001.

*Objektdefinition================================================
TYPES: BEGIN OF    struk,
       funktion    TYPE ychde_funktion,
       referenz    TYPE REF TO ychcl_b08a_1rechner,
       END OF      struk.
DATA   referenztab TYPE TABLE OF struk.
DATA   rechner     LIKE LINE OF referenztab.

*Verarbeitungsanweisungen========================================


START-OF-SELECTION.
  DO.
    CALL SELECTION-SCREEN 1001.
    IF aufgabe = 'ENDE'. EXIT. ENDIF.
  ENDDO.
  SORT referenztab BY funktion.

  CALL METHOD ychcl_b08a_1rechner=>summe_loeschen.
  LOOP AT referenztab INTO rechner WHERE funktion = 'SUBTRAKTION'..
    CALL METHOD rechner-referenz->rechnen.
    CALL METHOD rechner-referenz->ausgeben.
  ENDLOOP.
  CALL METHOD ychcl_b08a_1rechner=>summe_ausgeben.
  ULINE.

AT SELECTION-SCREEN.
  CASE aufgabe.
    WHEN 'ENDE'.
      EXIT.
    WHEN 'PLUS'.
      CREATE OBJECT rechner-referenz TYPE ychcl_b08a_2addition.
    WHEN 'MINUS'.
      CREATE OBJECT rechner-referenz TYPE ychcl_b08a_2subtraktion.
    WHEN 'MAL'.
      CREATE OBJECT rechner-referenz TYPE ychcl_b08b_2multiplikation.
    WHEN 'DIV' OR 'GDIV'.
      CREATE OBJECT rechner-referenz TYPE ychcl_b08b_2division.
    WHEN OTHERS.
      MESSAGE e000 WITH 'Operator ung ltig'.
  ENDCASE.

  CALL METHOD rechner-referenz->eingeben
    EXPORTING
      xwert1        = wert1
      xwert2        = wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert ist Null'. ENDIF.

  MOVE rechner-referenz->yfunktion TO rechner-funktion.
  APPEND rechner TO referenztab.
  MESSAGE s000 WITH 'SY-INDEX:' sy-index.
