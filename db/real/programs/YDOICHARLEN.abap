*&---------------------------------------------------------------------*
*& Report  YDOICHARLEN                                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YDOICHARLEN                   .

SELECTION-SCREEN: BEGIN OF LINE .
PARAMETER       : CHARR RADIOBUTTON GROUP G1 .
SELECTION-SCREEN: COMMENT 3(6) CHART FOR FIELD CHARR .
PARAMETER       : CHAR(2) TYPE C .
SELECTION-SCREEN: END OF LINE .
SELECTION-SCREEN: BEGIN OF LINE .
PARAMETER       : HEXR RADIOBUTTON GROUP G1 .
SELECTION-SCREEN: COMMENT 3(6) HEXT FOR FIELD HEXR .
PARAMETER       : HEX(4) TYPE C .
SELECTION-SCREEN: END OF LINE .

DATA         : CLEN TYPE I .
FIELD-SYMBOLS: <HEX> .

INITIALIZATION .
CHART = 'Char:' .
HEXT  = 'Hex :' .

START-OF-SELECTION .

IF HEXR = 'X' .
  ASSIGN CHAR TO <HEX> TYPE 'X' .
  <HEX> = HEX .
ENDIF .

CLEN = CHARLEN( CHAR ) .

WRITE: / 'CHARLEN( ''' NO-GAP , CHAR NO-GAP , ''' ) = ' , CLEN .
