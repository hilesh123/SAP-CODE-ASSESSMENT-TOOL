*&---------------------------------------------------------------------*
*& Report  YCH_E03D_TESTLISTE                                          *
REPORT  ych_e03d_testliste.
*       DB- nderung, Testliste
*================================================================
DATA    aber TYPE spfli.
*----------------------------------------------------------------
START-OF-SELECTION.
  SELECT * FROM spfli INTO aber.
    WRITE:/ aber-carrid, aber-connid,
            aber-cityfrom, aber-cityto, aber-fltime.
  ENDSELECT.
  IF sy-subrc NE 0.
    MESSAGE i000(ychmsg) WITH 'DB-Tabelle ist leer'.
  ENDIF.
