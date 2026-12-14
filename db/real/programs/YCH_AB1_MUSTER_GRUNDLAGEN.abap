REPORT ych_ab1_muster_grundlagen.
*      Programmiermuster, Grundlagen
*Datendefinitionen-----------------------------------------------
*DB-Schnittstelle
DATA   itab TYPE TABLE OF scarr.
DATA   aber LIKE LINE OF itab.

*Verarbeitungsanweisungen----------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT *
         FROM scarr
         INTO TABLE itab.

*Ausgabe
  LOOP AT itab INTO aber.
    NEW-LINE.
    WRITE aber-carrid.
    WRITE aber-carrname.
    WRITE aber-currcode.
  ENDLOOP.
