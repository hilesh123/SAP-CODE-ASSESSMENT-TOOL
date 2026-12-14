REPORT     ych_ae1_intab_grundlagen MESSAGE-ID zchmsg.
*          Interne Tabellen, Grundlagen
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA       itab       TYPE ychttyp_flugauswert.
DATA       aber       LIKE LINE  OF itab..

*GUI-Schnittstelle
PARAMETERS flugges    LIKE aber-carrid DEFAULT 'LH'.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    aber-prozent   = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY seatsfree carrid connid fldate.

*Ausgabe
END-OF-SELECTION.
  LOOP AT itab INTO aber WHERE seatsfree < 10.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc,
            aber-prozent, aber-seatsfree.
  ENDLOOP.
