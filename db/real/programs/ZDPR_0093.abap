*****           Implementation of object type ZDPR_0093            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
      KEY LIKE SWOTOBJID-OBJKEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD SEND_MAIL CHANGING CONTAINER.
DATA:
      ISSUEID TYPE /IAM/D_I_ROOT-ISSUE_ID.
  SWC_GET_ELEMENT CONTAINER 'IssueID' ISSUEID.

  CALL FUNCTION 'ZDPR_9000000093_SEND_MAIL'
   CHANGING
     ISSUE_ID  = ISSUEID .

  SWC_SET_ELEMENT CONTAINER 'IssueID' ISSUEID.
END_METHOD.
