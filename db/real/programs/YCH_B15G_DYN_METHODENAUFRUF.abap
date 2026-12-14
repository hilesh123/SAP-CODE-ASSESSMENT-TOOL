REPORT  ych_b15g_dyn_methodenaufruf MESSAGE-ID ychmsg.
*       Dynamische Programmierung, Methodenaufruf
*
*Datendefinitionen=======================================
SELECTION-SCREEN BEGIN OF SCREEN 1001.
PARAMETERS       methode  TYPE char15          DEFAULT 'ENDE'.
SELECTION-SCREEN SKIP     2.
PARAMETERS       wert1    TYPE ychde_wert1.
PARAMETERS       wert2    TYPE ychde_wert2.
SELECTION-SCREEN END OF   SCREEN 1001.

*Objektdefinition========================================
DATA        rechner  TYPE REF TO ychcl_b05d_rechner.

*F r dynamische Programmierung===========================
TYPE-POOLS  abap.

DATA        ptab     TYPE abap_parmbind_tab. "Parameter
DATA        pber     LIKE LINE OF ptab.

DATA        etab     TYPE abap_excpbind_tab. "Ausnahmen
DATA        eber     LIKE LINE OF etab.

DATA        pointer  TYPE REF TO data.



*Verarbeitungsanweisungen================================
LOAD-OF-PROGRAM.
  CREATE OBJECT rechner.

START-OF-SELECTION.
  DO.
    CALL SELECTION-SCREEN 1001.
    IF methode = 'ENDE'. EXIT. ENDIF.

    CALL METHOD rechner->(methode)
      PARAMETER-TABLE
        ptab
      EXCEPTION-TABLE
        etab.
    IF sy-subrc EQ 1.
      MESSAGE e000 WITH 'Wert1 oder Wert2 ist Null'.
    ENDIF.
    MESSAGE s000 WITH 'Durchlauf:' sy-index ', Methode:' methode.
    CLEAR: wert1, wert2.
  ENDDO.


AT SELECTION-SCREEN.
  CASE methode.
    WHEN 'EINGEBEN'.
      CLEAR ptab.
      CLEAR pber.
      GET REFERENCE OF wert1 INTO pointer.
      pber-name  = 'XWERT1'.
      pber-value = pointer.
      INSERT pber INTO TABLE ptab.
      CLEAR pber.
      GET REFERENCE OF wert2 INTO pointer.
      pber-name  = 'XWERT2'.
      pber-value = pointer.
      INSERT pber INTO TABLE ptab.
      CLEAR etab.
      CLEAR eber.
      eber-name  = 'WERT_IST_NULL'.
      eber-value = 1.
      INSERT eber INTO TABLE etab.
    WHEN 'ADDIEREN'.
      CLEAR: ptab, etab.
    WHEN 'SUBTRAHIEREN'.
      CLEAR: ptab, etab.
    WHEN 'AUSGEBEN'.
      CLEAR: ptab, etab.
    WHEN 'ENDE'.
      EXIT.
    WHEN OTHERS.
      MESSAGE e000 WITH 'Methode ung ltig'.
  ENDCASE.
