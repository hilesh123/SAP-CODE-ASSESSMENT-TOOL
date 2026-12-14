REPORT  ych_e08d_tabstrip_selscreen MESSAGE-ID ychmsg.
*       Tabstrip auf Selektionsbild
*DATENDEFINITIONEN===============================================
*DB-Schnittstelle
DATA    waspfli  TYPE spfli.

*GUI-Schnittstelle
SELECTION-SCREEN BEGIN OF SCREEN 101 AS SUBSCREEN.
SELECT-OPTIONS:  flugges  FOR waspfli-carrid,
                 flugnum  FOR waspfli-connid.
SELECTION-SCREEN END OF   SCREEN 101.

SELECTION-SCREEN BEGIN OF SCREEN 102 AS SUBSCREEN.
SELECT-OPTIONS:  abflort  FOR waspfli-cityfrom,
                 ankuort  FOR waspfli-cityto.
SELECTION-SCREEN END OF   SCREEN 102.

SELECTION-SCREEN BEGIN OF TABBED BLOCK a FOR 5 LINES.
SELECTION-SCREEN TAB (10) bez1 USER-COMMAND fkt1 DEFAULT SCREEN 101.
SELECTION-SCREEN TAB (19) bez2 USER-COMMAND fkt2 DEFAULT SCREEN 102.
SELECTION-SCREEN END OF   BLOCK a.

*VERARBEITUNGSANWEISUNGEN========================================
INITIALIZATION.
  bez1 = 'Flugnummer'.
  bez2 = 'Abflug-/Ankunftsort'.

AT SELECTION-SCREEN.
  MESSAGE s000 WITH 'Systemfeld SY-UCOMM: ' sy-ucomm.
