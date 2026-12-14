REPORT  ych_d08a_ialiste_grundlagen MESSAGE-ID ychmsg
                                    NO STANDARD PAGE HEADING.
*       Interaktive Liste, Grundlagen
*================================================================
*DB-Schnittstelle
DATA:          itab0   TYPE TABLE OF scarr,
               aber0   LIKE LINE  OF itab0.

DATA:          itab1   TYPE TABLE OF spfli,
               aber1   LIKE LINE  OF itab1.

DATA:          itab2   TYPE TABLE OF sflight,
               aber2   LIKE LINE  OF itab2.

*GUI-Schnittstelle
SELECT-OPTIONS flugges FOR  aber0-carrid NO INTERVALS.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM scarr INTO aber0 WHERE carrid IN flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Fluggesellschaft falsch'.

START-OF-SELECTION.
*Eingabe
  SELECT * FROM scarr   INTO TABLE itab0 WHERE carrid IN flugges.
  SELECT * FROM spfli   INTO TABLE itab1 WHERE carrid IN flugges.
  SELECT * FROM sflight INTO TABLE itab2 WHERE carrid IN flugges.

*Ausgabe Grundliste Stufe 0
  LOOP AT itab0 INTO aber0.
    NEW-LINE.
    WRITE: aber0-carrid, aber0-carrname.
    HIDE:  aber0.
  ENDLOOP.
  CLEAR:   aber0.

*---------------------------------------------------------------
AT LINE-SELECTION.
  CASE sy-lsind.
*Ausgabe Verzweigungsliste Stufe 1
    WHEN 1.
      IF aber0 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      LOOP AT itab1 INTO aber1 WHERE carrid = aber0-carrid.
        NEW-LINE.
        WRITE: aber1-carrid, aber1-connid,
               aber1-cityfrom, aber1-cityto.
        HIDE:  aber1.
      ENDLOOP.
      CLEAR:   aber0, aber1.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*Ausgabe Verzweigungsliste Stufe 2
    WHEN 2.
      IF aber1 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid
                                 AND connid = aber1-connid.
        NEW-LINE.
        WRITE: aber2-carrid, aber2-connid, aber2-fldate,
               aber2-seatsmax, aber2-seatsocc.
        HIDE:  aber2.
      ENDLOOP.
      CLEAR:   aber0, aber1, aber2.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

    WHEN OTHERS.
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
