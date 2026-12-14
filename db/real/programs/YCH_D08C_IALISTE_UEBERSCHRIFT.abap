REPORT  ych_d08c_ialiste_ueberschrift MESSAGE-ID ychmsg
                                      LINE-SIZE 80
                                      NO STANDARD PAGE HEADING.
*       Interaktive Liste,  berschriften
*================================================================
*DB-Schnittstelle
DATA:  itab0  TYPE TABLE OF scarr,
       aber0  LIKE LINE  OF itab0.

DATA:  itab1  TYPE TABLE OF spfli,
       aber1  LIKE LINE  OF itab1.

DATA:  itab2  TYPE TABLE OF sflight,
       aber2  LIKE LINE  OF itab2.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM scarr   INTO TABLE itab0.
  SELECT * FROM spfli   INTO TABLE itab1.
  SELECT * FROM sflight INTO TABLE itab2.

*----------------------------------------------------------------
*Ausgabe Grundliste Stufe 0
  LOOP AT itab0 INTO aber0.
    NEW-LINE.
    WRITE: sy-vline.
    FORMAT COLOR COL_KEY.
    WRITE: aber0-carrid    UNDER text-001.
    FORMAT COLOR COL_NORMAL.
    WRITE: aber0-carrname  UNDER text-002,
           aber0-currcode  UNDER text-003.
    WRITE: AT sy-linsz sy-vline.
    HIDE:  aber0.
  ENDLOOP.
  CLEAR: aber0.

*----------------------------------------------------------------
AT LINE-SELECTION.
  CASE sy-lsind.
*Ausgabe Verzweigungsliste Stufe 1
    WHEN 1.
      IF aber0 IS INITIAL.
        MESSAGE e000 WITH 'Zeilenauswahl ung ltig'.
      ENDIF.
      LOOP AT itab1 INTO aber1 WHERE carrid = aber0-carrid.
        NEW-LINE.
        WRITE: sy-vline.
        FORMAT COLOR COL_KEY.
        WRITE: aber1-carrid   UNDER text-004 NO-GAP,
               aber1-connid.
        FORMAT COLOR COL_NORMAL.
        WRITE: aber0-carrname UNDER text-002,
               aber1-cityfrom UNDER text-005,
               aber1-cityto   UNDER text-006.
        WRITE: AT sy-linsz sy-vline.
        HIDE:  aber0, aber1.
      ENDLOOP.
      CLEAR: aber0, aber1.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Detaildaten gefunden'.
      ENDIF.

*----------------------------------------------------------------
*Ausgabe Verzweigungsliste Stufe 2
    WHEN 2.
      IF aber1 IS INITIAL.
        MESSAGE e000 WITH 'Zeilenauswahl ung ltig'.
      ENDIF.
      LOOP AT itab2 INTO aber2
      WHERE carrid = aber1-carrid AND connid = aber1-connid.
        NEW-LINE.
        WRITE: sy-vline.
        FORMAT COLOR COL_KEY.
        WRITE: aber2-carrid   UNDER text-004 NO-GAP,
               aber2-connid,
               aber2-fldate   UNDER text-007.
        FORMAT COLOR COL_NORMAL.
        WRITE: aber2-seatsmax UNDER text-008,
               aber2-seatsocc UNDER text-009.
        WRITE: AT sy-linsz sy-vline.
        HIDE:  aber0, aber1, aber2.
      ENDLOOP.
      CLEAR: aber0, aber1, aber2.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Detaildaten gefunden'.
      ENDIF.

*----------------------------------------------------------------
    WHEN OTHERS.
      MESSAGE e000 WITH 'Keine weitere Aufl sung vorgesehen'.
  ENDCASE.

*================================================================
*Ausgabe Spalten berschrift Grundliste Stufe 0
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
*Ausgabe Spalten berschrift Verzweigungsliste Stufe 1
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
*Ausgabe Spalten berschrift Verzweigungsliste Stufe 2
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
