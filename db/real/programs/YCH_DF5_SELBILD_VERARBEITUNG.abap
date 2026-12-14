REPORT  ych_df5_selbild_verarbeitung  MESSAGE-ID ychmsg.
*       Selektionsbild, Verarbeitung
*================================================================
*DB-Schnittselle
DATA           itab     TYPE TABLE OF ychview_fluege.
DATA           iber     LIKE LINE  OF itab.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME
                                  TITLE text-001.  "Flugverbindung
PARAMETERS       pa_carr  LIKE iber-carrid.
SELECT-OPTIONS   so_conn  FOR  iber-connid.
SELECTION-SCREEN END OF   BLOCK a.

SELECTION-SCREEN BEGIN OF BLOCK b WITH FRAME
                                  TITLE text-002.  "Flugtermin
SELECT-OPTIONS   so_date  FOR  iber-fldate.
PARAMETERS       rb_vorm  RADIOBUTTON GROUP 1.     "vormittags
PARAMETERS       rb_nachm RADIOBUTTON GROUP 1.     "nachmittags
SELECTION-SCREEN END OF   BLOCK b.

*================================================================
AT SELECTION-SCREEN ON pa_carr.
  IF pa_carr NE 'LH'.
    MESSAGE w000 WITH 'Vorrangig Fl ge mit LH verkaufen'.
  ENDIF.

AT SELECTION-SCREEN ON BLOCK b.
  IF so_date IS INITIAL.
    MESSAGE e000 WITH 'Angabe Flugtermin fehlt'.
  ENDIF.

AT SELECTION-SCREEN.
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid =  pa_carr
      AND connid IN so_conn
      AND fldate IN so_date.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Flugverbindungen'.
  ENDIF.

*----------------------------------------------------------------
END-OF-SELECTION.
  LOOP AT itab INTO iber.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-deptime, iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
