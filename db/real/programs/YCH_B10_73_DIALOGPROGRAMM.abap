REPORT  ych_b10_73_dialogprogramm MESSAGE-ID ychmsg.
*       Dialogprogramm mit Transaktion
*===============================================================
*DB-Schnittstelle
DATA    aber  TYPE ychstruk.

*GUI-Schnittstelle
TABLES  ychstruk.
DATA:   okcode TYPE sy-ucomm,
        oksave LIKE okcode.

*===============================================================
MODULE pai100_verarbeiten INPUT.
  oksave = okcode. CLEAR okcode.
  CASE oksave.
    WHEN 'ENDE'.
      LEAVE PROGRAM.
    WHEN 'ZEIG'.
      PERFORM lesen.
      PERFORM berechnen.
      LEAVE TO SCREEN 200.
  ENDCASE.
ENDMODULE.
*----------------------------------------------------------------
FORM lesen.
  SELECT SINGLE * FROM ychview
    INTO CORRESPONDING FIELDS OF aber
    WHERE carrid = ychstruk-carrid
      AND connid = ychstruk-connid
      AND fldate = ychstruk-fldate.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.
ENDFORM.
*----------------------------------------------------------------
FORM berechnen.
  aber-seatsfree = aber-seatsmax - aber-seatsocc.
  aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
ENDFORM.
*----------------------------------------------------------------
MODULE pbo200_aufbereiten OUTPUT.
  MOVE-CORRESPONDING aber TO ychstruk.
ENDMODULE.
*----------------------------------------------------------------
MODULE pai200_verarbeiten INPUT.
  oksave = okcode. CLEAR okcode.
  CASE oksave.
    WHEN 'RUECK'.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.
