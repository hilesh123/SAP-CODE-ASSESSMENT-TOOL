REPORT  ych_d04e_laufzeit2_view MESSAGE-ID ychmsg.
*       Laufzeit View
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab TYPE TABLE OF ychstruk_f1s.
DATA    iber LIKE LINE OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS  flugges  FOR iber-carrid.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate bookid customid order_date cancelled
         seatsmax seatsocc cityfrom cityto
    FROM ychview_f1s
    INTO CORRESPONDING FIELDS OF TABLE itab
    WHERE carrid IN flugges.
  SORT itab.

*Ausgabe
  LOOP AT itab INTO iber.

    ON CHANGE OF iber-connid.
      PERFORM get_spfli.
    ENDON.

    ON CHANGE OF iber-fldate.
      PERFORM get_sflight.
    ENDON.

    PERFORM get_sbook.

  ENDLOOP.


*FORM-Routinen---------------------------------------------------
FORM get_spfli.
  WRITE:/ '  SPFLI:  ',
          iber-carrid, iber-connid,
          iber-cityfrom, iber-cityto.
ENDFORM.
*----------------------------------------------------------------
FORM get_sflight.
  WRITE:/ '    SFLIGHT:',
          iber-carrid, iber-connid, iber-fldate,
          iber-seatsmax, iber-seatsocc.
ENDFORM.
*----------------------------------------------------------------
FORM get_sbook.
  WRITE:/ '      SBOOK:  ',
          iber-carrid, iber-connid, iber-fldate, iber-bookid,
          iber-customid, iber-order_date, iber-cancelled.
ENDFORM.
