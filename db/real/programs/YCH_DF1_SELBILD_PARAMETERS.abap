REPORT  ych_df1_selbild_parameters  MESSAGE-ID ychmsg.
*       Selektionsbild, Befehl PARAMETERS
*================================================================
*DB-Schnittselle
DATA          itab    TYPE TABLE OF ychview_fluege.
data          iber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS    pa_carr LIKE iber-carrid DEFAULT 'LH'.

SELECTION-SCREEN SKIP 1.

PARAMETERS    cb_price AS CHECKBOX DEFAULT 'X'.         "Preis

PARAMETERS    rb_low   RADIOBUTTON GROUP 1.             "unter 1001
PARAMETERS    rb_high  RADIOBUTTON GROUP 1 DEFAULT 'X'. " ber  1000

*================================================================
AT SELECTION-SCREEN.
* Eingabe
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid = pa_carr.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*----------------------------------------------------------------
END-OF-SELECTION.
* Ausgabe
  LOOP AT itab into iber.
    IF cb_price = 'X'.
      IF rb_low  = 'X'. CHECK iber-price LT 1000. ENDIF.
      IF rb_high = 'X'. CHECK iber-price GE 1000. ENDIF.
    ENDIF.

    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
