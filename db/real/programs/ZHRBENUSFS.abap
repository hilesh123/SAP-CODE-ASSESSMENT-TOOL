*****           Implementation of object type ZHRBENUSFS           *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      PERNO LIKE PAKEY-PERNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated


BEGIN_METHOD ZDISPLAY CHANGING CONTAINER.
CALL TRANSACTION 'HRBENUSFSACLM'.
END_METHOD.
