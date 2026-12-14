REPORT  ych_di1_gruppenkontrolle MESSAGE-ID ychmsg.
*       Gruppenkontrolle
*Hinweis=========================================================
* Die Struktur "ychstruk_anteil" enth lt folgende Felder:
*     Komponente      Komponententyp     Pr ftabelle
*     CARRID          S_CARR_ID          SCARR
*     CONNID          S_CONN_ID          SPFLI
*     FLDATE          S_DATE             SFLIGHT
*     SEATSMAX        S_SEATSMAX
*     SEATSOCC        S_SEATSOCC
*     SEATSFREE       YCHDE_SEATSFREE
*     ANTEIL          YCHDE_ANTEIL
*
* Wegen der Gruppenkontrolle m ssen in der Struktur, mit der die
* interne Tabelle gebildet wird, die Keyfelder am Anfang stehen
* und in der jeweiligen Sortierfolge angeordnet sein.

*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab    TYPE TABLE OF ychstruk_anteil.
DATA           iber    LIKE LINE  OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS flugdat FOR  iber-fldate.

*Arbeitsfelder
DATA           summen  LIKE iber.

*Ereignisverarbeitung============================================
AT SELECTION-SCREEN.
* Eingabe
  SELECT carrid connid fldate planetype
         seatsmax seatsocc
         FROM sflight
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE fldate IN flugdat.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Verarbeitung
  LOOP AT itab INTO iber.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    MODIFY itab FROM iber.
  ENDLOOP.

*  LOOP AT itab INTO iber.
*    AT NEW connid.
*      SUM. MOVE iber TO summen.
*    ENDAT.
*
*    iber-anteil = iber-seatsfree * 100 / summen-seatsfree.
*    MODIFY itab FROM iber.
*  ENDLOOP.
*  SORT itab BY carrid connid anteil DESCENDING fldate.

*----------------------------------------------------------------
END-OF-SELECTION.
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
