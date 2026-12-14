*****           Implementation of object type Z_BUS2088            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      NUMBER LIKE AUFK-AUFNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD CREATEWITHDATADIALOG CHANGING CONTAINER.
DATA: TCODE     LIKE TSTC-TCODE,
      PM_AUFART LIKE AUFPAR-PM_AUFART,
      WERKS     LIKE CAUFVD-WERKS,
      KUNUM     LIKE VIQMEL-KUNUM,
      AUFNR     like caufvd-aufnr,
      EQUNR     like CAUFVD-equnr,
      GSBER     like CAUFVD-gsber,
      VAPLZ     like CAUFVD-vaplz.


data: ls_bdcdata    type bdcdata,
      lt_bdcdata    type table of bdcdata initial size 5,
      ls_ctu_params type ctu_params,
      lt_messtab    type table of BDCMSGCOLL initial size 5.


* Get data from the container filled via the data flow
* TCODE = 'IW31'.
  SWC_GET_ELEMENT CONTAINER 'TRANSACTIONCODE' TCODE.
  SWC_GET_ELEMENT CONTAINER 'ORDERTYPE'       PM_AUFART.
  SWC_GET_ELEMENT CONTAINER 'PLANT'           WERKS.
  SWC_GET_ELEMENT CONTAINER 'CUSTOMER'        KUNUM.
  SWC_GET_ELEMENT CONTAINER 'EQUIPMENTNO'     EQUNR.
  SWC_GET_ELEMENT CONTAINER 'BUSINESSAREA'    GSBER.
  SWC_GET_ELEMENT CONTAINER 'WORKCENTER'      VAPLZ.


* Build BDC map for IW31
* Start screen, set plant
  clear ls_bdcdata.
  ls_bdcdata-PROGRAM   = 'SAPLCOIH'.
  ls_bdcdata-DYNPRO    = '0100'.
  ls_bdcdata-DYNBEGIN  = 'X'.
  ls_bdcdata-FNAM      = 'CAUFVD-IWERK'.
  ls_bdcdata-FVAL      = WERKS.
  append ls_bdcdata to lt_bdcdata.

* Set equipment number in the first screen
   clear ls_bdcdata.
   ls_bdcdata-FNAM      = 'CAUFVD-EQUNR'.
   ls_bdcdata-FVAL      =  EQUNR.
   append ls_bdcdata to lt_bdcdata.

* Set business area in the first screen
   clear ls_bdcdata.
   ls_bdcdata-FNAM      = 'CAUFVD-GSBER'.
   ls_bdcdata-FVAL      =  GSBER.
   append ls_bdcdata to lt_bdcdata.


* Second screen, set customer
  clear ls_bdcdata.
  ls_bdcdata-PROGRAM   = 'SAPLCOIH'.
  ls_bdcdata-DYNPRO    = '3000'.
  ls_bdcdata-DYNBEGIN  = 'X'.
  ls_bdcdata-FNAM      = 'VIQMEL-KUNUM'.
  ls_bdcdata-FVAL      = KUNUM.
  append ls_bdcdata to lt_bdcdata.

* set the work center
   clear ls_bdcdata.
   ls_bdcdata-FNAM      = 'CAUFVD-VAPLZ'.
   ls_bdcdata-FVAL      =  VAPLZ.
   append ls_bdcdata to lt_bdcdata.


* Set parameters to control BDC behaviour
  ls_ctu_params-updmode  = 'A'.
  ls_ctu_params-cattmode = ' '.
  ls_ctu_params-defsize  = ' '.
  ls_ctu_params-racommit = 'X'.
  ls_ctu_params-nobinpt  = 'X'.
  ls_ctu_params-nobiend  = 'X'.
  ls_ctu_params-dismode  = 'E'.

* Clear the service order number
  clear aufnr.
  sET PARAMETER ID 'ANR' FIELD aufnr.
* Set the document type via parameter ID
  SET PARAMETER ID 'AAI' FIELD PM_AUFART.
  CALL TRANSACTION TCODE USING    lt_bdcdata
                         options  from ls_ctu_params
                         MESSAGES INTO lt_MESSTAB.

* get the object back, error if cancelled ...
  gET PARAMETER ID 'ANR' FIELD aufnr.
  if not aufnr is initial.
    swc_set_objectkey aufnr.
  else.
    EXIT_CANCELLED.
  endif.
END_METHOD.

BEGIN_METHOD EDIT CHANGING CONTAINER.
DATA:
  ORDERNUMBER LIKE CAUFVD-AUFNR.
  SWC_GET_ELEMENT CONTAINER 'Order' ORDERNUMBER.
  SET PARAMETER ID 'ANR' FIELD ORDERNUMBER.
  CALL TRANSACTION 'IW32' AND SKIP FIRST SCREEN.
  GET PARAMETER ID 'ANR' FIELD OBJECT-KEY-NUMBER.
END_METHOD.
