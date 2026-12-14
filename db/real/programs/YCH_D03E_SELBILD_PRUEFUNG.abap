REPORT  ych_d03e_selbild_pruefung  MESSAGE-ID ychmsg.
*       Selektionsbild, Pr fung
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
*Eigene Anwendungshilfe (F1-Hilfe)
AT SELECTION-SCREEN ON HELP-REQUEST FOR so_date.
  MESSAGE i000 WITH 'Zeitraum f r m gliche Flugtermine'.

*Eigene Wertehilfe (F4-Hilfe)
AT SELECTION-SCREEN ON VALUE-REQUEST FOR so_date-low.
  MESSAGE i000 WITH 'Von-Datum zwischen 01.01.02 und 31.12.04'.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR so_date-high.
  MESSAGE i000 WITH 'Bis-Datum zwischen 01.01.02 und 31.12.04'.


*Pr fung
AT SELECTION-SCREEN ON pa_carr.
  IF pa_carr NE 'LH'.
    MESSAGE w000 WITH 'Vorrangig Fl ge mit LH verkaufen'.
  ENDIF.

AT SELECTION-SCREEN ON BLOCK b.
  IF so_date IS INITIAL.
    MESSAGE e000 WITH 'Angabe Flugtermin fehlt'.
  ENDIF.

AT SELECTION-SCREEN.
  SELECT SINGLE * FROM ychview_fluege INTO iber
    WHERE carrid =  pa_carr
      AND connid IN so_conn
      AND fldate IN so_date.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Flugverbindungen'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM ychview_fluege INTO TABLE itab
    WHERE carrid =  pa_carr
      AND connid IN so_conn
      AND fldate IN so_date.

*Ausgabe
  LOOP AT itab INTO iber.
    IF rb_vorm  = 'X'. CHECK iber-deptime LE '120000'. ENDIF.
    IF rb_nachm = 'X'. CHECK iber-deptime GT '120000'. ENDIF.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-deptime, iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
  IF sy-subrc NE 0. MESSAGE i000 WITH 'Auswahl ohne Ergebnis'. ENDIF.
