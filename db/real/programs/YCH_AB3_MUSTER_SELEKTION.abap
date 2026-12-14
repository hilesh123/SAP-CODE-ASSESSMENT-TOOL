REPORT     ych_ab3_muster_selektion MESSAGE-ID ychmsg.
*          Programmiermuster, Datenselektion
*Datendefinitionen-----------------------------------------------
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychview_flugterm.
DATA       aber    LIKE LINE OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid  DEFAULT 'LH'.
PARAMETERS flugnum LIKE aber-connid  DEFAULT 400.

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate carrname
         cityfrom cityto seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges
           AND connid = flugnum.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto,
            aber-fldate, aber-seatsmax, aber-seatsocc.
  ENDLOOP.
