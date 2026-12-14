REPORT  zah_vote.
TABLES: zah_vote.
PARAMETERS:
  pa1 RADIOBUTTON GROUP rad,
  pa2 RADIOBUTTON GROUP rad,
  pa3 RADIOBUTTON GROUP rad,
  pa4 RADIOBUTTON GROUP rad.

START-OF-SELECTION.
  zah_vote-mandt = sy-mandt.
  zah_vote-uname = sy-uname.
  CASE 'X'.
    WHEN pa1.
      zah_vote-intvote = 1.
    WHEN pa2.
      zah_vote-intvote = 2.
    WHEN pa3.
      zah_vote-intvote = 3.
    WHEN pa4.
      zah_vote-intvote = 4.
  ENDCASE.
  MODIFY zah_vote.
  IF sy-subrc = 0.
    MESSAGE i555(bc_global) WITH 'Ihre Wahl: Option' zah_vote-intvote.
  ENDIF.
