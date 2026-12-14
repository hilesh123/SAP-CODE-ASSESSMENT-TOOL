REPORT  ych_d05f_dbzugriff_down_outer LINE-SIZE 150..
*       Datenbeschaffung, SELECT top-down outer-join
*Datrendefinitionen===============================================
*DB-Schnittstelle
DATA    aber1   TYPE scarr.       "Flugesellschaften
DATA    aber2   TYPE spfli.       "Flugverbindungen
DATA    aber3   TYPE sflight.     "Flugtermine

*Verarbeitungsanweisungen=========================================

SELECT * FROM scarr INTO aber1.
  WRITE:/ aber1-carrid, aber1-carrname.

  SELECT * FROM spfli INTO aber2
    WHERE carrid = aber1-carrid.
    WRITE:/ aber2-carrid, aber2-connid,
            aber2-cityfrom, aber2-cityto.

    SELECT * FROM sflight INTO aber3
       WHERE carrid = aber2-carrid
       AND connid = aber2-connid.
      WRITE:/ aber3-carrid, aber3-connid, aber3-fldate,
              aber2-cityfrom, aber2-cityto.

    ENDSELECT.
  ENDSELECT.
ENDSELECT.
