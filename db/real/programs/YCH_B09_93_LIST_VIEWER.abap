REPORT   ych_b09_93_list_viewer MESSAGE-ID ychmsg LINE-SIZE 150.
*        ABAP-Controls, List-Viewer
*Hinweis===========================================================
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
* Hier wird die Struktur YCHSTRUK_LIST verwendet.
* Die Struktur YCHSTRUK_LIST ist eine Kopie von YCHSTRUK
* und k nnte b.B. ver ndert werden.
*
**Datendefinitionen===============================================
*DB-Schnittstelle
DATA           itab   TYPE STANDARD TABLE OF ychstruk.
DATA           aber   LIKE LINE OF itab.

*GUI-Schnittstelle
SELECT-OPTIONS flugges FOR  aber-carrid.
SELECT-OPTIONS flugnum FOR  aber-connid.
SELECT-OPTIONS flugdat FOR  aber-fldate.

*ListViewer-Objektdefinition
DATA:      rahmen  TYPE REF TO cl_gui_custom_container,
           inhalt  TYPE REF TO cl_gui_alv_grid.

*Ereignisbl cke==================================================
*Initialisierungsteil
LOAD-OF-PROGRAM.
  PERFORM listviewer_initialisierung.

*-----------------------------------------------------------------
* Eingabeteil
AT SELECTION-SCREEN.
  SELECT carrid connid fldate planetype seatsmax seatsocc
         carrname countryfr cityfrom countryto cityto
         FROM ychview
         INTO CORRESPONDING FIELDS OF TABLE itab
         WHERE carrid IN flugges
           AND connid IN flugnum
           AND fldate IN flugdat.
  IF sy-subrc NE 0.
    MESSAGE e000 WITH 'Keine Daten'.
  ENDIF.

*----------------------------------------------------------------
* Verarbeitungsteil
START-OF-SELECTION.
  LOOP AT itab INTO aber.
    aber-seatsfree = aber-seatsmax - aber-seatsocc.
    aber-prozent = aber-seatsocc * 100 / aber-seatsmax.
    MODIFY itab FROM aber.
  ENDLOOP.
  SORT itab BY prozent DESCENDING fldate.

*----------------------------------------------------------------
* Ausgabeteil
END-OF-SELECTION.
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
    EXPORTING  i_structure_name  = 'YCHSTRUK_LIST'   "Spalten
    CHANGING   it_outtab         = itab.             "Inhalt
  CALL SCREEN 100.
ENDFORM.
