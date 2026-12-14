REPORT  ych_ai3_liste_ueberschriften MESSAGE-ID ychmsg
                                     LINE-SIZE 60
                                     NO STANDARD PAGE HEADING.
*       Liste interaktiv,  berschriften
*================================================================
*DB-Schnittstelle
DATA:  itab0  TYPE TABLE OF scarr,
       aber0  LIKE LINE OF itab0.

DATA:  itab1  TYPE TABLE OF spfli,
       aber1  LIKE LINE OF itab1.

DATA:  itab2  TYPE TABLE OF sflight,
       aber2  LIKE LINE OF itab2.

*================================================================
TOP-OF-PAGE.
  ULINE.
  FORMAT COLOR COL_HEADING.
  WRITE: AT 01 sy-vline,
         AT 03 'ID'(001),
         AT 07 'Fluggesellschaft'(004),
         AT sy-linsz sy-vline.
  ULINE.

*================================================================
TOP-OF-PAGE DURING LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      ULINE.
      FORMAT COLOR COL_HEADING.
      WRITE: AT 01 sy-vline,
             AT 03 'Flug-Nr.'(002),
             AT 12 'Abflugort'(005),
             AT 33 'Ankunftsort'(006),
             AT sy-linsz sy-vline.
      ULINE.
*----------------------------------------------------------------
    WHEN 2.
      ULINE.
      FORMAT COLOR COL_HEADING.
      WRITE: AT 01 sy-vline,
             AT 03 'Flug-Nr.'(002),
             AT 12 'Flugdatum'(003),
             AT 23 'Kapazit t'(007),
             AT 34 'belegt'(008),
             AT sy-linsz sy-vline.
      ULINE.
  ENDCASE.
*================================================================
START-OF-SELECTION.
  SELECT * FROM scarr   INTO TABLE itab0.
  SELECT * FROM spfli   INTO TABLE itab1.
  SELECT * FROM sflight INTO TABLE itab2.

  SET TITLEBAR 'TITEL' WITH 'Fluggesellschaften'.
  LOOP AT itab0 INTO aber0.
    NEW-LINE.
    WRITE: AT 01 sy-vline,
           AT 03 aber0-carrid   COLOR COL_KEY,
           AT 07 aber0-carrname COLOR COL_NORMAL,
           AT sy-linsz sy-vline.
    HIDE:  aber0.
  ENDLOOP.
  CLEAR: aber0.

*================================================================
AT LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      IF aber0 IS INITIAL.
        MESSAGE e000 WITH 'Zeilenauswahl ung ltig'.
      ENDIF.
      SET TITLEBAR 'TITEL' WITH 'Flugverbindungen'.
      LOOP AT itab1 INTO aber1 WHERE carrid = aber0-carrid.
        NEW-LINE.
        WRITE: AT 01 sy-vline,
               AT 03 aber1-carrid   COLOR COL_KEY,
               AT 07 aber1-connid   COLOR COL_KEY,
               AT 12 aber1-cityfrom COLOR COL_NORMAL,
               AT 33 aber1-cityto   COLOR COL_NORMAL,
               AT sy-linsz sy-vline.
        HIDE:  aber1.
      ENDLOOP.
      CLEAR: aber0, aber1.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Detaildaten gefunden'.
      ENDIF.
*----------------------------------------------------------------
    WHEN 2.
      IF aber1 IS INITIAL.
        MESSAGE e000 WITH 'Zeilenauswahl ung ltig'.
      ENDIF.
      SET TITLEBAR 'TITEL' WITH 'Flugtermine'.
      LOOP AT itab2 INTO aber2
      WHERE carrid = aber1-carrid AND connid = aber1-connid.
        NEW-LINE.
        WRITE: AT 01 sy-vline,
               AT 03 aber2-carrid   COLOR COL_KEY,
               AT 07 aber2-connid   COLOR COL_KEY,
               AT 12 aber2-fldate   COLOR COL_KEY,
               AT 23 aber2-seatsmax COLOR COL_NORMAL,
               AT 34 aber2-seatsocc COLOR COL_NORMAL,
               AT sy-linsz sy-vline.
        HIDE:  aber2.
      ENDLOOP.
      CLEAR: aber0, aber1, aber2.
      IF sy-subrc NE 0.
        MESSAGE e000 WITH 'Keine Detaildaten gefunden'.
      ENDIF.
*----------------------------------------------------------------
    WHEN OTHERS.
      MESSAGE e000 WITH 'Keine weitere Aufl sung vorgesehen'.
  ENDCASE.
