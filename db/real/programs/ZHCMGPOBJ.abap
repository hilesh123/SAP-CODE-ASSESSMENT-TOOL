*****           Implementation of object type ZHCMGPOBJ            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      ASR_GUID LIKE T5ASRDOCCASELNK-CASE_GUID,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZSENDMAILWITHGPLINK CHANGING CONTAINER.
DATA:
      OBJNAME TYPE UMB_YS_PRINT_CAT-TEXT,
      USERNAME TYPE HRASR00_WF_MAPPING-FIELD_VALUE,
      EMAIL TYPE HRASR00_WF_MAPPING-FORM_FIELD_NAME.
  SWC_GET_ELEMENT CONTAINER 'Objname' OBJNAME.
  SWC_GET_ELEMENT CONTAINER 'USERNAME' USERNAME.
  SWC_GET_ELEMENT CONTAINER 'EMAIL' EMAIL.

data aobj type ASR_OBJECT_NAME.
aobj = OBJNAME.



CALL FUNCTION 'ZSENDMAIL_GP'
 EXPORTING
  OBJECTNAME       = aobj
   USERNAME         = username
   EMAIL            = email
          .


















END_METHOD.
