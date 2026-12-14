REPORT  ych_ac6_dbtabellen_upinner.
*       DB-Zugriff, Tabellen (lokal, bottom-up, inner-join)
*Datendefinitionen-----------------------------------------------
DATA aber1 TYPE scarr.
DATA aber2 TYPE spfli.
DATA aber3 TYPE sflight.

*Verarbeitungsanweisungen----------------------------------------
SELECT * FROM sflight INTO aber3.

  SELECT SINGLE * FROM spfli INTO aber2
    WHERE carrid = aber3-carrid
      AND connid = aber3-connid.

  SELECT SINGLE * FROM scarr INTO aber1
    WHERE carrid = aber3-carrid.

  WRITE:/ aber1-carrid, aber1-carrname,
          aber2-connid, aber2-cityfrom, aber2-cityto,
          aber3-fldate, aber3-seatsmax, aber3-seatsocc.

ENDSELECT.
