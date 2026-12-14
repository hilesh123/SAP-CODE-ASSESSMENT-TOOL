REPORT  ych_b10_72_listprogramm_mit MESSAGE-ID ychmsg LINE-SIZE 150..
*       Listprogramm mit Selektion
*Datendefinitionen===============================================
*GUI-Schnittstelle
PARAMETERS flugges TYPE ychstruk-carrid.
PARAMETERS flugnum TYPE ychstruk-connid.

*DB-Schnittstelle
DATA    aber    TYPE ychstruk.
DATA    itab    TYPE TABLE OF ychstruk.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
  SELECT * FROM ychview
    INTO CORRESPONDING FIELDS OF TABLE itab
    WHERE carrid = flugges AND connid = flugnum.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.

END-OF-SELECTION.
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
          aber-carrname, aber-cityfrom, aber-cityto,
          aber-seatsmax, aber-seatsocc.
  ENDLOOP.
