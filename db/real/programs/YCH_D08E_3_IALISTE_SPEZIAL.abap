REPORT  ych_d08e_3_ialiste_spezial MESSAGE-ID ychmsg
                                   NO STANDARD PAGE HEADING.
*       Interaktive Liste, Mehrzeilenselektion + Sortierung
*HINWEIS=========================================================
* Das Programm verwendet die beiden Status STATUS0 und STATUS1.
*
* In beiden Status wurden zuerst alle Standard-Listfunktionen
* hineinkopiert (> Zus tze > Vorlage abgleichen > Liststatus
* > Weiter)
*
* Dann wurden beide Status um zus tzliche Funktionen erweitert:
*
* STATUS0:
* FktCode: SELECT    FktText: Markieren alle
* FktCode: DESELECT  FktText: Alle Mark. l schen
*
* STATUS1:
* FktCode: SRTU      FktText: Sortieren aufsteigend
* FktCode: SRTD      FktText: Sortieren absteigend

*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA    itscarr      TYPE TABLE OF scarr.
DATA    wascarr      LIKE LINE OF itscarr.

DATA    itspfli      TYPE TABLE OF spfli.
DATA    waspfli      LIKE LINE OF itspfli.

*Arbeitsfelder
DATA    mark(1)      TYPE c.
DATA    feldname(30) TYPE c.

*VERARBEITUNGSANWEISUNGEN========================================
*Grundliste
START-OF-SELECTION.
  SET TITLEBAR 'TITEL' WITH 'Fluggesellschaften'.
  SET PF-STATUS 'STATUS0'.
  PERFORM lesen_scarr.
  PERFORM ausgeben_scarr.

*----------------------------------------------------------------
*Verzweigungsliste
AT LINE-SELECTION.
  CHECK sy-lsind = 1.
  SET TITLEBAR 'TITEL' WITH 'Flugverbindungen'..
  SET PF-STATUS 'STATUS1'.
  PERFORM lesen_spfli_mehrfachselektion.
  PERFORM ausgeben_spfli.

*----------------------------------------------------------------
*Funktionsaufrufe
AT USER-COMMAND.
  CASE sy-lsind.
    WHEN 1.                 "Funktionsaufruf von Grundliste
      CASE sy-ucomm.
        WHEN 'SELECT'.
          PERFORM alle_markieren.

        WHEN 'DESELECT'.
          PERFORM alle_markierungen_loeschen.
      ENDCASE.
      sy-lsind = 0.         "zur ck zur Grundliste

    WHEN 2.                 "Funktionsaufruf von Verzweigungsliste
      CASE sy-ucomm.
        WHEN 'SRTU'.
          PERFORM sortieren_aufsteigend..
          PERFORM ausgeben_spfli.

        WHEN 'SRTD'.
          PERFORM sortieren_absteigend.
          PERFORM ausgeben_spfli.
      ENDCASE.
      sy-lsind = 1.         "zur ck zur Verzweigungsliste
  ENDCASE.

*FORM-ROUTINEN===================================================
FORM lesen_scarr.
  SELECT * FROM scarr INTO TABLE itscarr.
ENDFORM.

*----------------------------------------------------------------
FORM ausgeben_scarr.
  LOOP AT itscarr INTO wascarr.
    WRITE:/ mark AS CHECKBOX,
            wascarr-carrid, wascarr-carrname.
    HIDE:   wascarr.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM lesen_spfli_mehrfachselektion.
  FREE itspfli.
  DO.
    CLEAR mark.
    READ LINE sy-index FIELD VALUE mark.
    IF sy-subrc NE 0. EXIT. ENDIF.
    CHECK mark = 'X'..
    SELECT * FROM spfli APPENDING TABLE itspfli
      WHERE carrid = wascarr-carrid.
  ENDDO.
  IF itspfli IS INITIAL. MESSAGE e000 WITH 'keine Daten'. ENDIF.
ENDFORM.

*----------------------------------------------------------------
FORM ausgeben_spfli.
  LOOP AT itspfli INTO waspfli.
    WRITE:/ waspfli-carrid, waspfli-connid,
            waspfli-cityfrom, waspfli-cityto.
  ENDLOOP.
ENDFORM.

*----------------------------------------------------------------
FORM alle_markieren.
  DO.
    READ LINE sy-index FIELD VALUE mark.
    IF sy-subrc NE 0. EXIT. ENDIF.
    MODIFY CURRENT LINE FIELD VALUE mark FROM 'X'.
  ENDDO.
ENDFORM.

*----------------------------------------------------------------
FORM alle_markierungen_loeschen.
  DO.
    READ LINE sy-index FIELD VALUE mark.
    IF sy-subrc NE 0. EXIT. ENDIF.
    MODIFY CURRENT LINE FIELD VALUE mark FROM ' '.
  ENDDO.
ENDFORM.

*----------------------------------------------------------------
FORM sortieren_aufsteigend.
  GET CURSOR FIELD feldname.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
  SHIFT feldname UP TO '-'. SHIFT feldname.
  SORT itspfli BY (feldname) ASCENDING carrid connid.
ENDFORM.

*----------------------------------------------------------------
FORM sortieren_absteigend.
  GET CURSOR FIELD feldname.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Cursor falsch'. ENDIF.
  SHIFT feldname UP TO '-'. SHIFT feldname.
  SORT itspfli BY (feldname) DESCENDING carrid connid.
ENDFORM.
