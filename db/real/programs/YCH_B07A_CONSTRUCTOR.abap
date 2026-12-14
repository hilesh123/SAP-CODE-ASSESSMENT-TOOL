REPORT  ych_b07a_constructor MESSAGE-ID ychmsg.
*       ABAP Objects, Klasse mit Constructor
*
*Datendefinitionen-----------------------------------------------
PARAMETERS  wert1    TYPE ychde_wert1     DEFAULT 7.
PARAMETERS  wert2    TYPE ychde_wert2     DEFAULT 2.

*Objektdefinition------------------------------------------------
*Klasse global
DATA        rechner  TYPE REF TO ychcl_b07a_rechner.

*Klasse lokal
*INCLUDE     ychincl_b07a_rechner.
*DATA        rechner  TYPE REF TO yrechner.

*Verarbeitungsanweisungen----------------------------------------
AT SELECTION-SCREEN.
  CREATE OBJECT rechner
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
