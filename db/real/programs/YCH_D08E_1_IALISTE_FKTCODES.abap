REPORT  ych_d08e_1_ialiste_fktcodes MESSAGE-ID ychmsg
                                    NO STANDARD PAGE HEADING.
*       Interaktive Liste, Funktionscodes
*HINWEIS=========================================================
* Das Programm verwendet einen Status STATUS0.
*
* In dem Status sind alle Standard-Listfunktionen hineinkopiert
* worden (> Zus tze > Vorlage abgleichen > Liststatus
* > Weiter)
*
* Ausserdem sind in der Men leiste und in der Drucktastenleiste
* folgende Funktionscodes zus tzlich aufgenommen worden:
*
* FktCode: ORIG,   FktText: Sortierung zur cknehmen
* FktCode: SORT,   FktText: Sortieren aufsteigend
* FktCode: BREIT,  FktText: Anzeigen breit
* FktCode: SCHMAL, FktText: Anzeigen schmal
* FktCode: BOOK,   FktText: Anzeigen Buchungen

*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA       itsflight TYPE TABLE OF sflight.
DATA       wasflight LIKE LINE OF itsflight.

DATA       wasbook   TYPE sbook.

*GUI_Schnittstelle
PARAMETERS pacarrid  TYPE sflight-carrid DEFAULT 'LH'.
PARAMETERS paconnid  TYPE sflight-connid DEFAULT '0400'.

*VERARBEITUNGSANWEISUNGEN========================================
AT SELECTION-SCREEN.
  FREE itsflight.
  SELECT * FROM sflight INTO TABLE itsflight
    WHERE carrid = pacarrid AND connid = paconnid.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

*----------------------------------------------------------------
END-OF-SELECTION.
  PERFORM ausgeben_grundliste_schmal.

*----------------------------------------------------------------
AT USER-COMMAND.    "bei allen Fkt-Codes ausser PICK (= Doppelklick)
  CHECK sy-lsind = 1.
  CASE sy-ucomm.

    WHEN 'ORIG'.
      SORT itsflight.
      PERFORM ausgeben_grundliste_schmal.
      sy-lsind = 0.

    WHEN 'SORT'.
      SORT itsflight BY seatsocc carrid connid fldate.
      PERFORM ausgeben_grundliste_schmal.
      sy-lsind = 0.

    WHEN 'BREIT'.
      PERFORM ausgeben_grundliste_breit.
      sy-lsind = 0.

    WHEN 'SCHMAL'.
      PERFORM ausgeben_grundliste_schmal.
      sy-lsind = 0.

    WHEN 'BOOK'.
      PERFORM ausgeben_verzweigungsliste.
      sy-lsind = 1.

  ENDCASE.

*----------------------------------------------------------------
AT LINE-SELECTION.   "nur bei Funktionscode PICK (= Doppelklick)
  CHECK sy-lsind = 1.
  PERFORM ausgeben_verzweigungsliste.

*FORM-Routinen===================================================
FORM ausgeben_grundliste_schmal.
  PERFORM oberflaeche_grundliste.
  LOOP AT itsflight INTO wasflight.
    WRITE:/ wasflight-carrid, wasflight-connid, wasflight-fldate,
            wasflight-seatsocc.
    HIDE    wasflight.
  ENDLOOP.
  CLEAR wasflight.
ENDFORM.

*----------------------------------------------------------------
FORM ausgeben_grundliste_breit.
  PERFORM oberflaeche_grundliste.
  LOOP AT itsflight INTO wasflight.
    WRITE:/ wasflight-carrid, wasflight-connid, wasflight-fldate,
            wasflight-planetype,
            wasflight-seatsmax, wasflight-seatsocc,
            wasflight-currency,
            wasflight-price CURRENCY wasflight-currency,
            wasflight-paymentsum CURRENCY wasflight-currency.
    HIDE    wasflight.
  ENDLOOP.
  CLEAR wasflight.
ENDFORM.

*----------------------------------------------------------------
FORM oberflaeche_grundliste.
  SET TITLEBAR 'TITEL0' WITH 'Flugverbindungen'.
  SET PF-STATUS 'STATUS0'.
ENDFORM.

*----------------------------------------------------------------
FORM ausgeben_verzweigungsliste.
  PERFORM oberflaeche_verzweigungsliste.
  IF wasflight IS INITIAL. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
  SELECT * FROM sbook INTO wasbook
    WHERE carrid = wasflight-carrid
      AND connid = wasflight-connid
      AND fldate = wasflight-fldate.
    WRITE:/ wasbook-carrid, wasbook-connid, wasbook-fldate,
      wasbook-bookid, wasbook-customid, wasbook-order_date.
  ENDSELECT.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM oberflaeche_verzweigungsliste.
  SET TITLEBAR 'TITEL0' WITH 'Flugbuchungen'..
  SET PF-STATUS space.
ENDFORM.
