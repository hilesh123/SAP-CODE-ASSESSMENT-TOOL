REPORT  ych_d08x_uebung2_spaltenausw MESSAGE-ID ychmsg.
*        bung 2, Verzweigungsliste mit Spaltenauswahl

*Aufgabenstellung================================================
* Erweitern Sie das vorliegende Programm:
* 1. Die Felder Kapazit t und Belegung sollen als Hospot markiert
*    werden.
* 2. Bei Klick auf das Feld SEATSMAX sollen die Flugzeug-
*    stammdaten aus der Tabelle SAPLANE angezeigt werden.
*    Felder: planetype, seatsmax, producer.
* 3. Bei Klick auf das Feld SEATSOCC sollen die zugeh rigen
*    Buchungen aus der Buchungstabelle SBOOK angezeigt werden.
*    Felder: carrid, connid, fldate, bookid, customid,
*            order_date, class.
* 4. In den Buchungszeilen sollen zus tzlich noch die zugeh rigen
*    Kundenstammdaten aus der Tabelle SCUSTOM angezeigt werden.
*    Felder: form, name.
* 5. In der Liste der Flugbuchungen sollen die Felder CUSTOMID
*    und NAME als Hotspot markiert werden.
* 6. Bei Klick auf das Feld CUSTOMID oder NAME sollen die
*    Kundenstammdaten aus der Tabelle SCUSTOM angezeigt werden.
*    Felder: id, form, name, street, postcode, city, telephone.

*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    aber1    TYPE sflight.
DATA    aber2    TYPE scarr.
DATA    aber3    TYPE spfli.
DATA    aber4    TYPE saplane.
DATA    aber5    TYPE sbook.
DATA    aber6    TYPE scustom.

*GUI-Schnittstelle
SELECT-OPTIONS flugdat FOR aber1-fldate DEFAULT '20030101'
                                             TO '20031231'.
*Arbeitsfelder
DATA:   feldname TYPE char30,
        col1     TYPE i,
        lin1     TYPE i,
        col2     TYPE i,
        lin2     TYPE i.

*Verarbeitungsanweisungen=========================================
AT SELECTION-SCREEN.
  SELECT SINGLE * FROM sflight INTO aber1 WHERE fldate IN flugdat.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*-----------------------------------------------------------------
START-OF-SELECTION.
  SET TITLEBAR 'TITEL' WITH 'Flugtermine'.
  SELECT * FROM sflight INTO aber1 WHERE fldate IN flugdat.
    WRITE:/ aber1-carrid   HOTSPOT ON,
            aber1-connid   HOTSPOT ON,
            aber1-fldate,
            aber1-seatsmax,
            aber1-seatsocc.
    HIDE:   aber1.
  ENDSELECT.

*================================================================
AT LINE-SELECTION.
  GET CURSOR FIELD feldname.
  SHIFT feldname UP TO '-'. SHIFT feldname.
  lin1 = sy-curow + 1.
  col1 = sy-cucol + 21.
  lin2 = lin1 + 4.
  col2 = col1 + 30.

*----------------------------------------------------------------
  CASE sy-lsind.
    WHEN 1.
      CASE feldname.
        WHEN 'CARRID'.
          SET TITLEBAR 'TITEL' WITH 'Fluggesellschaft'.
          WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
          SELECT SINGLE * FROM scarr INTO aber2
            WHERE carrid = aber1-carrid.
          WRITE:/ aber2-carrid, aber2-carrname.
          WRITE:/ 'Hausw hrung', aber2-currcode.

*----------------------------------------------------------------
        WHEN 'CONNID'.
          SET TITLEBAR 'TITEL' WITH 'Flugverbindung'.
          WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
          SELECT SINGLE * FROM spfli INTO aber3
            WHERE carrid = aber1-carrid
              AND connid = aber1-connid.
          WRITE:/ aber3-carrid, aber3-connid.
          WRITE:/ 'von ', aber3-airpfrom, aber3-cityfrom.
          WRITE:/ 'nach', aber3-airpto, aber3-cityto.

      ENDCASE.

*----------------------------------------------------------------
    WHEN 2.

  ENDCASE.
