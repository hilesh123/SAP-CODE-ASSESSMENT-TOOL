REPORT  ych_d08d_ialiste_feldauswahl MESSAGE-ID ychmsg.
*       Interaktive Liste, Feldauswahl
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA:  itab0  TYPE TABLE OF sflight,
       aber0  LIKE LINE  OF itab0.

DATA:  itab1  TYPE TABLE OF scarr,
       aber1  LIKE LINE  OF itab1.

DATA:  itab2  TYPE TABLE OF spfli,
       aber2  LIKE LINE  OF itab2.

DATA:  itab3  TYPE TABLE OF saplane,
       aber3  LIKE LINE  OF itab3.

DATA:  itab4  TYPE TABLE OF sbook,
       aber4  LIKE LINE  OF itab4.

*GUI-Schnittstelle
SELECT-OPTIONS flugdat FOR aber0-fldate DEFAULT '20030101'
                                             TO '20031231'.

*Arbeitsfelder
DATA:   feldname TYPE char30,
        col1     TYPE i,
        lin1     TYPE i,
        col2     TYPE i,
        lin2     TYPE i.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM sflight INTO TABLE itab0.
  SELECT * FROM scarr   INTO TABLE itab1.
  SELECT * FROM spfli   INTO TABLE itab2.
  SELECT * FROM saplane INTO TABLE itab3.

*----------------------------------------------------------------
*Ausgabe Grundliste Stufe 0
  LOOP AT itab0 INTO aber0 WHERE fldate IN flugdat.
    WRITE:/ aber0-carrid   HOTSPOT ON,
            aber0-connid   HOTSPOT ON,
            aber0-fldate   HOTSPOT ON,
            aber0-seatsmax HOTSPOT ON,
            aber0-seatsocc HOTSPOT ON.
    HIDE:   aber0.
  ENDLOOP.

*----------------------------------------------------------------
AT LINE-SELECTION.
*Ausgabe Verzweigungslisten Stufe 1
  CHECK sy-lsind = 1.
  GET CURSOR FIELD feldname.
  SHIFT feldname UP TO '-'. SHIFT feldname.
  lin1 = sy-curow + 1.
  col1 = sy-cucol + 21.
  lin2 = lin1 + 4.
  col2 = col1 + 30.

  CASE feldname.
*----------------------------------------------------------------
*Ausgabe Verzweigungsliste Stufe 1 zur Spalte CARRID
    WHEN 'CARRID'.
      SET TITLEBAR 'TITEL' WITH 'Fluggesellschaft'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      READ TABLE itab1 INTO aber1
        WITH KEY carrid = aber0-carrid.
      WRITE:/ aber1-carrid, aber1-carrname.
      WRITE:/ 'Hausw hrung', aber1-currcode.

*----------------------------------------------------------------
*Ausgabe Verzweigungsliste Stufe 1 zur Spalte CONNID
    WHEN 'CONNID'.
      SET TITLEBAR 'TITEL' WITH 'Flugverbindung'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      READ TABLE itab2 INTO aber2
        WITH KEY carrid = aber0-carrid
                 connid = aber0-connid.
      WRITE:/ aber2-carrid, aber2-connid.
      WRITE:/ 'von ', aber2-airpfrom, aber2-cityfrom.
      WRITE:/ 'nach', aber2-airpto, aber2-cityto.

*----------------------------------------------------------------
*Ausgabe Verzweigungsliste Stufe 1 zur Spalte FLDATE / SEATSMAX
    WHEN 'FLDATE' OR 'SEATSMAX'.
      SET TITLEBAR 'TITEL' WITH 'Flugzeugtyp'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      READ TABLE itab3 INTO aber3
        WITH KEY planetype = aber0-planetype.
      WRITE:/ aber3-planetype, aber3-seatsmax.
      WRITE:/ 'Hersteller', aber3-producer.

*----------------------------------------------------------------
*Ausgabe Verzweigungsliste Stufe 1 zur Spalte SEATSOCC
    WHEN 'SEATSOCC'.
      SELECT * FROM sbook INTO TABLE itab4
        WHERE carrid = aber0-carrid
          AND connid = aber0-connid
          AND fldate = aber0-fldate.
      SET TITLEBAR 'TITEL' WITH 'Flugbuchungen'.
      LOOP AT itab4 INTO aber4.
        WRITE:/ aber4-carrid, aber4-connid, aber4-fldate,
                aber4-bookid, aber4-customid, aber4-order_date.
      ENDLOOP.
  ENDCASE.
