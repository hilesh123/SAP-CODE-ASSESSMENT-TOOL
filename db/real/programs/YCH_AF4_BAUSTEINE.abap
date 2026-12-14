REPORT  ych_af4_bausteine MESSAGE-ID ychmsg.
*       Bausteintechnik, Funktionsbausteine aufrufen
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE  OF itab.

*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.

*VERARBEITUNGSANWEISUNGEN========================================
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges.

*Verarbeitung
  LOOP AT itab INTO aber.

    PERFORM aufruf_funktionsbausteine.

    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabe
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: aber-carrid, aber-connid, aber-fldate, aber-prozent,
           aber-seatsmax, aber-seatsocc, aber-seatsfree.
  ENDLOOP.

*FORMROUTINEN====================================================
FORM aufruf_funktionsbausteine.

*Funktionsbausteinaufrufe (CALL FUNCTION)  ber Drucktaste "Muster"
*generieren lassen!

  CALL FUNCTION 'Y_CH_AF3_EINGEBEN_DATEN'
       EXPORTING
            xkapazitaet     = aber-seatsmax
            xbelegung       = aber-seatsocc
       EXCEPTIONS
            kapazitaet_null = 1
            ueberbelegung   = 2
            OTHERS          = 3.
  CASE sy-subrc.
    WHEN 1. MESSAGE a000 WITH 'Kapazit t ist Null'.
    WHEN 2. MESSAGE a000 WITH 'Belegung gr sser Kapazit t'.
    WHEN 3. MESSAGE a000 WITH 'Systemfehler'.
  ENDCASE.
  ....

  CALL FUNCTION 'Y_CH_AF3_RECHNEN_FREIE'
       IMPORTING
            xfreie = aber-seatsfree.
  ....

  CALL FUNCTION 'Y_CH_AF3_RECHNEN_AUSLASTUNG'
       IMPORTING
            xprozent = aber-prozent.
ENDFORM.
