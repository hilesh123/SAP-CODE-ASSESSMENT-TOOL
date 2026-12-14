REPORT  ych_dd2_listprog_query MESSAGE-ID ychmsg.
*       Listprogrammierung mit Query

*Datendefinitionen===============================================
*DB-Schnittstelle
DATA          itab   TYPE TABLE OF ychstruk_flugauswert.
DATA          iber   LIKE LINE  OF itab.

*Query-Anbindung, Definitionen
TABLES        ychstruk_flugauswert.
* <Query_head>


*Ereignisverarbeitung============================================
* Eingabe
SELECT carrid connid fldate planetype seatsmax seatsocc
       cityfrom cityto carrname producer
       FROM ychview_fluege
       INTO CORRESPONDING FIELDS OF TABLE itab.
IF sy-subrc NE 0.
  MESSAGE a000 WITH 'Keine Daten'.
ENDIF.

*----------------------------------------------------------------
*Verarbeitung
LOOP AT itab INTO iber.
  iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
  iber-seatsfree = iber-seatsmax - iber-seatsocc.
  MODIFY itab FROM iber.
ENDLOOP.

*----------------------------------------------------------------
*Ausgabe
LOOP AT itab INTO iber.

*Der nachfolgende WRITE dient zum Testen des Programms.
*F r die InfoSet-Anbindung muss er deaktiviert werden.
  NEW-LINE.
  WRITE: iber-carrid,
         iber-connid,
         iber-fldate,
         iber-seatsmax,
         iber-seatsocc,
         iber-prozent,
         iber-seatsfree,
         iber-planetype,
         iber-producer.

*Query-Anbindung, Verarbeitung
  MOVE iber TO ychstruk_flugauswert.    "siehe TABLES-Anweisung
* <Query_body>

ENDLOOP.
