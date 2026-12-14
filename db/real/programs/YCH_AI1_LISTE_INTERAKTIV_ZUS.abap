REPORT  ych_ai1_liste_interaktiv MESSAGE-ID ychmsg.
*       Liste, interaktiv (Zusatz)
*================================================================
*DB-Schnittstelle
DATA:  itab0  TYPE TABLE OF scarr,
       aber0  LIKE LINE OF itab0.

DATA:  itab1  TYPE TABLE OF spfli,
       aber1  LIKE LINE OF itab1.

DATA:  itab2  TYPE TABLE OF sflight,
       aber2  LIKE LINE OF itab2.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM scarr   INTO TABLE itab0.
  SELECT * FROM spfli   INTO TABLE itab1.
  SELECT * FROM sflight INTO TABLE itab2.

*Ausgabe Stufe 0
  LOOP AT itab0 INTO aber0.
    WRITE:/ aber0-carrid, aber0-carrname.
    HIDE:  aber0.
  ENDLOOP.
  CLEAR: aber0.

*---------------------------------------------------------------
*Ausgabe Stufe 1 und 2
AT LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      IF aber0 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      LOOP AT itab1 INTO aber1 WHERE carrid = aber0-carrid.
        WRITE:/ aber1-carrid, aber1-connid,
                aber1-cityfrom, aber1-cityto.
        HIDE:  aber1.
      ENDLOOP.
      CLEAR: aber0, aber1.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

    WHEN 2.
      IF aber1 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid
                                 AND connid = aber1-connid.
        WRITE:/ aber2-carrid, aber2-connid, aber2-fldate,
                aber2-seatsmax, aber2-seatsocc.
        HIDE:  aber2.
      ENDLOOP.
      CLEAR: aber0, aber1, aber2.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

    WHEN OTHERS.
      IF aber2 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      MESSAGE e000 WITH 'Keine weitere Aufl sung'.
  ENDCASE.
