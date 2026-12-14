REPORT  ych_dh5_dbzugriff_down_inner LINE-SIZE 150..
*       Datenbeschaffung, SELECT top-down inner-join
*Datrendefinitionen===============================================
*DB-Schnittstelle
DATA    aber1   TYPE scarr.       "Flugesellschaften
DATA    aber2   TYPE spfli.       "Flugverbindungen
DATA    aber3   TYPE sflight.     "Flugtermine

*Verarbeitungsanweisungen=========================================

SELECT * FROM scarr INTO aber1.

  SELECT * FROM spfli INTO aber2
         WHERE carrid = aber1-carrid.

    SELECT * FROM sflight INTO aber3
           WHERE carrid = aber2-carrid
             AND connid = aber2-connid.

      WRITE:/ aber1-carrid, aber2-connid, aber3-fldate,
              aber3-seatsmax, aber3-seatsocc,
              aber2-cityfrom, aber2-cityto, aber1-carrname.

    ENDSELECT.
  ENDSELECT.
ENDSELECT.
