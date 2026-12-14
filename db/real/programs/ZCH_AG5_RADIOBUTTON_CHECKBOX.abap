REPORT  ych_ag5_radiobutton_checkbox MESSAGE-ID ychmsg.
*       Selektionsbild, Radiobutton & Checkbox
*=========================================================
*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE text-001.
PARAMETERS       ausw_a1  RADIOBUTTON GROUP a.
PARAMETERS       ausw_a2  RADIOBUTTON GROUP a.
PARAMETERS       ausw_a3  RADIOBUTTON GROUP a.
SELECTION-SCREEN SKIP.
PARAMETERS       ausw_b1  RADIOBUTTON GROUP b.
PARAMETERS       ausw_b2  RADIOBUTTON GROUP b DEFAULT 'X'.
PARAMETERS       ausw_b3  RADIOBUTTON GROUP b.
SELECTION-SCREEN SKIP.
PARAMETERS       kreuz_1  AS CHECKBOX.
PARAMETERS       kreuz_2  AS CHECKBOX DEFAULT 'X'..
SELECTION-SCREEN END OF   BLOCK 1.


*=========================================================
START-OF-SELECTION.
  WRITE:/ 'Auswahlknopfgruppe a: '.
  CASE 'X'.
    WHEN ausw_a1.  WRITE: 'Knopf 1 ist an'.
    WHEN ausw_a2.  WRITE: 'Knopf 2 ist an'.
    WHEN ausw_a3.  WRITE: 'Knopf 3 ist an'.
  ENDCASE.

  WRITE:/ 'Auswahlknopfgruppe b: '.
  CASE 'X'.
    WHEN ausw_b1.  WRITE: 'Knopf 1 ist an'.
    WHEN ausw_b2.  WRITE: 'Knopf 2 ist an'.
    WHEN ausw_b3.  WRITE: 'Knopf 3 ist an'.
  ENDCASE.

  IF kreuz_1 = 'X'.
    WRITE:/ 'Ankreuzfeld 1 ist an'.
  ELSE.
    WRITE:/ 'Ankreuzfeld 1 ist aus'.
  ENDIF.

  IF kreuz_2 = 'X'.
    WRITE:/ 'Ankreuzfeld 2 ist an'.
  ELSE.
    WRITE:/ 'Ankreuzfeld 2 ist aus'.
  ENDIF.
