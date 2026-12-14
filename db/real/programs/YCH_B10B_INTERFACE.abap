REPORT  ych_b10b_interface MESSAGE-ID ychmsg.
*       Interface

*ANWENDUNG
*Datendefinitionen===============================================
SELECTION-SCREEN BEGIN OF  SCREEN 1001.
PARAMETERS       zahl_anf  TYPE ychde_anzahl   DEFAULT 10.
SELECTION-SCREEN END OF    SCREEN 1001.

SELECTION-SCREEN BEGIN OF  SCREEN 1002.
PARAMETERS       funktion  TYPE ychde_funktion DEFAULT 'HEREIN'.
SELECTION-SCREEN END OF    SCREEN 1002.

DATA             anzahl    TYPE ychde_anzahl.

*Objektdefinition================================================
DATA             zaehlung  TYPE REF TO ychif_b10b_einauszaehlung.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
  CALL SELECTION-SCREEN 1001.
  anzahl = zahl_anf.
  WRITE:/ 'Anfangszahl:', anzahl.
  ULINE.
  CREATE OBJECT zaehlung TYPE ychcl_b08a_1rechner.

  DO.
    CALL SELECTION-SCREEN 1002.
    IF funktion = 'ENDE'. EXIT. ENDIF.
    CALL METHOD zaehlung->zaehlen
      EXPORTING
        xanzahl_alt        = anzahl
        xfunktion          = funktion
      IMPORTING
        xanzahl_neu        = anzahl
      EXCEPTIONS
        funktion_ungueltig = 1.
    CASE sy-subrc.
      WHEN 1. MESSAGE e000 WITH 'Funktion ung ltig'.
    ENDCASE.

    WRITE:/ 'Person.....:', funktion.
    MESSAGE s000 WITH sy-index '.Person:' funktion.
  ENDDO.

  ULINE.
  WRITE:/ 'Endzahl....:', anzahl.


AT SELECTION-SCREEN.
  CASE sy-dynnr.
    WHEN 1001.

    WHEN 1002.
      CASE funktion.
        WHEN 'HEREIN' OR 'HINAUS' OR 'ENDE'.
        WHEN OTHERS.
          MESSAGE e000 WITH 'Funktion ung ltig'.
      ENDCASE.
  ENDCASE.
