REPORT  ych_e02b_get_cursor_field MESSAGE-ID ychsg
                                  NO STANDARD PAGE HEADING.
*       Interaktive Listen, GET CURSOR FIELD
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itsflight  TYPE TABLE OF sflight.
DATA       wasflight  LIKE LINE OF itsflight.

DATA       wascarr    TYPE scarr.
DATA       waspfli    TYPE spfli.
DATA       wasaplane  TYPE saplane.
DATA       wasbook    TYPE sbook.

*GUI-Schnittstelle
PARAMETERS pacarrid   TYPE sflight-carrid DEFAULT 'LH'.
PARAMETERS paconnid   TYPE sflight-connid DEFAULT '0400'.

*Arbeitsfelder
DATA       feldname   TYPE char30.
DATA:      col1 TYPE i, lin1 TYPE i, col2 TYPE i, lin2 TYPE i.

*VERARBEITUNGSANWEISUNGEN========================================
*Eingabe Rohdaten
AT SELECTION-SCREEN.
  SELECT * FROM sflight INTO TABLE itsflight
    WHERE carrid = pacarrid AND connid = paconnid.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*----------------------------------------------------------------
*Ausgabe Grundliste
END-OF-SELECTION.
  WRITE:/ 'Flugtermine (SFLIGHT)'. ULINE.
  LOOP AT itsflight INTO wasflight.
    WRITE:/ wasflight-carrid    HOTSPOT ON,
            wasflight-connid    HOTSPOT ON,
            wasflight-fldate,
            wasflight-seatsmax  HOTSPOT ON,
            wasflight-seatsocc  HOTSPOT ON.
    HIDE    wasflight.
  ENDLOOP.

*----------------------------------------------------------------
*Ausgabe Verzweigungsliste
AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  GET CURSOR FIELD feldname.
  SHIFT feldname UP TO '-'. SHIFT feldname.
  col1 = sy-cucol + 21. lin1 = sy-curow + 1.
  col2 = col1 + 50.     lin2 = lin1 + 4.

  CASE feldname.
    WHEN 'CARRID'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      WRITE:/ 'Fluggesellschaft (SCARR)'. ULINE.
      SELECT SINGLE * FROM scarr INTO wascarr
        WHERE carrid = wasflight-carrid.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
      WRITE:/ 'Name:       ', wascarr-carrname.
      WRITE:/ 'Hausw hrung:', wascarr-currcode.

    WHEN 'CONNID'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      WRITE:/ 'Flugverbindung (SPFLI)'. ULINE.
      SELECT SINGLE * FROM spfli INTO waspfli
        WHERE carrid = wasflight-carrid
          AND connid = wasflight-connid.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
      WRITE:/ 'Abflugort:  ', waspfli-cityfrom, waspfli-airpfrom.
      WRITE:/ 'Ankunftsort:', waspfli-cityto,   waspfli-airpto.

    WHEN 'SEATSMAX'.
      WINDOW STARTING AT col1 lin1 ENDING AT col2 lin2.
      WRITE:/ 'Flugzeugtyp (SAPLANE)'. ULINE.
      SELECT SINGLE * FROM saplane INTO wasaplane
        WHERE planetype = wasflight-planetype.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
      WRITE:/ 'Flugzeugtyp:', wasaplane-planetype.
      WRITE:/ 'Kapazit t:  ', wasaplane-seatsmax.
      WRITE:/ 'Hersteller: ', wasaplane-producer.

    WHEN 'SEATSOCC'.
      WRITE:/ 'Buchungen (SBOOK)'. ULINE.
      SELECT * FROM sbook INTO wasbook
        WHERE carrid = wasflight-carrid
          AND connid = wasflight-connid
          AND fldate = wasflight-fldate.
        WRITE:/ wasbook-carrid, wasbook-connid, wasbook-fldate,
          wasbook-bookid, wasbook-customid, wasbook-order_date.
      ENDSELECT.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

    WHEN OTHERS.
      MESSAGE e000 WITH 'Cursor fralsch'.

  ENDCASE.
