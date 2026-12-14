REPORT  ych_b04n_dialogprogramm1 MESSAGE-ID ychmsg.
*       Dialogprogramm, SAP-Memory
*===============================================================
*DB-Schnittstelle
DATA    aber  TYPE ychstruk_spfli.

*GUI-Schnittstelle
TABLES  ychstruk_spfli.
DATA:   okcode TYPE sy-ucomm.

*===============================================================
MODULE pbo100_aufbereiten OUTPUT.
  SET PF-STATUS 'STATUS100'.
  okcode = 'SKIP'.              "Falls ..AND SKIP FIRST SCREEN
ENDMODULE.
*---------------------------------------------------------------
MODULE pai100_verarbeiten INPUT.
  CASE okcode.
    WHEN 'ENDE'. LEAVE PROGRAM.
    WHEN 'ZEIG'. PERFORM lesen. LEAVE TO SCREEN 200.
    WHEN 'SKIP'. PERFORM lesen. LEAVE TO SCREEN 200.
  ENDCASE.
ENDMODULE.
*----------------------------------------------------------------
FORM lesen.
  SELECT SINGLE * FROM spfli
    INTO CORRESPONDING FIELDS OF aber
    WHERE carrid = ychstruk_spfli-carrid
      AND connid = ychstruk_spfli-connid.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.
ENDFORM.
*----------------------------------------------------------------
MODULE pbo200_aufbereiten OUTPUT.
  IF okcode = 'SKIP'.
    SET PF-STATUS 'STATUS200' EXCLUDING 'RUECK'.
  ELSE.
    SET PF-STATUS 'STATUS200' EXCLUDING 'ENDE'.
  ENDIF.
  MOVE-CORRESPONDING aber TO ychstruk_spfli.
ENDMODULE.
*----------------------------------------------------------------
MODULE pai200_verarbeiten INPUT.
  CASE okcode.
    WHEN 'RUECK'. LEAVE TO SCREEN 100.
    WHEN 'ENDE'.  LEAVE PROGRAM.
  ENDCASE.
ENDMODULE.
