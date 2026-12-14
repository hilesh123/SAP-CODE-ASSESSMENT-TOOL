REPORT     ych_e08c_tabstrip_frontend  MESSAGE-ID ychmsg.
*          TabStrip, Bl ttern im Frontend
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       aber        TYPE spfli.

*GUI-Schnittstelle
PARAMETERS flugges     LIKE aber-carrid DEFAULT 'LH'.
PARAMETERS flugnum     LIKE aber-connid DEFAULT '400'.

DATA       okcode      TYPE sy-ucomm.

TABLES     ychstruk_spfli.

DATA       subscreennr TYPE sy-dynnr VALUE '0110'.
CONTROLS   kartei      TYPE TABSTRIP.

*TESTRAHMEN======================================================
AT SELECTION-SCREEN.
  SELECT SINGLE * FROM spfli INTO aber
    WHERE carrid = flugges AND connid = flugnum.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

END-OF-SELECTION.
  CALL SCREEN 100.
  MESSAGE s000 WITH 'Zur ck aus Dialogverarbeitung'.

*MODULPOOL=======================================================
MODULE pbo100_aufbereitung OUTPUT.
  MOVE-CORRESPONDING aber TO ychstruk_spfli.
ENDMODULE.

*----------------------------------------------------------------
MODULE pbo100_tabstripsteuerung OUTPUT.
  CASE okcode.
    WHEN 'ABFLUG'.
      subscreennr = '0110'.
      kartei-activetab = 'ABFLUG'.
    WHEN 'ANKUNFT'.
      subscreennr = '0120'.
      kartei-activetab = 'ANKUNFT'.
    WHEN 'SONST'.
      subscreennr = '0130'.
      kartei-activetab = 'SONST'.
  ENDCASE.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_verarbeitung INPUT.
  CASE okcode.
    WHEN 'RUECK'. LEAVE TO SCREEN 0.
  ENDCASE.
ENDMODULE.
