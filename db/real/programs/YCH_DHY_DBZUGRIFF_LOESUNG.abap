REPORT  ych_dhy_dbzugriff_loesung MESSAGE-ID ychmsg.
*       L sung GDA1, Datenbeschaffung
*Hinweis=========================================================
* Machen Sie sich mit dem vorliegenden Programm vertraut.
* Im Eingabeteil muss der SELECT-Befehl noch ausprogrammiert
* werden:
*      a) Inner Join der Basistabellen SPFLI und SFLIGHT
*      b) mit Feldauswahl
*      c) mit Satzauswahl
*
* Testen Sie das Programm auch mit einen Outer Join
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA            it_flights   TYPE TABLE OF dv_flights.
DATA            wa_flights   LIKE LINE OF it_flights.

*GUI-Schnittstelle
SELECT-OPTIONS  flugges      FOR wa_flights-carrid.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
AT SELECTION-SCREEN.
* Eingabe
  SELECT spfli~carrid spfli~connid sflight~fldate
         sflight~price sflight~currency
         spfli~cityfrom spfli~cityto

         FROM spfli
         INNER JOIN sflight
            ON sflight~carrid = spfli~carrid
           AND sflight~connid = spfli~connid

         INTO corresponding fields of table it_flights

         WHERE spfli~carrid IN flugges.

  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Keine Daten gefunden'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
* Verarbeitung
  SORT it_flights BY carrid connid fldate.

*----------------------------------------------------------------
END-OF-SELECTION.
* Ausgabe
  LOOP AT it_flights INTO wa_flights.
    WRITE:/ wa_flights-carrid,
            wa_flights-connid,
            wa_flights-fldate,
            wa_flights-cityfrom,
            wa_flights-cityto,
            wa_flights-price CURRENCY wa_flights-currency,
            wa_flights-currency.
  ENDLOOP.
