REPORT  ych_ac3_dbview_outerjoin.
*       DB-Zugriff, View (lokal, outer-join)
*Datendefinitionen-----------------------------------------------
DATA    itab   TYPE TABLE OF ychstruk_flugauswert.
DATA    aber   LIKE LINE OF itab.

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Inner Join --------
  WRITE 'Inner Join'.
*Eingabe
  SELECT scarr~carrid scarr~carrname
         spfli~connid spfli~cityfrom spfli~cityto
         FROM scarr
         INNER JOIN spfli
                 ON spfli~carrid = scarr~carrid
         INTO CORRESPONDING FIELDS OF TABLE itab.
*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto.
  ENDLOOP.


*Outer Join --------
  ULINE.
  WRITE 'Outer Join'.
*Eingabe
  SELECT scarr~carrid scarr~carrname
         spfli~connid spfli~cityfrom spfli~cityto
         FROM scarr
         LEFT OUTER JOIN spfli
                      ON spfli~carrid = scarr~carrid
         INTO CORRESPONDING FIELDS OF TABLE itab.
*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto.
  ENDLOOP.
