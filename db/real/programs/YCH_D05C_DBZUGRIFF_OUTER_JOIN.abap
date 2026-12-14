REPORT  ych_d05c_dbzugriff_outer_join.
*       Datenbeschaffung, mittels OUTER-JOIN
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab TYPE TABLE OF ychstruk_flugauswert.
DATA    aber LIKE LINE OF itab.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.

* OUTER JOIN ----------------------------------------------------
  WRITE:/ 'OUTER JOIN'. SKIP.

* Eingabe
  SELECT scarr~carrid spfli~connid
         spfli~cityfrom spfli~cityto scarr~carrname

         FROM scarr
         LEFT OUTER JOIN spfli
           ON  spfli~carrid = scarr~carrid

         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE scarr~carrid >= 'AA' AND scarr~carrid <= 'FJ'
         ORDER BY scarr~carrid spfli~connid.

*Verarbeitung
  SORT itab BY carrid connid.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto.
  ENDLOOP.


* INNER JOIN ----------------------------------------------------
  SKIP. ULINE.
  WRITE:/ 'INNER JOIN'. SKIP.

* Eingabe
  SELECT scarr~carrid spfli~connid
         spfli~cityfrom spfli~cityto scarr~carrname

         FROM scarr
         INNER JOIN spfli
           ON  spfli~carrid = scarr~carrid

         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE scarr~carrid >= 'AA' AND scarr~carrid <= 'FJ'
         ORDER BY scarr~carrid spfli~connid.

*Verarbeitung
  SORT itab BY carrid connid.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto.
  ENDLOOP.
