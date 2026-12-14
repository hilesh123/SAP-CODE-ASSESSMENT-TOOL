REPORT  ych_b03_00_datenobjekte MESSAGE-ID ychmsg.
*       Datenobjekte, c) Strukturen

*Lernbeispiele===================================================
INCLUDE ych_b03_34_strukturen_flach.
INCLUDE ych_b03_35_strukturen_tief.
INCLUDE ych_b03_36_strukturen_include.
INCLUDE ych_b03_37_move_bereiche.
INCLUDE ych_b03_38_move_zeichenketten.
INCLUDE ych_b03_39_move_inkompatibel.
INCLUDE ych_b03_40_move_corresponding.

*Demoaufrufe=====================================================
DATA    n     TYPE i.
DATA    p(30) TYPE c.

END-OF-SELECTION.
  n = 1. p = 'YCH_B03_34_STRUKTUREN_FLACH'.   WRITE:/ p. HIDE: n.
  n = 2. p = 'YCH_B03_35_STRUKTUREN_TIEF'.    WRITE:/ p. HIDE: n.
  n = 3. p = 'YCH_B03_36_STRUKTUREN_INCLUDE'. WRITE:/ p. HIDE: n.
  n = 4. p = 'YCH_B03_37_MOVE_BEREICHE'.      WRITE:/ p. HIDE: n.
  n = 5. p = 'YCH_B03_38_MOVE_ZEICHENKETTEN'. WRITE:/ p. HIDE: n.
  n = 6. p = 'YCH_B03_39_MOVE_INKOMPATIBEL'.  WRITE:/ p. HIDE: n.
  n = 7. p = 'YCH_B03_40_MOVE_CORRESPONDING'. WRITE:/ p. HIDE: n.

AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  PERFORM n OF ych_b03_34_strukturen_flach
               ych_b03_35_strukturen_tief
               ych_b03_36_strukturen_include
               ych_b03_37_move_bereiche
               ych_b03_38_move_zeichenketten
               ych_b03_39_move_inkompatibel
               ych_b03_40_move_corresponding.
