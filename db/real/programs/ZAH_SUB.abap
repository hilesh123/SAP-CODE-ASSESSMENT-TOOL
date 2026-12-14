REPORT  zah_sub.

TYPES: ty_decimal2 TYPE p DECIMALS 2.

DATA:
  prozent1 TYPE ty_decimal2,
  prozent2 TYPE ty_decimal2.


* Selektionsbild
PARAMETERS:
  pa_teil1 TYPE i,
  pa_ganz1 TYPE i OBLIGATORY.
SELECTION-SCREEN SKIP 2.
PARAMETERS:
  pa_teil2 TYPE i,
  pa_ganz2 TYPE i OBLIGATORY.

START-OF-SELECTION.
