REPORT zsd_price_upd.

PARAMETERS p_knumh TYPE konp-knumh.
PARAMETERS p_price TYPE konp-kbetr.

START-OF-SELECTION.
  UPDATE konp SET kbetr = p_price WHERE knumh = p_knumh.
  COMMIT WORK.
