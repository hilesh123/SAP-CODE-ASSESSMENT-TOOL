REPORT  ych_aca_lokale_datei  MESSAGE-ID ychmsg.
*       Lokale Datei schreiben und lesen
*=====================================================
DATA    itab      TYPE TABLE OF spfli.
DATA    aber      LIKE LINE OF itab.

DATA    datei(20) TYPE c VALUE 'c:\temp\ychspfli.dat'.
*=====================================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM spfli INTO TABLE itab.

*Verarbeitung
  WRITE:/ 'Datei', datei, 'auf Applikations-Server schreiben'.
  OPEN DATASET datei FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.

  LOOP AT itab INTO aber.
    TRANSFER aber TO datei.
  ENDLOOP.

*Ausgabe
  WRITE:/ 'Datei', datei, 'von Applikations-Server lesen'.
  OPEN DATASET datei FOR INPUT IN TEXT MODE ENCODING DEFAULT.

  DO.
    READ DATASET datei INTO aber.
    WRITE:/ aber-carrid, aber-connid,
            aber-cityfrom, aber-cityto.

    IF sy-subrc NE 0. EXIT. ENDIF.
  ENDDO.
