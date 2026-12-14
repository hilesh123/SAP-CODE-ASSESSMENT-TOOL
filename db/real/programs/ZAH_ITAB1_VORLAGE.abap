REPORT  zah_itab1_vorlage.
PARAMETERS:
  pa_car       TYPE sflight-carrid.
DATA:
  it_sflight   TYPE TABLE OF sflight,
  wa_sflight   TYPE sflight.

* Datenselektion (ehrlicher Kommentar: nicht sehr effektiv,
* aber korrekt.)
SELECT *
  FROM sflight
  INTO TABLE it_sflight.

* Verarbeitung der gelesenen Datens tze und Listausgabe
LOOP AT it_sflight
  INTO wa_sflight.
  WRITE: / sy-tabix,
           wa_sflight-carrid.
ENDLOOP.

SORT it_sflight BY connid DESCENDING.

WRITE: / 'Anzahl der passenden Fl ge zur Gesellschaft', pa_car,
         sy-subrc,
       / 'Anzahl der belegten Pl tze f r Fl ge dieser Gesellschaft',
         wa_sflight-seatsocc.

IF pa_car <> 'LH'.
  MESSAGE i001(zah_bc400).
ENDIF.
