REPORT  ych_df7_selbild_varianten  MESSAGE-ID ychmsg.
*       Selektionsbild, Varianten
*================================================================
*DB-Schnittselle
DATA             itab     TYPE TABLE OF ychview_fluege.
DATA             iber     LIKE LINE  OF itab.

*GUI-Schnittstelle
*Standard-Selektionsbild 1000
SELECT-OPTIONS   so_carr  FOR iber-carrid NO INTERVALS.
SELECT-OPTIONS   so_date  FOR iber-fldate.

*================================================================
AT SELECTION-SCREEN.
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid IN so_carr AND fldate IN so_date.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*----------------------------------------------------------------
END-OF-SELECTION.
  LOOP AT itab INTO iber.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
