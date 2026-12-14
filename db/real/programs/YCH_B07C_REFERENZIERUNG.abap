REPORT  ych_b07c_referenzierung MESSAGE-ID ychmsg.
*
*Datendefinitionen==========================================
SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE text-001.
PARAMETERS       a_wert1  TYPE ychde_wert1     DEFAULT 7.
PARAMETERS       a_wert2  TYPE ychde_wert2     DEFAULT 2.
SELECTION-SCREEN END OF   BLOCK 1.

SELECTION-SCREEN BEGIN OF BLOCK 2 WITH FRAME TITLE text-002.
PARAMETERS       b_wert1  TYPE ychde_wert1     DEFAULT 13.
PARAMETERS       b_wert2  TYPE ychde_wert2     DEFAULT 8.
SELECTION-SCREEN END OF   BLOCK 2.

*Objektdefinition========================================
*Klasse global
DATA    a_referenz TYPE REF TO ychcl_b07a_rechner.
DATA    b_referenz TYPE REF TO ychcl_b07a_rechner.
DATA    c_referenz TYPE REF TO ychcl_b07a_rechner.

*Klasse lokal
*INCLUDE  ychincl_b07a_rechner.
*DATA     a_referenz TYPE REF TO yrechner.
*DATA     b_referenz TYPE REF TO yrechner.
*DATA     c_referenz TYPE REF TO yrechner.

*Verarbeitungsanweisungen================================
AT SELECTION-SCREEN.
  CREATE OBJECT a_referenz
    EXPORTING xwert1 = a_wert1
              xwert2 = a_wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Ein A_Wert ist Null'.
  ENDIF.

  CREATE OBJECT b_referenz
    EXPORTING xwert1 = b_wert1
              xwert2 = b_wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Ein B_Wert ist Null'.
  ENDIF.

START-OF-SELECTION.
  MOVE a_referenz TO c_referenz.
  CALL METHOD c_referenz->addieren.
  CALL METHOD c_referenz->ausgeben.

  MOVE b_referenz TO c_referenz.
  CALL METHOD c_referenz->addieren.
  CALL METHOD c_referenz->ausgeben.

  ULINE.
  CALL METHOD a_referenz->ausgeben.
  CALL METHOD b_referenz->ausgeben.

  ULINE.
  MOVE b_referenz TO a_referenz.
  CALL METHOD a_referenz->ausgeben.
