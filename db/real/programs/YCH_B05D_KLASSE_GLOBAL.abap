REPORT  ych_b05d_klasse_global MESSAGE-ID ychmsg.
*       ABAP-Objects, Klasse global
*
*Datendefinitionen=======================================
PARAMETERS  wert1    TYPE ychde_wert1     DEFAULT 7.
PARAMETERS  wert2    TYPE ychde_wert2     DEFAULT 2.

*Objektdefinition========================================
DATA        rechner  TYPE REF TO ychcl_b05d_rechner.

*Verarbeitungsanweisungen================================
LOAD-OF-PROGRAM.
  CREATE OBJECT rechner.

AT SELECTION-SCREEN.
  CALL METHOD rechner->eingeben
    EXPORTING xwert1 = wert1
              xwert2 = wert2
    EXCEPTIONS
       wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Wert1 oder Wert2 ist Null'.
  ENDIF.

START-OF-SELECTION.
  CALL METHOD rechner->addieren.
  CALL METHOD rechner->ausgeben.

  CALL METHOD rechner->subtrahieren.
  CALL METHOD rechner->ausgeben.
