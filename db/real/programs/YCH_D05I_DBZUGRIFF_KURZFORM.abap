REPORT  ych_d05i_dbzugriff_kurzform LINE-SIZE 150..
*       Datenbeschaffung, SELECT Kurform
*       Nicht mehr im Rahmen von ABAP-Objects anwenden
*Datrendefinitionen===============================================
*DB-Schnittstelle
TABLES  scarr.       "Flugesellschaften
TABLES  spfli.       "Flugverbindungen
TABLES  sflight.     "Flugtermine

*Verarbeitungsanweisungen=========================================

SELECT * FROM sflight.

  SELECT SINGLE * FROM spfli
    WHERE carrid = sflight-carrid
      AND connid = sflight-connid.

  SELECT SINGLE * FROM scarr
    WHERE carrid = sflight-carrid.

  WRITE:/ sflight-carrid, sflight-connid, sflight-fldate,
          sflight-seatsmax, sflight-seatsocc,
          spfli-cityfrom, spfli-cityto, scarr-carrname.

ENDSELECT.
