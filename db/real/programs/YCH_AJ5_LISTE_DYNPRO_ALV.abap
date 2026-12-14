REPORT  ych_aj5_liste_dynpro_alv MESSAGE-ID ychmsg.
*       Liste mit Dynpro und ListViewer
*Hinweis===========================================================
* Zur Ausgabe der Liste wird ein Dynpro ben tigt (hier 100).
* Im einfachsten Fall enth lt das Dynpro folgende Angaben:
*   Eigenschaften: Folgedynpro = 0
*                  (Das Dynpro kann mit ENTER verlassen werden)
*   Layout:        Ein Custom Control Bereich f r die Liste
*                  (hier mit Namen BILDBEREICH)
*   Ablauflogik:   keine Module
*   Elementliste:  kein OKCode
*
* Zur Ausgabe der Liste wird weiterhin eine Struktur ben tigt,
* in der die Spalten der Liste angegeben sind.
* Im einfachsten Fall ist das die Struktur, die f r die interne
* Tabelle verwendet wird.
*
*Datendefinitionen=================================================
*DB-Schnittstelle
DATA   itab    TYPE TABLE OF ychstruk_flugauswert.  "Intern-Tabelle
DATA   aber    LIKE LINE  OF itab..                 "Arbeitsbereich
DATA   zber    TYPE saplane.                        "Zusatzbereich

*GUI-Schnittstelle                                  "Selektionsbild
PARAMETERS flugges LIKE aber-carrid DEFAULT 'LH'.

*ListViewer-Objektdefinition
DATA:      rahmen  TYPE REF TO cl_gui_custom_container,
           inhalt  TYPE REF TO cl_gui_alv_grid.

*Ereignisverarbeitung============================================
LOAD-OF-PROGRAM.
*Initialisierung
  PERFORM listviewer_initialisierung.

AT SELECTION-SCREEN.
*Pr fung
  SELECT SINGLE *
         FROM ychview_flugterm
         INTO CORRESPONDING FIELDS OF aber
         WHERE carrid = flugges.
  CHECK sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'.

*----------------------------------------------------------------
START-OF-SELECTION.
*Eingabe
  SELECT carrid connid fldate planetype           "Feldauswahl
         carrname cityfrom cityto
         seatsmax seatsocc
         FROM ychview_flugterm                    "Datenquelle
         INTO CORRESPONDING FIELDS OF TABLE itab  "Datenziel
         WHERE carrid = flugges.                  "Satzauswahl

*Verarbeitung
  LOOP AT itab INTO aber.
    CLEAR zber.
    SELECT SINGLE * FROM saplane INTO zber        "Zusatztabelle
      WHERE planetype = aber-planetype.
    aber-producer = zber-producer.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY prozent DESCENDING fldate.

*Ausgabe
  PERFORM listviewer_listausgabe.

*FORM-Routinen===================================================
FORM listviewer_initialisierung.
  CREATE OBJECT:
    rahmen EXPORTING container_name = 'BILDBEREICH',
    inhalt EXPORTING i_parent       = rahmen.
ENDFORM.                    "listviewer_initialisierung

*----------------------------------------------------------------
FORM listviewer_listausgabe.
  CALL METHOD inhalt->set_table_for_first_display
    EXPORTING
      i_structure_name = 'YCHSTRUK_FLUGAUSWERT'
    CHANGING
      it_outtab        = itab.
  CALL SCREEN 100.
ENDFORM.                    "listviewer_listausgabe
