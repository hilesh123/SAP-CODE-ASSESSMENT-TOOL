REPORT  ych_ad3_meldung_nachricht MESSAGE-ID ychmsg.
*       Grundwortschatz, Meldungen mittels Nachricht
*Hinweis=========================================================
* Typ i: Information auf aktuellem Bild mit Halt
* Typ s: Erfolgsmeldung auf n chsten Bild
* Typ e: Fehlermeldung mit Korrekturzwang    (auf Selektionsbild)
* Typ w: Warnung mit Korrekturm glichkeit    (auf Selektionsbild)
* Typ a: Abbruch
* Typ x: Abbruch mit Kurzdump
* Variabler Text mit & & & &
*
* Dieses Lernbeispiel ben tigt die obigen Hinweistexte als
* Nachrichtentexte unter den Nachrichtennummern 001 bis 007
* in der Nachrichtentabelle ychmsg.
*
*Datendefinitionen===============================================
*GUI-Schnittstelle
PARAMETERS  feld(3)  TYPE c DEFAULT 'AAA'.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
  IF feld = 'AAA'.
    MESSAGE i001.                                "Information
*    MESSAGE s002.                                "Erfolgsmeldung
*    MESSAGE e003.                                "Fehlermeldung
*    MESSAGE w004.                                "Warnung
*    MESSAGE a005.                                "Abbruch
*    MESSAGE x006.                                "Dump
*    MESSAGE i007 WITH feld 'XXX' 'YYY' 'ZZZ'.    "variabler Text
  ENDIF.

START-OF-SELECTION.
  WRITE:/ 'Folgebild'.
  WRITE:/ 'Feld = ', feld.
