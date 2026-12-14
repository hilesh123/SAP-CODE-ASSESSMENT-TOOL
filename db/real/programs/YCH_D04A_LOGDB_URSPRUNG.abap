REPORT  ych_d04a_logdb_ursprung MESSAGE-ID ychmsg.
*       Logische Datenbank, Ursprung
*Datendefinitionen===============================================
*LDB-Schnittstelle
TABLES  spfli.
TABLES  sflight.
TABLES  sbook.

*GUI-Schnittstelle
SELECT-OPTIONS  flugges  FOR spfli-carrid DEFAULT 'AA'.
SELECT-OPTIONS  flugdat  FOR sbook-fldate DEFAULT '20030701'
                                               TO '20031231'.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
START-OF-SELECTION.
  SELECT * FROM spfli
    WHERE carrid IN flugges.
    PERFORM get_spfli.

    SELECT * FROM sflight
      WHERE carrid =  spfli-carrid
        AND connid =  spfli-connid
        AND fldate IN flugdat..
      PERFORM get_sflight.

      SELECT * FROM sbook
        WHERE carrid = sflight-carrid
          AND connid = sflight-connid
          AND fldate = sflight-fldate.
        PERFORM get_sbook.

      ENDSELECT.
    ENDSELECT.
  ENDSELECT.

*FORM-Routinen---------------------------------------------------
FORM get_spfli.
  WRITE:/ '  SPFLI:  ',
          spfli-carrid, spfli-connid,
          spfli-cityfrom, spfli-cityto.
ENDFORM.
*----------------------------------------------------------------
FORM get_sflight.
  WRITE:/ '    SFLIGHT:',
          sflight-carrid, sflight-connid, sflight-fldate,
          sflight-seatsmax, sflight-seatsocc.
ENDFORM.
*----------------------------------------------------------------
FORM get_sbook.
  WRITE:/ '      SBOOK:  ',
          sbook-carrid, sbook-connid, sbook-fldate, sbook-bookid,
          sbook-customid, sbook-order_date, sbook-cancelled.
ENDFORM.
