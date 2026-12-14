REPORT  ych_dex_listaufbereit_uebung MESSAGE-ID ychmsg.
*        bung FOL1, Listenaufbereitung
* bung===========================================================
* Analysieren Sie das nachfolgende Programm und erweitern Sie es
* bitte um Funktionen der Listenaufbereitung:
* Die konkrete Aufgabenstellung entnehmen Sie bitte der  bung FOL1
* aus dem Schulungsordner ab Seite 4-15 ab Aufgabe 2-1-2.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    it_flights  TYPE TABLE OF dv_flights.
DATA    wa_flights  LIKE LINE OF it_flights..

*GUI-Schnittstelle
SELECT-OPTIONS  flugges  FOR wa_flights-carrid DEFAULT 'LH'.

*Tabulatoren f r Spalteneinteilung
CONSTANTS: tab1 TYPE i VALUE '07',       "carrid, connid
           tab2 TYPE i VALUE '17',       "fldate
           tab3 TYPE i VALUE '29',       "cityfrom
           tab4 TYPE i VALUE '49',       "cityto
           tab5 TYPE i VALUE '69'.       "price, currency

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
AT SELECTION-SCREEN.
* Eingabe
  SELECT * FROM dv_flights INTO TABLE it_flights
    WHERE carrid IN flugges.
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

    NEW-LINE.
    WRITE: wa_flights-carrid,
           wa_flights-connid,
           wa_flights-fldate,
           wa_flights-cityfrom,
           wa_flights-cityto,
           wa_flights-price,
           wa_flights-currency.

  ENDLOOP.

*---------------------------------------------------------------
TOP-OF-PAGE.
* Seitenkopf

*---------------------------------------------------------------
END-OF-PAGE.
*Seitenfuss
