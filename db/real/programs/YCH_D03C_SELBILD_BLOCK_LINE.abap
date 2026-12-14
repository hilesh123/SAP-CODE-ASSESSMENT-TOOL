REPORT  ych_d03c_selbild_block_line  MESSAGE-ID ychmsg.
*       Selektionsbild, Bl cke und Zeilen
*================================================================
*DB-Schnittstelle
DATA             itab      TYPE TABLE OF ychview_fluege.
DATA             iber      LIKE LINE  OF itab.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF  BLOCK 1 WITH FRAME.
SELECT-OPTIONS   so_carr   FOR iber-carrid.
SELECTION-SCREEN END OF    BLOCK 1.


SELECTION-SCREEN BEGIN OF  BLOCK 2  WITH FRAME
                                    TITLE text-001. "Auswahl
SELECTION-SCREEN BEGIN OF  BLOCK 21 WITH FRAME
                                    TITLE text-002. "Preis
PARAMETERS       rb_low    RADIOBUTTON GROUP 1.             "unter 500
PARAMETERS       rb_high   RADIOBUTTON GROUP 1.             " ber  500
SELECTION-SCREEN END OF    BLOCK 21.

SELECTION-SCREEN BEGIN OF  LINE.
SELECTION-SCREEN COMMENT   1(20) text-003.          "Abflugzeit
SELECTION-SCREEN POSITION  POS_LOW.
PARAMETERS       rb_vorm   RADIOBUTTON GROUP 2.
SELECTION-SCREEN COMMENT   (13) text-004.           "vormittags
PARAMETERS       rb_nachm  RADIOBUTTON GROUP 2.
SELECTION-SCREEN COMMENT   (13) text-005.           "nachmittags
SELECTION-SCREEN END OF    LINE.

SELECTION-SCREEN END OF    BLOCK 2.

*================================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM ychview_fluege INTO iber
    WHERE carrid IN so_carr.
  if sy-subrc NE 0.
  MESSAGE e000 WITH 'Keine DB-Daten'.
ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid IN so_carr.

*Ausgabe
  LOOP AT itab INTO iber.
    IF rb_low  = 'X'. CHECK iber-price LT 501. ENDIF.
    IF rb_high = 'X'. CHECK iber-price GE 500. ENDIF.

    IF rb_vorm  = 'X'. CHECK iber-deptime LE '120000'. ENDIF.
    IF rb_nachm = 'X'. CHECK iber-deptime GT '120000'. ENDIF.

    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate, iber-deptime,
           iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
