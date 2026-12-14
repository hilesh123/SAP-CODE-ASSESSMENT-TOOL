REPORT  ych_dd1_listprog_write MESSAGE-ID ychmsg
                               LINE-SIZE 150.
*       Listprogrammierung mit WRITE-Befehl

*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab    TYPE TABLE OF ychstruk_flugauswert.
DATA           iber    LIKE LINE  OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS flugges FOR  iber-carrid DEFAULT 'LH'.

*Ereignisverarbeitung============================================
AT SELECTION-SCREEN.
* Eingabe
  SELECT carrid connid fldate planetype seatsmax seatsocc
         cityfrom cityto carrname producer
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges.
   IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Verarbeitung
  LOOP AT itab INTO iber.
    iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    MODIFY itab FROM iber.
  ENDLOOP.

*----------------------------------------------------------------
END-OF-SELECTION.
*Ausgabe
  LOOP AT itab INTO iber.
    NEW-LINE.
    WRITE: iber-carrid,
           iber-connid,
           iber-fldate,
           iber-planetype,
           iber-seatsmax,
           iber-seatsocc,
           iber-prozent,
           iber-seatsfree,
           iber-producer,
           iber-cityfrom,
           iber-cityto,
           iber-carrname.
  ENDLOOP.
