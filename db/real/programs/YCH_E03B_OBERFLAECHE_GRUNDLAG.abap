REPORT  ych_e03b_oberflaeche_grundlag MESSAGE-ID ychmsg.
*       Oberfl che, Grundlagen  .
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    aber                TYPE spfli.

*GUI-Schnittstelle
TABLES  ychstruk_einstieg.  "Felder f r Dynpro 100, Einstiegsbild
TABLES  ychstruk_daten.     "Felder f r Dynpro 110, Datenbild

DATA    okcode              TYPE sy-ucomm.

*Modulpool=======================================================
MODULE pbo100-aufbereiten OUTPUT.
  SET TITLEBAR  'TITEL100'.
  SET PF-STATUS 'STATUS100'.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_verarbeiten INPUT.
  CASE okcode.
    WHEN 'ENDE'.
      LEAVE PROGRAM.
    WHEN 'ZEIG'.
      PERFORM lesen.
      LEAVE TO SCREEN 110.
  ENDCASE.
ENDMODULE.

*----------------------------------------------------------------
FORM lesen.
  SELECT SINGLE * FROM spfli INTO aber
    WHERE carrid = ychstruk_einstieg-carrid
      AND connid = ychstruk_einstieg-connid.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Datensatz nicht gefunden'.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------
MODULE pbo110_aufbereiten OUTPUT.
  SET TITLEBAR  'TITEL110'.
  SET PF-STATUS 'STATUS110'.
  MOVE-CORRESPONDING aber TO ychstruk_daten.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai110_verarbeiten INPUT.
  CASE okcode.
    WHEN 'RUECK'.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.
