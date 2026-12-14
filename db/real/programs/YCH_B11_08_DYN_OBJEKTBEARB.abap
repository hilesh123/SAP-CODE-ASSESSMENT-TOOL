REPORT         ych_b11_08_dyn_objektbearb LINE-SIZE 500.
*              Dynamische Datenobjektbearbeitung
*================================================================
PARAMETERS     tabnam(10) TYPE c  DEFAULT 'SFLIGHT'.

DATA           objekt     TYPE REF TO data.
FIELD-SYMBOLS  <aber>     TYPE ANY.
FIELD-SYMBOLS  <feld>     TYPE ANY.

*================================================================
START-OF-SELECTION.
  CREATE DATA objekt TYPE (tabnam).
  ASSIGN objekt->* TO <aber>.

  SELECT * FROM (tabnam) INTO <aber>.
    NEW-LINE.
    DO.
      ASSIGN COMPONENT sy-index OF STRUCTURE <aber> TO <feld>.
      IF sy-subrc NE 0. EXIT. ENDIF.
      WRITE <feld>.
    ENDDO.
  ENDSELECT.
