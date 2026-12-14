REPORT  ych_b07d_referenztabelle MESSAGE-ID ychmsg.
*       ABAP Objects, Referenztabelle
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
DATA  referenz    TYPE REF TO          ychcl_b07a_rechner.
DATA  referenztab TYPE TABLE OF REF TO ychcl_b07a_rechner.

*Klasse lokal
*INCLUDE  ychincl_b07a_rechner.
*DATA  referenztab TYPE TABLE OF REF TO yrechner.
*DATA  referenz    LIKE LINE OF referenztab.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
  CLEAR referenztab.

  CREATE OBJECT referenz EXPORTING  xwert1 = a_wert1
                                    xwert2 = a_wert2
                         EXCEPTIONS wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert gleich Null'. ENDIF.
  APPEND referenz TO referenztab.

  CREATE OBJECT referenz EXPORTING xwert1 = b_wert1
                                   xwert2 = b_wert2
                         EXCEPTIONS wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert gleich Null'. ENDIF.
  APPEND referenz TO referenztab.

  CREATE OBJECT referenz EXPORTING xwert1 = c_wert1
                                   xwert2 = c_wert2
                         EXCEPTIONS wert_ist_null = 1.
  IF sy-subrc EQ 1. MESSAGE e000 WITH 'Wert gleich Null'. ENDIF.
  APPEND referenz TO referenztab.

START-OF-SELECTION.
  LOOP AT referenztab INTO referenz.
    CALL METHOD referenz->addieren.
    CALL METHOD referenz->ausgeben.
  ENDLOOP.

  ULINE.
  LOOP AT referenztab INTO referenz.
    CALL METHOD referenz->subtrahieren.
    CALL METHOD referenz->ausgeben.
  ENDLOOP.
