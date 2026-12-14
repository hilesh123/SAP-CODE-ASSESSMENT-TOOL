REPORT     ych_e12b_html_viewer MESSAGE-ID ychmsg.
*          ABAP-Controls, HTML Viewer
*Hinweis==========================================================
* Das Programm holt die Homepage einer Fluggesellschaft auf ein
* Dynpro (hier 100).
* Im einfachsten Fall enth lt das Dynpro folgende Angaben:
*   Eigenschaften: Folgedynpro = 0
*                  (Das Dynpro kann mit ENTER verlassen werden)
*   Layout:        Nur ein Custom Control Bereich f r den
*                  Internet-Browser (hier mit Namen BILDBEREICH)
*   Ablauflogik:   keine Module
*   Elementliste:  kein OKCode

*Datendefinitionen================================================
*DB-Schnittstelle
DATA       aber    TYPE scarr.

*GUI-Schnittstelle
PARAMETERS flugges TYPE sflight-carrid DEFAULT 'LH'.

*Objektdefinition HTML-Viewer
DATA:      rahmen  TYPE REF TO cl_gui_custom_container,     "<--!!
           inhalt  TYPE REF TO cl_gui_html_viewer.          "<--!!

*Ereignispool=====================================================
LOAD-OF-PROGRAM.
  PERFORM htmlviewer_initialisierung.

AT SELECTION-SCREEN.
  SELECT SINGLE * FROM scarr INTO aber WHERE carrid = flugges.
  IF sy-subrc NE 0. MESSAGE e000 WITH 'Keine Daten'. ENDIF.

END-OF-SELECTION.
  PERFORM htmlviewer_aufruf_url.

*FORM-Routinen===================================================
FORM htmlviewer_initialisierung.
  CREATE OBJECT:                                           "<--!!
    rahmen  EXPORTING container_name = 'BILDBEREICH',      "<--!!
    inhalt  EXPORTING parent         = rahmen.             "<--!!
ENDFORM.

*-----------------------------------------------------------------
FORM htmlviewer_aufruf_url.
  CALL METHOD inhalt->show_url                              "<--!!
    EXPORTING url = aber-url.                               "<--!!
  CALL SCREEN 100.                                          "<--!!
ENDFORM.
