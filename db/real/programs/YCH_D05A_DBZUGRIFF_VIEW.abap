REPORT  ych_d05a_dbzugriff_view.
*       Datenbeschaffung, mittels View
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab TYPE TABLE OF ychstruk_flugauswert.
DATA    aber LIKE LINE  OF itab..


*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
* Eingabe
  SELECT carrid connid fldate cityfrom cityto seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         ORDER BY carrid connid fldate.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc,
            aber-cityfrom, aber-cityto.
  ENDLOOP.
