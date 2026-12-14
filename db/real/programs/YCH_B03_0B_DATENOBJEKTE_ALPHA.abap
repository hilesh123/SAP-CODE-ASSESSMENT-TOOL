REPORT  ych_b03_0b_datenobjekte MESSAGE-ID ychmsg.
*       Datenobjekte, b) Felder, aphanumerisch

*Lernbeispiele===================================================
INCLUDE ych_b03_24_zeichenketten.
INCLUDE ych_b03_25_datumsfelder.
INCLUDE ych_b03_27_wertzuweisung.
INCLUDE ych_b03_28_typkonvertierung.
INCLUDE ych_b03_29_feldteile.
INCLUDE ych_b03_30_literale_konstanten.
INCLUDE ych_b03_32_textsymbole.

*Demoaufrufe=====================================================
DATA    n     TYPE i.
DATA    p(30) TYPE c.

END-OF-SELECTION.
  n = 1. p = 'YCH_B03_24_ZEICHENKETTEN'.       WRITE:/ p. HIDE: n.
  n = 2. p = 'YCH_B03_25_DATUMSFELDER'.        WRITE:/ p. HIDE: n.
  n = 3. p = 'YCH_B03_27_WERTZUWEISUNG'.       WRITE:/ p. HIDE: n.
  n = 4. p = 'YCH_B03_28_TYPKONVERTIERUNG'.    WRITE:/ p. HIDE: n.
  n = 5. p = 'YCH_B03_29_FELDTEILE'.           WRITE:/ p. HIDE: n.
  n = 6. p = 'YCH_B03_30_LITERALE_KONSTANTEN'. WRITE:/ p. HIDE: n.
  n = 7. p = 'YCH_B03_32_TEXTSYMBOLE'.         WRITE:/ p. HIDE: n.

AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  PERFORM n OF ych_b03_24_zeichenketten
               ych_b03_25_datumsfelder
               ych_b03_27_wertzuweisung
               ych_b03_28_typkonvertierung
               ych_b03_29_feldteile
               ych_b03_30_literale_konstanten
               ych_b03_32_textsymbole.
