REPORT  ych_dfy_selbild_loesung MESSAGE-ID ychmsg.
*       L sung SSC1, Selektionsbild
* bung===========================================================
* Analysieren Sie das nachfolgende Programm und erweitern Sie es
* bitte um Funktionen der Selektionsbildgestaltung:
* Die konkrete Aufgabenstellung entnehmen Sie bitte der  bung SSC1
* aus dem Schulungsordner ab Seite 5-16 ab Aufgabe 1-1-1.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA             it_flights     TYPE TABLE OF dv_flights.
DATA             wa_flights     LIKE LINE OF it_flights.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK a WITH FRAME
                                TITLE text-001.   "Flugverbindung
SELECT-OPTIONS   so_car   FOR   wa_flights-carrid.
SELECT-OPTIONS   so_con   FOR   wa_flights-connid.
SELECTION-SCREEN END OF   BLOCK a.

SELECTION-SCREEN BEGIN OF BLOCK b WITH FRAME
                                TITLE text-002.   "Flugtermin
SELECT-OPTIONS   so_fdt   FOR   wa_flights-fldate NO-EXTENSION.
SELECTION-SCREEN END OF   BLOCK b.

SELECTION-SCREEN BEGIN OF BLOCK c WITH FRAME
                                TITLE text-003.   "Besonderheiten
SELECTION-SCREEN BEGIN OF BLOCK c1 WITH FRAME.
PARAMETERS:      pa_all   RADIOBUTTON GROUP rbg1, "alle Fl ge
                 pa_nat   RADIOBUTTON GROUP rbg1, "nur nationale
                 pa_int   RADIOBUTTON GROUP rbg1  "nur internationale
                          DEFAULT 'X'.
SELECTION-SCREEN END OF   BLOCK c1.
PARAMETERS       pa_ctry  LIKE  wa_flights-countryfr.
SELECTION-SCREEN END OF   BLOCK c.


*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
INITIALIZATION.
  CLEAR so_car.
  so_car-sign   = 'I'.
  so_car-option = 'BT'.
  so_car-low    = 'AA'.
  so_car-high   = 'QF'.
  APPEND so_car.
  CLEAR so_car.
  so_car-sign   = 'E'.
  so_car-option = 'EQ'.
  so_car-low    = 'AZ'.
  APPEND so_car.

  CLEAR so_fdt.
  so_fdt-sign   = 'I'.
  so_fdt-option = 'BT'.
  so_fdt-low    = sy-datum.
  so_fdt-high   = sy-datum + 100.
  APPEND so_fdt.

*----------------------------------------------------------------
AT SELECTION-SCREEN ON BLOCK c.
* Pruefung
  IF pa_nat = 'X' AND pa_ctry IS INITIAL.
    MESSAGE e000 WITH 'Reiseland fehlt'.
  ENDIF.

*----------------------------------------------------------------
AT SELECTION-SCREEN.
* Eingabe
  CASE 'X'.
    WHEN pa_all.
      SELECT * FROM dv_flights INTO TABLE it_flights
        WHERE carrid IN so_car
          AND connid IN so_con
          AND fldate IN so_fdt.
    WHEN pa_nat.
      SELECT * FROM dv_flights INTO TABLE it_flights
        WHERE carrid    IN so_car
          AND connid    IN so_con
          AND fldate    IN so_fdt
          AND countryfr =  dv_flights~countryto
          AND countryfr =  pa_ctry.
    WHEN pa_int.
      SELECT * FROM dv_flights INTO TABLE it_flights
        WHERE carrid    IN so_car
          AND connid    IN so_con
          AND fldate    IN so_fdt
          AND countryfr NE dv_flights~countryto.
  ENDCASE.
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
