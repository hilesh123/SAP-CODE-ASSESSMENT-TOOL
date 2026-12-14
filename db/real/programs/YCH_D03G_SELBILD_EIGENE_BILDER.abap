REPORT  ych_d03g_selbild_eigene_bilder  MESSAGE-ID ychmsg.
*       Selektionsbild, eigene Selektionsbilder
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

*Eigen-Selektionsbild 1011
*Die Bildnummern 1001 bis 1010 sind reserviert f r die SAP
SELECTION-SCREEN BEGIN OF SCREEN 1011.
SELECTION-SCREEN BEGIN OF BLOCK b WITH FRAME
                                  TITLE text-002.   "Flugtermin
SELECT-OPTIONS   so_date  FOR   iber-fldate DEFAULT '20030601'
                                                 TO '20031231'.
SELECTION-SCREEN END OF   BLOCK b.
SELECTION-SCREEN END OF   SCREEN 1011.

*================================================================
AT SELECTION-SCREEN.
*Pr fung
  CASE sy-dynnr.
    WHEN '1000'.
      SELECT SINGLE *
        FROM ychview_fluege INTO iber
        WHERE carrid IN so_carr
          AND connid IN so_conn.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Flugverbindung ung ltig'.
      ENDIF.
    WHEN '1011'.
      SELECT SINGLE * FROM ychview_fluege INTO iber
        WHERE carrid IN so_carr
          AND connid IN so_conn
          AND fldate IN so_date.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Daten'.
      ENDIF.
  ENDCASE.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid IN so_carr
      AND connid IN so_conn.

*Ausgabe.
  CALL SELECTION-SCREEN 1011.
  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Selektionsbild 1011 abgebrochen'. EXIT.
  ENDIF.

  LOOP AT itab INTO iber WHERE fldate IN so_date.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
