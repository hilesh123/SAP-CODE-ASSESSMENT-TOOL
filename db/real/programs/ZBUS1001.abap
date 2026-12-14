*****           Implementation of object type ZBUS1001             *****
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

BEGIN_METHOD ANZEIGEN CHANGING CONTAINER.
  SET PARAMETER ID 'MAT' FIELD OBJECT-KEY-MATERIAL.
  CALL TRANSACTION 'MM02' AND SKIP FIRST SCREEN.
END_METHOD.

BEGIN_METHOD GETDATUM CHANGING CONTAINER.
tables: mara.
DATA:

      CREATEDON LIKE MARA-ERSDA.
  SET PARAMETER ID 'MAT' FIELD OBJECT-KEY-MATERIAL.

                         SELECT  * FROM  MARA
                                WHERE  MATNR  = object-key-material.

                         ENDSELECT.
break-point.
  SWC_SET_ELEMENT CONTAINER 'CreatedOn' mara-ersda.
END_METHOD.
