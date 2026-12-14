REPORT  zch_ai4_ialiste_feldauswahl MESSAGE-ID ychmsg
                                    NO STANDARD PAGE HEADING.
*       Liste, interaktiv mit Feldauswahl
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    aber1    TYPE sflight.
DATA    aber2    TYPE scarr.
DATA    aber3    TYPE spfli.
DATA    aber4    TYPE saplane.
DATA    aber5    TYPE sbook.

SELECT-OPTIONS flugdat FOR aber1-fldate DEFAULT '20030101'
                                             TO '20031231'.
*Arbeitsfelder
DATA:   feldname TYPE char30,
        col1     TYPE i,
        lin1     TYPE i,
        col2     TYPE i,
        lin2     TYPE i.

*Verarbeitungsanweisungen=========================================
START-OF-SELECTION.
  WRITE:/ 'SFLIGHT'.
  WRITE:/ 'Flugnr.  Flugdatum  Kapazit t   Belegung'.
  ULINE.
  SELECT * FROM sflight INTO aber1 WHERE fldate IN flugdat.
    WRITE:/ aber1-carrid   COLOR COL_HEADING HOTSPOT ON,
            aber1-connid   COLOR COL_KEY     HOTSPOT ON,
            aber1-fldate   COLOR COL_NORMAL  HOTSPOT ON,
            aber1-seatsmax COLOR COL_NORMAL,
            aber1-seatsocc COLOR COL_NORMAL  HOTSPOT ON.
    HIDE:   aber1.
  ENDSELECT.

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
      SELECT SINGLE * FROM scarr INTO aber2
        WHERE carrid = aber1-carrid.
      WRITE:/ 'SCARR'.
      WRITE:/ aber2-carrid, aber2-carrname.
      WRITE:/ 'Hausw hrung', aber2-currcode.
*----------------------------------------------------------------
    WHEN 'CONNID'.
      SET TITLEBAR 'TITEL' WITH 'Flugverbindung'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      SELECT SINGLE * FROM spfli INTO aber3
        WHERE carrid = aber1-carrid
          AND connid = aber1-connid.
      WRITE:/ 'SPFLI'.
      WRITE:/ aber3-carrid, aber3-connid.
      WRITE:/ 'von ', aber3-airpfrom, aber3-cityfrom.
      WRITE:/ 'nach', aber3-airpto, aber3-cityto.
*----------------------------------------------------------------
    WHEN 'FLDATE'.
      SET TITLEBAR 'TITEL' WITH 'Flugzeugtyp'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      SELECT SINGLE * FROM saplane INTO aber4
        WHERE planetype = aber1-planetype.
      WRITE:/ 'SAPLANE'.
      WRITE:/ 'Flugzeutyp:', aber4-planetype.
      WRITE:/ 'Hersteller:', aber4-producer.
*----------------------------------------------------------------
    WHEN 'SEATSOCC'.
      WRITE:/ 'SBOOK'.
      SELECT * FROM sbook INTO aber5
        WHERE carrid = aber1-carrid
        AND connid = aber1-connid
        AND fldate = aber1-fldate.
        WRITE:/ aber5-carrid, aber5-connid, aber5-fldate,
                aber5-bookid, aber5-customid, aber5-order_date.
      ENDSELECT.
  ENDCASE.
