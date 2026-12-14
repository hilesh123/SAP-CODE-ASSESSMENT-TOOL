REPORT  ych_d08e_2_ialiste_navigation MESSAGE-ID ychmsg
                                      NO STANDARD PAGE HEADING.
*       Interaktive Liste, Navigation in den Verzweigungsebenen
*HINWEIS=========================================================
* Das Programm verwendet 5 Status.
*
* Der Basis-Status STATUSX enth lt alle Standard-Listfunktionen.
* (> Zus tze > Vorlage abgleichen > Liststatus > Weiter)
*
* Ausserden enth lt er folgende zus tzliche Funktionen:
*
* STATUSX:
* FktCode: 0-1    FktText: Anfang -> SCARR
* FktCode: 1-2    FktText: SCARR  -> SPFLI
* FktCode: 2-3    FktText: SPFLI  -> SFLIGHT
* FktCode: X-2    FktText: Zur ck -> SPFLI
* FktCode: X-1    FktText: Zur ck -> SCARR
* FktCode: X-0    FktText: Zur ck -> Anfang
*
* Die Status STATUS0, STATUS1, STATUS2 und STATUS3 sind aus dem
* Status STATUSX kopiert worden. Anschliessend sind in jedem
* kopierten Status die nicht ben tigten Funktionen deaktiviert
* worden. Folgende Funktionen sind jeweils noch aktiv:
*
* STATUS0:
* FktCode: 0-1    FktText: Anfang -> SCARR
*
* STATUS1:
* FktCode: 1-2    FktText: SCARR  -> SPFLI
* FktCode: X-0    FktText: Zur ck -> Anfang
*
* STATUS2:
* FktCode: 2-3    FktText: SPFLI  -> SFLIGHT
* FktCode: X-1    FktText: Zur ck -> SCARR
* FktCode: X-0    FktText: Zur ck -> Anfang
*
* STATUS3:
* FktCode: X-2    FktText: Zur ck -> SPFLI
* FktCode: X-1    FktText: Zur ck -> SCARR
* FktCode: X-0    FktText: Zur ck -> Anfang
*

*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA    itscarr   TYPE TABLE OF scarr.
DATA    wascarr   LIKE LINE OF itscarr.

DATA    itspfli   TYPE TABLE OF spfli.
DATA    waspfli   LIKE LINE OF itspfli.

DATA    itsflight TYPE TABLE OF sflight.
DATA    wasflight LIKE LINE OF itsflight..

*VERARBEITUNGSANWEISUNGEN========================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM scarr    INTO TABLE itscarr.
  SELECT * FROM spfli    INTO TABLE itspfli.
  SELECT * FROM sflight  INTO TABLE itsflight.

*Grundliste
  SET TITLEBAR  'TITELX'  WITH 'GUI-Status: STATUS0 (Anfang)'.
  SET PF-STATUS 'STATUS0'.  "Fkt.Code: 0-1
  WRITE:/ 'sy-lsind=', sy-lsind.
  WRITE:/ 'Anfangsbild'.
  WRITE:/ 'Bitte Funktions ausw hlen'.

*----------------------------------------------------------------
AT USER-COMMAND.
*Verzweigungslisten
  CASE sy-ucomm.

    WHEN '0-1'.
      IF sy-lsind NE 1.
        MESSAGE e000 WITH 'Cursor/Ablauf falsch'.
      ENDIF.
      SET TITLEBAR  'TITELX'  WITH 'GUI-Status: STATUS1 (SCARR)'.
      SET PF-STATUS 'STATUS1'.  "Fkt.Code: 1-2, X-0
      WRITE:/ 'sy-lsind=', sy-lsind.
      WRITE:/ 'Fluggesellschaften (SCARR):'.
      ULINE.
      LOOP AT itscarr INTO wascarr.
        WRITE:/ wascarr-carrid, wascarr-carrname.
        HIDE    wascarr.
      ENDLOOP.
      CLEAR: wascarr, waspfli, wasflight.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
      sy-lsind = 1.  "Liste in Verzweigungsebene 1

    WHEN '1-2'.
      IF sy-lsind NE 2 OR wascarr IS INITIAL.
        MESSAGE e000 WITH 'Cursor/Ablauf falsch'.
      ENDIF.
      SET TITLEBAR  'TITELX'  WITH 'GUI-Status: STATUS2 (SPFLI)'.
      SET PF-STATUS 'STATUS2'.  "Fkt: 2-3, X-1, X-0
      WRITE:/ 'sy-lsind=', sy-lsind.
      WRITE:/ 'Flugverbindungen (SPFLI):'.
      ULINE.
      LOOP AT itspfli INTO waspfli
        WHERE carrid = wascarr-carrid.
        WRITE:/ waspfli-carrid, waspfli-connid,
                waspfli-cityfrom, waspfli-cityto.
        HIDE    waspfli.
      ENDLOOP.
      CLEAR: wascarr, waspfli, wasflight.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
      sy-lsind = 2.  "Liste in Verzweigungsebene 2

    WHEN '2-3'.
      IF sy-lsind NE 3 OR waspfli IS INITIAL.
        MESSAGE e000 WITH 'Cursor/Ablauf falsch'.
      ENDIF.
      SET TITLEBAR  'TITELX'  WITH 'GUI-Status: STATUS3 (SFLIGHT)'.
      SET PF-STATUS 'STATUS3'.  "Fkt: X-2, X-1, X-0
      WRITE:/ 'sy-lsind=', sy-lsind.
      WRITE:/ 'Flugtermine (SFLIGHT):'.
      ULINE.
      LOOP AT itsflight INTO wasflight
        WHERE carrid = waspfli-carrid AND connid = waspfli-connid.
        WRITE:/ wasflight-carrid, wasflight-connid, wasflight-fldate,
                wasflight-seatsmax, wasflight-seatsocc.
        HIDE    wasflight.
      ENDLOOP.
      CLEAR: wascarr, waspfli, wasflight.
      IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
      sy-lsind = 3.  "Liste in Verzweigungsebene 3

    WHEN 'X-2'.
      IF sy-lsind LE 3.
        MESSAGE e000 WITH 'Cursor/Ablauf falsch'.
      ENDIF.
      SET TITLEBAR  'TITELX'  WITH 'GUI-Status: STATUS2 (SPFLI)'.
      SET PF-STATUS 'STATUS2'.  "Fkt: 2-3, X-1, X-0
      CLEAR: wascarr, waspfli, wasflight.
      sy-lsind = 2.  "zur ck nach Verzweigungsebene 2

    WHEN 'X-1'.
      IF sy-lsind LE 2.
        MESSAGE e000 WITH 'Cursor/Ablauf falsch'.
      ENDIF.
      SET TITLEBAR  'TITELX'  WITH 'GUI-Status: STATUS1 (SCARR)'.
      SET PF-STATUS 'STATUS1'.  "Fkt.Code: 1-2, X-0
      CLEAR: wascarr, waspfli, wasflight.
      sy-lsind = 1.  "zur ck nach Verzweigungsebene 1

    WHEN 'X-0'.
      IF sy-lsind LE 1.
        MESSAGE e000 WITH 'Cursor/Ablauf falsch'.
      ENDIF.
      SET TITLEBAR  'TITELX'  WITH 'GUI-Status: STATUS0 (Anfang)'.
      SET PF-STATUS 'STATUS0'.  "Fkt.Code: 0-1
      CLEAR: wascarr, waspfli, wasflight.
      sy-lsind = 0.  "zur ck nach Verzweigungsebene 0

    WHEN OTHERS.
      MESSAGE e000 WITH 'Funktionscode unbekannt'.
  ENDCASE.
