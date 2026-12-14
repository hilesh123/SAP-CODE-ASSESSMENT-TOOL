REPORT  ych_d08y_loesung1_verzweiglist MESSAGE-ID ychmsg
                                       NO STANDARD PAGE HEADING
                                       LINE-SIZE 90.
*       L sung 1, Verzweigungslisten
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab0   TYPE TABLE OF ychview_flugverb.
DATA    aber0   LIKE LINE OF itab0.

DATA    itab1   TYPE TABLE OF sflight.
DATA    aber1   LIKE LINE OF itab1.

DATA    itab2   TYPE TABLE OF sbook.
DATA    aber2   LIKE LINE OF itab2.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM ychview_flugverb INTO TABLE itab0.
  SELECT * FROM sflight INTO TABLE itab1.

*Ausgabe Stufe 0
  LOOP AT itab0 INTO aber0.
    WRITE: AT /01 sy-vline, aber0-carrid NO-GAP, aber0-connid,
           AT  11 sy-vline, aber0-cityfrom,
           AT  33 sy-vline, aber0-cityto,
           AT  55 sy-vline, aber0-fltime,
           AT  67 sy-vline, aber0-carrname,
           AT  90 sy-vline.
    HIDE:  aber0.
  ENDLOOP.
  CLEAR aber0.

*---------------------------------------------------------------
*Ausgabe Stufe 1 und 2
AT LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      IF aber0 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      LOOP AT itab1 INTO aber1 WHERE carrid = aber0-carrid
                                 AND connid = aber0-connid.
        WRITE: AT /01 sy-vline, aber1-carrid NO-GAP, aber1-connid,
               AT  11 sy-vline, aber1-fldate,
               AT  24 sy-vline, aber1-planetype,
               AT  35 sy-vline, aber1-seatsmax,
               AT  51 sy-vline, aber1-seatsocc,
               AT  67 sy-vline.
        HIDE:  aber1.
      ENDLOOP.
      CLEAR: aber0, aber1.

    WHEN 2.
      IF aber1 IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
      SELECT * FROM sbook INTO TABLE itab2
             WHERE carrid = aber1-carrid
               AND connid = aber1-connid
               AND fldate = aber1-fldate.
      LOOP AT itab2 INTO aber2.
        WRITE: AT /01 sy-vline, aber2-carrid NO-GAP, aber2-connid,
               AT  11 sy-vline, aber2-fldate,
               AT  24 sy-vline, aber2-bookid,
               AT  38 sy-vline, aber2-customid,
               AT  50 sy-vline, aber2-order_date,
               AT  66 sy-vline.
        HIDE:  aber2.
      ENDLOOP.
      CLEAR: aber0, aber1, aber2.

    WHEN OTHERS.
      MESSAGE e000 WITH 'Keine weitere Aufl sung vorgesehen'.
  ENDCASE.

*----------------------------------------------------------------
*Spalten berschrift Stufe 0
TOP-OF-PAGE.
  SET TITLEBAR 'TITEL0'.
  ULINE  AT /1(90).
  WRITE: AT /01 sy-vline, 'Flug-Nr.',
         AT  11 sy-vline, 'Abflugstadt',
         AT  33 sy-vline, 'Ankunftsstadt',
         AT  55 sy-vline, 'Flugdauer',
         AT  67 sy-vline, 'Fluggesellschaft',
         AT  90 sy-vline.
  ULINE  AT /1(90).

*----------------------------------------------------------------
*Spalten berschrift Stufe 1 und 2
TOP-OF-PAGE DURING LINE-SELECTION.
  CASE sy-lsind.
    WHEN 1.
      SET TITLEBAR 'TITEL1'.
      ULINE  AT /1(67).
      WRITE: AT /01 sy-vline, 'Flug-Nr.',
             AT  11 sy-vline, 'Flugtermin',
             AT  24 sy-vline, 'Flugzeug',
             AT  35 sy-vline, 'Kapazit t',
             AT  51 sy-vline, 'Belegung',
             AT  67 sy-vline.
      ULINE  AT /1(67).

    WHEN 2.
      SET TITLEBAR 'TITEL2'.
      ULINE  AT /1(66).
      WRITE: AT /01 sy-vline, 'Flug-Nr.',
             AT  11 sy-vline, 'Flugtermin',
             AT  24 sy-vline, 'Buchungsnr.',
             AT  38 sy-vline, 'Kunden-Nr.',
             AT  50 sy-vline, 'Buchungsdatum',
             AT  66 sy-vline.
      ULINE  AT /1(66).
  ENDCASE.
