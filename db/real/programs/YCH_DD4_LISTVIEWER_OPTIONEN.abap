REPORT  ych_dd4_listviewer_optionen MESSAGE-ID ychmsg.
*       Listprogrammierung mit ListViewer-Optionen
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
* Zur Ausgabe der Liste wird weiterhin eine Struktur ben tigt,
* in der die Spalten der Liste angegeben sind.
* Hier wird die Struktur "ychstruk_flugauswert" verwendet.
* Die Liste kann durch Parameter modifiziert werden.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
TYPES          BEGIN OF    struk.
INCLUDE        STRUCTURE   ychstruk_flugauswert.
TYPES          ikone       TYPE char30.
TYPES          END OF      struk.

DATA           itab        TYPE TABLE OF struk.
DATA           iber        LIKE LINE  OF itab.

*GUI-Schnittstelle
INCLUDE <list>.
SELECT-OPTIONS flugges     FOR  iber-carrid NO INTERVALS
                                            DEFAULT 'SQ'.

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
*Modifikation
AT SELECTION-SCREEN OUTPUT.
  PERFORM listviewer_modifikation.

*----------------------------------------------------------------
* Eingabe
AT SELECTION-SCREEN.
  SELECT carrid connid fldate planetype seatsmax seatsocc
         cityfrom cityto carrname producer
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges.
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
  PERFORM listviewer_listausgabe.

*FORM-Routinen===================================================
FORM listviewer_initialisierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.
ENDFORM.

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
  spalte-fieldname = 'PLANETYPE'.
  spalte-no_out    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR spalte.
  spalte-fieldname = 'SEATSFREE'.
  spalte-col_pos   = '5'.
  spalte-emphasize = 'C310'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSMAX'.
  spalte-col_pos   = '6'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSOCC'.
  spalte-col_pos   = '7'.
  APPEND spalte TO feldkatalog.

  CLEAR spalte.
  spalte-fieldname = 'PROZENT'.
  spalte-col_pos   = '8'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'IKONE'.
  spalte-col_pos   = '9'.
  spalte-icon      = 'X'.
  spalte-coltext   = 'Status'.
  APPEND spalte TO feldkatalog.
ENDFORM.

*----------------------------------------------------------------
FORM listviewer_listausgabe.
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING
      i_structure_name  = 'YCHSTRUK_FLUGAUSWERT'
      is_variant        = varianten
      i_save            = 'A'
      is_layout         = layout
    CHANGING
      it_outtab         = itab
      it_fieldcatalog   = feldkatalog.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim ListViewer:' sy-subrc.
  ENDIF.

  CALL SCREEN 100.

  CALL METHOD rahmen->free.
ENDFORM.
