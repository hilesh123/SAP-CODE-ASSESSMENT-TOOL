REPORT  ych_ak1_db_test.
*       DB- nderung, Testliste
*================================================================
DATA    itab  TYPE TABLE OF spfli.
DATA    aber  LIKE LINE OF itab.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM spfli INTO TABLE itab.
  IF sy-subrc NE 0.
    MESSAGE i000(ychmsg) WITH 'DB-Tabelle ist leer'.
  ENDIF.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid,
            aber-cityfrom, aber-cityto, aber-fltime.
  ENDLOOP.
