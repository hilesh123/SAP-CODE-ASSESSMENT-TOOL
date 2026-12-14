REPORT  ych_d05b_dbzugriff_inner_join.
*       Datenbeschaffung, mittels INNER-JOIN
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab TYPE TABLE OF ychstruk_flugauswert.
DATA    aber LIKE LINE OF itab.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
START-OF-SELECTION..
* Eingabe
  SELECT sflight~carrid sflight~connid sflight~fldate
         sflight~seatsmax sflight~seatsocc
         spfli~cityfrom spfli~cityto

         FROM scarr
         INNER JOIN spfli
           ON  spfli~carrid = scarr~carrid
         INNER JOIN sflight
           ON  sflight~carrid = spfli~carrid
          AND  sflight~connid = spfli~connid

         INTO CORRESPONDING FIELDS OF TABLE itab
         ORDER BY sflight~carrid sflight~connid sflight~fldate.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc,
            aber-cityfrom, aber-cityto.
  ENDLOOP.
