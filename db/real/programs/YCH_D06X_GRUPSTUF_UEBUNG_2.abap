REPORT  ych_d06x_grupstuf_uebung_2 MESSAGE-ID ychmsg.
*        bung 2: Gruppenstufen mit Extrakt
*Hnweis==========================================================
* Analysieren und testen Sie das vorliegende Programm.
* Erweitern Sie das Programm um Gruppenstufenverarbeitung mithilfe
* der EXTRAKT-Technik
* Die konkrete Aufgabenstellung finden Sie im Kursordner in der
*  bung ab Seite 6-21 ab Aufgabe 2-1-2.

* Die Grundstruktur des Programms ist bereits vorgegeben.
* In den Programm-Eigenschaften muss die logische Datendank F1S
* zugewiesen werden

*Datendefinitionen===============================================
*LDB-Schnittstelle
NODES: spfli, sflight, sbook.

FIELD-GROUPS: header, connections, flights, bookings.

*Arbeitsfelder
DATA    free_seats  TYPE sflight-seatsocc.

*Verarbeitungsanweisungen========================================
INITIALIZATION.
  carrid-sign   = 'I'.
  carrid-option = 'EQ'.
  carrid-low    = 'LH'.
  APPEND carrid.

  fldate-sign   = 'I'.
  fldate-option = 'BT'.
  fldate-low    = sy-datum - 20.
  fldate-high   = sy-datum.
  APPEND fldate.

  so_odate-sign   = 'I'.
  so_odate-option = 'BT'.
  so_odate-low    = sy-datum - 20.
  so_odate-high   = sy-datum.
  APPEND so_odate.

*----------------------------------------------------------------
START-OF-SELECTION.
  INSERT: spfli-carrid spfli-connid sflight-fldate sbook-bookid
          INTO header.

  INSERT: spfli-carrid spfli-connid
          INTO connections.

  INSERT: sflight-carrid sflight-connid sflight-fldate
          INTO flights.

  INSERT: sbook-carrid sbook-connid sbook-fldate sbook-bookid
          INTO bookings.

*----------------------------------------------------------------
GET spfli.
  EXTRACT connections.

*----------------------------------------------------------------
GET sflight.
  EXTRACT flights.

*----------------------------------------------------------------
GET sbook.
  EXTRACT bookings.

*----------------------------------------------------------------
END-OF-SELECTION.
  SORT.

  LOOP.

    AT connections.
      FORMAT COLOR COL_GROUP INTENSIFIED OFF..
      WRITE:/ sy-vline,
              spfli-carrid,
              spfli-connid,
              AT sy-linsz sy-vline.
    ENDAT.

    AT flights WITH bookings.
      FORMAT COLOR COL_NORMAL.
      WRITE:/ sy-vline,
              sflight-carrid,
              sflight-connid,
              sflight-fldate,
              AT sy-linsz sy-vline.
    ENDAT.

    AT bookings.
      FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
      WRITE:/ sy-vline,
              sbook-carrid,
              sbook-connid,
              sbook-fldate,
              sbook-bookid,
              AT sy-linsz sy-vline.
    ENDAT.

  ENDLOOP.
