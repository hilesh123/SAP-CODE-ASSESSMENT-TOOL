REPORT     ych_an2_bapi_aufruf MESSAGE-ID ychmsg.
*          BAPI, Aufruf
*Hinweis==========================================================
* Das Business-Objekt "FlightConnection" (Flugpl ne) enth lt das
* BAPI "BAPI_SFLIGHT_GETDETAIL", mit dem ein bestimmter Flug
* ausgew hlt werden kann.
* Das nachfolgende Programm verwendet dieses BAPI.
*
* Das Programm ben tigt ein Dynpro 100, auf dem die Daten (Struktur
* BAPISFDETA), die mithilfe des BAPI gelesen wurden, angezeigt
* werden.
* Im einfachsten Fall enth lt das Dynpro folgende Angaben:
*   Eigenschaften: Folgedynpro = 0
*                  (Das Dynpro kann mit ENTER verlassen werden)
*   Layout:        alle Felder der Struktur BAPISFDETA
*   Elementliste:  kein OKCode
*   Ablauflogik:   keine Module

*Datendefinitionen============================================
*GUI-Schnittstelle
TABLES     bapisfdeta.

PARAMETERS flugges LIKE bapisfdeta-carrid.
PARAMETERS flugnum LIKE bapisfdeta-connid.
PARAMETERS flugdat LIKE bapisfdeta-fldate..

*Arbeitsfelder
DATA       antwort TYPE bapiret2.

*Ereignisbl cke===============================================
AT SELECTION-SCREEN.
*Eingabe
  CALL FUNCTION 'BAPI_SFLIGHT_GETDETAIL'
       EXPORTING
            airlinecarrier   = flugges
            connectionnumber = flugnum
            dateofflight     = flugdat
       IMPORTING
            return           = antwort
            flightdata       = bapisfdeta.
  IF antwort-type NE 'S'.
    MESSAGE e000 WITH antwort-message.
  ENDIF.

*Ausgabeteil
END-OF-SELECTION.
  CALL SCREEN 100.
