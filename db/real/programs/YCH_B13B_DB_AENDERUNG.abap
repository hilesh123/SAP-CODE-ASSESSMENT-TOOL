REPORT  ych_b13b_db_aenderung.

*=======================================================================
PARAMETERS       flugges  TYPE s_carr_id      DEFAULT 'LH'.
SELECTION-SCREEN SKIP.
PARAMETERS       anzeigen TYPE c RADIOBUTTON GROUP a DEFAULT 'X'.
PARAMETERS       anlegen  TYPE c RADIOBUTTON GROUP a.
PARAMETERS       aendern  TYPE c RADIOBUTTON GROUP a.
PARAMETERS       loeschen TYPE c RADIOBUTTON GROUP a.

SELECTION-SCREEN BEGIN OF SCREEN 1001.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT  21(10) text1.
SELECTION-SCREEN COMMENT  34(4)  text2.
SELECTION-SCREEN END OF   LINE.
SELECTION-SCREEN SKIP.
PARAMETERS       acarrnam TYPE s_carrname.
PARAMETERS       aurl     TYPE char30.
SELECTION-SCREEN SKIP     3.
PARAMETERS       abbruch  AS CHECKBOX.
SELECTION-SCREEN END OF   SCREEN 1001.

*-----------------------------------------------------------------------
DATA       agent      TYPE REF TO ychcl_b13b_agent.
DATA       aber       TYPE scarr.
DATA       aufgabe(8) TYPE c.
*=======================================================================
LOAD-OF-PROGRAM.
  CREATE OBJECT agent.

AT SELECTION-SCREEN.
  CHECK sy-dynnr = 1000.
  CASE 'X'.
    WHEN anzeigen.
      MOVE 'Anzeigen' TO aufgabe.
      agent->anzeigen( EXPORTING xcarrid = flugges
                       IMPORTING xaber   = aber ).
      PERFORM bearbeiten.

    WHEN anlegen.
      MOVE 'Anlegen' TO aufgabe.
      agent->anlegen_vorbereiten( EXPORTING xcarrid = flugges
                                  IMPORTING xaber   = aber ).
      PERFORM bearbeiten.
      CHECK abbruch = ' '.
      agent->anlegen( EXPORTING xaber = aber ).

    WHEN aendern.
      MOVE ' ndern' TO aufgabe.
      agent->aendern_vorbereiten( EXPORTING xcarrid = flugges
                                  IMPORTING xaber   = aber ).
      PERFORM bearbeiten.
      CHECK abbruch = ' '.
      agent->aendern( EXPORTING xaber = aber ).

    WHEN loeschen.
      MOVE 'L schen' TO aufgabe.
      agent->loeschen_vorbereiten( EXPORTING xcarrid = flugges
                                   IMPORTING xaber   = aber ).
      PERFORM bearbeiten.
      CHECK abbruch = ' '.
      agent->loeschen( ).
      CLEAR aber.

  ENDCASE.
  agent->freigeben( ).

*----------------------------------------------------------------
FORM bearbeiten.
  text1    = aufgabe.
  text2    = flugges.
  acarrnam = aber-carrname.
  aurl     = aber-url.
  abbruch  = ' '.
  CALL SELECTION-SCREEN 1001.
  aber-carrname = acarrnam.
  aber-url      = aurl.
ENDFORM.                    "bearbeiten
