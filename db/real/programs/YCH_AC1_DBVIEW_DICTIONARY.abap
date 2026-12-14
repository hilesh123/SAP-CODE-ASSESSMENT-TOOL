REPORT  ych_ac1_dbview_dictionary.
*       DB-Zugriff, View (global, inner-join)
*Datendefinitionen-----------------------------------------------
*DB-Schnittstelle
DATA   itab  TYPE TABLE OF ychstruk_flugauswert.
DATA   aber  LIKE LINE OF itab..

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT carrid carrname
         connid cityfrom cityto
         fldate seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto,
            aber-fldate, aber-seatsmax, aber-seatsocc.
  ENDLOOP.
