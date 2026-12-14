REPORT   ych_b02_00_grundlagen MESSAGE-ID ychmsg LINE-SIZE 150.
*        Grundlagen aus BC400
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab   TYPE TABLE OF ychstruk.
DATA           aber   LIKE LINE OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS flugges FOR  aber-carrid.
SELECT-OPTIONS flugnum FOR  aber-connid.
SELECT-OPTIONS flugdat FOR  aber-fldate.

*Arbeitsfelder


*Ereignisbl cke==================================================
*Eingabeteil
AT SELECTION-SCREEN.
  SELECT carrid connid fldate planetype seatsmax seatsocc
         carrname countryfr cityfrom countryto cityto
         FROM ychview
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges
           AND connid IN flugnum
           AND fldate IN flugdat.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.

*----------------------------------------------------------------
*Verarbeitungsteil
START-OF-SELECTION.
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY prozent DESCENDING fldate.

*----------------------------------------------------------------
*Ausgabeteil
END-OF-SELECTION.
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-planetype, aber-seatsmax, aber-seatsocc,
            aber-seatsfree, aber-prozent,
            aber-cityfrom, aber-cityto, aber-carrname.
  ENDLOOP.
