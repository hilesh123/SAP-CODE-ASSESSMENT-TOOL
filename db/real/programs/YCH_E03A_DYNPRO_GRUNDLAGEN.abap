REPORT  ych_e03_dynpro_grundlagen MESSAGE-ID ychmsg.
*       Dynpro, Grundlagen  .
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    aber                TYPE spfli.

*GUI-Schnittstelle
TABLES  ychstruk_einstieg.  "Felder f r Dynpro 100, Einstiegsbild
TABLES  ychstruk_daten.     "Felder f r Dynpro 110, Datenbild

DATA    okcode              TYPE sy-ucomm.

*Modulpool=======================================================
MODULE pbo100-aufbereiten OUTPUT.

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
  MOVE-CORRESPONDING aber TO ychstruk_daten.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai110_verarbeiten INPUT.
  CASE okcode.
    WHEN 'RUECK'.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.
