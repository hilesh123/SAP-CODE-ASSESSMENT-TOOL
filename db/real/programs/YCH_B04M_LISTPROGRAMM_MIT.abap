REPORT  ych_b04m_listprogramm_mit MESSAGE-ID ychmsg LINE-SIZE 150.
*       Listprogramm mit Selektion
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab    TYPE TABLE OF sflight.
DATA    aber    LIKE LINE OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid.
PARAMETERS flugnum LIKE aber-connid.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
  SELECT * FROM sflight
    INTO CORRESPONDING FIELDS OF TABLE itab
    WHERE carrid = flugges AND connid = flugnum.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.

END-OF-SELECTION.
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc.
  ENDLOOP.
