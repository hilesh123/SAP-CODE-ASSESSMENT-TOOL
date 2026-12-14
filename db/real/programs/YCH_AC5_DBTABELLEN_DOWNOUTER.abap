REPORT  ych_ac5_dbtabellen_downouter.
*       DB-Zugriff, Tabellen (lokal, top-down, outer-join)
*Datendefinitionen-----------------------------------------------
DATA aber1 TYPE scarr.
DATA aber2 TYPE spfli.
DATA aber3 TYPE sflight.

*Verarbeitungsanweisungen----------------------------------------
SELECT * FROM scarr INTO aber1.
  WRITE:/ aber1-carrid, aber1-carrname.

  SELECT * FROM spfli INTO aber2
    WHERE carrid = aber1-carrid.
    WRITE:/25 aber2-connid, aber2-cityfrom, aber2-cityto.

    SELECT * FROM sflight INTO aber3
      WHERE carrid = aber2-carrid
        AND connid = aber2-connid.
      WRITE:/70 aber3-fldate, aber3-seatsmax, aber3-seatsocc.

    ENDSELECT.
  ENDSELECT.
ENDSELECT.
