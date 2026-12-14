*****           Implementation of object type ZBUS1080             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      MATERIAL LIKE MAST-MATNR,
      PLANT LIKE MAST-WERKS,
      BOMUSAGE LIKE MAST-STLAN,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated
