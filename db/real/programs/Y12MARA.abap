*****           Implementation of object type Y12MARA              *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      MATERIAL LIKE MARA-MATNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated
