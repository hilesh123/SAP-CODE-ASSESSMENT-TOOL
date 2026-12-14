REPORT zdebugpg.

PARAMETERS test.


DATA:  diff  TYPE p,
       date  LIKE sy-datum,
       wa    TYPE spfli,
       itab  TYPE TABLE OF spfli.


date = sy-datum.

date+6(2) = '01'.           " Erster Tag des Monats
date      =  date - 1.      " Letzter Tag des Vormonats

diff  =  sy-datum - date.   " Anzahl der Differenztage

WRITE: /  'DATE :' ,  9 date,
       /  'DIFF :' ,  7 diff,
       /  'TEST :' ,  9 test.
SKIP.


SELECT * FROM spfli INTO TABLE itab.

LOOP AT itab INTO wa.
  WRITE: / wa-carrid, wa-connid, wa-cityfrom, wa-cityto.
ENDLOOP.
