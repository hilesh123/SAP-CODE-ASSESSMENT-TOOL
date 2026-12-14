REPORT  ych_b11_07_dyn_datentyp.
*       Dynamische Datentypen
*================================================================
DATA          feld  TYPE REF TO data.
FIELD-SYMBOLS <fs>  TYPE ANY.

*================================================================
CREATE DATA feld TYPE scarr-carrname..
ASSIGN feld->* TO <fs>.
MOVE 'Alpenair' TO <fs>.
PERFORM routine.

CREATE DATA feld TYPE ychde_prozent.
ASSIGN feld->* TO <fs>.
MOVE '123.45' TO <fs>.
PERFORM routine.

EXIT.

*----------------------------------------------------------------
FORM routine.
  IF <fs> IS ASSIGNED.
    WRITE:/ <fs>.
  ELSE.
    WRITE:/ 'Feldsymbol nicht zugewiesen'.
  ENDIF.
ENDFORM.
