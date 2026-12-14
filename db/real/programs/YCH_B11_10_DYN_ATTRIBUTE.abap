REPORT  ych_b11_10_dyn_attribute LINE-SIZE 500..
*       Dynamische Attributbeschaffung
*================================================================
PARAMETERS     tabnam(10) TYPE c  DEFAULT 'SFLIGHT'.

DATA           objekt     TYPE REF TO data.
FIELD-SYMBOLS  <aber>     TYPE ANY.
FIELD-SYMBOLS  <feld>     TYPE ANY.

DATA           tab        TYPE i VALUE 1.

*================================================================
START-OF-SELECTION.
  CREATE DATA objekt TYPE (tabnam).
  ASSIGN objekt->* TO <aber>.

  SELECT * FROM (tabnam) INTO <aber>.
    NEW-LINE.
    tab = 1.
    DO.
      ASSIGN COMPONENT sy-index OF STRUCTURE <aber> TO <feld>.
      IF sy-subrc NE 0. EXIT. ENDIF.
      WRITE AT tab(10) <feld>.
      ADD 11 TO tab.
    ENDDO.
  ENDSELECT.

TOP-OF-PAGE.
  DATA  struktur   TYPE REF TO cl_abap_structdescr.
  DATA  beschrieb  TYPE abap_compdescr.
  struktur ?= cl_abap_typedescr=>describe_by_data( <aber> ).

  NEW-LINE.
  tab = 1.
  LOOP AT struktur->components INTO beschrieb.
    WRITE AT tab(10) beschrieb-name.
    ADD 11 TO tab.
  ENDLOOP.
  ULINE.
  tab = 1.
