REPORT  ych_b07h_liste  MESSAGE-ID ychmsg.
*       ABAP Objects, Listprogrammierung

*Datendefinitionen===============================================
PARAMETERS  flugges TYPE s_carr_id DEFAULT 'LH'.

*Objektdefinition------------------------------------------------
DATA        liste   TYPE REF TO ychcl_b07h_liste.


*Verarbeitungsanweisungen========================================
LOAD-OF-PROGRAM.
  CREATE OBJECT liste.

AT SELECTION-SCREEN.
  CALL METHOD liste->eingabe
    EXPORTING
      im_carrid   = flugges
    EXCEPTIONS
      keine_daten = 1.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.

START-OF-SELECTION.
  CALL METHOD liste->verarbeitung.

END-OF-SELECTION.
  CALL METHOD liste->ausgabe.
