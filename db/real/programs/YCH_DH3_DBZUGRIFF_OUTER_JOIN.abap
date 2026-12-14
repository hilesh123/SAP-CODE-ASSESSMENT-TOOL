REPORT  ych_dh3_dbzugriff_outer_join.
*       Datenbeschaffung, mittels OUTER-JOIN
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab TYPE TABLE OF ychstruk_flugauswert.
DATA    aber LIKE LINE OF itab.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
START-OF-SELECTION..
* Eingabe
  SELECT scarr~carrid spfli~connid
         spfli~cityfrom spfli~cityto scarr~carrname

         FROM scarr
         LEFT OUTER JOIN spfli
           ON  spfli~carrid = scarr~carrid

         INTO corresponding fields of table itab.

*Verarbeitung
  SORT itab BY carrid connid.

*----------------------------------------------------------------
END-OF-SELECTION.
*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto.
  ENDLOOP.
