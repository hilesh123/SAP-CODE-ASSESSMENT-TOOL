REPORT  ych_d06c_grupstuf_feldsymbol MESSAGE-ID ychmsg.
*       Gruppenufen, mit Extrakt & Feldsymbolen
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

FIELD-SYMBOLS <sort>   TYPE ANY.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME TITLE text-001.
PARAMETERS       rb_carr  RADIOBUTTON GROUP a.
PARAMETERS       rb_conn  RADIOBUTTON GROUP a.
PARAMETERS       rb_date  RADIOBUTTON GROUP a.
SELECTION-SCREEN END OF   BLOCK a.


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

  CASE 'X'.
    WHEN rb_carr.
      ASSIGN aber-carrid TO <sort>.
    WHEN rb_conn.
      ASSIGN aber-connid TO <sort>.
    WHEN rb_date.
      ASSIGN aber-fldate TO <sort>.
  ENDCASE.
  SORT BY <sort> aber-carrid aber-connid aber-fldate.

*Ausgabe
  LOOP.
    AT FIRST.
      WRITE:/ 'Listenanfang '.
      ULINE.
    ENDAT.

    AT NEW <sort>.
      WRITE:/ 'Gruppenanfang', <sort>.
      SKIP.
    ENDAT.

    AT einzelzeile.
      WRITE:/ 'Einzelzeile  ', aber-carrid, aber-connid, aber-fldate,
              40 aber-seatsmax,
              60 aber-seatsocc,
              80 aber-seatsfree.
    ENDAT.

    AT END OF <sort>.
      SKIP.
      WRITE:/ 'Gruppenende  ', <sort>,
      34 sum(aber-seatsmax),
      54 sum(aber-seatsocc),
      74 sum(aber-seatsfree).
      SKIP.
      ULINE.
    ENDAT.

    AT LAST.
      WRITE:/ 'Listenende   ',
              34 sum(aber-seatsmax),
              54 sum(aber-seatsocc),
              74 sum(aber-seatsfree).
    ENDAT.
  ENDLOOP.
