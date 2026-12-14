*&---------------------------------------------------------------------*
*& Report  YAK_405_06_SEL_SCREEN                                       *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YAK_405_06_SEL_SCREEN         .

NODES: SPFLI, SFLIGHT, SBOOK.

*SELECT-OPTIONS: deptime FOR spfli-deptime NO INTERVALS.


SELECTION-SCREEN BEGIN OF BLOCK PRICE WITH FRAME TITLE TEXT-001.

SELECTION-SCREEN: BEGIN OF LINE,
                  COMMENT 1(15) TEXT-002,
                  POSITION POS_LOW.

PARAMETERS: LIMIT_1 RADIOBUTTON GROUP PRI.

SELECTION-SCREEN: COMMENT 38(19) TEXT-003,
                  POSITION POS_HIGH.

PARAMETERS: LIMIT_2 RADIOBUTTON GROUP PRI.

SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK PRICE.


INITIALIZATION.
   CARRID-LOW = 'AA'.
   CARRID-HIGH = 'LH'.
   CARRID-OPTION = 'BT'.
   APPEND CARRID.


AT SELECTION-SCREEN ON BLOCK PRICE.
   IF LIMIT_1 = 'X'.
      MESSAGE E039(BCTRAIN).
   ENDIF.


START-OF-SELECTION.
   WRITE 'Liste'.
