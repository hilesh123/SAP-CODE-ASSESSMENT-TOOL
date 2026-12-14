REPORT         ych_b15f_dyn_listviewer LINE-SIZE 500.
*              Dynamische Prog. mit Listviewer
*================================================================
PARAMETERS     tabnam(30) TYPE c  DEFAULT 'SFLIGHT'.

DATA           objekt     TYPE REF TO data.
FIELD-SYMBOLS  <aber>     TYPE ANY.
FIELD-SYMBOLS  <feld>     TYPE ANY.

*Zus tze f r Listviewer =========================================
DATA:          itabref    TYPE REF TO data.
FIELD-SYMBOLS: <itab>     TYPE STANDARD TABLE.

*ListViewer-Objektdefinition
DATA:          rahmen      TYPE REF TO cl_gui_custom_container,
               inhalt      TYPE REF TO cl_gui_alv_grid.

*ListViewer-Optionen definieren
DATA           varianten   TYPE disvariant.
DATA           layout      TYPE lvc_s_layo.
DATA:          feldkatalog TYPE lvc_t_fcat,
               spalte      LIKE LINE OF feldkatalog.

*================================================================
LOAD-OF-PROGRAM.
  PERFORM listviewer_initialisierung.

*================================================================
START-OF-SELECTION.
  CREATE DATA itabref TYPE STANDARD TABLE OF (tabnam).
  ASSIGN itabref->* TO <itab>.

  SELECT * FROM (tabnam) INTO TABLE <itab>.

  PERFORM listviewer_modifikation.
  PERFORM listviewer_listausgabe.

*---------------------------------------------------------------------*
FORM listviewer_initialisierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.
ENDFORM.                  "listviewer_initialisierung

*---------------------------------------------------------------------*
FORM listviewer_modifikation.

  varianten-report = sy-repid.

  layout-grid_title = tabnam.
  layout-detailtitl = 'Alle Felder einer Zeile'.
  layout-zebra      = 'X'.
  layout-cwidth_opt = 'X'.

  CLEAR feldkatalog.

  CREATE DATA objekt TYPE (tabnam).
  ASSIGN objekt->* TO <aber>.
  DATA  struktur   TYPE REF TO cl_abap_structdescr.
  DATA  beschrieb  TYPE abap_compdescr.

  struktur ?= cl_abap_typedescr=>describe_by_data( <aber> ).
  LOOP AT struktur->components INTO beschrieb.
    spalte-fieldname = beschrieb-name.
    APPEND spalte TO feldkatalog.
  ENDLOOP.

ENDFORM.                    "listviewer_modifikation

*----------------------------------------------------------------
FORM listviewer_listausgabe.
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING
      i_structure_name = tabnam
      is_variant       = varianten
      i_save           = 'A'
      is_layout        = layout
    CHANGING
      it_outtab        = <itab>
      it_fieldcatalog  = feldkatalog.
  IF sy-subrc NE 0.
    MESSAGE 'Fehler beim ListViewer:' TYPE 'I'.
  ENDIF.

  CALL SCREEN 100.

  CALL METHOD rahmen->free.
ENDFORM.                    "listviewer_listausgabe
