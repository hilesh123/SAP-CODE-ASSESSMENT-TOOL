REPORT  ych_d05x_dbzugriff_uebung MESSAGE-ID ychmsg.
*        bung GDA1, Datenbeschaffung
*Hinweis=========================================================
* Machen Sie sich mit dem vorliegenden Programm vertraut.
* In den Programmteilen Pr fung und Eingabe muss der
* Datenbankzugriff noch ausprogrammiert werden:
*      a) Inner Join der Basistabellen SPFLI und SFLIGHT
*      b) mit Feldauswahl
*      c) mit Satzauswahl
*      d) mit Sortierung
*
* Diese  bung wurde aus der offiziellen  bung aus Kapitel 5
* Seite 5-11 angeleitet.

*Datendefinitionen===============================================
*DB-Schnittstelle
DATA            it_flights   TYPE TABLE OF dv_flights.
DATA            wa_flights   LIKE LINE OF it_flights.

*GUI-Schnittstelle
SELECT-OPTIONS  flugges      FOR wa_flights-carrid.
SELECT-OPTIONS  flugdat      FOR wa_flights-fldate.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
AT SELECTION-SCREEN.
* Eingabe
*  SELECT SINGLE * ...


  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Keine Daten gefunden'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
* Eingabe
*  SELECT ... INTO TABLE ...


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
