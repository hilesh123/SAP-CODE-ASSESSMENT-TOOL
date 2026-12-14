*****           Implementation of object type ZSP_TRIP             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      EMPLOYEENUMBER LIKE BAPIEMPL-PERNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD TRIPGENERAL CHANGING CONTAINER.
  data: return type bapireturn.
  CALL FUNCTION 'Z_SP_TRIP_INTERACTIVE'
    EXPORTING
      EMPLOYEENUMBER = object-key-employeenumber
    IMPORTING
      RETURN = return
    EXCEPTIONS
      OTHERS = 01.
  CASE SY-SUBRC.
    WHEN 0.            " OK
    WHEN OTHERS.       " to be implemented
  ENDCASE.
END_METHOD.
