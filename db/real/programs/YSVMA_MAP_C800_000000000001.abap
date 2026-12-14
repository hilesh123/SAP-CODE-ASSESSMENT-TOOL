PROGRAM YSVMA_MAP_C800_000000000001 .
************************************************************************
************************************************************************
****          Generate FORM subroutine pool of CA-CS systems.       ****
****----------------------------------------------------------------****
****              ====> NEVER CHANGE manually !!  <====             ****
****----------------------------------------------------------------****
**** Generated for client 800 of application YSVMA
****           by access of user GENTNERB
**** Generation date 20060125 at 154319
**** Refer to definition with customizing tables TCACS_MAP0/1/20/21 ****
************************************************************************
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000001
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000001
     USING    source STRUCTURE CACS_S_SERVICE
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000000_000001

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000002
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000002
     USING    source STRUCTURE CACS_S_SERVICE
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


************************************************************************
* Remark: form routine will never be used!
************************************************************************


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

ENDFORM.                             " YSVMA_E00000000_000002

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000003
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000003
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

ENDFORM.                             " YSVMA_E00000000_000003

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000004
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000004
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

ENDFORM.                             " YSVMA_E00000000_000004

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000005
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000005
     USING    source STRUCTURE TCACS_RULESERV
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000000_000005

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000006
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000006
     USING    source STRUCTURE TCACS_RULESERV
     CHANGING destin STRUCTURE CACS_S_SERVICE
              done   TYPE      boolean_flg.


************************************************************************
* Remark: form routine will never be used!
************************************************************************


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

ENDFORM.                             " YSVMA_E00000000_000006

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000007
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000007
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

ENDFORM.                             " YSVMA_E00000000_000007

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000000_000008
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000000_000008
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

ENDFORM.                             " YSVMA_E00000000_000008

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000001_000009
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000001_000009
     USING    source STRUCTURE CACS_S_ORGDATA
     CHANGING destin STRUCTURE YSVMA_S_INVM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000001_000009

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000001_000010
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000001_000010
     USING    source STRUCTURE CACS_S_ORGDATA
     CHANGING destin STRUCTURE YSVMA_S_INVM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-PD_OE_ID IS INITIAL.
    DESTIN-PD_OE_ID = SOURCE-OE_ID  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000001_000010

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000001_000011
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000001_000011
     USING    source STRUCTURE CACS_S_ORGDATA
     CHANGING destin STRUCTURE YSVMA_S_INVM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-PD_OE_ID IS INITIAL.
    DESTIN-PD_OE_ID = SOURCE-OE_ID  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000001_000011

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000012
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000012
     USING    source STRUCTURE YSVMA_S_BUPM
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000012

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000013
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000013
     USING    source STRUCTURE YSVMA_S_BUPM
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000013

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000014
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000014
     USING    source STRUCTURE YSVMA_S_BUPM
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000014

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000015
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000015
     USING    source STRUCTURE YSVMA_S_BUPM
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000015

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000016
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000016
     USING    source STRUCTURE YSVMA_S_BUPM
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000016

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000017
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000017
     USING    source STRUCTURE YSVMA_S_BUPM
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000017

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000018
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000018
     USING    source STRUCTURE YSVMA_S_INVM
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000018

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000019
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000019
     USING    source STRUCTURE YSVMA_S_INVM
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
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

ENDFORM.                             " YSVMA_E00000002_000019

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000020
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000020
     USING    source STRUCTURE YSVMA_S_INVM
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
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

ENDFORM.                             " YSVMA_E00000002_000020

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000021
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000021
     USING    source STRUCTURE YSVMA_S_INVM
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000002_000021

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000022
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000022
     USING    source STRUCTURE YSVMA_S_INVM
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM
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

ENDFORM.                             " YSVMA_E00000002_000022

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000002_000023
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000002_000023
     USING    source STRUCTURE YSVMA_S_INVM
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM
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

ENDFORM.                             " YSVMA_E00000002_000023

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000003_000024
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000003_000024
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YSVMA_S_DOCPAY
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000003_000024

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000003_000025
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000003_000025
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YSVMA_S_DOCPAY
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

ENDFORM.                             " YSVMA_E00000003_000025

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000003_000026
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000003_000026
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YSVMA_S_DOCPAY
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


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000003_000026

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000003_000027
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000003_000027
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM_M
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000003_000027

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000003_000028
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000003_000028
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM_M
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

ENDFORM.                             " YSVMA_E00000003_000028

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000003_000029
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000003_000029
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YSVMA_S_DOCSEM_M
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


* -- INCLUDE CACSMAP_TYPE_2
*    "from_field" overwrites initial "to_field"
  IF DESTIN-GPART IS INITIAL.
    DESTIN-GPART = SOURCE-GPART  .
  ENDIF.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000003_000029

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000004_000030
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000004_000030
     USING    source STRUCTURE BUT000
     CHANGING destin STRUCTURE YSVMA_S_INVM
              done   TYPE      boolean_flg.

data: backup like CACS_S_VERSALL .

  MOVE-CORRESPONDING destin TO backup.

  MOVE-CORRESPONDING source TO destin.


  MOVE-CORRESPONDING backup TO destin.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000004_000030

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000004_000031
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000004_000031
     USING    source STRUCTURE BUT000
     CHANGING destin STRUCTURE YSVMA_S_INVM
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

ENDFORM.                             " YSVMA_E00000004_000031

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000004_000032
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000004_000032
     USING    source STRUCTURE BUT000
     CHANGING destin STRUCTURE YSVMA_S_INVM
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

ENDFORM.                             " YSVMA_E00000004_000032

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000004_000033
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000004_000033
     USING    source STRUCTURE CACS_CTRTBU
     CHANGING destin STRUCTURE YSVMA_S_INVM
              done   TYPE      boolean_flg.

data: backup like CACS_S_VERSALL .

  MOVE-CORRESPONDING destin TO backup.

  MOVE-CORRESPONDING source TO destin.


  MOVE-CORRESPONDING backup TO destin.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000004_000033

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00000004_000034
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00000004_000034
     USING    source STRUCTURE CACS_CTRTST
     CHANGING destin STRUCTURE YSVMA_S_INVM
              done   TYPE      boolean_flg.

data: backup like CACS_S_VERSALL .

  MOVE-CORRESPONDING destin TO backup.

  MOVE-CORRESPONDING source TO destin.


  MOVE-CORRESPONDING backup TO destin.

  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00000004_000034

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001001_000035
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001001_000035
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001001_000035

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001001_000036
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001001_000036
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001001_000036

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001001_000037
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001001_000037
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001001_000037

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001001_000038
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001001_000038
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001001_000038

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001001_000039
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001001_000039
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001001_000039

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001001_000040
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001001_000040
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-DVALUE_AMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YSVMA_S_DOCVAM-DVALUE_AMNT'.
write DESTIN-DVALUE_AMNT to TRANS_VALUE left-justified.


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

ENDFORM.                             " YSVMA_E00001001_000040

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001001_000041
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001001_000041
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCVAM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-DVALUE_AMNT = SOURCE-KWERT  .

DATA: SOURCE_FIELD LIKE SY-MSGV1,
      DESTIN_FIELD LIKE SY-MSGV2,
      TRANS_VALUE  LIKE SY-MSGV3.

SOURCE_FIELD ='KOMV-KWERT'.
DESTIN_FIELD ='YSVMA_S_DOCVAM-DVALUE_AMNT'.
write DESTIN-DVALUE_AMNT to TRANS_VALUE left-justified.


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

ENDFORM.                             " YSVMA_E00001001_000041

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000042
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000042
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001002_000042

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000043
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000043
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001002_000043

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000044
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000044
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001002_000044

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000045
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000045
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001002_000045

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000046
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000046
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001002_000046

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000047
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000047
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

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

ENDFORM.                             " YSVMA_E00001002_000047

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000048
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000048
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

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

ENDFORM.                             " YSVMA_E00001002_000048

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000049
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000049
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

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

ENDFORM.                             " YSVMA_E00001002_000049

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001002_000050
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001002_000050
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.

  MOVE-CORRESPONDING source TO destin.


* -- INCLUDE CACSMAP_TYPE_0
*    "from_field" overwrites "to_field", anyway
   DESTIN-REM_LEDAMNT = SOURCE-KWERT  .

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

ENDFORM.                             " YSVMA_E00001002_000050

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001003_000051
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001003_000051
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001003_000051

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001003_000052
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001003_000052
     USING    source STRUCTURE KOMK
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001003_000052

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001003_000053
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001003_000053
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001003_000053

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001003_000054
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001003_000054
     USING    source STRUCTURE KOMP
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001003_000054

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001003_000055
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001003_000055
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001003_000055

*&---------------------------------------------------------------------*
*&      Form  YSVMA_E00001003_000056
*&---------------------------------------------------------------------*
*      --> FROM_STRUC  Source structure, data is read from here
*      <-- TO_STRUC    Destination, data is copied hereto
*      <-- DONE        Administration variable
*----------------------------------------------------------------------*
FORM YSVMA_E00001003_000056
     USING    source STRUCTURE KOMV
     CHANGING destin STRUCTURE YSVMA_S_DOCREM
              done   TYPE      boolean_flg.


  DONE = 'X'.                        "mark form routine as used

ENDFORM.                             " YSVMA_E00001003_000056

