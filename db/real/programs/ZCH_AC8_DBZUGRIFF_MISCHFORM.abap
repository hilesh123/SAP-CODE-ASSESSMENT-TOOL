REPORT     ych_ac8_dbzugriff_mischform.
*          DB-Zugriff, Mischformen
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

DATA       zber    TYPE saplane.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid.

*Verarbeitungsanweisungen========================================
*Eingabe
AT SELECTION-SCREEN.
  SELECT * from ychview_flugterm
  INTO CORRESPONDING FIELDS OF TABLE itab
  WHERE carrid = flugges.

*Verarbeitung
START-OF-SELECTION.
  LOOP AT itab INTO aber.
    SELECT SINGLE * FROM saplane INTO zber
      WHERE planetype = aber-planetype.
    MOVE zber-producer TO aber-producer.
    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabe
END-OF-SELECTION.
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
     aber-cityfrom, aber-cityto, aber-seatsmax,
     aber-seatsocc, aber-planetype, aber-producer.
  ENDLOOP.
