REPORT  ych_b09a_1_casting_grundlagen.
*       Casting, Grundlagen: Standard

DATA    fall_1  TYPE REF TO ychcl_b09a_a.   "Wurzelklasse
DATA    fall_2  TYPE REF TO ychcl_b09a_c.   "Zwischenklasse
DATA    fall_3  TYPE REF TO ychcl_b09a_g.   "Endklasse ohne Zusatz
DATA    fall_4  TYPE REF TO ychcl_b09a_d.   "Endklasse mit Zusatz

*----------------------------------------------------------------
START-OF-SELECTION.
  BREAK-POINT.

  CREATE OBJECT fall_1.
  CREATE OBJECT fall_2.
  CREATE OBJECT fall_3.
  CREATE OBJECT fall_4.


  CALL METHOD fall_1->zeigen.

  CALL METHOD fall_2->zeigen.

  CALL METHOD fall_3->zeigen.

  CALL METHOD fall_4->zeigen.
  CALL METHOD fall_4->zusatz.               "Zusatz erreichbar


  EXIT.
