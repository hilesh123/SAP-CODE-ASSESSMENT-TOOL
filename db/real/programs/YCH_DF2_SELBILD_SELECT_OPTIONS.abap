REPORT  ych_df2_selbild_select_options  MESSAGE-ID ychmsg.
*       Selektionsbild, Befehl SELECT-OPTIONS
*================================================================
*DB-Schnittselle
DATA           itab    TYPE TABLE OF ychview_fluege.
DATA           iber    LIKE LINE  OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS so_carr FOR iber-carrid NO-EXTENSION NO INTERVALS.
SELECT-OPTIONS so_conn FOR iber-connid NO INTERVALS.
SELECT-OPTIONS so_date FOR iber-fldate DEFAULT sy-datum
                                            TO '20011231'.

*================================================================
AT SELECTION-SCREEN.
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid IN so_carr
      AND connid IN so_conn
      AND fldate IN so_date.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*----------------------------------------------------------------
END-OF-SELECTION.
  LOOP AT itab INTO iber.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
