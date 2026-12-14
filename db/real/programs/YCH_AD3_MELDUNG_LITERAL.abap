REPORT  ych_ad3_meldung_literal MESSAGE-ID ychmsg.
*       Grundwortschatz, Meldung mittels Literal
*Hinweis=========================================================
* Typ 'I': Information auf aktuellem Bild mit Halt
* Typ 'S': Erfolgsmeldung auf n chsten Bild
* Typ 'E': Fehlermeldung mit Korrekturzwang  (auf Selektionsbild)
* Typ 'W': Warnung mit Korrekturm glichkeit  (auf Selektionsbild)
* Typ 'A': Abbruch
* Typ 'X': Abbruch mit Kurzdump
*
*Datendefinitionen===============================================
*GUI-Schnittstelle
PARAMETERS  feld(3)  TYPE c DEFAULT 'AAA'.

*Verarbeitungsanweisungen========================================
AT SELECTION-SCREEN.
  IF feld = 'AAA'.
    MESSAGE 'Information auf aktuellem Bild mit Halt' TYPE 'I'.
*    MESSAGE 'Erfolgsmeldung auf n chsten Bild'        TYPE 'S'.
*    MESSAGE 'Fehlermeldung mit Korrekturzwang'        TYPE 'E'.
*    MESSAGE 'Warnung mit Korrekturm glichkeit'        TYPE 'W'.
*    MESSAGE 'Abbruch'                                 TYPE 'A'.
*    MESSAGE 'Abbruch mit Kurzdump'                    TYPE 'X'.
  ENDIF.

START-OF-SELECTION.
  WRITE:/ 'Folgebild'.
  WRITE:/ 'Feld = ', feld.
