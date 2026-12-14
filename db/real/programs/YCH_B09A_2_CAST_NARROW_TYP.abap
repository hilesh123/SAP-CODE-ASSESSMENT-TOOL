REPORT  ych_b09a_2_cast_narrow_typ.
*       Casting, Grundlagen: Narrowing Cast mittels Typisierung

DATA    wurzel  TYPE REF TO ychcl_b09a_a.   "WurzelKlasse

*----------------------------------------------------------------
START-OF-SELECTION.
  BREAK-POINT.

  CREATE OBJECT wurzel TYPE ychcl_b09a_a.   "Wurzelklasse
  CALL METHOD wurzel->zeigen.

  CREATE OBJECT wurzel TYPE ychcl_b09a_c.   "Zwischenklasse
  CALL METHOD wurzel->zeigen.

  CREATE OBJECT wurzel TYPE ychcl_b09a_g.   "Endklasse ohne Zusatz
  CALL METHOD wurzel->zeigen.

  CREATE OBJECT wurzel TYPE ychcl_b09a_g.   "Endklasse mit Zusatz
  CALL METHOD wurzel->zeigen.
*  CALL METHOD wurzel->zusatz.               "Zusatz nicht erreichbar

  EXIT.
