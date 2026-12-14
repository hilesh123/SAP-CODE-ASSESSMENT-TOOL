*****           Implementation of object type ZBUS2001             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      CURRENTEXTERNALPROJE LIKE PROJ-PSPID,
      CURRENTINTERNALPROJE LIKE PROJ-PSPNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZCREATE CHANGING CONTAINER.
  CALL TRANSACTION 'CJ20N'.

END_METHOD.

BEGIN_METHOD ZEDIT CHANGING CONTAINER.
SET PARAMETER ID 'PSP' FIELD OBJECT-KEY-CURRENTEXTERNALPROJE.
CALL TRANSACTION 'CJ20N' AND SKIP FIRST SCREEN.
END_METHOD.





