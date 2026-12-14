REPORT  ych_df6_selbild_zusatzbild  MESSAGE-ID ychmsg.
*       Selektionsbild, Zusatzbild
*================================================================
*DB-Schnittselle
DATA             itab     TYPE TABLE OF ychview_fluege.
DATA             iber     LIKE LINE  OF itab.

*GUI-Schnittstelle
*Standard-Selektionsbild 1000
SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME
                                TITLE text-001.     "Flugverbindung
SELECT-OPTIONS   so_carr  FOR   iber-carrid DEFAULT 'LH'..
SELECT-OPTIONS   so_conn  FOR   iber-connid.
SELECTION-SCREEN END OF   BLOCK a.

*Zusatz-Selektionsbild 1001
SELECTION-SCREEN BEGIN OF SCREEN 1001.
SELECTION-SCREEN BEGIN OF BLOCK b WITH FRAME
                                  TITLE text-002.   "Flugtermin
SELECT-OPTIONS   so_date  FOR   iber-fldate DEFAULT '20010601'
                                                 TO '20011231'.
SELECTION-SCREEN END OF   BLOCK b.
SELECTION-SCREEN END OF   SCREEN 1001.

*================================================================
AT SELECTION-SCREEN.
  CASE sy-dynnr.
    WHEN '1000'.
      SELECT SINGLE *
        FROM ychview_fluege INTO iber
        WHERE carrid IN so_carr
          AND connid IN so_conn.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Flugverbindung ung ltig'.
      ENDIF.
    WHEN '1001'.
      SELECT * FROM ychview_fluege INTO TABLE itab
        WHERE carrid IN so_carr
          AND connid IN so_conn
          AND fldate IN so_date.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Daten'.
      ENDIF.
  ENDCASE.

*----------------------------------------------------------------
END-OF-SELECTION.
  CALL SELECTION-SCREEN 1001.
  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Selektionsbild 1001 wurde abgebrochen'.
    EXIT.
  ENDIF.
  LOOP AT itab INTO iber WHERE fldate IN so_date.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
