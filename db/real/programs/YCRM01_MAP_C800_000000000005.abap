PROGRAM YCRM01_MAP_C800_000000000005 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YCRM01
****           by access of user CARPENTER
**** Generation date 20050325 at 173255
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
     USING    source STRUCTURE KOMK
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


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000006

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000007
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000007
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000007

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000008
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000008
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000008

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000009
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000009
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000009

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000010
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000010
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000010

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000011
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000011
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YCRM01_S_DOCREM-REM_LEDAMNT'.
write SOURCE-KWERT to TRANS_VALUE left-justified.


CALL FUNCTION 'MESSAGE_STORE_WITH_DISPLAY'  "#EC CALLED
  EXPORTING
    ARBGB                         = 'CACS_CONDITIONS'
    MSGTY                         = 'I'
    MSGV1                         = SOURCE_FIELD
    MSGV2                         = DESTIN_FIELD
    MSGV3                         = TRANS_VALUE
    TXTNR                         = '003'
          .

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000011

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000012
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000012
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


************************************************************************
* Remark: form routine will never be used!
************************************************************************


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000012

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_000013
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_000013
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


************************************************************************
* Remark: form routine will never be used!
************************************************************************


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YCRM01_S_DOCREM-REM_LEDAMNT'.
write SOURCE-KWERT to TRANS_VALUE left-justified.


CALL FUNCTION 'MESSAGE_STORE_WITH_DISPLAY'  "#EC CALLED
  EXPORTING
    ARBGB                         = 'CACS_CONDITIONS'
    MSGTY                         = 'I'
    MSGV1                         = SOURCE_FIELD
    MSGV2                         = DESTIN_FIELD
    MSGV3                         = TRANS_VALUE
    TXTNR                         = '003'
          .

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_000013

