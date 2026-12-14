REPORT  ych_ae5_intab_gruppen2_anteile MESSAGE-ID ychmsg.
*       Interne Tabellen, Gruppenanteile
*Hinweis=========================================================
* Die Struktur "ychstruk_anteil" enth lt folgende Felder:
*     Komponente      Komponententyp
*     CARRID          S_CARR_ID
*     CONNID          S_CONN_ID
*     FLDATE          S_DATE
*     SEATSMAX        S_SEATSMAX
*     SEATSOCC        S_SEATSOCC
*     SEATSFREE       YCHDE_SEATSFREE
*     ANTEIL          YCHDE_ANTEIL
* Die Key-Felder m ssen in der hirarchischen Reihenfolge am
* Anfang liegen.

*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab    TYPE TABLE OF ychstruk_anteil.
DATA           iber    LIKE LINE  OF itab.
DATA           sber    LIKE LINE  OF itab.

*Ereignisverarbeitung============================================
START-OF-SELECTION.
* Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM sflight
         INTO CORRESPONDING FIELDS OF TABLE itab.

*----------------------------------------------------------------
*Verarbeitung
  LOOP AT itab INTO iber.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    MODIFY itab FROM iber.
  ENDLOOP.

  SORT itab BY carrid connid fldate.

  LOOP AT itab INTO iber.
    AT NEW connid.
      SUM.
      MOVE iber TO sber.
    ENDAT.

    iber-anteil = iber-seatsfree * 100 / sber-seatsfree.
    MODIFY itab FROM iber.
  ENDLOOP.

  SORT itab BY carrid connid anteil DESCENDING fldate.

*----------------------------------------------------------------
*Ausgabe
  LOOP AT itab INTO iber.
    AT FIRST.
      SUM.
      WRITE:/ 'Listenanfang ',
              35 iber-seatsmax, iber-seatsocc, iber-seatsfree.
      ULINE.
    ENDAT.

    AT NEW carrid.
      SUM.
      WRITE:/ 'Gruppenanfang', iber-carrid,
              35 iber-seatsmax, iber-seatsocc, iber-seatsfree.
      SKIP.
    ENDAT.

    AT NEW connid.
      SUM.
      WRITE:/ 'Gruppenanfang', iber-carrid, iber-connid,
              35 iber-seatsmax, iber-seatsocc, iber-seatsfree.
    ENDAT.

    WRITE:/ 'Einzelzeile  ', iber-carrid, iber-connid, iber-fldate,
            35 iber-seatsmax, iber-seatsocc, iber-seatsfree,
            iber-anteil.

    AT END OF connid.
      SUM.
      WRITE:/ 'Gruppenende  ', iber-carrid, iber-connid,
              35 iber-seatsmax, iber-seatsocc, iber-seatsfree.
      SKIP.
    ENDAT.

    AT END OF carrid.
      SUM.
      WRITE:/ 'Gruppenende  ', iber-carrid,
              35 iber-seatsmax, iber-seatsocc, iber-seatsfree.
      ULINE.
    ENDAT.

    AT LAST.
      SUM.
      WRITE:/ 'Listenende   ',
              35 iber-seatsmax, iber-seatsocc, iber-seatsfree.
    ENDAT.
  ENDLOOP.
