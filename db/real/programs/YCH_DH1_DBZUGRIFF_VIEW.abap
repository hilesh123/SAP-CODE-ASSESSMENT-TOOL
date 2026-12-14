REPORT  ych_dh1_dbzugriff_view.
*       Datenbeschaffung, mittels View
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    itab TYPE TABLE OF ychstruk_flugauswert.
DATA    aber LIKE LINE  OF itab..

*GUI-Schnittstelle
SELECT-OPTIONS flugges FOR  aber-carrid.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
AT SELECTION-SCREEN.
* Eingabe
  SELECT carrid connid fldate carrname cityfrom cityto
         seatsmax seatsocc
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges.

*----------------------------------------------------------------
START-OF-SELECTION.
*Verarbeitung
  SORT itab BY cityto cityfrom.

*----------------------------------------------------------------
END-OF-SELECTION.
*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-cityfrom, aber-cityto,
            aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc, aber-carrname.
  ENDLOOP.
