REPORT  YCH_D02Y_LISTAUSGABE_LOESUNG MESSAGE-ID ychmsg
                                     NO STANDARD PAGE HEADING
                                     LINE-SIZE 100
                                     LINE-COUNT 30(1).
*       L sung FOL1, Datenausgabe auf Listen
* bung===========================================================
* Analysieren Sie das nachfolgende Programm und erweitern Sie es
* bitte um Funktionen der Listenaufbereitung:
* Die konkrete Aufgabenstellung entnehmen Sie bitte der  bung FOL1
* aus dem Schulungsordner ab Seite 2-15 ab Aufgabe 1-2.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    it_flights  TYPE TABLE OF dv_flights.
DATA    wa_flights  LIKE LINE OF it_flights..

*GUI-Schnittstelle
INCLUDE <list>.
SELECT-OPTIONS  flugges  FOR wa_flights-carrid.

*Tabulatoren f r Spalteneinteilung
CONSTANTS: tab1 TYPE i VALUE '07',       "carrid, connid
           tab2 TYPE i VALUE '17',       "fldate
           tab3 TYPE i VALUE '29',       "cityfrom
           tab4 TYPE i VALUE '49',       "cityto
           tab5 TYPE i VALUE '69'.       "price, currency

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
AT SELECTION-SCREEN.
* Pr fung
  SELECT SINGLE * FROM dv_flights INTO wa_flights
    WHERE carrid IN flugges.
  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Keine Daten gefunden'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
* Eingabe
  SELECT * FROM dv_flights INTO TABLE it_flights
    WHERE carrid IN flugges.

* Verarbeitung
  SORT it_flights BY carrid connid fldate.

* Ausgabe
  LOOP AT it_flights INTO wa_flights.

    AT NEW connid.
      NEW-PAGE.
    ENDAT.

    NEW-LINE.
    WRITE: AT 01   sy-vline.
    IF wa_flights-countryfr NE wa_flights-countryto.
      WRITE:       icon_bw_gis AS ICON.
    ENDIF.
    FORMAT COLOR COL_KEY.
    WRITE: AT tab1 wa_flights-carrid NO-GAP,
                   wa_flights-connid.
    FORMAT COLOR COL_NORMAL.
    WRITE: AT tab2 wa_flights-fldate,
           AT tab3 wa_flights-cityfrom,
           AT tab4 wa_flights-cityto,
           AT tab5 wa_flights-price CURRENCY wa_flights-currency,
                   wa_flights-currency,
           AT sy-linsz sy-vline.

    AT END OF connid.
      ULINE.
    ENDAT.

  ENDLOOP.
  ULINE.

*---------------------------------------------------------------
TOP-OF-PAGE.
* Seitenkopf
  SET TITLEBAR 'TITEL' WITH 'Flugpreise anzeigen'(001).
  ULINE.
  FORMAT COLOR COL_HEADING.
  WRITE: AT 01   sy-vline, sy-datum,
         AT 46   'Flugdaten'(002),
         AT 88   'Blatt'(003), sy-pagno,
         AT sy-linsz sy-vline.
  ULINE.
  FORMAT COLOR COL_HEADING INTENSIFIED OFF.
  WRITE: AT 01   sy-vline,
         AT tab1 'Flugnr.'(004).
  WRITE: AT tab2 'Flugdatum'(005),
         AT tab3 'Abflugort'(006),
         AT tab4 'Ankunftsort'(007),
         AT tab5 'Flugpreis in Hausw hrung'(008),
         AT sy-linsz sy-vline.
  ULINE.
  SET LEFT SCROLL-BOUNDARY COLUMN tab3.


END-OF-PAGE.
*Seitenfuss
  ULINE.
