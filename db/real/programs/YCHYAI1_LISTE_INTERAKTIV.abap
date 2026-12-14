REPORT  ych_ai1_liste_interaktiv MESSAGE-ID ychmsg.
*       Liste, interaktiv (Kern + Zusatz)
*================================================================
*DB-Schnittstelle
DATA:  itab0  TYPE TABLE OF scarr,
       aber0  LIKE LINE OF itab0.

DATA:  itab1  TYPE TABLE OF spfli,
       aber1  LIKE LINE OF itab1.

DATA:  itab2  TYPE TABLE OF sflight,
       aber2  LIKE LINE OF itab2.

*Verarbeitungsanweisungen========================================
START-OF-SELECTION.
*Eingabe
  SELECT * FROM scarr   INTO TABLE itab0.
  SELECT * FROM spfli   INTO TABLE itab1.
  SELECT * FROM sflight INTO TABLE itab2.

*Ausgabe Stufe 0
  LOOP AT itab0 INTO aber0.
    WRITE:/ aber0-carrid, aber0-carrname.
  ENDLOOP.

*---------------------------------------------------------------
*Ausgabe Stufe 1 und 2
