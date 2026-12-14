PROGRAM YSVMA_MAP_C800_000000000002 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YSVMA
****           by access of user GENTNERB
**** Generation date 20060227 at 150059
**** Refer to definition with customizing tables TCACS_MAP0/1/20/21 ****
************************************************************************
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001005_000001
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001005_000001
     USING    source STRUCTURE YSVMA_S_DOCVAM
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001005_000001

