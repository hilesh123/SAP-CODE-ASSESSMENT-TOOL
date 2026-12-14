PROGRAM YSVMA_MAP_C800_000000000005 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YSVMA
****           by access of user GENTNERB
**** Generation date 20060227 at 201004
**** Refer to definition with customizing tables TCACS_MAP0/1/20/21 ****
************************************************************************
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000001
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000001
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001002_000001

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000002
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000002
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  * '100.000' .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YSVMA_S_DOCREM-REM_LEDAMNT'.
write DESTIN-REM_LEDAMNT to TRANS_VALUE left-justified.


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

ENDFORM.                             " YSVMA_E00001002_000002

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000003
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000003
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  * '100.000' .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YSVMA_S_DOCREM-REM_LEDAMNT'.
write DESTIN-REM_LEDAMNT to TRANS_VALUE left-justified.


CALL FUNCTION 'MESSAGE_STORE_WITH_DISPLAY'  "#EC CALLED
  EXPORTING
    ARBGB                         = 'CACS_CONDITIONS'
    MSGTY                         = 'I'
    MSGV1                         = SOURCE_FIELD
    MSGV2                         = DESTIN_FIELD
    MSGV3                         = TRANS_VALUE
    TXTNR                         = '003'
          .

* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_RATE = SOURCE-KBETR  * '0.010' .

SOURCE_FIELD ='KOMV-KBETR'.
DESTIN_FIELD ='YSVMA_S_DOCREM-REM_RATE'.
write DESTIN-REM_RATE to TRANS_VALUE left-justified.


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

ENDFORM.                             " YSVMA_E00001002_000003

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000004
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000004
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  * '1000.000' .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YSVMA_S_DOCREM-REM_LEDAMNT'.
write DESTIN-REM_LEDAMNT to TRANS_VALUE left-justified.


CALL FUNCTION 'MESSAGE_STORE_WITH_DISPLAY'  "#EC CALLED
  EXPORTING
    ARBGB                         = 'CACS_CONDITIONS'
    MSGTY                         = 'I'
    MSGV1                         = SOURCE_FIELD
    MSGV2                         = DESTIN_FIELD
    MSGV3                         = TRANS_VALUE
    TXTNR                         = '003'
          .

* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_RATE = SOURCE-KBETR  * '0.010' .

SOURCE_FIELD ='KOMV-KBETR'.
DESTIN_FIELD ='YSVMA_S_DOCREM-REM_RATE'.
write DESTIN-REM_RATE to TRANS_VALUE left-justified.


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

ENDFORM.                             " YSVMA_E00001002_000004

