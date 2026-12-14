REPORT  ych_d03d_selbild_vorbelegung  MESSAGE-ID ychmsg.
*       Selektionsbild, Vorbelegung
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
INITIALIZATION.
*Vorbelegung Selektionsparameter
  pa_carr        = 'LH'.

*Vorbelegung Selektionstabelle
  REFRESH so_date.                 "Selektionstabelle

  CLEAR so_date.                   "Arbeitsbereich
  so_date-sign   = 'I'.            "Inklusion
  so_date-option = 'BT'.           "Intervall
  so_date-low    = sy-datum.       "Grenzwert unten
  so_date-high   = sy-datum + 30.  "Grenzwert oben
  APPEND so_date.                  "Selektionstabelle

  CLEAR so_date.                   "Arbeitsbereich
  so_date-sign   = 'I'.            "Inklusion
  so_date-option = 'BT'.           "Intervall
  so_date-low    = '20030801'.     "Grenzwert unten
  so_date-high   = '20031231'.     "Grenzwert oben
  APPEND so_date.                  "Selektionstabelle

  CLEAR so_date.                   "Arbeitsbereich
  so_date-sign   = 'E'.            "Inklusion
  so_date-option = 'BT'.           "Intervall
  so_date-low    = '20030901'.     "Grenzwert unten
  so_date-high   = '20031031'.     "Grenzwert oben
  APPEND so_date.                  "Selektionstabelle

  CLEAR so_date.                   "Arbeitsbereich
  so_date-sign   = 'E'.            "Inklusion
  so_date-option = 'EQ'.           "Intervall
  so_date-low    = '20031224'.     "Grenzwert unten
  APPEND so_date.                  "Selektionstabelle

*Vorbelegung Radiobutton
  rb_nachm       = 'X'.

*----------------------------------------------------------------
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM ychview_fluege INTO iber
    WHERE carrid =  pa_carr
      AND connid IN so_conn
      AND fldate IN so_date.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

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
    IF rb_nachm = 'X'. CHECK iber-deptime GE '120000'. ENDIF.
    NEW-LINE.
    WRITE: iber-carrid, iber-connid, iber-fldate,
           iber-deptime, iber-seatsmax, iber-seatsocc,
           iber-price CURRENCY iber-currency, iber-currency.
  ENDLOOP.
  IF sy-subrc NE 0. MESSAGE i000 WITH 'Auswahl ohne Ergebnis'. ENDIF.
