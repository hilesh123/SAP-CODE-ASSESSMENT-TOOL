*****           Implementation of object type ZFKNA1               *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      CUSTOMERNO LIKE KNA1-KUNNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZMAIL CHANGING CONTAINER.
DATA:
      WAKUNNR TYPE KNA1-KUNNR,
      ITFINAL LIKE ZST_FINAL2 OCCURS 0.
  SWC_GET_ELEMENT CONTAINER 'WaKunnr' WAKUNNR.
  SWC_GET_TABLE CONTAINER 'ItFinal' ITFINAL.
  CALL FUNCTION 'ZMAIL'
    EXPORTING
      WA_KUNNR = WAKUNNR
    TABLES
      IT_FINAL = ITFINAL
    EXCEPTIONS
      OTHERS = 01.
  CASE SY-SUBRC.
    WHEN 0.            " OK
    WHEN OTHERS.       " to be implemented
  ENDCASE.
  SWC_SET_TABLE CONTAINER 'ItFinal' ITFINAL.
END_METHOD.
