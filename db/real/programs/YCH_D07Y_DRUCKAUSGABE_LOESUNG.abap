REPORT  YCH_D07Y_DRUCKAUSGABE_LOESUNG MESSAGE-ID ychmsg
                                      NO STANDARD PAGE HEADING
                                      LINE-SIZE 100.
*       L sung: Programmgesteuerte Druckausgabe
* bung===========================================================
* Analysieren Sie das nachfolgende Programm und erweitern Sie es
* bitte um Funktionen der Druckausgabe
* Die konkrete Aufgabenstellung entnehmen Sie bitte der  bung
* aus dem Schulungsordner ab Seite 7-19 ab Aufgabe 1-1-1
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA    it_flights  TYPE TABLE OF dv_flights.
DATA    wa_flights  LIKE LINE OF it_flights..

*GUI-Schnittstelle
INCLUDE <list>.
PARAMETERS       cb_druck AS CHECKBOX.

*Tabulatoren f r Spalteneinteilung
CONSTANTS: tab1 TYPE i VALUE '07',       "carrid, connid
           tab2 TYPE i VALUE '17',       "fldate
           tab3 TYPE i VALUE '29',       "cityfrom
           tab4 TYPE i VALUE '49',       "cityto
           tab5 TYPE i VALUE '69'.       "price, currency

*Druckschnittstelle
DATA:      druckparameter TYPE pri_params,
           gut(1)         TYPE c.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
* Eingabe
  SELECT * FROM dv_flights INTO TABLE it_flights
    WHERE carrid = 'LH'.

* Verarbeitung
  SORT it_flights BY carrid connid fldate.

* Ausgabe
  IF cb_druck = 'X'. PERFORM druckausgabe_einschalten. ENDIF.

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

  IF cb_druck = 'X'. PERFORM druckausgabe_ausschalten. ENDIF.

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

*----------------------------------------------------------------
FORM druckausgabe_einschalten.
  CALL FUNCTION 'GET_PRINT_PARAMETERS'
       EXPORTING
            copies                 = 1
            destination            = 'ZH1Z'
            immediately            = 'X'
            expiration             = 1
            line_count             = 40
            line_size              = 100
            list_text              = text-001
            no_dialog              = ' '
            release                = 'X'
            report                 = 'EXAMPLE'
            user                   = sy-uname
       IMPORTING
            out_parameters         = druckparameter
            valid                  = gut
       EXCEPTIONS
            archive_info_not_found = 1
            invalid_print_params   = 2
            invalid_archive_params = 3
            OTHERS                 = 4.
  IF gut = 'X'.
    NEW-PAGE PRINT ON PARAMETERS druckparameter.   " NO DIALOG.
  ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM druckausgabe_ausschalten.
  IF gut = 'X'.
    NEW-PAGE PRINT OFF.
  ENDIF.
ENDFORM.
