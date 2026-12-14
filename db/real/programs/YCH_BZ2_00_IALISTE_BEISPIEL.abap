REPORT  ych_bz2_00_ialiste_beispiel MESSAGE-ID ychmsg
                                    LINE-SIZE 60
                                    NO STANDARD PAGE HEADING.
*       Interaktive Liste, Beispiel
*================================================================
*DB-Schnittstelle
DATA:  itab1  TYPE SORTED TABLE OF scarr
              WITH UNIQUE KEY carrid,
       aber1  LIKE LINE OF itab1.

DATA:  itab2  TYPE SORTED TABLE OF spfli
              WITH UNIQUE KEY carrid connid,
       aber2  LIKE LINE OF itab2.

DATA:  itab3  TYPE SORTED TABLE OF sflight
              WITH UNIQUE KEY carrid connid fldate,
       aber3  LIKE LINE OF itab3.

*================================================================
LOAD-OF-PROGRAM.
  SELECT * FROM scarr   INTO TABLE itab1.
  SELECT * FROM spfli   INTO TABLE itab2.
  SELECT * FROM sflight INTO TABLE itab3.

*================================================================
END-OF-SELECTION.
  SET TITLEBAR 'TITEL' WITH 'Fluggesellschaften'.
  LOOP AT itab1 INTO aber1.
    NEW-LINE.
    WRITE: AT 01 sy-vline,
                 aber1-carrid   UNDER text-001 COLOR COL_KEY,
                 aber1-carrname UNDER text-004 COLOR COL_NORMAL,
           AT sy-linsz sy-vline.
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
      SET TITLEBAR 'TITEL' WITH 'Flugverbindungen'.
      LOOP AT itab2 INTO aber2 WHERE carrid = aber1-carrid.
        NEW-LINE.
        WRITE: AT 01 sy-vline,
                     aber2-carrid   UNDER text-002 COLOR COL_KEY,
                     aber2-connid                  COLOR COL_KEY,
                     aber2-cityfrom UNDER text-005 COLOR COL_NORMAL,
                     aber2-cityto   UNDER text-006 COLOR COL_NORMAL,
               AT sy-linsz sy-vline.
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
      SET TITLEBAR 'TITEL' WITH 'Flugtermine'.
      LOOP AT itab3 INTO aber3
      WHERE carrid = aber2-carrid AND connid = aber2-connid.
        NEW-LINE.
        WRITE: AT 01 sy-vline,
                     aber3-carrid   UNDER text-002 COLOR COL_KEY,
                     aber3-connid                  COLOR COL_KEY,
                     aber3-fldate   UNDER text-003 COLOR COL_KEY,
                     aber3-seatsmax UNDER text-007 COLOR COL_NORMAL,
                     aber3-seatsocc UNDER text-008 COLOR COL_NORMAL,
               AT sy-linsz sy-vline.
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
  ULINE.
  FORMAT COLOR COL_HEADING.
  WRITE: AT 01 sy-vline,
               'ID.'(001),
               'Fluggesellschaft....'(004),
         AT sy-linsz sy-vline.
  ULINE.

*================================================================
TOP-OF-PAGE DURING LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      ULINE.
      FORMAT COLOR COL_HEADING.
      WRITE: AT 01 sy-vline,
                   'Flugnum.'(002),
                   'Abflugort...........'(005),
                   'Ankunftsort.........'(006),
             AT sy-linsz sy-vline.
      ULINE.
*----------------------------------------------------------------
    WHEN 2.
      ULINE.
      FORMAT COLOR COL_HEADING.
      WRITE: AT 01 sy-vline,
                   'Flugnum.'(002),
                   'Flugdatum.'(003),
                   'Kapazit t.'(007),
                   'Belegung..'(008),
             AT sy-linsz sy-vline.
      ULINE.
  ENDCASE.
