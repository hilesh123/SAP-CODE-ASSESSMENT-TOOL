REPORT  ych_ag3_selektion_eingabepruef MESSAGE-ID ychmsg.
*       Selektionsbild, Eingabepr fung
*Hinweis=========================================================
* Die formalen Eingabepr fungen werden vom Laufzeitsystem
* durchgef hrt.
* Die Eingabehilfen werden im Dictionary erstellt und  ber die
* Struktur, die zur Definition der internen Tabelle gebraucht
* wird, an das Selektionsbild vererbt.
* Zus tzliche Anwenderpr fungen m ssen im Ereignisblock
* AT SELECTION-SCREEN programmiert werden.
*================================================================
*DB-Schnittstelle
DATA    itab  TYPE TABLE OF ychstruk_flugauswert.
DATA    aber  LIKE LINE OF itab.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE text-001.
PARAMETERS       flugges  LIKE  aber-carrid DEFAULT 'LH'.
SELECT-OPTIONS   flugnum  FOR   aber-connid.
SELECTION-SCREEN END OF   BLOCK 1.



*================================================================
AT SELECTION-SCREEN.
* Pr fung
  IF flugges = 'LH'.
    MESSAGE e000 WITH 'Fluggesellschaft' flugges
                      'bis auf weiteres nicht bearbeiten'.
  ENDIF.

  SELECT SINGLE *
         FROM sflight
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid =  flugges
           AND connid IN flugnum.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten gefunden'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
* Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM sflight
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid =  flugges
           AND connid IN flugnum.

* Ausgabe
  LOOP AT itab INTO aber.
    WRITE:/ aber-carrid, aber-connid, aber-fldate,
            aber-seatsmax, aber-seatsocc.
  ENDLOOP.
