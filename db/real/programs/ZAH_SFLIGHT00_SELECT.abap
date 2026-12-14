REPORT  zah_sflight00_select.
TABLES: sflight00.
PARAMETERS: pa_car TYPE sflight00-carrid.
SELECT-OPTIONS: so_con FOR sflight00-connid.

START-OF-SELECTION.
  SELECT *
    FROM sflight00
    WHERE carrid = pa_car AND
          connid IN so_con.
    WRITE: / sflight00-carrid,
             sflight00-connid,
             sflight00-fldate,
             sflight00-planetype,
             sflight00-seatsmax,
             sflight00-seatsocc,
             sflight00-paymentsum CURRENCY sflight00-currency,
             sflight00-currency.
  ENDSELECT.
