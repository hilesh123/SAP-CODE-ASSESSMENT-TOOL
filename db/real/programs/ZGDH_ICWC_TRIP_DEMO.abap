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
      PERSONNELNUMBER LIKE BAPIEMPL-PERNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD TRIP_TRANSACTION CHANGING CONTAINER.
  data: return type bapireturn,
        personnelnumber type bapiempl-pernr.
  CALL FUNCTION 'Z_SP_TRIP_ORIG_INTERACTIVE'
    EXPORTING
      EMPLOYEENUMBER = object-key-personnelnumber
    IMPORTING
      RETURN = return
    EXCEPTIONS
      OTHERS = 01.
  CASE SY-SUBRC.
    WHEN 0.            " OK
    WHEN OTHERS.       " to be implemented
  ENDCASE.
  swc_set_element container 'Return' return.
END_METHOD.

BEGIN_METHOD TRIP_GENERAL CHANGING CONTAINER.
DATA:
      PERSONNELNUMBER TYPE BAPIEMPL-PERNR,
      RETURN LIKE BAPIRETURN.
  CALL FUNCTION 'Z_SP_TRIP_INTERACTIVE'
    EXPORTING
      EMPLOYEENUMBER = object-key-personnelnumber
    IMPORTING
      RETURN = RETURN
    EXCEPTIONS
      OTHERS = 01.
  CASE SY-SUBRC.
    WHEN 0.            " OK
    WHEN OTHERS.       " to be implemented
  ENDCASE.
  SWC_SET_ELEMENT CONTAINER 'Return' RETURN.
END_METHOD.
