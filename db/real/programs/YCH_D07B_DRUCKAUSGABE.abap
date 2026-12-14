REPORT  ych_d07b_druckausgabe MESSAGE-ID ychmsg
                              LINE-SIZE 100
                              NO STANDARD PAGE HEADING.
*       Programmgesteuertes Drucken von Listen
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
TYPES   END OF      struk.

DATA    it_flights  TYPE TABLE OF struk.
DATA    wa_flights  LIKE LINE  OF it_flights.

*GUI-Schnittstelle
INCLUDE <list>.
SELECT-OPTIONS   so_from  FOR wa_flights-cityfrom.
SELECT-OPTIONS   so_to    FOR wa_flights-cityto.
SELECT-OPTIONS   so_car   FOR wa_flights-carrid DEFAULT 'AZ'.
SELECTION-SCREEN SKIP     1.
PARAMETERS       pb_druck AS CHECKBOX.

*Arbeitsfelder
CONSTANTS: ueb1  TYPE i VALUE 1,
           ueb2  TYPE i VALUE 7,
           ueb3  TYPE i VALUE 18,
           ueb4  TYPE i VALUE 42,
           ueb5  TYPE i VALUE 59,
           ueb6  TYPE i VALUE 71.
CONSTANTS: pos1  TYPE i VALUE 1,
           pos2  TYPE i VALUE 7,
           pos3  TYPE i VALUE 18,
           pos4  TYPE i VALUE 28,
           pos5  TYPE i VALUE 54,
           pos6  TYPE i VALUE 66.

DATA:      sum_seatsmax LIKE wa_flights-seatsmax,
           sum_seatsocc LIKE wa_flights-seatsocc.

*Druckschnittstelle
DATA:      druckparameter TYPE pri_params,
           gut(1)         TYPE c.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT * FROM dv_flights
    INTO CORRESPONDING FIELDS OF TABLE it_flights
    WHERE cityfrom IN so_from AND cityto IN so_to
      AND carrid IN so_car.
  IF sy-subrc NE 0.
    MESSAGE i000 WITH 'Keine Daten gefunden'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT * FROM dv_flights
    INTO CORRESPONDING FIELDS OF TABLE it_flights
    WHERE cityfrom IN so_from AND cityto IN so_to
      AND carrid IN so_car.

*Verarbeitung
  SORT it_flights.

*Ausgabe
  IF pb_druck = 'X'. PERFORM druckausgabe_einschalten. ENDIF.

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
    ADD wa_flights-seatsmax TO sum_seatsmax.
    ADD wa_flights-seatsocc TO sum_seatsocc.

    AT END OF connid.
      NEW-LINE.
      FORMAT COLOR COL_TOTAL INTENSIFIED OFF.
      WRITE: AT pos1     sy-vline,
             AT pos2     'Summe',
             AT pos5     sum_seatsmax,
             AT pos6     sum_seatsocc,
             AT sy-linsz sy-vline.
      ULINE.
      sum_seatsmax = 0.
      sum_seatsocc = 0.
    ENDAT.
  ENDLOOP.

  IF pb_druck = 'X'. PERFORM druckausgabe_ausschalten. ENDIF.

*----------------------------------------------------------------
TOP-OF-PAGE.
*  berschriften
  FORMAT COLOR COL_HEADING.
  ULINE.
  WRITE: AT ueb1     sy-vline,
                     'Flugdaten',
         AT sy-linsz sy-vline.
  ULINE.
  WRITE: AT ueb1     sy-vline,
                     'Abflugort',
         AT sy-linsz sy-vline.
  NEW-LINE.
  WRITE: AT ueb1     sy-vline,
                     'Ankunftsort',
         AT sy-linsz sy-vline.
  NEW-LINE.
  WRITE: AT ueb1     sy-vline,
         AT ueb2     'Flug',
         AT ueb3     'Datum',
         AT ueb4     'Preis',
         AT ueb5     'Max.',
         AT ueb6     'Bel,',
         AT sy-linsz sy-vline.
  ULINE.

*FORM-Routinen===================================================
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
            no_dialog              = 'X'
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
  IF gut = 'X' AND sy-subrc = 0.
    NEW-PAGE PRINT ON PARAMETERS druckparameter NO DIALOG.
  ENDIF.
ENDFORM.
*----------------------------------------------------------------
FORM druckausgabe_ausschalten.
  IF gut = 'X'.
    NEW-PAGE PRINT OFF.
  ENDIF.
ENDFORM.
