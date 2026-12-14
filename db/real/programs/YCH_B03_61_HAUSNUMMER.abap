REPORT  ych_b03_61_hausnummer         .
*       Zeichenketten: Hausnr isolieren
*================================================================
DATA    adresse(30) TYPE c VALUE 'Bahnhofstr. 15 (Eingang West)'.
DATA    hilf(30)  TYPE c.
DATA    hausnr(5) TYPE c.
DATA    rest(30)  TYPE c.

*================================================================
BREAK-POINT.

IF adresse CA '1234567890'.
  MOVE adresse TO hilf.
  SHIFT hilf BY sy-fdpos PLACES.
  SPLIT hilf AT ' ' INTO hausnr rest.
  WRITE:/ adresse, hilf, hausnr, rest.
ENDIF.
