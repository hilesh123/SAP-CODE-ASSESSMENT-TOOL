REPORT  zch_aj6_listviewer_optionen MESSAGE-ID ychmsg.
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
TYPES:         BEGIN OF    struk,
               carrid      TYPE s_carr_id,
               connid      TYPE s_conn_id,
               fldate      TYPE s_date,
               seatsmax    TYPE s_seatsmax,
               seatsocc    TYPE s_seatsocc,
               prozent     TYPE ychde_prozent,
               ikone       TYPE char30,
               seatsfree   TYPE ychde_seatsfree,
               END OF      struk.

DATA           itab        TYPE TABLE OF struk.
DATA           iber        LIKE LINE  OF itab.

*GUI-Schnittstelle
INCLUDE <list>.
SELECT-OPTIONS flugges     FOR  iber-carrid NO INTERVALS
                                            DEFAULT 'SQ'.

*ListViewer-Klassen aufrufen
DATA:          rahmen      TYPE REF TO cl_gui_custom_container,
               inhalt      TYPE REF TO cl_gui_alv_grid.

*ListViewer-Parameter definieren
DATA           varianten   TYPE disvariant.
DATA           layout      TYPE lvc_s_layo.
DATA:          feldkatalog TYPE lvc_t_fcat,
               spalte      LIKE LINE OF feldkatalog.

*Ereignisverarbeitung============================================
LOAD-OF-PROGRAM.
*Initialisierung
  PERFORM listviewer_initialisierung.

*----------------------------------------------------------------
AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF iber
         WHERE carrid IN flugges.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
* Eingabe
  SELECT carrid connid fldate seatsmax seatsocc
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges.

*----------------------------------------------------------------
*Verarbeitung
  LOOP AT itab INTO iber.
    iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
    IF iber-prozent > 95.
      iber-ikone = icon_led_green.
    ELSEIF iber-prozent > 15.
      iber-ikone = icon_led_yellow.
    ELSE.
      iber-ikone = icon_led_red.
    ENDIF.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    MODIFY itab FROM iber.
  ENDLOOP.

*----------------------------------------------------------------
*Ausgabe
  PERFORM listviewer_optionen.
  PERFORM listviewer_listausgabe.

*FORM-Routinen===================================================
FORM listviewer_initialisierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.
ENDFORM.                    "listviewer_initialisierung

*---------------------------------------------------------------
FORM listviewer_optionen.
  varianten-report = sy-repid.

  layout-grid_title = 'Liste der Flugtermine mit Belegung'.
  layout-detailtitl = 'Alle Felder einer Zeile'.
  layout-zebra      = 'X'.
  layout-cwidth_opt = 'X'.

  CLEAR  spalte.
  spalte-fieldname = 'CARRID'.
  spalte-coltext   = 'Ges.'.
  spalte-key       = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'CONNID'.
  spalte-coltext   = 'Flug'.
  spalte-key       = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'FLDATE'.
  spalte-coltext   = 'Datum'.
  spalte-key       = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSMAX'.
  spalte-coltext   = 'Kapazit t'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'SEATSOCC'.
  spalte-coltext   = 'Belegung'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'PROZENT'.
  spalte-coltext   = 'Prozent'.
  APPEND spalte TO feldkatalog.

  CLEAR  spalte.
  spalte-fieldname = 'IKONE'.
  spalte-coltext   = 'Status'.
  spalte-icon      = 'X'.
  APPEND spalte TO feldkatalog.

  CLEAR spalte.
  spalte-fieldname = 'SEATSFREE'.
  spalte-coltext   = 'Frei'.
  spalte-emphasize = 'C310'.
  spalte-do_sum    = 'X'.
  APPEND spalte TO feldkatalog.
ENDFORM.                    "listviewer_optionen

*----------------------------------------------------------------
FORM listviewer_listausgabe.
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING
      is_variant      = varianten
      i_save          = 'A'
      i_default       = 'X'
      is_layout       = layout
    CHANGING
      it_outtab       = itab
      it_fieldcatalog = feldkatalog.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim ListViewer:' sy-subrc.
  ENDIF.

  CALL SCREEN 100.

  CALL METHOD rahmen->free.
ENDFORM.                    "listviewer_listausgabe
