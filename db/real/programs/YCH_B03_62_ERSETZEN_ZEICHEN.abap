REPORT  ych_b03_62_ersetzen_zeichen.
*       Zeichenkette, ersetzen Zeichen
*================================================================
DATA    feld(30) TYPE c VALUE '##12345#678#90#ABCDE#FGHIJK#'.

*================================================================
BREAK-POINT.

TRANSLATE feld USING '# '.
WRITE:/ feld.
