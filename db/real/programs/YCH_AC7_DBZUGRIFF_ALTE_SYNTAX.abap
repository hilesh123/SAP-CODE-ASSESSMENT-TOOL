REPORT  ych_ac7_dbzugriff_alte_syntax LINE-SIZE 150..
*       DB-Zugriff, Beispiel AC6 mit alter Syntax
*       (Bei ABAP-Objects nicht mehr verwenden)
*Datendefinitionen-----------------------------------------------
TABLES  scarr.
TABLES  spfli.
TABLES  sflight.

*Verarbeitungsanweisungen----------------------------------------
SELECT * FROM sflight.

  SELECT SINGLE * FROM spfli
    WHERE carrid = sflight-carrid
      AND connid = sflight-connid.

  SELECT SINGLE * FROM scarr
    WHERE carrid = sflight-carrid.

  WRITE:/ scarr-carrid, scarr-carrname,
          spfli-connid, spfli-cityfrom, spfli-cityto,
          sflight-fldate, sflight-seatsmax, sflight-seatsocc.

ENDSELECT.
