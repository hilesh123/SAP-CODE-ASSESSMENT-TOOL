REPORT zclean_ok.

DATA: lv_vbeln TYPE vbak-vbeln,
      lv_netwr TYPE vbak-netwr.

START-OF-SELECTION.
  SELECT SINGLE vbeln netwr FROM vbak
    INTO (lv_vbeln, lv_netwr)
    WHERE vbeln = '0000000001'.
  WRITE: / lv_vbeln, lv_netwr.
