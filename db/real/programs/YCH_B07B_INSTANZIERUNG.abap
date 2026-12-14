REPORT  ych_b07b_instanzierung MESSAGE-ID ychmsg.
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

SELECTION-SCREEN BEGIN OF BLOCK 3 WITH FRAME TITLE text-003.
PARAMETERS       c_wert1  TYPE ychde_wert1     DEFAULT 37.
PARAMETERS       c_wert2  TYPE ychde_wert2     DEFAULT 7.
SELECTION-SCREEN END OF   BLOCK 3.

*Objektdefinition========================================
*Klasse global
DATA     a_instanz TYPE REF TO ychcl_b07a_rechner.
DATA     b_instanz TYPE REF TO ychcl_b07a_rechner.

*Klasse lokal
*INCLUDE  ychincl_b07a_rechner.
*DATA     a_instanz TYPE REF TO yrechner.
*DATA     b_instanz TYPE REF TO yrechner.

*Verarbeitungsanweisungen================================
AT SELECTION-SCREEN.
  CREATE OBJECT a_instanz
    EXPORTING xwert1 = a_wert1
              xwert2 = a_wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Ein A_Wert ist Null'.
  ENDIF.

  CREATE OBJECT b_instanz
    EXPORTING xwert1 = a_wert1
              xwert2 = a_wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Ein B_Wert ist Null'.
  ENDIF.

  CREATE OBJECT a_instanz
    EXPORTING xwert1 = c_wert1
              xwert2 = c_wert2
    EXCEPTIONS
      wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Ein C_Wert ist Null'.
  ENDIF.

START-OF-SELECTION.
  CALL METHOD b_instanz->addieren.
  CALL METHOD a_instanz->subtrahieren.

  CALL METHOD a_instanz->ausgeben.
  CALL METHOD b_instanz->ausgeben.

  CALL METHOD b_instanz->subtrahieren.
  CALL METHOD a_instanz->addieren.

  CALL METHOD a_instanz->ausgeben.
  CALL METHOD b_instanz->ausgeben.
