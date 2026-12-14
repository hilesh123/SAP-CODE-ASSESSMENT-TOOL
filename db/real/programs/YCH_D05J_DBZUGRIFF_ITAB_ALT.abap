REPORT  ych_d05j_dbzugriff_itab_alt.
*       Datenbeschaffung, itab mit alter Bauart
*       Nicht mehr im Rahmen von ABAP-Objects anwenden
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab TYPE ychstruk_flugauswert OCCURS 0 WITH HEADER LINE.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
* Eingabe
  SELECT carrid connid fldate cityfrom cityto seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         ORDER BY carrid connid fldate.

*Ausgabe
  LOOP AT itab.
    WRITE:/ itab-carrid, itab-connid, itab-fldate,
            itab-seatsmax, itab-seatsocc,
            itab-cityfrom, itab-cityto.
  ENDLOOP.
