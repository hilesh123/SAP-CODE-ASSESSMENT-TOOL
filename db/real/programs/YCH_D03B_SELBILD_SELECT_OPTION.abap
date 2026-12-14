REPORT  ych_d03b_selbild_select_option  MESSAGE-ID ychmsg.
*       Selektionsbild, Befehl SELECT-OPTIONS
*================================================================
*DB-Schnittselle
DATA           itab    TYPE TABLE OF ychview_fluege.
DATA           iber    LIKE LINE  OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS so_carr FOR iber-carrid NO-EXTENSION NO INTERVALS.
SELECT-OPTIONS so_conn FOR iber-connid NO INTERVALS.
SELECT-OPTIONS so_date FOR iber-fldate DEFAULT sy-datum
                                            TO '20041231'.

*================================================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM ychview_fluege into iber
    WHERE carrid IN so_carr
      AND connid IN so_conn
      AND fldate IN so_date.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine DB-Daten'. ENDIF.

*----------------------------------------------------------------
END-OF-SELECTION.
*Eingabe
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid IN so_carr
      AND connid IN so_conn
      AND fldate IN so_date.

*Ausgabe
  LOOP AT itab INTO iber.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-cityfrom, iber-cityto,
           iber-seatsmax, iber-seatsocc.
  ENDLOOP.
