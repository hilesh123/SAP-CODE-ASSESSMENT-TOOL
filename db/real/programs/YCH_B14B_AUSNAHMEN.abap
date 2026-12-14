REPORT  ych_b14b_ausnahmen_1.
*
*Datendefinitionen=======================================
PARAMETERS wert1    TYPE ychde_wert1      DEFAULT '7'.
PARAMETERS aufgabe  TYPE ychde_aufgabe    DEFAULT 'DIV'.
PARAMETERS wert2    TYPE ychde_wert2      DEFAULT '2'.
DATA ergebnis       TYPE ychde_ergebnis.
DATA operator       TYPE ychde_operator.

*Objektdefinition========================================
DATA    rechner        TYPE REF TO ychif_b14b_1rechner.

DATA    fehler         TYPE REF TO cx_root.
DATA    zeile          TYPE i.
DATA    text           TYPE string.
DATA    meldung        TYPE string.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Eingabe---------------------------------------------------------
  CASE aufgabe.
    WHEN 'MAL'.
      CREATE OBJECT rechner TYPE ychcl_b14b_2multiplikation.
      CALL METHOD rechner->eingeben
        EXPORTING
          xwert1 = wert1
          xwert2 = wert2.

    WHEN 'DIV'.
      CREATE OBJECT rechner TYPE ychcl_b14b_2division..
      CALL METHOD rechner->eingeben
        EXPORTING
          xwert1 = wert1
          xwert2 = wert2.

    WHEN OTHERS.
      TRY.
          RAISE EXCEPTION TYPE zcx_ch_b14b_operator_falsch
            EXPORTING xaufgabe = aufgabe.

        CATCH zcx_ch_b14b_operator_falsch INTO fehler.
*Langform der Beschaffung von Fehlermeldungtext und Sourcecodezeile
          CALL METHOD fehler->get_text
            RECEIVING
              result = text.
          CALL METHOD fehler->get_source_position
            IMPORTING
              source_line = zeile.
*Kurzform der Beschaffung von Fehlermeldungtext und Sourcecodezeile
*          text = fehler->get_text( ).
*          fehler->get_source_position( IMPORTING source_line = zeile ).
          MOVE zeile TO meldung.
          CONCATENATE meldung text INTO meldung.
*Ausgabe der Fehlermeldung
          MESSAGE meldung TYPE 'E'.
      ENDTRY.
  ENDCASE.

*Verarbeitung----------------------------------------------------
  TRY.
      CALL METHOD rechner->rechnen.

    CATCH cx_sy_arithmetic_overflow INTO fehler.
      text = fehler->get_text( ).
      MESSAGE text TYPE 'E'.
    CATCH cx_sy_zerodivide INTO fehler.
      text = fehler->get_text( ).
      MESSAGE text TYPE 'E'.
  ENDTRY.

*Ausgabe---------------------------------------------------------
END-OF-SELECTION.
  CALL METHOD rechner->ausgeben
    IMPORTING
      xwert1    = wert1
      xwert2    = wert2
      xergebnis = ergebnis
      xoperator = operator.

  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
