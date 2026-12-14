REPORT  ych_d09a_listviewer_grundlagen MESSAGE-ID ychmsg.
*       Listviewer, Grundlagen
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
* Hier wird die Struktur "ychstruk_alv" verwendet.
* Die Struktur "ychstruk_alv" ist eine Kopie der Struktur
* "ychstruk_flugauswert".
* Die Liste kann durch Ab nderung der Struktur "ychstruk_alv'
* modifiziert werden.
*
*Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab    TYPE TABLE OF ychstruk_flugauswert.
DATA           iber    LIKE LINE  OF itab.

DATA           atab    TYPE TABLE OF ychstruk_alv.
DATA           aber    LIKE LINE  OF atab.

*GUI-Schnittstelle
SELECT-OPTIONS flugges FOR  iber-carrid DEFAULT 'LH'.

*ListViewer-Objektdefinition
DATA:          rahmen  TYPE REF TO cl_gui_custom_container,
               inhalt  TYPE REF TO cl_gui_alv_grid.

*Ereignisverarbeitung============================================
*Initialisierung
LOAD-OF-PROGRAM.
  PERFORM listviewer_initialisierung.

AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE * FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF iber
         WHERE carrid IN flugges.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate planetype seatsmax seatsocc
         cityfrom cityto carrname producer
         FROM ychview_fluege
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges.

*Verarbeitung
  CLEAR atab.
  LOOP AT itab INTO iber.
    iber-prozent = iber-seatsocc * 100 / iber-seatsmax.
    iber-seatsfree = iber-seatsmax - iber-seatsocc.
    MODIFY itab FROM iber.
  ENDLOOP.

*Ausgabe
  CLEAR atab.
  LOOP AT itab INTO iber.
    MOVE-CORRESPONDING iber TO aber.
    APPEND aber TO atab.
  ENDLOOP.
  PERFORM listviewer_listausgabe.

*FORM-Routinen===================================================
FORM listviewer_initialisierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.
ENDFORM.

*----------------------------------------------------------------
FORM listviewer_listausgabe.
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING  i_structure_name  = 'YCHSTRUK_ALV'    "Spalten
    CHANGING   it_outtab         = atab.             "Inhalt
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Fehler beim ListViewer:' sy-subrc.
  ENDIF.

  CALL SCREEN 100.
ENDFORM.
