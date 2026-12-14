REPORT  zah_itab2_lsg.
PARAMETERS:
  pa_car        TYPE sflight-carrid.
DATA:
  it_sflight    TYPE TABLE OF sflight,
  wa_sflight    TYPE sflight,
  gesamt_belegt TYPE sflight-seatsocc.


IF pa_car EQ 'LH'.
  MESSAGE i001(zah_bc400) WITH pa_car. " Fehlermeldung
ELSE.

  SELECT *
    FROM sflight
    INTO TABLE it_sflight
    WHERE carrid = pa_car.

* Verarbeitung der gelesenen Datens tze und Listausgabe
* Die Sortierung der itab muss vor ihrer Ausgabe erfolgen.
  SORT it_sflight BY connid DESCENDING.

  LOOP AT it_sflight
    INTO wa_sflight.

    gesamt_belegt = gesamt_belegt + wa_sflight-seatsocc.

    WRITE: / sy-tabix,
             wa_sflight-carrid,
             wa_sflight-connid,
             wa_sflight-fldate,
             wa_sflight-seatsocc.
  ENDLOOP.

  WRITE: /, / 'Anzahl der passenden Fl ge zur Gesellschaft', pa_car,
           sy-dbcnt,
         / 'Anzahl der belegten Pl tze f r Fl ge dieser Gesellschaft',
           gesamt_belegt.
ENDIF.
