REPORT  ych_d09y_listviewer_loesung_1 MESSAGE-ID ychmsg.
*       ListViewer, L sung Aufgabe 1
*Aufgabenstellung================================================
* Analysieren Sie das vorliegende Programm. Es ist lauff hig.
*
* Aufgabe 1:
* Bauen Sie das Programm um, so dass die Liste anstatt mit dem
* WRITE-Befehl mit dem ListViewer ausgegeben wird. Nutzen Sie
* dazu die Methode SET_TABLE_FOR_FIRST_DISPLAY der Klasse
* CL_GUI_ALV_GRID.
* Die Objekt-Definitionen f r den ListViewer sind bereits vorhanden.
* Kapseln Sie Methoden-Aufrufe in die vorbereiteten FORM-Routinen.
* Das Dynpro f r die Listausgabe ist bereits vorhanden. Im Layout
* muss noch der Bildbereich (Custom Control) angelegt werden.
*
* Aufgabe 2:
* Modifizieren Sie die Standard-Listausgabe:
*
* a) LAYOUT:
*    Vergeben Sie der Liste einen Titel:
*       LAYOUT-GRID_TITLE = 'Auslastung der Flugtermine'
*
*    Die Liste soll im Zebra-Muster erscheinen:
*       LAYOUT-ZEBRA      = 'X'
*
*    Die Spaltenbreiten sollten optimiert werden:
*       LAYOUT-CWIDTH_OPT = 'X'

* b) FELDKATALOG:
*    Die Spalte MANDT soll nicht erscheinen.
*       SPALTE-NO_OUT     = 'X'
*
*    Die Spalten CARRID, CONNID und FLDATE sollen als Keyfelder
*    gekennzeichnet werden:
*       SPALTE-KEY        = 'X'
*
*    Die Spalte SEATSFREE soll zus tzlich eingeschoben werden.
*    Sie soll rechts neben der Spalte FLDATE stehen.
*    Die Angabe der Spalten berschrift und des Datentyps ist
*    zwingend erforderlich.
*    Ausserdem soll die Spalte farbig herausgehoben werden:
*       SPALTE-COL_POS    = 5
*       SPALTE-COLTEXT    = 'Freie Pl tze'
*       SPALTE-DATATYPE   = 'INT4'
*       SPALTE-EMPHASIZE  = 'C310'
*
*    Die Spalte IKONE soll zus tzlich eingeschoben werden.
*    Sie soll rechts neben der Spalte SEATSFREE stehen.
*    Sie soll eine Ikone enthalten.
*    Die Angabe der Spalten berschrift ist zwingend erforderlich.
*       SPALTE-COL_POS    = 6
*       SPALTE-COLTEXT    = 'Status'
*       SPALTE-ICON       = 'X'
*
*    Die Spalten SEATSOCC, SEATSMAX und PLANETYPE sollen in
*    dieser Reihenfolge rechts neben der Spalte IKONE folgen.
*       SPALTE-COL_POS    = 7,8,9
*
*    F r die Spalten SEATSFREE, SEATSOCC und SEATSMAX soll eine
*    Summenbildung veranlasst werden.
*       SPALTE-DO_SUM     = 'X'
*
*Datendefinitionen===============================================
*DB-Schnittstelle
TYPES          BEGIN OF    struk.
INCLUDE        STRUCTURE   sflight.
TYPES          seatsfree   TYPE ychde_seatsfree.
TYPES          ikone(30)   TYPE c.
TYPES          END OF      struk.

DATA           itab        TYPE TABLE OF struk.
DATA           aber        LIKE LINE OF itab.

*GUI-Schnittstelle
INCLUDE <list>.
SELECT-OPTIONS flugges     FOR  aber-carrid NO INTERVALS
                                            DEFAULT 'SQ'.

*ListViewer-Objekte definieren
DATA:          rahmen      TYPE REF TO cl_gui_custom_container,
               inhalt      TYPE REF TO cl_gui_alv_grid.

*ListViewer-Optionen definieren
DATA           varianten   TYPE disvariant.
DATA           layout      TYPE lvc_s_layo.
DATA:          feldkatalog TYPE lvc_t_fcat,
               spalte      LIKE LINE OF feldkatalog.


*Verarbeitungsanweisungen========================================
*Instanzierung
LOAD-OF-PROGRAM.
  PERFORM listviewer_instanzierung.

AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM sflight INTO CORRESPONDING FIELDS OF aber
    WHERE carrid IN flugges.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

START-OF-SELECTION.
*Eingabe
  SELECT * FROM sflight INTO CORRESPONDING FIELDS OF TABLE itab
    WHERE carrid IN flugges.

*Verarbeitung
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    IF aber-seatsfree = 0.
      aber-ikone = icon_led_red.
    ELSEIF aber-seatsfree < 10.
      aber-ikone = icon_led_yellow.
    ELSE.
      aber-ikone = icon_led_green.
    ENDIF.
    MODIFY itab FROM aber.
  ENDLOOP.

*Ausgabe
  PERFORM listviewer_modifikation.
  PERFORM listviewer_listausgabe.


*FORM-Routinen===================================================
FORM listviewer_instanzierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.
ENDFORM.

*----------------------------------------------------------------
FORM listviewer_modifikation.
  varianten-report = sy-repid.

  layout-grid_title = 'Auslastung der Flugtermine'.
  layout-zebra      = 'X'.
  layout-cwidth_opt = 'X'.

  CLEAR feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'MANDT'.
  spalte-no_out    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'CARRID'.
  spalte-key       = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'CONNID'.
  spalte-key       = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'FLDATE'.
  spalte-key       = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSFREE'.
  spalte-col_pos   = '5'.
  spalte-coltext   = 'Freie Pl tze'.
  spalte-datatype  = 'INT4'.
  spalte-emphasize = 'C310'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'IKONE'.
  spalte-col_pos   = '6'.
  spalte-icon      = 'X'.
  spalte-coltext   = 'Status'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSOCC'.
  spalte-col_pos   = '7'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSMAX'.
  spalte-col_pos   = '8'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'PLANETYPE'.
  spalte-col_pos   = '9'.
  APPEND spalte TO feldkatalog.
ENDFORM.

*----------------------------------------------------------------
FORM listviewer_listausgabe.
*ALV-Methodenaufruf
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING
      i_structure_name              = 'SFLIGHT'
      is_variant                    = varianten
      i_save                        = 'A'
      is_layout                     = layout
    CHANGING
      it_outtab                     = itab
      it_fieldcatalog               = feldkatalog.
  IF sy-subrc <> 0.
    MESSAGE e000 WITH 'Fehler beim ListViewer:' sy-subrc.
  ENDIF.

  CALL SCREEN 100.

  CALL METHOD rahmen->free.
ENDFORM.
