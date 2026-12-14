*****           Implementation of object type ZBUS2172             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      PROJECT_DEFINITION_GUID LIKE BAPI_TS_GUID-PROJECT_DEFINITION_GUID,
  END OF KEY,
      EMAIL_ADDR TYPE SZA5_D0700-SMTP_ADDR,
      CONTINUE TYPE SYST-SUBRC.
END_DATA OBJECT. " Do not change.. DATA is generated

GET_PROPERTY EMAIL_ADDR CHANGING CONTAINER.

TYPES: BEGIN OF t_email_address,
         address LIKE soxna-fullname,
       END OF t_email_address.
DATA:  l_in_wf_userid TYPE wfsyst-initiator,
       l_in_userid    TYPE xubname.
DATA: it_email TYPE t_email_address OCCURS 0 WITH HEADER LINE.

  l_in_userid = 'NPDI-PJ'.

*-> get the email addr
CALL FUNCTION 'EFG_GEN_GET_USER_EMAIL'
  EXPORTING
    i_uname           = l_in_userid
  IMPORTING
    e_email_address   = it_email-address
  EXCEPTIONS
    not_qualified     = 1
    user_not_found    = 2
    address_not_found = 3
    OTHERS            = 4.

  move it_email-address to object-Email_Addr.
  SWC_SET_ELEMENT CONTAINER 'EMAIL_ADDR' OBJECT-EMAIL_ADDR.

END_PROPERTY.

GET_PROPERTY CONTINUE CHANGING CONTAINER.

DATA:
      ESPROJECTDEFINITIONDETAIL LIKE BAPI_TS_PROJECT_DEF_DETAIL,
      ESEXTENSIONOUT LIKE BAPIPAREX,
      ETNAME LIKE BAPI_TS_NAME OCCURS 0,
      ETDESCRIPTION LIKE BAPI_TS_DESCRIPTION OCCURS 0,
      ETSTATUS LIKE BAPI_TS_STATUS OCCURS 0,
      etauthorization like BAPI_TS_AUTHORIZATION_OUT occurs 0,
      RETURN LIKE BAPIRET2 OCCURS 0.
  CALL FUNCTION 'BAPI_BUS2172_GET_DETAIL'
    EXPORTING
      PROJECT_DEFINITION_GUID = OBJECT-KEY-PROJECT_DEFINITION_GUID
    IMPORTING
      ES_PROJECT_DEFINITION_DETAIL = ESPROJECTDEFINITIONDETAIL
      ES_EXTENSION_OUT = ESEXTENSIONOUT
    TABLES
      ET_NAME = ETNAME
      ET_DESCRIPTION = ETDESCRIPTION
      ET_STATUS = ETSTATUS
      et_authorization = etauthorization
      RETURN = RETURN
    EXCEPTIONS
      OTHERS = 01.

    oBJECT-CONTINUE = 4.
    if ESPROJECTDEFINITIONDETAIL-PROJECT_TYPE_TEXT
    = 'NPDI Development Project'.
      if ESPROJECTDEFINITIONDETAIL-RESPONSIBLE_NAME
      = 'Paul Project'.
        OBJECT-CONTINUE = 0.
      endif.
    endif.



  SWC_SET_ELEMENT CONTAINER 'Continue' OBJECT-CONTINUE.
END_PROPERTY.





