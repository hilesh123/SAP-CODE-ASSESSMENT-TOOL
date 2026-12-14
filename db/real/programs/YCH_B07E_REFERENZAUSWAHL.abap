REPORT  ych_b07e_referenzauswahl MESSAGE-ID ychmsg.
*       ABAP Objects, Referenztabelle mit Auswahlm glichkeit
*
*Datendefinitionen===============================================
SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE text-001.
PARAMETERS       a_wert1  TYPE ychde_wert1     DEFAULT 7.
PARAMETERS       a_wert2  TYPE ychde_wert2     DEFAULT 2.
SELECTION-SCREEN END OF   BLOCK 1.

SELECTION-SCREEN BEGIN OF BLOCK 2 WITH FRAME TITLE text-002.
PARAMETERS       b_wert1  TYPE ychde_wert1     DEFAULT 13.
PARAMETERS       b_wert2  TYPE ychde_wert2     DEFAULT 8.
SELECTION-SCREEN END OF   BLOCK 2.

SELECTION-SCREEN BEGIN OF BLOCK 3 WITH FRAME TITLE text-003.
PARAMETERS       c_wert1  TYPE ychde_wert1     DEFAULT 4.
PARAMETERS       c_wert2  TYPE ychde_wert2     DEFAULT 9.
SELECTION-SCREEN END OF   BLOCK 3.

*Objektdefinition================================================
*Klasse global
TYPES:     BEGIN OF struk,
           key1     TYPE c,
           referenz TYPE REF TO ychcl_b07a_rechner,
           END OF   struk.
DATA  rtab TYPE TABLE OF struk.
DATA  rber LIKE LINE OF rtab.

*Klasse lokal
*INCLUDE  ychincl_b07a_rechner.
*TYPES:     BEGIN OF struk,
*           key1     TYPE c,
*           referenz TYPE REF TO yrechner,
*           END OF   struk.
*DATA  rtab TYPE TABLE OF struk.
*DATA  rber LIKE LINE OF rtab.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
  CLEAR rtab.

  CREATE OBJECT rber-referenz EXPORTING  xwert1 = a_wert1
                                        xwert2 = a_wert2
                              EXCEPTIONS wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert gleich Null'. ENDIF.
  MOVE 1 TO rber-key1.
  APPEND rber TO rtab.

  CREATE OBJECT rber-referenz EXPORTING xwert1 = b_wert1
                                        xwert2 = b_wert2
                              EXCEPTIONS wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert gleich Null'. ENDIF.
  MOVE 2 TO rber-key1.
  APPEND rber TO rtab.

  CREATE OBJECT rber-referenz EXPORTING xwert1 = c_wert1
                                        xwert2 = c_wert2
                              EXCEPTIONS wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert gleich Null'. ENDIF.
  MOVE 3 TO rber-key1.
  APPEND rber TO rtab.

  SORT rtab BY key1 DESCENDING.

START-OF-SELECTION.
  LOOP AT rtab INTO rber WHERE key1 > 1.
    CALL METHOD rber-referenz->addieren.
    CALL METHOD rber-referenz->ausgeben.
  ENDLOOP.

  ULINE.
  LOOP AT rtab INTO rber WHERE key1 < 3.
    CALL METHOD rber-referenz->subtrahieren.
    CALL METHOD rber-referenz->ausgeben.
  ENDLOOP.
