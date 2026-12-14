REPORT  ych_dh7_dbzugriff_up_inner LINE-SIZE 150..
*       Datenbeschaffung, SELECT bottom_up (inner-join)
*Datrendefinitionen===============================================
*DB-Schnittstelle
DATA    aber1   TYPE scarr.       "Flugesellschaften
DATA    aber2   TYPE spfli.       "Flugverbindungen
DATA    aber3   TYPE sflight.     "Flugtermine

*Verarbeitungsanweisungen=========================================

SELECT * FROM sflight INTO aber3.

  SELECT SINGLE * FROM spfli INTO aber2
    WHERE carrid = aber3-carrid
    AND   connid = aber3-connid.

  SELECT SINGLE * FROM scarr INTO aber1
    WHERE carrid = aber3-carrid.

  WRITE:/ aber1-carrid, aber2-connid, aber3-fldate,
          aber3-seatsmax, aber3-seatsocc,
          aber2-cityfrom, aber2-cityto, aber1-carrname.

ENDSELECT.
