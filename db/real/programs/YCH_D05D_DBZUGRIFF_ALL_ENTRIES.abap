REPORT  ych_d05d_dbzugriff_all_entries.
*       Datenbeschaffung, mittels FOR ALL ENTRIES
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA  it_spfli   TYPE TABLE OF spfli.
DATA  it_sflight TYPE TABLE OF sflight.
DATA  wa_sflight LIKE LINE OF it_sflight.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
* Eingabe
  SELECT * FROM spfli INTO TABLE it_spfli
      WHERE carrid >= 'AA' AND carrid  <= 'FJ'
      ORDER BY PRIMARY KEY.

  SELECT * FROM sflight INTO TABLE it_sflight
    FOR ALL ENTRIES IN it_spfli
    WHERE carrid = it_spfli-carrid
      AND connid = it_spfli-connid
    ORDER BY PRIMARY KEY.

*Verarbeitung
  SORT it_sflight BY carrid connid fldate.

*Ausgabe
  LOOP AT it_sflight INTO wa_sflight.
    WRITE:/ wa_sflight-carrid, wa_sflight-connid, wa_sflight-fldate,
            wa_sflight-seatsmax, wa_sflight-seatsocc.
  ENDLOOP.
