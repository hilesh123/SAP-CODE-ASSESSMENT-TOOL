REPORT  zah_spfli.

DATA:
  wa_spfli TYPE spfli,
  text(80).

PARAMETERS:
  pa_car TYPE spfli-carrid,
  pa_con TYPE spfli-connid.

SELECT SINGLE *
  FROM spfli
  INTO wa_spfli
  WHERE carrid = pa_car AND
        connid = pa_con.
IF sy-subrc = 0.
  CONCATENATE wa_spfli-carrid wa_spfli-connid ':'
    INTO text.
  CONCATENATE text wa_spfli-cityfrom '->' wa_spfli-cityto
  INTO text SEPARATED BY space.

  MESSAGE text TYPE 'I'.
ELSE.
  MESSAGE 'no data found'(err) TYPE 'I' DISPLAY LIKE 'E'.
ENDIF.
