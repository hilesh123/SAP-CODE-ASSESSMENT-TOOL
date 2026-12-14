REPORT  ych_dj3_ialiste_ueberschriften MESSAGE-ID ychmsg
                                       LINE-SIZE 80
                                       NO STANDARD PAGE HEADING.
*       Interaktive Liste,  berschriften
*================================================================
*DB-Schnittstelle
DATA:  itab1  TYPE TABLE OF scarr,
       aber1  LIKE LINE  OF itab1.

DATA:  itab2  TYPE TABLE OF spfli,
       aber2  LIKE LINE  OF itab2.

DATA:  itab3  TYPE TABLE OF sflight,
       aber3  LIKE LINE  OF itab3.

*Verarbeitungsanweisungen========================================
LOAD-OF-PROGRAM.
  SELECT * FROM scarr   INTO TABLE itab1.
  SELECT * FROM spfli   INTO TABLE itab2.
  SELECT * FROM sflight INTO TABLE itab3.

*================================================================
end-OF-SELECTION.
  LOOP AT itab1 INTO aber1.
    NEW-LINE.
    WRITE: sy-vline.
    FORMAT COLOR COL_KEY.
    WRITE: aber1-carrid    UNDER text-001.
    FORMAT COLOR COL_NORMAL.
    WRITE: aber1-carrname  UNDER text-002,
           aber1-currcode  UNDER text-003.
    WRITE: AT sy-linsz sy-vline.
    HIDE:  aber1.
  ENDLOOP.
  CLEAR: aber1.

*================================================================
AT LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      IF aber1 IS INITIAL.
        MESSAGE e000 WITH 'Zeilenauswahl ung ltig'.
      ENDIF.
      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid.
        NEW-LINE.
        WRITE: sy-vline.
        FORMAT COLOR COL_KEY.
        WRITE: aber2-carrid   UNDER text-004 NO-GAP,
               aber2-connid.
        FORMAT COLOR COL_NORMAL.
        WRITE: aber1-carrname UNDER text-002,
               aber2-cityfrom UNDER text-005,
               aber2-cityto   UNDER text-006.
        WRITE: AT sy-linsz sy-vline.
        HIDE:  aber1, aber2.
      ENDLOOP.
      CLEAR: aber1, aber2.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Detaildaten gefunden'.
      ENDIF.

*----------------------------------------------------------------
    WHEN 2.
      IF aber2 IS INITIAL.
        MESSAGE e000 WITH 'Zeilenauswahl ung ltig'.
      ENDIF.
      LOOP AT itab3 INTO aber3
      WHERE carrid = aber2-carrid AND connid = aber2-connid.
        NEW-LINE.
        WRITE: sy-vline.
        FORMAT COLOR COL_KEY.
        WRITE: aber3-carrid   UNDER text-004 NO-GAP,
               aber3-connid,
               aber3-fldate   UNDER text-007.
        FORMAT COLOR COL_NORMAL.
        WRITE: aber3-seatsmax UNDER text-008,
               aber3-seatsocc UNDER text-009.
        WRITE: AT sy-linsz sy-vline.
        HIDE:  aber1, aber2, aber3.
      ENDLOOP.
      CLEAR: aber1, aber2, aber3.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Detaildaten gefunden'.
      ENDIF.

*----------------------------------------------------------------
    WHEN OTHERS.
      IF aber3 IS INITIAL.
        MESSAGE e000 WITH 'Zeilenauswahl ung ltig'.
      ENDIF.
      CLEAR: aber1, aber2, aber3.
      MESSAGE e000 WITH 'Keine weitere Aufl sung vorgesehen'.
  ENDCASE.

*================================================================
TOP-OF-PAGE.
  SET TITLEBAR 'TITEL' WITH 'Fluggesellschaften'(011).
  ULINE.
  WRITE: sy-vline.
  FORMAT COLOR COL_HEADING.
  WRITE: 'ID.'(001),
         'Fluggesellschaft....'(002),
         'W hrg'(003).
  WRITE: AT sy-linsz sy-vline.
  ULINE.

*================================================================
TOP-OF-PAGE DURING LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      SET TITLEBAR 'TITEL' WITH 'Flugverbindungen'(012).
      ULINE.
      WRITE: sy-vline.
      FORMAT COLOR COL_HEADING.
      WRITE: 'Flugnum'(004),
             'Fluggesellschaft....'(002),
             'Ankunftsort.........'(006),
             'Abflugort...........'(005).
      WRITE: AT sy-linsz sy-vline.
      ULINE.

*----------------------------------------------------------------
    WHEN 2.
      SET TITLEBAR 'TITEL' WITH 'Flugtermine'(013).
      ULINE.
      WRITE: sy-vline.
      FORMAT COLOR COL_HEADING.
      WRITE: 'Flugnum'(004),
             'Flugdatum.'(007),
             'Kapazit t.'(008),
             'Belegung..'(009).
      WRITE: AT sy-linsz sy-vline.
      ULINE.
  ENDCASE.
