REPORT  ych_ag4_selektion_berechtigung MESSAGE-ID ychmsg.
*       Selektionsbild, Berechtigungspr fung
*=========================================================
*DB-Schnittstelle
DATA    itab  TYPE TABLE OF ychstruk_flugauswert.
DATA    aber  LIKE LINE OF itab.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE text-001.
PARAMETERS       flugges  LIKE  aber-carrid DEFAULT 'UA'.
SELECT-OPTIONS   flugnum  FOR   aber-connid.
SELECTION-SCREEN END OF   BLOCK 1.

SELECTION-SCREEN BEGIN OF BLOCK 2 WITH FRAME TITLE text-002.
SELECT-OPTIONS   flugdat  FOR   aber-fldate.
SELECTION-SCREEN END OF   BLOCK 2.

*=========================================================
AT SELECTION-SCREEN.
* Berechtigungspr fung

  AUTHORITY-CHECK OBJECT 'S_CARRID'
           ID 'CARRID' FIELD flugges
           ID 'ACTVT'  FIELD '03'.
* Aktivit t (des Programms): '01' = Anlegen
*                            '02' =  ndern
*                            '03' = Anzeigen
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Sie sind leider nicht berechtigt'.
  ENDIF.

* Eingabepr fung
  SELECT SINGLE *
         FROM sflight
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid =  flugges
           AND connid IN flugnum
           AND fldate IN flugdat.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.

*---------------------------------------------------------
START-OF-SELECTION.
* Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM sflight
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid =  flugges
           AND connid IN flugnum
           AND fldate IN flugdat.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    MODIFY itab FROM aber.
  ENDLOOP.

*---------------------------------------------------------
* Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsfree.
  ENDLOOP.
