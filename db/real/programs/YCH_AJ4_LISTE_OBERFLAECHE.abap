REPORT     ych_aj4_liste_oberflaeche MESSAGE-ID ychmsg.
*          Liste mit eigene Oberfl che
*=========================================================Hinweis
* Um eine eigene Oberfl che f r eine Liste zu erzeugen:
* > Befehl SET PF-STATUS 'NAME'
* > Doppelklick auf den Namen des Status
* > Popup "Soll das Objekt angelegt werden?"
* > Ja
* > Popup "Status anlegen"
* > Status=Name, Kurztext=Name, Statustyp=Dialogstatus
* > Weiter
* > Bild "Status...pflegen"
* > Zus tze > Vorlage abgleichen
* > Popup "Vorlage abgleichen"
* > Radiobutton "Liststatus" ein
* > Weiter = alle Standard-Listfunktionen werden  bernommen
* Der Status kann um eigene Funktionen erweitert werden
* Beim Aufruf einer eigenen Funktion wird der Ereignisblock
* AT SELECTION-SCREEN aufgesprungen.
* Dort muss im Systemfeld SY-UCOMM der Funktionscode abgefragt
* und die entsprechende Verarbeitung programmiert werden.

*===============================================Datendefinitionen
*DB-Schnittstelle
DATA       aber     TYPE spfli.

*GUI-Schnittstelle
PARAMETERS flugges  TYPE ychstruk_flugauswert-carrid DEFAULT 'LH'.
PARAMETERS flugnum  TYPE ychstruk_flugauswert-connid DEFAULT 400.

*==================================================Ereignisbl cke
AT SELECTION-SCREEN..
  SELECT SINGLE * FROM spfli INTO aber
    WHERE carrid = flugges AND connid = flugnum.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

START-OF-SELECTION.
  SET TITLEBAR  'TITEL1'.
  SET PF-STATUS 'STATUS1'.
  NEW-LINE. WRITE: AT 01 'Fluggesellschaft', AT 21 aber-carrid.
  NEW-LINE. WRITE: AT 01 'Flugnummer',       AT 21 aber-connid.
  NEW-LINE. WRITE: AT 01 'Abflugstadt',      AT 21 aber-cityfrom.
  NEW-LINE. WRITE: AT 01 'Ankunftsstadt',    AT 21 aber-cityto.
  NEW-LINE. WRITE: AT 01 'Flugzeit',         AT 21 aber-fltime.

AT USER-COMMAND.
  CASE sy-ucomm.
    WHEN 'DIALOG'.
      SET PARAMETER ID 'CAR' FIELD aber-carrid.
      SET PARAMETER ID 'CON' FIELD aber-connid.
      CALL TRANSACTION 'YCH_AJ3'.

    WHEN 'LISTE'.
      SUBMIT ych_ah2_liste_aufbereitung
        WITH flugges = aber-carrid
        WITH flugnum = aber-connid
        AND RETURN.
  ENDCASE.
