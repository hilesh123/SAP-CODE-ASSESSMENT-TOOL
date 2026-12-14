*****           Implementation of object type ZBUS2075             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      ORDERID LIKE AUFK-AUFNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD RELEASE CHANGING CONTAINER.

   CALL FUNCTION 'Z_KAUF_ORDER_RELEASE'
        EXPORTING
             ORDER =  OBJECT-KEY-ORDERID.


END_METHOD.
