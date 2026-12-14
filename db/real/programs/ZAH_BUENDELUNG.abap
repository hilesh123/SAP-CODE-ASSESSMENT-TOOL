REPORT  zah_buendelung.

PARAMETERS:
  pa_car TYPE sflight00-carrid DEFAULT 'LH',
  pa_con TYPE sflight00-connid DEFAULT '0400',
  pa_dat TYPE sflight00-fldate.

DATA: wa_sflight00 TYPE sflight00.

SELECT SINGLE *
  FROM sflight00
  INTO wa_sflight00
  WHERE carrid = pa_car AND
        connid = pa_con AND
        fldate = pa_dat.

ADD 1 TO wa_sflight00-seatsocc.

UPDATE sflight00 FROM wa_sflight00.
