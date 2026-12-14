REPORT  ych_dj4_ialiste_feldauswahl MESSAGE-ID ychmsg.
*       Interaktive Liste, Feldauswahl
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA:  itab1  TYPE TABLE OF sflight,
       aber1  LIKE LINE  OF itab1.

DATA:  itab2  TYPE TABLE OF scarr,
       aber2  LIKE LINE  OF itab2.

DATA:  itab3  TYPE TABLE OF spfli,
       aber3  LIKE LINE  OF itab3.

DATA:  itab4  TYPE TABLE OF saplane,
       aber4  LIKE LINE  OF itab4.

DATA:  itab5  TYPE TABLE OF sbook,
       aber5  LIKE LINE  OF itab5.

*GUI-Schnittstelle
SELECT-OPTIONS flugdat FOR aber1-fldate DEFAULT '20020101'
                                             TO '20021231'.

*Arbeitsfelder
DATA:   feldname TYPE char30,
        col1     TYPE i,
        lin1     TYPE i,
        col2     TYPE i,
        lin2     TYPE i.

*Verarbeitungsanweisungen========================================
LOAD-OF-PROGRAM.
  SELECT * FROM sflight INTO TABLE itab1.
  SELECT * FROM scarr   INTO TABLE itab2.
  SELECT * FROM spfli   INTO TABLE itab3.
  SELECT * FROM saplane INTO TABLE itab4.

*================================================================
END-OF-SELECTION.
  LOOP AT itab1 INTO aber1 WHERE fldate IN flugdat.
    WRITE:/ aber1-carrid   HOTSPOT ON,
            aber1-connid   HOTSPOT ON,
            aber1-fldate   HOTSPOT ON,
            aber1-seatsmax HOTSPOT ON,
            aber1-seatsocc HOTSPOT ON.
    HIDE:   aber1.
  ENDLOOP.

*================================================================
AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  GET CURSOR FIELD feldname.
  SHIFT feldname UP TO '-'. SHIFT feldname.
  lin1 = sy-curow + 1.
  col1 = sy-cucol + 21.
  lin2 = lin1 + 4.
  col2 = col1 + 30.

*----------------------------------------------------------------
  CASE feldname.
    WHEN 'CARRID'.
      SET TITLEBAR 'TITEL' WITH 'Fluggesellschaft'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      READ TABLE itab2 INTO aber2
        WITH KEY carrid = aber1-carrid.
      WRITE:/ aber2-carrid, aber2-carrname.
      WRITE:/ 'Hausw hrung', aber2-currcode.

*----------------------------------------------------------------
    WHEN 'CONNID'.
      SET TITLEBAR 'TITEL' WITH 'Flugverbindung'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      READ TABLE itab3 INTO aber3
        WITH KEY carrid = aber1-carrid
                 connid = aber1-connid.
      WRITE:/ aber3-carrid, aber3-connid.
      WRITE:/ 'von ', aber3-airpfrom, aber3-cityfrom.
      WRITE:/ 'nach', aber3-airpto, aber3-cityto.

*----------------------------------------------------------------
    WHEN 'FLDATE' OR 'SEATSMAX'.
      SET TITLEBAR 'TITEL' WITH 'Flugzeugtyp'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      READ TABLE itab4 INTO aber4
        WITH KEY planetype = aber1-planetype.
      WRITE:/ aber4-planetype, aber4-seatsmax.
      WRITE:/ 'Hersteller', aber4-producer.

*----------------------------------------------------------------
    WHEN 'SEATSOCC'.
      SELECT * FROM sbook INTO TABLE itab5
        WHERE carrid = aber1-carrid
          AND connid = aber1-connid
          AND fldate = aber1-fldate.
      SET TITLEBAR 'TITEL' WITH 'Flugbuchungen'.
      LOOP AT itab5 INTO aber5.
        WRITE:/ aber5-carrid, aber5-connid, aber5-fldate,
                aber5-bookid, aber5-customid, aber5-order_date.
      ENDLOOP.
  ENDCASE.
