REPORT  ych_ai1_liste_interaktiv_kern MESSAGE-ID ychmsg.
*       Liste, interaktiv (Kern)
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

*----------------------------------------------------------------
*Ausgabe Stufe 0
  LOOP AT itab1 INTO aber1.
    MOVE-CORRESPONDING aber1 TO aber2.
    WRITE:/ aber0-carrid, aber0-carrname.
    HIDE:  aber0.
  ENDLOOP.

*---------------------------------------------------------------
*Ausgabe Stufe 1 und 2
AT LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      LOOP AT itab1 INTO aber1 WHERE carrid = aber0-carrid.
        WRITE:/ aber1-carrid, aber1-connid,
                aber1-cityfrom, aber1-cityto.
        HIDE:  aber1.
      ENDLOOP.

    WHEN 2.
      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid
                                 AND connid = aber1-connid.
        WRITE:/ aber2-carrid, aber2-connid, aber2-fldate,
                aber2-seatsmax, aber2-seatsocc.
        HIDE:  aber2.
      ENDLOOP.
  ENDCASE.
