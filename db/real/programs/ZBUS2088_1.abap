*****           Implementation of object type ZBUS2088_1           *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      NUMBER LIKE AUFK-AUFNR,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZDISPLAY_CRM CHANGING CONTAINER.
  SET PARAMETER ID 'ANR' FIELD OBJECT-KEY-NUMBER.
  CALL TRANSACTION 'IW33' AND SKIP FIRST SCREEN.
  GET PARAMETER ID 'ANR' FIELD OBJECT-KEY-NUMBER.
END_METHOD.
