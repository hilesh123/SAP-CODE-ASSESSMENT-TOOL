REPORT  ych_aj3_dynpro_oberflaeche MESSAGE-ID ychmsg.
*       Dynpro, Oberfl che
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    aber    TYPE spfli.

*GUI-Schnittstelle
TABLES  ychstruk_einstieg.       "f r Dynpro 100, Einstiegsbild
TABLES  ychstruk_daten.          "f r Dynpro 110, Datenbild

DATA    okcode  TYPE sy-ucomm.

*Modulpool=======================================================
MODULE pbo100_aufbereiten OUTPUT.
  SET TITLEBAR 'TITEL100'.
  SET PF-STATUS 'STATUS100'.
ENDMODULE.                    "pbo100_aufbereiten OUTPUT

*----------------------------------------------------------------
MODULE pai100_verarbeiten INPUT.
  CASE okcode.
    WHEN 'ENDE'.
      LEAVE PROGRAM.
    WHEN 'ZEIG'.
      PERFORM lesen.
      LEAVE TO SCREEN 110.
  ENDCASE.
ENDMODULE.                    "pai100_verarbeiten INPUT

*----------------------------------------------------------------
FORM lesen.
  SELECT SINGLE * FROM spfli INTO aber
  WHERE carrid = ychstruk_einstieg-carrid
    AND connid = ychstruk_einstieg-connid.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Datensatz nicht gefunden'.
  ENDIF.
ENDFORM.                    "lesen

*----------------------------------------------------------------
MODULE pbo110_aufbereiten OUTPUT.
  SET TITLEBAR  'TITEL110'.
  SET PF-STATUS 'STATUS110'.
  MOVE-CORRESPONDING aber TO ychstruk_daten.
ENDMODULE.                    "pbo110_aufbereiten OUTPUT

*----------------------------------------------------------------
MODULE pai110_verarbeiten INPUT.
  CASE okcode.
    WHEN 'RUECK'.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.                    "pai110_verarbeiten INPUT
