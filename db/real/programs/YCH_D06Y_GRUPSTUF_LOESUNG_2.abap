REPORT  ych_d06x_grupstuf_loesung_2 MESSAGE-ID ychmsg.
*       L sung 2: Gruppenstufen mit Extrakt
*Hnweis==========================================================
*In den Programm-Eigenschaften muss die Logische Datendank F1S
*zugewiesen werden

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
  INSERT: spfli-carrid spfli-connid sflight-fldate
          sbook-bookid sbook-customid
          INTO header.

  INSERT: spfli-cityfrom spfli-airpfrom spfli-cityto
          spfli-airpto
          INTO connections.

  INSERT: sflight-price sflight-currency sflight-planetype
          sflight-seatsmax sflight-seatsocc free_seats
          INTO flights.

  INSERT: sbook-bookid sbook-customid sbook-smoker
          sbook-luggweight sbook-wunit
          INTO bookings.

*----------------------------------------------------------------
GET spfli.
  EXTRACT connections.

*----------------------------------------------------------------
GET sflight.
  free_seats = sflight-seatsmax - sflight-seatsocc.
  EXTRACT flights.

*----------------------------------------------------------------
GET sbook.
  EXTRACT bookings.

*----------------------------------------------------------------
END-OF-SELECTION.
  SORT.

  LOOP.

    AT NEW spfli-connid.
      FORMAT COLOR COL_GROUP.
      WRITE:/ sy-vline,
              spfli-carrid,
              spfli-connid,
              AT sy-linsz sy-vline.
    ENDAT.

    AT connections.
      FORMAT COLOR COL_GROUP INTENSIFIED OFF..
      WRITE:/ sy-vline, '  ',
              spfli-airpfrom,
              spfli-cityfrom, '    ',
              spfli-airpto,
              spfli-cityto,
              AT sy-linsz sy-vline.
    ENDAT.

    AT NEW sflight-fldate.
      FORMAT COLOR COL_HEADING.
      WRITE:/ sy-vline, '    ',
              sflight-fldate,
              AT sy-linsz sy-vline.
    ENDAT.

    AT flights WITH bookings.
      FORMAT COLOR COL_NORMAL.
      WRITE:/ sy-vline, '      ',
              sflight-planetype,
              sflight-seatsmax,
              sflight-seatsocc,
              sflight-price CURRENCY sflight-currency,
              sflight-currency,
              free_seats,
              AT sy-linsz sy-vline.
    ENDAT.

    AT bookings.
      FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
      WRITE:/ sy-vline, '        ',
              sbook-bookid,
              sbook-customid,
              sbook-smoker,
              sbook-luggweight UNIT sbook-wunit,
              sbook-wunit,
              AT sy-linsz sy-vline.
    ENDAT.

    AT END OF sflight-fldate.
      FORMAT COLOR COL_TOTAL.
      ULINE.
      WRITE:/ sy-vline,
              'Summen:'(001),
              cnt(sbook-bookid) UNDER sbook-bookid,
              sum(sbook-luggweight) UNIT sbook-wunit
                                    UNDER sbook-luggweight,
              AT sy-linsz sy-vline.
      ULINE.
    ENDAT.

    AT END OF spfli-connid.
      ULINE.
      NEW-PAGE.
    ENDAT.

  ENDLOOP.
