REPORT  ych_b05c_funktionsgr MESSAGE-ID ychmsg.
*       ABAP Objects, Funktionsgruppe

*ANWENDUNG=======================================================
*Datendefinitionen
PARAMETERS  wert1     TYPE ychde_wert1     DEFAULT 7.
PARAMETERS  wert2     TYPE ychde_wert2     DEFAULT 2.

*Verarbeitungsanweisungen----------------------------------------
AT SELECTION-SCREEN.
  CALL FUNCTION 'Y_CHFBAU_B05C_EINGEBEN'
       EXPORTING
            xwert1           = wert1
            xwert2           = wert2
       EXCEPTIONS
            wert_ist_null = 1.
  IF sy-subrc EQ 1.
    MESSAGE e000 WITH 'Wert1 oder Wert2 ist Null'.
  ENDIF.

START-OF-SELECTION.
  CALL FUNCTION 'Y_CHFBAU_B05C_ADDIEREN'.
  CALL FUNCTION 'Y_CHFBAU_B05C_AUSGEBEN'.

  CALL FUNCTION 'Y_CHFBAU_B05C_SUBTRAHIEREN'.
  CALL FUNCTION 'Y_CHFBAU_B05C_AUSGEBEN'.
