REPORT  zah_list_headings.

* In diesem Report gibt es sprachabh ngige Standardlisten berschriften
* und hierzu identische Quickinfos.

DATA:
  wa_spfli TYPE spfli,
  it_spfli LIKE TABLE OF wa_spfli.

PARAMETERS: pa_car TYPE spfli-carrid DEFAULT 'AA' VALUE CHECK.


START-OF-SELECTION.
  sy-tvar0 = 'Client'(000).
  sy-tvar1 = 'Flight'(001).
  sy-tvar2 = 'Departure'(002).
  sy-tvar3 = 'Arrival'(003).

* Die List berschriften sollten dann wie folgt gepflegt sein:
* &0..&1.......&2..................     &3..................
* (Die Ausgabel nge der sy-tvarX-Felder wird  ber Punkte definiert;
* Maximum: 20.)

  SELECT * FROM spfli
    INTO TABLE it_spfli
    WHERE carrid = pa_car.

  LOOP AT it_spfli
    INTO wa_spfli.
    WRITE: / wa_spfli-mandt     QUICKINFO 'hallo',
             wa_spfli-carrid    QUICKINFO sy-tvar1,
             wa_spfli-connid    QUICKINFO sy-tvar1,
             wa_spfli-countryfr QUICKINFO sy-tvar2,
             wa_spfli-cityfrom  QUICKINFO sy-tvar2,
             wa_spfli-cityto    QUICKINFO sy-tvar3,
             wa_spfli-fltype.
  ENDLOOP.
