REPORT  zah_liste.
PARAMETERS:
  pa_car TYPE sflight-carrid DEFAULT 'AA'.
DATA:
  wa_sflight   TYPE sflight,
  it_sflight   TYPE sbc400_t_sflight.

*Datenselektion
SELECT *
  FROM sflight
  INTO TABLE it_sflight
  WHERE carrid = pa_car.

*Ausgabe
LOOP AT it_sflight
  INTO wa_sflight.
  WRITE: / wa_sflight-carrid,
           wa_sflight-connid,
           wa_sflight-fldate,
           wa_sflight-planetype,
           wa_sflight-price CURRENCY wa_sflight-currency,
           wa_sflight-currency,
           wa_sflight-seatsmax,
           wa_sflight-seatsocc.
ENDLOOP.
