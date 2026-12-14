REPORT  ych_ak1_db_aenderung MESSAGE-ID ychmsg.
*       Dialogprogramm mit DB- nderung
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    aber    TYPE spfli.

*GUI-Schnittstelle
TABLES  ychstruk_einstieg.       "f r Dynpro 100, Einstiegsbild
TABLES  ychstruk_daten.          "f r Dynpro 110-130, Datenbilder

DATA    okcode  TYPE sy-ucomm.
DATA    oksave  LIKE okcode.

*Modulpool=======================================================
MODULE pbo100_aufbereiten OUTPUT.
  SET TITLEBAR  'TITEL100'.
  SET PF-STATUS 'STATUS100'.
  PERFORM freigeben.
ENDMODULE.                    "pbo100_aufbereiten OUTPUT

*----------------------------------------------------------------
MODULE pai100_verarbeiten INPUT.
  MOVE okcode TO oksave. CLEAR okcode.
  CASE oksave.
    WHEN 'ENDE'.
      LEAVE PROGRAM.
    WHEN 'ZEIG'.
      PERFORM lesen.
      LEAVE TO SCREEN 110.
    WHEN 'ANLG'.
      PERFORM pruefen.
      PERFORM sperren.
      LEAVE TO SCREEN 120.
    WHEN 'AEND' OR 'LOESCH'.
      PERFORM lesen.
      PERFORM sperren.
      LEAVE TO SCREEN 130.
    WHEN 'LISTE'.
      SUBMIT zch_ak1_db_test AND RETURN.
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
FORM pruefen.
  IF ychstruk_einstieg-carrid NE 'SR'.
    MESSAGE e000 WITH 'Anlegen nur f r CARRID = SR zugelassen'.
  ENDIF.
  SELECT SINGLE * FROM spfli INTO aber
  WHERE carrid = ychstruk_einstieg-carrid
    AND connid = ychstruk_einstieg-connid.
  IF sy-subrc EQ 0.
    MESSAGE e000 WITH 'Datensatz bereits vorhanden'.
  ENDIF.
ENDFORM.                    "pruefen

*----------------------------------------------------------------
FORM sperren.
  CALL FUNCTION 'ENQUEUE_ESSPFLI'
    EXPORTING
      carrid = ychstruk_einstieg-carrid
      connid = ychstruk_einstieg-connid.
ENDFORM.                    "sperren

*----------------------------------------------------------------
FORM freigeben.
  CALL FUNCTION 'DEQUEUE_ESSPFLI'
    EXPORTING
      carrid = ychstruk_einstieg-carrid
      connid = ychstruk_einstieg-connid.
ENDFORM.                    "freigeben

*----------------------------------------------------------------
MODULE pbo110_aufbereiten OUTPUT.
  SET TITLEBAR  'TITEL110'.
  SET PF-STATUS 'STATUS110'.
  MOVE-CORRESPONDING aber TO ychstruk_daten.
ENDMODULE.                    "pbo110_aufbereiten OUTPUT

*----------------------------------------------------------------
MODULE pai110_verarbeiten INPUT.
  MOVE okcode TO oksave. CLEAR okcode.
  CASE oksave.
    WHEN 'RUECK'.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.                    "pai110_verarbeiten INPUT

*----------------------------------------------------------------
MODULE pbo120_aufbereiten OUTPUT.
  SET TITLEBAR  'TITEL120'.
  SET PF-STATUS 'STATUS120'.
  MOVE-CORRESPONDING ychstruk_einstieg TO ychstruk_daten.
ENDMODULE.                    "pbo120_aufbereiten OUTPUT

*----------------------------------------------------------------
MODULE pai120_verarbeiten INPUT.
  MOVE okcode TO oksave. CLEAR okcode.
  CASE oksave.
    WHEN 'RUECK'.
      LEAVE TO SCREEN 100.
    WHEN 'SICH'.
      PERFORM anlegen.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.                    "pai120_verarbeiten INPUT

*----------------------------------------------------------------
FORM anlegen.
  MOVE-CORRESPONDING ychstruk_daten TO aber.
  INSERT spfli FROM aber.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim Anlegen'.
  ELSE.
    MESSAGE s000 WITH 'Datensatz wurde angelegt'.
  ENDIF.
ENDFORM.                    "anlegen

*----------------------------------------------------------------
MODULE pbo130_aufbereiten OUTPUT.
  CASE oksave.
    WHEN 'AEND'.
      SET TITLEBAR 'TITEL130' WITH ' ndern'..
      SET PF-STATUS 'STATUS130' EXCLUDING 'LOESCH'.
    WHEN 'LOESCH'.
      SET TITLEBAR 'TITEL130' WITH 'l schen'..
      SET PF-STATUS 'STATUS130' EXCLUDING 'SICH'.
  ENDCASE.
  MOVE-CORRESPONDING aber TO ychstruk_daten.
ENDMODULE.                    "pbo130_aufbereiten OUTPUT

*----------------------------------------------------------------
MODULE pai130_verarbeiten INPUT.
  MOVE okcode TO oksave. CLEAR okcode.
  CASE oksave.
    WHEN 'RUECK'.
      LEAVE TO SCREEN 100.
    WHEN 'SICH'.
      PERFORM aendern.
      LEAVE TO SCREEN 100.
    WHEN 'LOESCH'.
      PERFORM loeschen.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.                    "pai130_verarbeiten INPUT

*----------------------------------------------------------------
FORM aendern.
  MOVE-CORRESPONDING ychstruk_daten TO aber.
  UPDATE spfli FROM aber.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim  ndern'.
  ELSE.
    MESSAGE s000 WITH 'Datensatz wurde ge ndert'.
  ENDIF.
ENDFORM.                    "aendern

*----------------------------------------------------------------
FORM loeschen.
  DELETE spfli FROM aber.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim L schen'.
  ELSE.
    MESSAGE s000 WITH 'Datensatz wurde gel scht'.
  ENDIF.
ENDFORM.                    "loeschen
