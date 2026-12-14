REPORT     ych_aj1_liste MESSAGE-ID ychmsg.
*          Liste
*===============================================Datendefinitionen
*DB-Schnittstelle
DATA       aber     TYPE spfli.

*GUI-Schnittstelle
PARAMETERS flugges  TYPE ychstruk_flugauswert-carrid DEFAULT 'LH'.
PARAMETERS flugnum  TYPE ychstruk_flugauswert-connid DEFAULT 400.

*==================================================Ereignisbl cke
AT SELECTION-SCREEN..
  SELECT SINGLE * FROM spfli INTO aber
    WHERE carrid = flugges AND connid = flugnum.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

START-OF-SELECTION.
  NEW-LINE. WRITE: AT 01 'Fluggesellschaft', AT 21 aber-carrid.
  NEW-LINE. WRITE: AT 01 'Flugnummer',       AT 21 aber-connid.
  NEW-LINE. WRITE: AT 01 'Abflugstadt',      AT 21 aber-cityfrom.
  NEW-LINE. WRITE: AT 01 'Ankunftsstadt',    AT 21 aber-cityto.
  NEW-LINE. WRITE: AT 01 'Flugzeit',         AT 21 aber-fltime.
