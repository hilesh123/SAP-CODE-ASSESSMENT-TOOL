REPORT  ych_b11_05_feldsymbole.
*       Feldsymbole
*================================================================
DATA          feld1 TYPE i VALUE 111.
DATA          feld2 TYPE i VALUE 222.
DATA          feld3 TYPE i VALUE 333.

FIELD-SYMBOLS <fs>  TYPE ANY.

*================================================================
BREAK-POINT.

ASSIGN feld1 TO <fs>.
PERFORM routine.
ASSIGN feld2 TO <fs>.   PERFORM routine.
ASSIGN feld3 TO <fs>.   PERFORM routine.
UNASSIGN <fs>.          PERFORM routine.

*================================================================
FORM routine.
  IF <fs> IS ASSIGNED.
    WRITE:/ <fs>.
  ELSE.
    WRITE:/ 'Feldsymbol nicht zugewiesen'.
  ENDIF.
ENDFORM.
