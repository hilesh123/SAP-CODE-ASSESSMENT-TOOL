REPORT  ych_d06y_grupstuf_loesung_1 MESSAGE-ID ychmsg
                                    NO STANDARD PAGE HEADING
                                    LINE-SIZE 100.
*       L sung 1, Gruppenstufen mit itab

*Aufgabenstellung================================================
* Analysieren und testen Sie das vorliegende Programm.
* Erweitern Sie das Programm um Gruppensummen und einer sch neren
* Darstellung.
* Die konkrete Aufgabenstellung finden Sie im Kursordner in der
*  bung ab Seite 6-19 ab Aufgabe 1-2.

*Datendefinitionen===============================================
*DB-Schnittstelle
TYPES   BEGIN OF    struk.
TYPES     cityfrom  TYPE dv_flights-cityfrom.
TYPES     cityto    TYPE dv_flights-cityto.
TYPES     carrid    TYPE dv_flights-carrid.
TYPES     connid    TYPE dv_flights-connid.
TYPES     fldate    TYPE dv_flights-fldate.
TYPES     price     TYPE dv_flights-price.
TYPES     currency  TYPE dv_flights-currency.
TYPES     seatsmax  TYPE dv_flights-seatsmax.
TYPES     seatsocc  TYPE dv_flights-seatsocc.
TYPES     countryfr TYPE dv_flights-countryfr.
TYPES     countryto TYPE dv_flights-countryto.
TYPES   END OF    struk.

DATA    it_flights  TYPE TABLE OF struk.
DATA    wa_flights  LIKE LINE  OF it_flights.

*GUI-Schnittstelle
INCLUDE <list>.
SELECT-OPTIONS  so_from  FOR wa_flights-cityfrom.
SELECT-OPTIONS  so_to    FOR wa_flights-cityto.
SELECT-OPTIONS  so_car   FOR wa_flights-carrid.

*Tabulatoren  berschrift/Daten
CONSTANTS: ueb1  TYPE i VALUE 1,    "Ikone
           ueb2  TYPE i VALUE 7,    "carrid, connid
           ueb3  TYPE i VALUE 18,   "fldate
           ueb4  TYPE i VALUE 42,   "price, currency
           ueb5  TYPE i VALUE 59,   "seatsmax
           ueb6  TYPE i VALUE 71.   "seatsocc

CONSTANTS: pos1  TYPE i VALUE 1,    "Ikone
           pos2  TYPE i VALUE 7,    "carrid, connid
           pos3  TYPE i VALUE 18,   "fldate
           pos4  TYPE i VALUE 28,   "price, currency
           pos5  TYPE i VALUE 54,   "seatsmax
           pos6  TYPE i VALUE 66.   "seatsocc

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM dv_flights
    INTO CORRESPONDING FIELDS OF wa_flights
    WHERE carrid   IN so_car
      AND cityfrom IN so_from
      AND cityto   IN so_to.
  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Keine Daten gefunden'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM dv_flights
    INTO CORRESPONDING FIELDS OF TABLE it_flights
    WHERE carrid   IN so_car
      AND cityfrom IN so_from
      AND cityto   IN so_to.

*Verarbeitung
  SORT it_flights.

* Ausgabe
  LOOP AT it_flights INTO wa_flights.
    AT NEW cityfrom.
      NEW-PAGE.
    ENDAT.

    AT NEW cityto.
      NEW-LINE.
      FORMAT COLOR COL_GROUP.
      WRITE: AT pos1     sy-vline,
                         wa_flights-cityfrom,
             AT sy-linsz sy-vline.
      NEW-LINE.
      FORMAT COLOR COL_GROUP INTENSIFIED OFF.
      WRITE: AT pos1     sy-vline,
                         wa_flights-cityto,
             AT sy-linsz sy-vline.
    ENDAT.

    NEW-LINE.
    WRITE: AT pos1 sy-vline.
    IF wa_flights-countryfr NE wa_flights-countryto.
      WRITE:       icon_bw_gis AS ICON.
    ENDIF.
    FORMAT COLOR COL_KEY.
    WRITE: AT pos2 wa_flights-carrid NO-GAP,
                   wa_flights-connid.
    FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
    WRITE: AT pos3 wa_flights-fldate,
           AT pos4 wa_flights-price CURRENCY wa_flights-currency,
                   wa_flights-currency,
           AT pos5 wa_flights-seatsmax,
           AT pos6 wa_flights-seatsocc,
           AT sy-linsz sy-vline.

    AT END OF connid.
      SUM.
      NEW-LINE.
      FORMAT COLOR COL_TOTAL INTENSIFIED OFF.
      WRITE: AT pos1 sy-vline,
             AT pos2 'Summe',
             AT pos5 wa_flights-seatsmax,
             AT pos6 wa_flights-seatsocc,
             AT sy-linsz sy-vline.
    ENDAT.

    AT END OF cityfrom.
      ULINE.
    ENDAT.

    AT LAST.
      ULINE.
    ENDAT.
  ENDLOOP.

*----------------------------------------------------------------
TOP-OF-PAGE.
*  berschriften
  FORMAT COLOR COL_HEADING.
  SET TITLEBAR 'TITEL' WITH 'Flugdaten'(001).
  ULINE.
  WRITE: AT ueb1     sy-vline,
                     'Abflugort'(002),
         AT sy-linsz sy-vline.
  NEW-LINE.
  WRITE: AT ueb1     sy-vline,
                     'Ankunftsort'(003),
         AT sy-linsz sy-vline.
  NEW-LINE.
  WRITE: AT ueb1     sy-vline,
         AT ueb2     'Flug'(004),
         AT ueb3     'Datum'(005),
         AT ueb4     'Preis'(006),
         AT ueb5     'Max.'(007),
         AT ueb6     'Bel,'(008),
         AT sy-linsz sy-vline.
  ULINE.
