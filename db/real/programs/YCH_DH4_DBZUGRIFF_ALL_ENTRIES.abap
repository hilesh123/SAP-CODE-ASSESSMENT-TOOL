REPORT  ych_dh4_dbzugriff_all_entries.
*       Datenbeschaffung, mittels FOR ALL ENTRIES
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA  it_spfli   TYPE TABLE OF spfli.
DATA  it_sflight TYPE TABLE OF sflight.
DATA  wa_sflight LIKE LINE OF it_sflight.

*GUI-Schnittstelle
SELECT-OPTIONS pa_carr FOR wa_sflight-carrid DEFAULT 'LH'..

*Verarbeitungsanweisungen========================================
*Ereignisbl cke--------------------------------------------------
AT SELECTION-SCREEN.
* Eingabe
  SELECT * FROM spfli INTO TABLE it_spfli
      WHERE carrid IN pa_carr.

  SELECT * FROM sflight INTO TABLE it_sflight
    FOR ALL ENTRIES IN it_spfli
    WHERE carrid = it_spfli-carrid
      AND connid = it_spfli-connid.
*----------------------------------------------------------------
START-OF-SELECTION.
*Verarbeitung
  SORT it_sflight BY carrid connid fldate.

*----------------------------------------------------------------
END-OF-SELECTION.
*Ausgabe
  LOOP AT it_sflight INTO wa_sflight.
    WRITE:/ wa_sflight-carrid, wa_sflight-connid, wa_sflight-fldate,
            wa_sflight-seatsmax, wa_sflight-seatsocc.
  ENDLOOP.
