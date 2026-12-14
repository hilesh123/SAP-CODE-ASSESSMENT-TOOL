REPORT     ych_ab5_muster_verarbeitung MESSAGE-ID ychmsg.
*          Programmiermuster, Datenverarbeitung
*Datendefinitionen-----------------------------------------------
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.
PARAMETERS flugnum LIKE aber-connid DEFAULT 400.

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate carrname
         cityfrom cityto seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges
           AND connid = flugnum.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY seatsfree DESCENDING.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto,
            aber-fldate, aber-seatsmax, aber-seatsocc,
            aber-seatsfree, aber-prozent.
  ENDLOOP.
