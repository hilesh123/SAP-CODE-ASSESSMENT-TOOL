*****           Implementation of object type ZZBUS2005            *****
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
  END OF KEY,
*     _aufk like aufk,
      SALESORDERITEM TYPE SWC_OBJECT.
END_DATA OBJECT. " Do not change.. DATA is generated



GET_PROPERTY SALESORDERITEM CHANGING CONTAINER.
DATA: PRODORDER TYPE SWC_OBJECT.
DATA:
  BEGIN OF VBAP_KEY,
    VBELN LIKE VBAP-VBELN,
    POSNR LIKE VBAP-POSNR,
  END OF VBAP_KEY.

* fill vbap_key with object-attributes
* vbap_key-vbeln = object-_aufk-kdauf.
* vbap_key-posnr = object-_aufk-kdpos.

  SWC_CREATE_OBJECT PRODORDER 'ZZBUS2005' OBJECT-KEY.
  SWC_GET_PROPERTY PRODORDER 'salesorderno'     VBAP_KEY-VBELN.
  SWC_GET_PROPERTY PRODORDER 'salesorderitemno' VBAP_KEY-POSNR.


* create object of type 'ZZVBAP2032' and put it into container:
  SWC_CREATE_OBJECT OBJECT-SALESORDERITEM 'ZZVBAP2032' VBAP_KEY.
  SWC_SET_ELEMENT CONTAINER 'SalesOrderItem' OBJECT-SALESORDERITEM.
END_PROPERTY.


