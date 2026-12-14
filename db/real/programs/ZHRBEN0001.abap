*****           Implementation of object type ZHRBEN0001           *****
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

IF OBJECT-KEY-PERNO IS INITIAL.
 GET PARAMETER ID 'PER' FIELD OBJECT-KEY-PERNO.
ENDIF.

SET PARAMETER ID 'PER' FIELD OBJECT-KEY-PERNO.
CALL TRANSACTION 'HRBEN0001'.
END_METHOD.

BEGIN_METHOD ZCREATE CHANGING CONTAINER.
SET PARAMETER ID 'PER' FIELD OBJECT-KEY-PERNO.
CALL TRANSACTION 'HRBEN0001'.
END_METHOD.




