REPORT  ych_ag2_liste_interaktiv MESSAGE-ID ychmsg
                                 NO STANDARD PAGE HEADING.
*       Interaktive Liste, Grundlagen
*================================================================
*DB-Schnittstelle
DATA:          itab1   TYPE TABLE OF scarr,
               aber1   LIKE LINE  OF itab1.

DATA:          itab2   TYPE TABLE OF spfli,
               aber2   LIKE LINE  OF itab2.

DATA:          itab3   TYPE TABLE OF sflight,
               aber3   LIKE LINE  OF itab3.

*GUI-Schnittstelle
SELECT-OPTIONS flugges FOR  aber1-carrid.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
  SELECT * FROM scarr   INTO TABLE itab1 WHERE carrid IN flugges.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
  SELECT * FROM spfli   INTO TABLE itab2 WHERE carrid IN flugges.
  SELECT * FROM sflight INTO TABLE itab3 WHERE carrid IN flugges.

END-OF-SELECTION.
  LOOP AT itab1 INTO aber1.
    WRITE:/ aber1-carrid, aber1-carrname.
    HIDE:   aber1.
  ENDLOOP.
  CLEAR:    aber1.

*---------------------------------------------------------------
AT LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      IF aber1 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid.
        WRITE:/ aber2-carrid, aber2-connid,
                aber2-cityfrom, aber2-cityto.
        HIDE:  aber2.
      ENDLOOP.
      CLEAR:   aber1, aber2.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

    WHEN 2.
      IF aber2 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      LOOP AT itab3 INTO aber3 WHERE carrid = aber2-carrid
                                 AND connid = aber2-connid.
        WRITE:/ aber3-carrid, aber3-connid, aber3-fldate,
                aber3-seatsmax, aber3-seatsocc.
        HIDE:   aber3.
      ENDLOOP.
      CLEAR:    aber1, aber2, aber3.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

    WHEN OTHERS.
      IF aber3 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      MESSAGE e000 WITH 'Keine weitere Aufl sung vorgesehen'.
  ENDCASE.

*----------------------------------------------------------------
TOP-OF-PAGE.
  ULINE.
  WRITE 'SCARR-Daten'.
  ULINE.

*----------------------------------------------------------------
TOP-OF-PAGE DURING LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      ULINE.
      WRITE 'SPFLI-Daten'.
      ULINE.
    WHEN 2.
      ULINE.
      WRITE 'SFLIGHT-Daten'.
      ULINE.
  ENDCASE.
