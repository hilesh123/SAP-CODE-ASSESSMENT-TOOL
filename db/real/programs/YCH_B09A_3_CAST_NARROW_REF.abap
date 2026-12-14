REPORT  ych_b09a_3_cast_narrow_ref.
*       Casting, Grundlagen: Narrowing Cast mittels Referenzierung

DATA    wurzel  TYPE REF TO ychcl_b09a_a.   "Wurzelklasse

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


  wurzel = fall_1.                     "Wurzelklasse
  CALL METHOD wurzel->zeigen.

  wurzel = fall_2.                     "Zwischenklasse
  CALL METHOD wurzel->zeigen.

  wurzel = fall_3.                     "Endklasse ohne Zusatz
  CALL METHOD wurzel->zeigen.

  wurzel = fall_4.                     "Endklasse mit Zusatz
  CALL METHOD wurzel->zeigen.
*  CALL METHOD wurzel->zusatz.          "Zusatz nicht erreichbar


  EXIT.
