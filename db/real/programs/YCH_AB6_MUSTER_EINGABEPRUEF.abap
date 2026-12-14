REPORT     ych_ab6_muster_eingabepruef MESSAGE-ID ychmsg.
*          Programmiermuster, Eingabepr fung
*Datendefinitionen-----------------------------------------------
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.
PARAMETERS flugnum LIKE aber-connid DEFAULT 999.

*Verarbeitungsanweisungen----------------------------------------
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges
           AND connid = flugnum.
  IF sy-subrc NE 0.
    MESSAGE e010.              "Daten nicht gefunden.
  ENDIF.

START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate carrname
         cityfrom cityto seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges
           AND connid = flugnum.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY seatsfree DESCENDING.

*Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-carrname,
            aber-connid, aber-cityfrom, aber-cityto,
            aber-fldate, aber-seatsmax, aber-seatsocc,
            aber-seatsfree, aber-prozent.
  ENDLOOP.
