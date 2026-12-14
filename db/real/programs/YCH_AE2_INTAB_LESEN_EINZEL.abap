REPORT     ych_ae2_intab_lesen_einzel MESSAGE-ID zchmsg.
*          Interne Tabellen, Lesen Einzelzeile
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA       itab    TYPE ychttyp_flugauswert.
DATA       iber    LIKE LINE  OF itab.

DATA       ztab    TYPE TABLE OF saplane.
DATA       zber    LIKE LINE  OF ztab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE iber-carrid DEFAULT 'LH'..

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF iber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

START-OF-SELECTION.
*Eingabe
  SELECT *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges.

  SELECT * FROM saplane INTO TABLE ztab.
  SORT ztab BY planetype.

*Ausgabe
  LOOP AT itab INTO iber.

    READ TABLE ztab INTO zber
      WITH KEY planetype = iber-planetype BINARY SEARCH.
    IF sy-subrc NE 0.
      WRITE:/ 'SAPLANE-Satz fehlt f r', iber-planetype.
      CLEAR zber.
    ENDIF.

    WRITE:/ iber-carrid, iber-connid, iber-fldate,
            iber-cityfrom, iber-cityto,
            iber-seatsmax, iber-seatsocc,
            iber-planetype, zber-producer.
  ENDLOOP.
