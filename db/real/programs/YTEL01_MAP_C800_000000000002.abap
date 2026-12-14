PROGRAM YTEL01_MAP_C800_000000000002 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YTEL01
****           by access of user WIESNER
**** Generation date 20031023 at 000000
**** Refer to definition with customizing tables TCACS_MAP0/1/20/21 ****
************************************************************************
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  YTEL01_E00001002_01
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL01_E00001002_01                                              "#
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YTEL01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL01_E00001002_01

*&---------------------------------------------------------------------*
*&      Form  YTEL01_E00001002_02
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL01_E00001002_02                                              "#
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YTEL01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL01_E00001002_02

*&---------------------------------------------------------------------*
*&      Form  YTEL01_E00001002_03
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL01_E00001002_03                                              "#
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YTEL01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL01_E00001002_03

*&---------------------------------------------------------------------*
*&      Form  YTEL01_E00001002_04
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL01_E00001002_04                                              "#
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YTEL01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL01_E00001002_04

*&---------------------------------------------------------------------*
*&      Form  YTEL01_E00001002_05
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL01_E00001002_05                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YTEL01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL01_E00001002_05

*&---------------------------------------------------------------------*
*&      Form  YTEL01_E00001002_06
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL01_E00001002_06                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YTEL01_S_DOCREM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YTEL01_S_DOCREM-REM_LEDAMNT'.
write SOURCE-KWERT to TRANS_VALUE left-justified.

CALL FUNCTION 'MESSAGE_STORE_WITH_DISPLAY'  "#EC CALLED
     EXPORTING
          ARBGB = 'CACS_CONDITIONS'
          MSGTY = 'I'
          MSGV1 = SOURCE_FIELD
          MSGV2 = DESTIN_FIELD
          MSGV3 = TRANS_VALUE
          TXTNR = '003'.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL01_E00001002_06

*&---------------------------------------------------------------------*
*&      Form  YTEL01_E00001002_07
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YTEL01_E00001002_07                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YTEL01_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YTEL01_S_DOCREM-REM_LEDAMNT'.
write SOURCE-KWERT to TRANS_VALUE left-justified.

CALL FUNCTION 'MESSAGE_STORE_WITH_DISPLAY'  "#EC CALLED
     EXPORTING
          ARBGB = 'CACS_CONDITIONS'
          MSGTY = 'I'
          MSGV1 = SOURCE_FIELD
          MSGV2 = DESTIN_FIELD
          MSGV3 = TRANS_VALUE
          TXTNR = '003'.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YTEL01_E00001002_07

