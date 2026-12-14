REPORT  ych_ac2_dbview_innerjoin.
*       DB-Zugriff, View (lokal, inner-join)
*Datendefinitionen-----------------------------------------------
DATA    itab   TYPE TABLE OF ychstruk_flugauswert.
DATA    aber   LIKE LINE OF itab.

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT scarr~carrid scarr~carrname
         spfli~connid spfli~cityfrom spfli~cityto
         sflight~fldate sflight~seatsmax sflight~seatsocc
         FROM scarr
         INNER JOIN spfli
                 ON spfli~carrid = scarr~carrid
         INNER JOIN sflight
                 ON sflight~carrid = spfli~carrid
                AND sflight~connid = spfli~connid
         INTO corresponding fields of table itab.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto,
            aber-fldate, aber-seatsmax, aber-seatsocc.
  ENDLOOP.
