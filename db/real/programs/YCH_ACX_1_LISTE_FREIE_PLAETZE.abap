REPORT  ych_acx_1_liste_freie_plaetze MESSAGE-ID ychmsg
                                      LINE-SIZE 150.
*        bung Liste der freien Pl tze
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid.
PARAMETERS flugnum LIKE aber-connid.

*Verarbeitungsanweisungen========================================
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
