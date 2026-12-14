PROGRAM YCRM01_MAP_C800_000000000004 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YCRM01
****           by access of user CARPENTER
**** Generation date 20050325 at 064718
**** Refer to definition with customizing tables TCACS_MAP0/1/20/21 ****
************************************************************************
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000001
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000001
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000001

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000002
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000002
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000002

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000003
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000003
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000003

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000004
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000004
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000004

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000005
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000005
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000005

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000006
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000006
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000006

