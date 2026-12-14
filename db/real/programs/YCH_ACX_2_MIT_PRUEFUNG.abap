REPORT  ych_acx_2_mit_pruefung MESSAGE-ID ychmsg
                               LINE-SIZE 150.
*        bung Liste der freien Pl tze mit Pr fung
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid.
PARAMETERS flugnum LIKE aber-connid.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges
           AND connid = flugnum.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.

START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         cityfrom cityto carrname
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges
           AND connid = flugnum.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY seatsfree DESCENDING.

*Ausgabe
END-OF-SELECTION.
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid,
            aber-connid,
            aber-fldate,
            aber-seatsmax,
            aber-seatsocc,
            aber-seatsfree,
            aber-cityfrom,
            aber-cityto,
            aber-carrname.
  ENDLOOP.
