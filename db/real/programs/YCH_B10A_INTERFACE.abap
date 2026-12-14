REPORT  ych_b10a_interface MESSAGE-ID ychmsg.
*       Interface

*ANWENDUNG
*Datendefinitionen===============================================
SELECTION-SCREEN BEGIN OF  SCREEN 1001.
PARAMETERS       best_anf  TYPE ychde_bestand   DEFAULT 1000.
SELECTION-SCREEN END OF    SCREEN 1001.

SELECTION-SCREEN BEGIN OF  SCREEN 1002.
PARAMETERS       funktion  TYPE ychde_funktion  DEFAULT 'ZUGANG'.
PARAMETERS       bewegung  TYPE ychde_bewegung  DEFAULT 250.
SELECTION-SCREEN END OF    SCREEN 1002.

DATA             bestand   TYPE ychde_bestand.

*Objektdefinition================================================
DATA             buchung   TYPE REF TO ychif_b10a_bestandsbuchung.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
  CALL SELECTION-SCREEN 1001.
  bestand = best_anf.
  WRITE:/ 'Anfangsbestand:', bestand.
  ULINE.
  CREATE OBJECT buchung TYPE ychcl_b08a_1rechner.

  DO.
    CALL SELECTION-SCREEN 1002.
    IF funktion = 'ENDE'. EXIT. ENDIF.
    CALL METHOD buchung->buchen
      EXPORTING
        xbestand_alt       = bestand
        xfunktion          = funktion
        xbewegung          = bewegung
      IMPORTING
        xbestand_neu       = bestand
      EXCEPTIONS
        funktion_ungueltig = 1.
    CASE sy-subrc.
      WHEN 1. MESSAGE e000 WITH 'Funktion ung ltig'.
    ENDCASE.

    WRITE:/ 'Bewegung......:', bewegung, funktion.
    MESSAGE s000 WITH sy-index '.Buchung:' funktion bewegung.
  ENDDO.

  ULINE.
  WRITE:/ 'Endsbestand...:', bestand.


AT SELECTION-SCREEN.
  CASE sy-dynnr.
    WHEN 1001.

    WHEN 1002.
      CASE funktion.
        WHEN 'ZUGANG' OR 'ABGANG' OR 'ENDE'..
        WHEN OTHERS.
          MESSAGE e000 WITH 'Funktion ung ltig'.
      ENDCASE.
  ENDCASE.
