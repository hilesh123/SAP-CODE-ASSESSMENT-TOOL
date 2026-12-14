REPORT     ych_e07c_dynpro_oberflaeche MESSAGE-ID ychmsg
                                       NO STANDARD PAGE HEADING.
*          Dynpro, Funktionsaufrufe mittels Oberfl che
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       wa_spfli   TYPE spfli.

*GUI-Schnittstelle
DATA       okcode     TYPE sy-ucomm.
DATA       oksave     TYPE sy-ucomm.

TABLES     ychstruk_aufruf.    " Dynpro 100
TABLES     ychstruk_ankunft.   " Dynpro 110
TABLES     ychstruk_abflug.    " Dynpro 120
TABLES     ychstruk_sonstiges. " Dynpro 130
TABLES     ychstruk_spfli.     " Dynpro 200

*TESTRAHMEN======================================================
CALL SCREEN 100.


*MODULPOOL=======================================================
MODULE pai_ende_bearbeitung INPUT.
  CASE okcode.
    WHEN 'EXIT'.
      LEAVE PROGRAM.
    WHEN 'CANCEL'.
      CLEAR: wa_spfli, ychstruk_aufruf, ychstruk_abflug,
             ychstruk_ankunft, ychstruk_sonstiges,
             ychstruk_spfli.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.

*----------------------------------------------------------------
MODULE pbo100_aufbereitung OUTPUT.
  SET TITLEBAR  'TITEL' WITH 'Aufruf'.
  SET PF-STATUS 'STATUS100'.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_okcodesicherung INPUT.
  oksave = okcode. CLEAR okcode.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_datenbeschaffung INPUT.
  SELECT SINGLE * FROM spfli INTO wa_spfli
    WHERE carrid = ychstruk_aufruf-carrid
      AND connid = ychstruk_aufruf-connid.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_verarbeitung INPUT.
  CASE oksave.
    WHEN 'ABFLUG'.  LEAVE TO SCREEN 110.
    WHEN 'ANKUNFT'. LEAVE TO SCREEN 120.
    WHEN 'SONST'.   LEAVE TO SCREEN 130.
    WHEN 'POPUP'.
      CALL SCREEN 200 STARTING AT 60 04.
      MESSAGE s000 WITH 'Zur ck aus Popup'.
  ENDCASE.
ENDMODULE.


*----------------------------------------------------------------
MODULE pbo110_aufbereitung OUTPUT.
  SET TITLEBAR  'TITEL' WITH 'Abflug'.
  SET PF-STATUS 'STATUS110'.
  MOVE-CORRESPONDING wa_spfli TO ychstruk_abflug.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai110_okcodesicherung INPUT.
  oksave = okcode. CLEAR okcode.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai110_verarbeitung INPUT.
  CASE oksave.
    WHEN 'BACK'.    LEAVE TO SCREEN 100.
    WHEN 'ANKUNFT'. LEAVE TO SCREEN 120.
    WHEN 'SONST'.   LEAVE TO SCREEN 130.
    WHEN 'POPUP'.
      CALL SCREEN 200 STARTING AT 60 04.
      MESSAGE s000 WITH 'Zur ck aus Popup'.
  ENDCASE.
ENDMODULE.


*----------------------------------------------------------------
MODULE pbo120_aufbereitung OUTPUT.
  SET TITLEBAR  'TITEL' WITH 'Ankunft'.
  SET PF-STATUS 'STATUS120'.
  MOVE-CORRESPONDING wa_spfli TO ychstruk_ankunft.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai120_okcodesicherung INPUT.
  oksave = okcode. CLEAR okcode.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai120_verarbeitung INPUT.
  CASE oksave.
    WHEN 'BACK'.    LEAVE TO SCREEN 100.
    WHEN 'ABFLUG'.  LEAVE TO SCREEN 110.
    WHEN 'SONST'.   LEAVE TO SCREEN 130.
    WHEN 'POPUP'.
      CALL SCREEN 200 STARTING AT 60 04.
      MESSAGE s000 WITH 'Zur ck aus Popup'.
  ENDCASE.
ENDMODULE.


*----------------------------------------------------------------
MODULE pbo130_aufbereitung OUTPUT.
  SET TITLEBAR  'TITEL' WITH 'Sonstiges'.
  SET PF-STATUS 'STATUS130'.
  MOVE-CORRESPONDING wa_spfli TO ychstruk_sonstiges.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai130_okcodesicherung INPUT.
  oksave = okcode. CLEAR okcode.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai130_verarbeitung INPUT.
  CASE oksave.
    WHEN 'BACK'.    LEAVE TO SCREEN 100.
    WHEN 'ABFLUG'.  LEAVE TO SCREEN 110.
    WHEN 'ANKUNFT'. LEAVE TO SCREEN 120.
    WHEN 'POPUP'.
      CALL SCREEN 200 STARTING AT 60 04.
      MESSAGE s000 WITH 'Zur ck aus Popup'.
  ENDCASE.
ENDMODULE.


*----------------------------------------------------------------
MODULE pbo200_datenaufbereitung OUTPUT.
  SET TITLEBAR  'TITEL' WITH 'Popup'.
  SET PF-STATUS 'STATUS200'.
  MOVE-CORRESPONDING wa_spfli TO ychstruk_spfli.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai200_verarbeiten INPUT.
  CASE okcode.
    WHEN 'BACK'.    LEAVE TO SCREEN 0.
  ENDCASE.
ENDMODULE.
