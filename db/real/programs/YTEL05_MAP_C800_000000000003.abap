PROGRAM YTEL05_MAP_C800_000000000003 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YTEL05
****           by access of user GENTNERB
**** Generation date 20060321 at 100647
**** Refer to definition with customizing tables TCACS_MAP0/1/20/21 ****
************************************************************************
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003001_000001
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003001_000001
     USING    source STRUCTURE TCACS_REM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003001_000001

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003001_000002
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003001_000002
     USING    source STRUCTURE YTEL05_S_ACTM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003001_000002

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003001_000003
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003001_000003
     USING    source STRUCTURE YTEL05_S_CASM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003001_000003

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003001_000004
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003001_000004
     USING    source STRUCTURE YTEL05_S_INVM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003001_000004

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003001_000005
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003001_000005
     USING    source STRUCTURE YTEL05_S_OBJM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003001_000005

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003001_000006
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003001_000006
     USING    source STRUCTURE YTEL05_S_PARM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003001_000006

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003001_000007
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003001_000007
     USING    source STRUCTURE YTEL05_S_RELM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003001_000007

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003002_000008
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003002_000008
     USING    source STRUCTURE TCACS_REM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003002_000008

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003002_000009
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003002_000009
     USING    source STRUCTURE YTEL05_S_ACTM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003002_000009

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003002_000010
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003002_000010
     USING    source STRUCTURE YTEL05_S_CASM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003002_000010

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003002_000011
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003002_000011
     USING    source STRUCTURE YTEL05_S_INVM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003002_000011

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003002_000012
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003002_000012
     USING    source STRUCTURE YTEL05_S_OBJM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003002_000012

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003002_000013
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003002_000013
     USING    source STRUCTURE YTEL05_S_PARM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003002_000013

*&---------------------------------------------------------------------*
*&      Form  YTEL05_E00003002_000014
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL05_E00003002_000014
     USING    source STRUCTURE YTEL05_S_RELM
     CHANGING destin STRUCTURE YTEL05_S_PS_SCCD
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL05_E00003002_000014

