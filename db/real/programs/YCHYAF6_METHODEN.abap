REPORT  ych_ychyaf6_methoden MESSAGE-ID ychmsg.
*       Bausteintechnik, Methoden aufrufen
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itab    TYPE TABLE OF ychstruk_flugauswert.
DATA       aber    LIKE LINE OF itab.

*----------------------------------------------------------------
*GUI-Schnittstelle
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.

*----------------------------------------------------------------
*ABAP Objekts, Objekt-Definition
* --> Hier Objekt-Definition codieren <--


*VERARBEITUNGSANWEISUNGEN========================================
LOAD-OF-PROGRAM.
*ABAP Objects, Objekt-Initialisierung
* --> Hier Objekt-Initialisierung codieren <--

*----------------------------------------------------------------
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabeteil
  SELECT carrid connid fldate seatsmax seatsocc
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = flugges.

*Verarbeitungsteil
  LOOP AT itab INTO aber.

    PERFORM aufruf_methoden.

    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabeteil
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE: aber-carrid, aber-connid, aber-fldate,
           aber-seatsmax, aber-seatsocc,
           aber-prozent, aber-seatsfree.
  ENDLOOP.

*FORMROUTINEN====================================================
*ABAP Objects, Methoden-Aufrufe
FORM aufruf_methoden.
* --> Hier Methoden-Aufrufe codieren <--

ENDFORM.                    "aufruf_methoden
