REPORT  zah_sflight00_parallel.

DATA:
  wa_sflight00 TYPE sflight00.

* Lesen
SELECT SINGLE *
  FROM sflight00
  INTO wa_sflight00
  WHERE carrid = 'LH' AND
        connid = '0400' AND
        fldate = '20040128'.

** Schreiben
*UPDATE sflight00 FROM wa_sflight00.

WRITE: / wa_sflight00-carrid,
         wa_sflight00-connid,
         wa_sflight00-fldate,
         wa_sflight00-seatsmax,
         wa_sflight00-seatsocc.
