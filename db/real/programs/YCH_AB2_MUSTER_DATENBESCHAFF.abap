REPORT ych_ab2_muster_datenbeschaff.
*      Programmiermuster, Datenbeschaffung
*Datendefinitionen-----------------------------------------------
*DB-Schnittstelle
DATA   itab TYPE TABLE OF ychview_flugterm.
DATA   aber LIKE LINE OF itab.

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT *
         FROM ychview_flugterm
         INTO TABLE itab.


*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto,
            aber-fldate, aber-seatsmax, aber-seatsocc.
  ENDLOOP.
