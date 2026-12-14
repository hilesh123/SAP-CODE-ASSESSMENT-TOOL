REPORT  YCH_B07F_STATISCHE_KOMPONENTEN MESSAGE-ID ychmsg.
*       ABAP Objects, Klasse mit statischen Komponenten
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
DATA  referenztab TYPE TABLE OF REF TO ychcl_b07f_rechner.
DATA  referenz    LIKE LINE OF referenztab.

*Klasse lokal
*INCLUDE  ychincl_b07f_rechner.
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
  CALL METHOD ychcl_b07f_rechner=>summe_loeschen.
*  CALL METHOD yrechner=>summe_loeschen.

  LOOP AT referenztab INTO referenz.
    CALL METHOD referenz->addieren.
    CALL METHOD referenz->ausgeben.
  ENDLOOP.

  CALL METHOD ychcl_b07f_rechner=>summe_ausgeben.
*  CALL METHOD yrechner=>summe_ausgeben.


  SKIP 2.
  ULINE.
  CALL METHOD ychcl_b07f_rechner=>summe_loeschen.
*  CALL METHOD yrechner=>summe_loeschen.

  LOOP AT referenztab INTO referenz.
    CALL METHOD referenz->subtrahieren.
    CALL METHOD referenz->ausgeben.
  ENDLOOP.

  CALL METHOD ychcl_b07f_rechner=>summe_ausgeben.
*  CALL METHOD yrechner=>summe_ausgeben.
