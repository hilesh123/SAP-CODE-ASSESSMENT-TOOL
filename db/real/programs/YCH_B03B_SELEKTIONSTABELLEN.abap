REPORT  ych_b03b_selektionstabellen.
*Selektionstabellen (Folien: BA401= 3-33; TAW10-2= 3-33)

*Datendefinitionen
DATA             carrid   TYPE s_carr_id.

SELECTION-SCREEN BEGIN OF SCREEN 1001.
SELECT-OPTIONS   flugges  FOR  carrid.
SELECTION-SCREEN END OF   SCREEN 1001.

DATA             seltab   LIKE RANGE OF carrid
                          WITH HEADER LINE.

DATA             aber     TYPE scarr.

*Verarbeitungsanweisungen
START-OF-SELECTION.
  BREAK-POINT.

  CALL SELECTION-SCREEN 1001.

  MOVE flugges TO seltab.

  SELECT * FROM scarr INTO aber WHERE carrid IN seltab.
    WRITE:/ aber-carrid, aber-carrname.
  ENDSELECT.
