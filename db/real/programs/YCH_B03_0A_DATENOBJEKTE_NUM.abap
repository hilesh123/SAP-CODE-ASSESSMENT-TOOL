REPORT  ych_b03_0a_datenobjekte MESSAGE-ID ychmsg.
*       Datenobjekte, a) Felder, numerisch

*Lernbeispiele===================================================
INCLUDE ych_b03_07_sichtbarkeit.
INCLUDE ych_b03_11_feldtypen.
INCLUDE ych_b03_12_initialwert.
INCLUDE ych_b03_13_dyn_laenge.
INCLUDE ych_b03_15_ganzzahlen.
INCLUDE ych_b03_16_festkommazahlen.
INCLUDE ych_b03_17_gleitkommazahlen.
INCLUDE ych_b03_20_ausdruecke.

*Demoaufrufe=====================================================
DATA    n     TYPE i.
DATA    p(30) TYPE c.

END-OF-SELECTION.
  n = 1. p = 'YCH_B03_07_SICHTBARKEIT'.       WRITE:/ p. HIDE: n.
  n = 2. p = 'YCH_B03_11_FELDTYPEN'.          WRITE:/ p. HIDE: n.
  n = 3. p = 'YCH_B03_12_INITIALWERT'.        WRITE:/ p. HIDE: n.
  n = 4. p = 'YCH_B03_13_DYN_LAENGE'.         WRITE:/ p. HIDE: n.
  n = 5. p = 'YCH_B03_15_GANZZAHLEN'.         WRITE:/ p. HIDE: n.
  n = 6. p = 'YCH_B03_16_FESTKOMMAZAHLEN'.    WRITE:/ p. HIDE: n.
  n = 7. p = 'YCH_B03_17_GLEITKOMMAZAHLEN'.   WRITE:/ p. HIDE: n.
  n = 8. p = 'YCH_B03_20_AUSDRUECKE'.         WRITE:/ p. HIDE: n.

AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  PERFORM n OF ych_b03_07_sichtbarkeit
               ych_b03_11_feldtypen
               ych_b03_12_initialwert
               ych_b03_13_dyn_laenge
               ych_b03_15_ganzzahlen
               ych_b03_16_festkommazahlen
               ych_b03_17_gleitkommazahlen
               ych_b03_20_ausdruecke.
