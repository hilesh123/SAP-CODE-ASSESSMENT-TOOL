REPORT     ych_e11a_listen_auf_dynpro MESSAGE-ID ychmsg
                                      NO STANDARD PAGE HEADING.
*          Listen auf Dynpro
*Hinweis==========================================================
*Das Programm ben tigt zwei Strukturen aus dem Dictionary:
*
*  Struktur= YCHSTRUK_AUFRUF
*    Felder= CARRID        Datenelemente= S_CARR_ID
*            CONNID                       S_CONN_ID
*
*  Struktur: YCHSTRUK_SPFLI:
*    Felder: .INCLUDE      Datenelemente: SPFLI
*
*Das Programm ben tigt ausserdem zwei Dynpros:
*  Dynpro 100 ----------------------------------------------------
*    Layout
*      1.Felder
*        CARRID, CONNID aus YCHSTRUK_AUFRUF (Ein/Ausgabe)
*      2.Drucktasten
*        Name=DRUTA1  Aufschr=Beenden                 FktCode=ENDE
*             DRUTA2          Anzeigen Flugverbindung         ZEIG
*             DRUTA3          Liste der Flugtermine           LIST
*      3.Felder
*        alle aus YCHSTRUK_SPFLI (Ausgabe)
*    Ablauflogik
*      PROCESS BEFORE OUTPUT.
*        MODULE pbo100_aufbereitung.
*      PROCESS AFTER INPUT.
*        MODULE pai100_okcodesicherung.
*        CHAIN.
*          FIELD: ychstruk_aufruf-carrid, ychstruk_aufruf-connid.
*          MODULE pai100_datenbeschaffung.
*        ENDCHAIN.
*        MODULE pai100_verarbeitung.
*  Dynpro 200 ----------------------------------------------------
*    Layout
*      Keine Eintragungen
*    Ablauflogik
*      PROCESS BEFORE OUTPUT.
*        MODULE pbo200_listausgabe.
*      PROCESS AFTER INPUT.
*        Kein Modulaufruf
*
*DATENDEFINITIONEN================================================
*DB-Schnittstelle
DATA       wa_spfli   TYPE spfli.
DATA       wa_sflight TYPE sflight.
DATA       wa_sbook   TYPE sbook.

*GUI-Schnittstelle
DATA       okcode     TYPE sy-ucomm.
DATA       oksave     TYPE sy-ucomm.

TABLES     ychstruk_aufruf.
TABLES     ychstruk_spfli.

*TESTRAHMEN=======================================================
CALL SCREEN 100.


*MODULPOOL=======================================================
MODULE pbo100_aufbereitung OUTPUT.
  MOVE-CORRESPONDING wa_spfli TO ychstruk_spfli.
ENDMODULE.

*----------------------------------------------------------------------*
MODULE pai100_okcodesicherung INPUT.
  oksave = okcode. CLEAR okcode.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_datenbeschaffung INPUT.
  CHECK oksave = 'ZEIG'.
  SELECT SINGLE * FROM spfli INTO wa_spfli
    WHERE carrid = ychstruk_aufruf-carrid
      AND connid = ychstruk_aufruf-connid.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
ENDMODULE.

*----------------------------------------------------------------
MODULE pai100_verarbeitung INPUT.
  CASE oksave.
    WHEN 'ENDE'.
      LEAVE PROGRAM.
    WHEN 'ZEIG'.
      LEAVE TO SCREEN 100.
    WHEN 'LIST'.
      CALL SCREEN 200 STARTING AT 30 02 ENDING AT 80 17.
      LEAVE TO SCREEN 100.
  ENDCASE.
ENDMODULE.

*================================================================
MODULE pbo200_listausgabe OUTPUT.
* Umschalten auf Listprogrammierung
  SUPPRESS DIALOG.
  LEAVE TO LIST-PROCESSING AND RETURN TO SCREEN 0.
  SET PF-STATUS space.

* Listprogrammierung
  SET TITLEBAR 'TITEL' WITH 'Liste der Flugtermine'.
  SELECT * FROM sflight INTO wa_sflight
    WHERE carrid = wa_spfli-carrid
      AND connid = wa_spfli-connid.
    NEW-LINE.
    WRITE: wa_sflight-carrid, wa_sflight-connid, wa_sflight-fldate,
           wa_sflight-seatsmax, wa_sflight-seatsocc.
    HIDE:  wa_sflight.
  ENDSELECT.
  CLEAR wa_sflight.
ENDMODULE.

*----------------------------------------------------------------
AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  CHECK NOT wa_sflight IS INITIAL.
  SET TITLEBAR 'TITEL' WITH 'Liste der Flugbuchungen'.
  WINDOW STARTING AT 40 05 ENDING AT 100 20.
  WRITE: wa_sflight-carrid, wa_sflight-connid, wa_sflight-fldate.
  ULINE.
  SELECT * FROM sbook INTO wa_sbook
    WHERE carrid = wa_sflight-carrid
      AND connid = wa_sflight-connid
      AND fldate = wa_sflight-fldate.
    NEW-LINE.
    WRITE: wa_sbook-bookid, wa_sbook-order_date,
           wa_sbook-customid, wa_sbook-agencynum.
  ENDSELECT.
  CLEAR wa_sflight.
