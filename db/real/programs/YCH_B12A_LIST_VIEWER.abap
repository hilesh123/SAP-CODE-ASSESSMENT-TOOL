REPORT  ych_b12a_list_viewer MESSAGE-ID ychmsg.
*       ABAP Controls, List Viewer
*Hinweis=========================================================
* Zur Ausgabe der Liste wird ein Dynpro ben tigt (hier 100).
* Im einfachsten Fall enth lt das Dynpro folgende Angaben:
*   Eigenschaften: Folgedynpro = 0
*                  (Das Dynpro kann mit ENTER verlassen werden)
*   Layout:        Nur ein Custom Control Bereich f r die Liste
*                  (hier mit Namen BILDBEREICH)
*   Ablauflogik:   keine Module
*   Elementliste:  kein OKCode
*
* Zur Beschaffung der Daten von der Datenbank wird die View
* YCVIEW verwendet.
*
* Das Programm arbeitet mit einer internen Tabelle. Die Spalten-
* einteilung wird durch die Struktur YCHSTRUK bestimmt.
*
* Zur Ausgabe der Liste wird weiterhin eine Struktur ben tigt,
* in der die Spalten der Liste angegeben sind.
* Hier wird die Struktur YCHSTRUK_ALV verwendet, die von YCHSTRUK
* kopiert und ver ndert wurde.
* Die Liste kann durch Parameter modifiziert werden.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab        TYPE TABLE OF ychstruk.
DATA           iber        LIKE LINE  OF itab.

DATA           atab        TYPE TABLE OF ychstruk_alv.
DATA           aber        LIKE LINE  OF atab.

*GUI-Schnittstelle
INCLUDE <list>.
SELECT-OPTIONS flugdat     FOR  iber-fldate DEFAULT '20020101'
                                                 TO '20041231'.

*ListViewer-Objektdefinition
DATA:          rahmen      TYPE REF TO cl_gui_custom_container,
               inhalt      TYPE REF TO cl_gui_alv_grid.

*ListViewer-Optionen definieren
DATA           varianten   TYPE disvariant.
DATA           layout      TYPE lvc_s_layo.
DATA:          feldkatalog TYPE lvc_t_fcat,
               spalte      LIKE LINE OF feldkatalog.

*Ereignisverarbeitung============================================
*Initialisierung
LOAD-OF-PROGRAM.
  PERFORM listviewer_initialisierung.

*----------------------------------------------------------------
* Eingabe
AT SELECTION-SCREEN.
  SELECT carrid connid fldate planetype seatsmax seatsocc
         cityfrom cityto carrname
         FROM ychview
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE fldate IN flugdat.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.

*----------------------------------------------------------------
*Verarbeitung
START-OF-SELECTION.
  LOOP AT itab INTO iber.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
    IF iber-prozent > 95.
      iber-ikone = icon_led_green.
    ELSEIF iber-prozent > 15.
      iber-ikone = icon_led_yellow.
    ELSE.
      iber-ikone = icon_led_red.
    ENDIF.
    MODIFY itab FROM iber.
  ENDLOOP.

*----------------------------------------------------------------
*Ausgabe
END-OF-SELECTION.
  FREE atab.
  LOOP AT itab INTO iber.
    MOVE-CORRESPONDING iber TO aber.
    APPEND aber TO atab.
  ENDLOOP.
  SORT atab.

  PERFORM listviewer_modifikation.
  PERFORM listviewer_listausgabe.


*FORM-Routinen===================================================
FORM listviewer_initialisierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.
ENDFORM.                    "listviewer_initialisierung

*---------------------------------------------------------------
FORM listviewer_modifikation.
  varianten-report = sy-repid.

  layout-grid_title = 'Liste der Flugtermine mit Belegung'.
  layout-detailtitl = 'Alle Felder einer Zeile'.
  layout-zebra      = 'X'.
  layout-cwidth_opt = 'X'.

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
  spalte-fieldname = 'SEATSMAX'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSOCC'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSFREE'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR spalte.
  spalte-fieldname = 'PROZENT'.
  spalte-emphasize = 'C310'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'IKONE'.
  spalte-icon      = 'X'.
  spalte-coltext   = 'Status'.
  APPEND spalte TO feldkatalog.
ENDFORM.                    "listviewer_modifikation

*----------------------------------------------------------------
FORM listviewer_listausgabe.
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING
      i_structure_name = 'YCHSTRUK_ALV'
      is_variant       = varianten
      i_save           = 'A'
      is_layout        = layout
    CHANGING
      it_outtab        = atab
      it_fieldcatalog  = feldkatalog.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim ListViewer:' sy-subrc.
  ENDIF.

  CALL SCREEN 100.

  CALL METHOD rahmen->free.
ENDFORM.                    "listviewer_listausgabe
