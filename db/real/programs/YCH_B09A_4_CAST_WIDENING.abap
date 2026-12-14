REPORT  ych_b09a_4_cast_widening.
*       Casting, Grundlagen: Widening Cast

DATA    wurzel  TYPE REF TO ychcl_b09a_a.   "Wurzelklasse

DATA    hilf    TYPE REF TO ychcl_b09a_d.   "Endklasse mit Zusatz

*----------------------------------------------------------------
START-OF-SELECTION.
  BREAK-POINT.

  CREATE OBJECT wurzel TYPE ychcl_b09a_d.
  CALL METHOD wurzel->zeigen.

*  CALL METHOD wurzel->zusatz.           "Zusatz nicht erreichbar

  hilf ?= wurzel.                        "Cast-Operator
  CALL METHOD hilf->zusatz.              "Zusatz erreichbar

  EXIT.
