REPORT  ych_ac4_dbtabellen_downinner.
*       DB-Zugriff, Tabellen (lokal, top-down, inner-join)
*Datendefinitionen-----------------------------------------------
DATA aber1 TYPE scarr.
DATA aber2 TYPE spfli.
DATA aber3 TYPE sflight.

*Verarbeitungsanweisungen----------------------------------------
SELECT * FROM scarr INTO aber1.

  SELECT * FROM spfli INTO aber2
    WHERE carrid = aber1-carrid.

    SELECT * FROM sflight INTO aber3
      WHERE carrid = aber2-carrid
        AND connid = aber2-connid.

      WRITE:/ aber1-carrid, aber1-carrname,
              aber2-connid, aber2-cityfrom, aber2-cityto,
              aber3-fldate, aber3-seatsmax, aber3-seatsocc.

    ENDSELECT.
  ENDSELECT.
ENDSELECT.
