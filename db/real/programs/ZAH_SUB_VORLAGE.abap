REPORT  zah_sub.
PARAMETERS:
  pa_car1 TYPE sflight-carrid DEFAULT 'AA',
  pa_car2 TYPE sflight-carrid DEFAULT 'AZ'.
DATA:
  wa_sflight1   TYPE sflight,
  it_sflight1   TYPE sbc400_t_sflight,
  wa_sflight2   TYPE sflight,
  it_sflight2   TYPE sbc400_t_sflight.

* Datenbeschaffung
SELECT *
  FROM sflight
  INTO TABLE it_sflight1
  WHERE carrid = pa_car1.

SELECT *
  FROM sflight
  INTO TABLE it_sflight2
  WHERE carrid = pa_car2.

* Ausgabe
WRITE: 'Fl ge zur Gesellschaft', pa_car1.
LOOP AT it_sflight1
  INTO wa_sflight1.
  WRITE: / wa_sflight1-carrid,
           wa_sflight1-connid,
           wa_sflight1-fldate,
           wa_sflight1-planetype,
           wa_sflight1-seatsmax,
           wa_sflight1-seatsocc.
ENDLOOP.

ULINE.
SKIP.

WRITE: 'Fl ge zur Gesellschaft', pa_car2.
LOOP AT it_sflight2
  INTO wa_sflight2.
  WRITE: / wa_sflight2-carrid,
           wa_sflight2-connid,
           wa_sflight2-fldate,
           wa_sflight2-planetype,
           wa_sflight2-seatsmax,
           wa_sflight2-seatsocc.
ENDLOOP.
