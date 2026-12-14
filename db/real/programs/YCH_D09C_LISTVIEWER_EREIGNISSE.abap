REPORT  ych_d09c_listviewer_ereignisse MESSAGE-ID ychmsg.
*       Listviewer, Ereignisse

*LOKALE KLASSE ==================================================
CLASS lcl_ereignisse DEFINITION.
  PUBLIC SECTION.
    METHODS doppelklick FOR EVENT double_click OF cl_gui_alv_grid
                        IMPORTING e_row
                                  e_column.
  PRIVATE SECTION.
    DATA    reihe       TYPE lvc_s_row.
    DATA    spalte      TYPE lvc_s_col.
ENDCLASS.

*----------------------------------------------------------------
CLASS lcl_ereignisse IMPLEMENTATION.
  METHOD doppelklick.
    reihe  = e_row.
    spalte = e_column.
*   Hier Doppelklick-Funktionen programmieren
    MESSAGE i000 WITH 'Doppelklick:' reihe-index spalte-fieldname.
  ENDMETHOD.
ENDCLASS.


*ANWENDUNGSPROGRAMM==============================================
*DB-Schnittstelle
DATA           itab    TYPE TABLE OF ychstruk.
DATA           iber    LIKE LINE  OF itab.

*ListViewer-Objektdefinition
DATA:          rahmen  TYPE REF TO cl_gui_custom_container,
               inhalt  TYPE REF TO cl_gui_alv_grid.

*Ereignisdefinition
DATA           maus    TYPE REF TO lcl_ereignisse.

*Ereignisverarbeitung============================================
START-OF-SELECTION.
*Initialisierung
  PERFORM listviewer_initialisierung.

*Eingabe
  SELECT carrid connid fldate planetype seatsmax seatsocc
         cityfrom cityto carrname producer
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid = 'LH'.

*Verarbeitung
  LOOP AT itab INTO iber.
    iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    MODIFY itab FROM iber.
  ENDLOOP.

*Ausgabe
  PERFORM listviewer_listausgabe.

*FORM-Routinen===================================================
FORM listviewer_initialisierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.

  CREATE OBJECT maus.
  SET HANDLER maus->doppelklick FOR ALL INSTANCES.
ENDFORM.

*----------------------------------------------------------------
FORM listviewer_listausgabe.
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING  i_structure_name  = 'YCHSTRUK'            "Spalten
    CHANGING   it_outtab         = itab.                 "Inhalt
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim ListViewer:' sy-subrc.
  ENDIF.

  CALL SCREEN 100.
ENDFORM.
