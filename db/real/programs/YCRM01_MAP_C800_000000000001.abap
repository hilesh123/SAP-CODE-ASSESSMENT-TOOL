PROGRAM YCRM01_MAP_C800_000000000001 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YCRM01
****           by access of user WIESNER
**** Generation date 20030602 at 095028
**** Refer to definition with customizing tables TCACS_MAP0/1/20/21 ****
************************************************************************
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_01
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_01                                              "#
     USING    source STRUCTURE CACS_S_SERVICE
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_01

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_02
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_02                                              "#
     USING    source STRUCTURE CACS_S_SERVICE
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_02

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_03
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_03                                              "#
     USING    source STRUCTURE CACS_S_SERVICE
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_03

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_04
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_04                                              "#
     USING    source STRUCTURE CACS_S_SERVICE
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_04

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_05
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_05                                              "#
     USING    source STRUCTURE CACS_S_SERVICE
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_05

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_06
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_06                                              "#
     USING    source STRUCTURE TCACS_RULESERV
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_06

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_07
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_07                                              "#
     USING    source STRUCTURE TCACS_RULESERV
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_07

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_08
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_08                                              "#
     USING    source STRUCTURE TCACS_RULESERV
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_08

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_09
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_09                                              "#
     USING    source STRUCTURE TCACS_RULESERV
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_09

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000000_10
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000000_10                                              "#
     USING    source STRUCTURE TCACS_RULESERV
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-LOG_SERVICE IS INITIAL.
    DESTIN-LOG_SERVICE = SOURCE-LOG_SERVICE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICETOOL IS INITIAL.
    DESTIN-SERVICETOOL = SOURCE-SERVICETOOL  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_ID IS INITIAL.
    DESTIN-SERVICE_ID = SOURCE-SERVICE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM1 IS INITIAL.
    DESTIN-SERVICE_PARAM1 = SOURCE-SERVICE_PARAM1  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM2 IS INITIAL.
    DESTIN-SERVICE_PARAM2 = SOURCE-SERVICE_PARAM2  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM3 IS INITIAL.
    DESTIN-SERVICE_PARAM3 = SOURCE-SERVICE_PARAM3  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM4 IS INITIAL.
    DESTIN-SERVICE_PARAM4 = SOURCE-SERVICE_PARAM4  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-SERVICE_PARAM5 IS INITIAL.
    DESTIN-SERVICE_PARAM5 = SOURCE-SERVICE_PARAM5  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000000_10

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000001_11
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000001_11                                              "#
     USING    source STRUCTURE CACS_S_ORGDATA
     CHANGING destin STRUCTURE YCRM01_S_INVM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000001_11

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000001_12
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000001_12                                              "#
     USING    source STRUCTURE CACS_S_ORGDATA
     CHANGING destin STRUCTURE YCRM01_S_INVM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-PD_OE_ID IS INITIAL.
    DESTIN-PD_OE_ID = SOURCE-OE_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-PD_OE_ID IS INITIAL.
    DESTIN-PD_OE_ID = SOURCE-OE_ID  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000001_12

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000001_13
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000001_13                                              "#
     USING    source STRUCTURE CACS_S_ORGDATA
     CHANGING destin STRUCTURE YCRM01_S_INVM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-PD_OE_ID IS INITIAL.
    DESTIN-PD_OE_ID = SOURCE-OE_ID  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000001_13

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_14
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_14                                              "#
     USING    source STRUCTURE YCRM01_S_BUPM
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_14

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_15
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_15                                              "#
     USING    source STRUCTURE YCRM01_S_BUPM
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_15

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_16
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_16                                              "#
     USING    source STRUCTURE YCRM01_S_BUPM
     CHANGING destin STRUCTURE YCRM01_S_DOCSEM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_16

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_17
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_17                                              "#
     USING    source STRUCTURE YCRM01_S_BUPM
     CHANGING destin STRUCTURE YCRM01_S_DOCSEM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_17

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_18
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_18                                              "#
     USING    source STRUCTURE YCRM01_S_INVM
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_18

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_19
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_19                                              "#
     USING    source STRUCTURE YCRM01_S_INVM
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-PART_POS IS INITIAL.
    DESTIN-PART_POS = SOURCE-PART_POS  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-INV_POS IS INITIAL.
    DESTIN-INV_POS = SOURCE-INV_POS  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-STATUS_WORK IS INITIAL.
    DESTIN-STATUS_WORK = SOURCE-STATUS_WORK  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTBU_ID IS INITIAL.
    DESTIN-CTRTBU_ID = SOURCE-CTRTBU_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-ROLE IS INITIAL.
    DESTIN-ROLE = SOURCE-ROLE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-DISTRIBUTE IS INITIAL.
    DESTIN-DISTRIBUTE = SOURCE-DISTRIBUTE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-FLG_REVERSED IS INITIAL.
    DESTIN-FLG_REVERSED = SOURCE-FLG_REVERSED  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTST_ID IS INITIAL.
    DESTIN-CTRTST_ID = SOURCE-CTRTST_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRT_TYPE IS INITIAL.
    DESTIN-CTRT_TYPE = SOURCE-CTRT_TYPE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-STCAGR_ID IS INITIAL.
    DESTIN-STCAGR_ID = SOURCE-STCAGR_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CON_CURR IS INITIAL.
    DESTIN-CON_CURR = SOURCE-CON_CURR  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-QUALIFICATION IS INITIAL.
    DESTIN-QUALIFICATION = SOURCE-QUALIFICATION  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART_CTRT IS INITIAL.
    DESTIN-GPART_CTRT = SOURCE-GPART_CTRT  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART_CTRT  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_19

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_20
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_20                                              "#
     USING    source STRUCTURE YCRM01_S_INVM
     CHANGING destin STRUCTURE YCRM01_S_DOCSEM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_20

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000002_21
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000002_21                                              "#
     USING    source STRUCTURE YCRM01_S_INVM
     CHANGING destin STRUCTURE YCRM01_S_DOCSEM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-STATUS_WORK IS INITIAL.
    DESTIN-STATUS_WORK = SOURCE-STATUS_WORK  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTBU_ID IS INITIAL.
    DESTIN-CTRTBU_ID = SOURCE-CTRTBU_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-FLG_REVERSED IS INITIAL.
    DESTIN-FLG_REVERSED = SOURCE-FLG_REVERSED  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTST_ID IS INITIAL.
    DESTIN-CTRTST_ID = SOURCE-CTRTST_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRT_TYPE IS INITIAL.
    DESTIN-CTRT_TYPE = SOURCE-CTRT_TYPE  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-STCAGR_ID IS INITIAL.
    DESTIN-STCAGR_ID = SOURCE-STCAGR_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CON_CURR IS INITIAL.
    DESTIN-CON_CURR = SOURCE-CON_CURR  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-QUALIFICATION IS INITIAL.
    DESTIN-QUALIFICATION = SOURCE-QUALIFICATION  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART_CTRT IS INITIAL.
    DESTIN-GPART_CTRT = SOURCE-GPART_CTRT  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART_CTRT  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000002_21

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000003_22
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000003_22                                              "#
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YCRM01_S_DOCPAY
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000003_22

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000003_23
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000003_23                                              "#
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YCRM01_S_DOCPAY
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTBU_ID IS INITIAL.
    DESTIN-CTRTBU_ID = SOURCE-CTRTBU_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTST_ID IS INITIAL.
    DESTIN-CTRTST_ID = SOURCE-CTRTST_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART_CTRT IS INITIAL.
    DESTIN-GPART_CTRT = SOURCE-GPART  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CON_CURR IS INITIAL.
    DESTIN-CON_CURR = SOURCE-CON_CURR  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-STATUS_WORK IS INITIAL.
    DESTIN-STATUS_WORK = SOURCE-STATUS_WORK  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000003_23

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000003_24
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000003_24                                              "#
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YCRM01_S_DOCSEM_M
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000003_24

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000003_25
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000003_25                                              "#
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YCRM01_S_DOCSEM_M
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTBU_ID IS INITIAL.
    DESTIN-CTRTBU_ID = SOURCE-CTRTBU_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CTRTST_ID IS INITIAL.
    DESTIN-CTRTST_ID = SOURCE-CTRTST_ID  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART_CTRT IS INITIAL.
    DESTIN-GPART_CTRT = SOURCE-GPART  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-CON_CURR IS INITIAL.
    DESTIN-CON_CURR = SOURCE-CON_CURR  .
  ENDIF.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-STATUS_WORK IS INITIAL.
    DESTIN-STATUS_WORK = SOURCE-STATUS_WORK  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000003_25

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000004_26
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000004_26                                              "#
     USING    source STRUCTURE BUT000
     CHANGING destin STRUCTURE YCRM01_S_INVM
              done   TYPE      boolean_flg.

data: backup like CACS_S_VERSALL .

  MOVE-CORRESPONDING destin TO backup.

  MOVE-CORRESPONDING source TO destin.


  MOVE-CORRESPONDING backup TO destin.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000004_26

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000004_27
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000004_27                                              "#
     USING    source STRUCTURE BUT000
     CHANGING destin STRUCTURE YCRM01_S_INVM
              done   TYPE      boolean_flg.

data: backup like CACS_S_VERSALL .

  MOVE-CORRESPONDING destin TO backup.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-PARTNER  .
  ENDIF.


  MOVE-CORRESPONDING backup TO destin.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000004_27

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000004_28
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000004_28                                              "#
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YCRM01_S_INVM
              done   TYPE      boolean_flg.

data: backup like CACS_S_VERSALL .

  MOVE-CORRESPONDING destin TO backup.

  MOVE-CORRESPONDING source TO destin.


  MOVE-CORRESPONDING backup TO destin.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000004_28

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00000004_29
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00000004_29                                              "#
     USING    source STRUCTURE CACS_CTRTST
     CHANGING destin STRUCTURE YCRM01_S_INVM
              done   TYPE      boolean_flg.

data: backup like CACS_S_VERSALL .

  MOVE-CORRESPONDING destin TO backup.

  MOVE-CORRESPONDING source TO destin.


  MOVE-CORRESPONDING backup TO destin.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00000004_29

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001001_30
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001001_30                                              "#
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YCRM01_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001001_30

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001001_31
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001001_31                                              "#
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001001_31

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001001_32
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001001_32                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001001_32

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001001_33
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001001_33                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-DVALUE_AMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YCRM01_S_DOCVAM-DVALUE_AMNT'.
write SOURCE-KWERT to TRANS_VALUE left-justified.

CALL FUNCTION 'MESSAGE_STORE_WITH_DISPLAY'  "#EC CALLED
     EXPORTING
          ARBGB = 'CACS_CONDITIONS'
          MSGTY = 'I'
          MSGV1 = SOURCE_FIELD
          MSGV2 = DESTIN_FIELD
          MSGV3 = TRANS_VALUE
          TXTNR = '003'.

* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-DVALUE_AMNT = SOURCE-KWERT  .

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YCRM01_S_DOCVAM-DVALUE_AMNT'.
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

ENDFORM.                             " YCRM01_E00001001_33

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001001_34
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001001_34                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-DVALUE_AMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YCRM01_S_DOCVAM-DVALUE_AMNT'.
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

ENDFORM.                             " YCRM01_E00001001_34

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_35
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_35                                              "#
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_35

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_36
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_36                                              "#
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_36

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_37
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_37                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_37

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_38
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_38                                              "#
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
          ARBGB = 'CACS_CONDITIONS'
          MSGTY = 'I'
          MSGV1 = SOURCE_FIELD
          MSGV2 = DESTIN_FIELD
          MSGV3 = TRANS_VALUE
          TXTNR = '003'.

* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YCRM01_S_DOCREM-REM_LEDAMNT'.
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

ENDFORM.                             " YCRM01_E00001002_38

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001002_39
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001002_39                                              "#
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
          ARBGB = 'CACS_CONDITIONS'
          MSGTY = 'I'
          MSGV1 = SOURCE_FIELD
          MSGV2 = DESTIN_FIELD
          MSGV3 = TRANS_VALUE
          TXTNR = '003'.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001002_39

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001003_40
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001003_40                                              "#
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001003_40

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001003_41
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001003_41                                              "#
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001003_41

*&---------------------------------------------------------------------*
*&      Form  YCRM01_E00001003_42
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YCRM01_E00001003_42                                              "#
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YCRM01_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YCRM01_E00001003_42

