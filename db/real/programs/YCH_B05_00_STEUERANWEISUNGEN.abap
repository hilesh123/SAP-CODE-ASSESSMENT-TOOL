REPORT  ych_b05_00_steueranweisungen MESSAGE-ID ychmsg.
*       Steueranweisungen

*Datendefinitionen===============================================
DATA    n     TYPE i.
DATA    p(30) TYPE c.


*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
  n = 1. p = 'YCH_B05_07_IF_CASE'.             WRITE:/ p. HIDE: n.
  n = 2. p = 'YCH_B05_12_ZEICHENKETTEN'.       WRITE:/ p. HIDE: n.
  n = 3. p = 'YCH_B05_14_SCHLEIFEN'.           WRITE:/ p. HIDE: n.
  n = 4. p = 'YCH_B05_19_LAUFZEITFEHLER'.      WRITE:/ p. HIDE: n.
  n = 5. p = 'YCH_B05_20_LAUFZEITFEHLER'.      WRITE:/ p. HIDE: n.

AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  PERFORM n OF ych_b05_07_if_case
               ych_b05_12_zeichenketten
               ych_b05_14_schleifen
               ych_b05_19_laufzeitfehler
               ych_b05_20_laufzeitfehler.

*FORM-Routinen===================================================
  INCLUDE ych_b05_07_if_case.
  INCLUDE ych_b05_12_zeichenketten.
  INCLUDE ych_b05_14_schleifen.
  INCLUDE ych_b05_19_laufzeitfehler.
  INCLUDE ych_b05_20_laufzeitfehler.
