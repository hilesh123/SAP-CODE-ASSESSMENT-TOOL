REPORT  ych_dfx_selbild_uebung MESSAGE-ID ychmsg.
*        bung SSC1, Selektionsbild
* bung===========================================================
* Analysieren Sie das nachfolgende Programm und erweitern Sie es
* bitte um Funktionen der Selektionsbildgestaltung:
* Die konkrete Aufgabenstellung entnehmen Sie bitte der  bung SSC1
* aus dem Schulungsordner ab Seite 5-16 ab Aufgabe 1-1-1.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA             it_flights   TYPE TABLE OF dv_flights.
DATA             wa_flights   LIKE LINE OF it_flights.

*GUI-Schnittstelle
SELECT-OPTIONS   so_car   FOR wa_flights-carrid.

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
AT SELECTION-SCREEN.
* Eingabe
  SELECT * FROM dv_flights INTO TABLE it_flights
    WHERE carrid IN so_car.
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
