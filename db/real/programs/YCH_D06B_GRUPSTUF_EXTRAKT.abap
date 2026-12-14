REPORT  ych_d06b_grupstuf_extrakt MESSAGE-ID ychmsg.
*       Gruppenufen, mit Extrakt
*Datendefinitionen===============================================
*DB-Schnittstelle
TYPES:        BEGIN OF  struk,
              carrid    TYPE s_carr_id,
              connid    TYPE s_conn_id,
              fldate    TYPE s_date,
              seatsmax  TYPE s_seatsmax,
              seatsocc  TYPE s_seatsocc,
              seatsfree TYPE ychde_seatsfree,
              END OF    struk.
DATA          aber      TYPE struk.

FIELD-GROUPS: header, einzelzeile.

*Ereignisverarbeitung============================================
START-OF-SELECTION.
*Feldauswahl
  INSERT: aber-carrid aber-connid aber-fldate
          INTO header.
  INSERT: aber-seatsmax aber-seatsocc aber-seatsfree
          INTO einzelzeile.

*Eingabe + Verarbeitung
  SELECT carrid connid fldate planetype seatsmax seatsocc
         FROM sflight
         INTO CORRESPONDING FIELDS OF aber
         ORDER BY carrid connid fldate.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.

    EXTRACT einzelzeile..
  ENDSELECT.

  SORT.

*Ausgabe
  LOOP.
    AT FIRST.
      WRITE:/ 'Listenanfang '.
      ULINE.
    ENDAT.

    AT NEW aber-carrid.
      WRITE:/ 'Gruppenanfang', aber-carrid.
      SKIP.
    ENDAT.

    AT NEW aber-connid.
      WRITE:/ 'Gruppenanfang', aber-carrid, aber-connid.
    ENDAT.

    AT einzelzeile.
      WRITE:/ 'Einzelzeile  ', aber-carrid, aber-connid, aber-fldate,
              40 aber-seatsmax,
              60 aber-seatsocc,
              80 aber-seatsfree.
    ENDAT.

    AT END OF aber-connid.
      WRITE:/ 'Gruppenende  ', aber-carrid, aber-connid,
              34 sum(aber-seatsmax),
              54 sum(aber-seatsocc),
              74 sum(aber-seatsfree).
      SKIP.
    ENDAT.

    AT END OF aber-carrid.
      WRITE:/ 'Gruppenende  ', aber-carrid,
              34 sum(aber-seatsmax),
              54 sum(aber-seatsocc),
              74 sum(aber-seatsfree).
      ULINE.
    ENDAT.

    AT LAST.
      WRITE:/ 'Listenende   ',
              34 sum(aber-seatsmax),
              54 sum(aber-seatsocc),
              74 sum(aber-seatsfree).
    ENDAT.
  ENDLOOP.
