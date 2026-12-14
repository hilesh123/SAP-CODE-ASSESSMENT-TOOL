REPORT  ych_b06_00_interne_tabellen MESSAGE-ID ychmsg
                                    LINE-SIZE 150.
*       Interne Tabellen

*Lernbeispiele===================================================
INCLUDE ych_b06_07_itab_arten.
INCLUDE ych_b06_10_itab_definition.
INCLUDE ych_b06_19_itab_eigenschaften.
INCLUDE ych_b06_21_pointer_grundlagen.
INCLUDE ych_b06_23_itab_einfueg_lesen.
INCLUDE ych_b06_27_itab_aendern.
INCLUDE ych_b06_29_itab_loeschen.
INCLUDE ych_b06_30_itab_lesen_gruppe.
INCLUDE ych_b06_38_itab_selektion.

*Demoaufruf======================================================
DATA    n     TYPE i.
DATA    p(30) TYPE c.

END-OF-SELECTION.
  n = 1. p = 'YCH_B06_07_ITAB_ARTEN'.         WRITE:/ p. HIDE: n.
  n = 2. p = 'YCH_B06_10_ITAB_DEFINITION'.    WRITE:/ p. HIDE: n.
  n = 3. p = 'YCH_B06_19_ITAB_EIGENSCHAFTEN'. WRITE:/ p. HIDE: n.
  n = 4. p = 'YCH_B06_21_POINTER'.            WRITE:/ p. HIDE: n.
  n = 5. p = 'YCH_B06_23_ITAB_EINFUEG_LESEN'. WRITE:/ p. HIDE: n.
  n = 6. p = 'YCH_B06_27_ITAB_AENDERN'.       WRITE:/ p. HIDE: n.
  n = 7. p = 'YCH_B06_29_ITAB_LOESCHEN'.      WRITE:/ p. HIDE: n.
  n = 8. p = 'YCH_B06_30_ITAB_LESEN_GRUPPE'.  WRITE:/ p. HIDE: n.
  n = 9. p = 'YCH_B06_38_ITAB_SELEKTION'.     WRITE:/ p. HIDE: n.

AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  PERFORM n OF ych_b06_07_itab_arten
               ych_b06_10_itab_definition
               ych_b06_19_itab_eigenschaften
               ych_b06_21_pointer_grundlagen
               ych_b06_23_itab_einfueg_lesen
               ych_b06_27_itab_aendern
               ych_b06_29_itab_loeschen
               ych_b06_30_itab_lesen_gruppe
               ych_b06_38_itab_selektion.
