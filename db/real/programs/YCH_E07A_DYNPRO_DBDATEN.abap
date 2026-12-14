REPORT     YCH_E07A_DYNPRO_DBDATEN MESSAGE-ID ychmsg
                                   NO STANDARD PAGE HEADING.
*          Dynpro, Aus/Eingabe DB-Daten
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       wa_spfli   TYPE spfli.

*GUI-Schnittstelle
DATA       okcode     TYPE sy-ucomm.
DATA       oksave     TYPE sy-ucomm.

TABLES     ychstruk_aufruf.
TABLES     ychstruk_spfli.

*TESTRAHMEN======================================================
CALL SCREEN 100.


*MODULPOOL=======================================================
MODULE pbo100_aufbereitung OUTPUT.
  MOVE-CORRESPONDING wa_spfli TO ychstruk_spfli.
ENDMODULE.

*----------------------------------------------------------------------*
MODULE pai100_okcodesicherung INPUT.
  oksave = okcode. CLEAR okcode.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_datenbeschaffung INPUT.
  CHECK oksave = 'ZEIG'.
  SELECT SINGLE * FROM spfli INTO wa_spfli
    WHERE carrid = ychstruk_aufruf-carrid
      AND connid = ychstruk_aufruf-connid.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_verarbeitung INPUT.
  CASE oksave.
    WHEN 'ENDE'.
      LEAVE PROGRAM.
    WHEN 'ZEIG'.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.
