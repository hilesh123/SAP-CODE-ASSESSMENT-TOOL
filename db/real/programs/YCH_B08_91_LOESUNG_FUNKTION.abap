REPORT  ych_b08_91_loesung_funktion MESSAGE-ID ychmsg.
*       Kapitel 8, L sung 1: Funktionsbausteine
*Aufgabenstellung================================================
*  Analysieren Sie das vorliegende Rumpfprogramm.
*  Es soll zu einem Rechenprogramm f r die vier Grundrechenarten
*  erweitert werden (z.B: wert1 - wert2 = ergebnis).
*  Die Funktionalit t soll in Funktionsbausteinen realisiert
*  werden.
*
*  a) Funktionsbausteine anlegen (siehe auch Anleitung dazu)
*  ---------------------------------------------------------
*  Legen Sie deshalb eine Funktionsgruppe Y##_B08_RECHNER an.
*  Der Datenkern der Funktionsgruppe (TOP-Include) soll folgende
*  Kernfelder enthalten, die nur  ber Funktionsbausteine dieser
*  Funktionsgruppe bearbeitet werden k nnen.
*    YWERT1, YOPERATOR, YWERT2, YERGEBNIS
*
*  Legen Sie einen Funktionsbaustein Y_##_EINGABE f r die Eingabe
*  der Vorgabedaten in die Kernfelder YWERT1, YOPERATOR, YWERT2 an.
*  Die Daten sollen auf g ltigen Operator und auf Division durch
*  Null gepr ft werden.
*  Bei Fehler soll ein Fehlercode zur ckgegeben werden.
*
*  Legen Sie einen Funktionsbaustein Y_##_RECHNUNG an, in dem Sie
*  die Berechnung des Kernfeldes YERGEBNIS durchf hren.
*
*  Das Kernfeld YERGEBNIS ist nur der Funktionsgruppe bekannt.
*  Legen Sie einen Funktionsbaustein Y_##_AUSGABE an, in dem Sie
*  den Inhalt des Kernfeldes YERGEBNIS nach aussen geben, damit er
*  angezeigt werden kann.
*
*  b) Funktionsbausteine anwenden
*  ------------------------------
*  Programmieren Sie jetzt das vorliegende Anwendungsprogramm aus.
*
*  Rufen Sie zum Ereignis AT SELECTION-SCREEN den Funktions-
*  baustein Y_##_EINGABE auf.  bergeben Sie diesem die Vorgabedaten
*  und lassen Sie sich den Fehlercode zur ckgeben.
*  Geben Sie b.B. eine Fehlermeldung aus.
*
*  Rufen Sie zum Ereignis START-OF-SELECTION den Funktions-
*  baustein Y_##_RECHNUNG auf, in dem das Ergebnis berechnet wird.
*
*  Rufen Sie zum Ereignis END-OF-SELECTION den Funktions-
*  baustein Y_##_AUSGABE auf. Dieser stellt das Ergebnis zur
*  Verf gung. Geben Sie die Vorgabewerte und das Ergebnis in einer
*  Listzeile aus.
*
*Datendefinitionen===============================================
*GUI-Schnittselle
PARAMETERS  wert1     TYPE ychde_wert1     DEFAULT '7'.
PARAMETERS  operator  TYPE ychde_operator  DEFAULT '+'.
PARAMETERS  wert2     TYPE ychde_wert2     DEFAULT '2'.

*Arbeitsfeld
DATA        ergebnis  TYPE ychde_ergebnis.

*Ereignisbl cke==================================================
AT SELECTION-SCREEN.
  CALL FUNCTION 'Y_CH_EINGABE'
       EXPORTING
            xwert1              = wert1
            xoperator           = operator
            xwert2              = wert2
       EXCEPTIONS
            operator_ungueltig  = 1
            division_durch_null = 2
            OTHERS              = 3.
  CASE sy-subrc.
    WHEN 1. MESSAGE e000 WITH 'Operator ung ltig'.
    WHEN 2. MESSAGE e000 WITH 'Division durch Null'.
    WHEN 3. MESSAGE e000 WITH 'Systemfehler'.
  ENDCASE.

*----------------------------------------------------------------
START-OF-SELECTION.
  CALL FUNCTION 'Y_CH_RECHNUNG'
            .
*----------------------------------------------------------------
END-OF-SELECTION.
  CALL FUNCTION 'Y_CH_AUSGABE'
       IMPORTING
            xergebnis = ergebnis.
  WRITE:/ wert1, operator, wert2, ' = ', ergebnis.
