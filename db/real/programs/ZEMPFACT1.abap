*****           Implementation of object type ZEMPFACT             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      PERSNO LIKE PA0000-PERNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZDISPLAY CHANGING CONTAINER.

IF OBJECT-KEY-PERSNO IS INITIAL.
 GET PARAMETER ID 'PER' FIELD OBJECT-KEY-PERSNO.
ENDIF.
SET PARAMETER ID 'PER' FIELD OBJECT-KEY-PERSNO.
CALL TRANSACTION 'ZPS_EMPFACT' AND SKIP FIRST SCREEN.
END_METHOD.

