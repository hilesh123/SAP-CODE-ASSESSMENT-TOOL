REPORT  ych_d03x_selbild_uebung MESSAGE-ID ychmsg.
*        bung SSC1, Selektionsbild
* bung===========================================================
* Analysieren Sie das nachfolgende Programm und erweitern Sie es
* bitte um Funktionen der Selektionsbildgestaltung:
* Die konkrete Aufgabenstellung entnehmen Sie bitte der  bung SSC1
* aus dem Schulungsordner ab Seite 3-17 ab Aufgabe 1-1-1.
*
* Abweichung: L sen Sie die Aufgabe 1-3-2 nicht im Eingabeteil
* sondern im Ausgabeteil.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA             it_flights     TYPE TABLE OF dv_flights.
DATA             wa_flights     LIKE LINE OF it_flights.

*GUI-Schnittstelle
SELECT-OPTIONS   so_car   FOR   wa_flights-carrid.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM dv_flights INTO wa_flights
    WHERE carrid IN so_car.
  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Keine Daten gefunden'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM dv_flights INTO TABLE it_flights
    WHERE carrid IN so_car.

*Verarbeitung
  SORT it_flights BY carrid connid fldate.

*Ausgabe
  LOOP AT it_flights INTO wa_flights.
    WRITE:/ wa_flights-carrid,
            wa_flights-connid,
            wa_flights-fldate,
            wa_flights-cityfrom,
            wa_flights-cityto,
            wa_flights-price CURRENCY wa_flights-currency,
            wa_flights-currency.
  ENDLOOP.
