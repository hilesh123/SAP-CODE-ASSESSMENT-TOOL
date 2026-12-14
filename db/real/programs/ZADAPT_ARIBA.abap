*&---------------------------------------------------------------------*
*& Report  ZADAPT_ARIBA
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT ZADAPT_ARIBA.

data: wa_meta type zmetadata_prop,
      lv_shared_secret_ref TYPE arbfnd_shared_secret_sysuuid,
      wa_ancred type arbfnd_c_ancred,
      wa_ccanid type arberp_c_ccanid,
      wa_plclnt type arbfnd_c_plclnt.

parameters: anid type arbfnd_c_ancred-cred_identity lower case obligatory,
            lv_pass TYPE rsecflds-data lower case obligatory,
            mail_uid type string lower case obligatory.
*            testurl type url.

perform check_system_non_cda.
perform set_ariba_credentials.
skip. uline. skip.
perform adapt_ariba_tables.

*&---------------------------------------------------------------------*
*&      Form  CHECK_SYSTEM_NON_CDA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CHECK_SYSTEM_NON_CDA .
  select single * from zmetadata_prop into wa_meta
  where field = 'clusterName'.
  if sy-subrc ne 0.
    message 'This is not a clone. Program is not executed here' type 'E'.
  endif.

ENDFORM.                    " CHECK_SYSTEM_NON_CDA
*&---------------------------------------------------------------------*
*&      Form  SET_ARIBA_CREDENTIALS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM SET_ARIBA_CREDENTIALS .
* Credentials for ARIBA network
  format color col_heading.
  Write: / 'Setting Credentials for ARIBA network'.
  format color col_background.
  try.
    CALL METHOD cl_arbfnd_secure_store=>insert_secure_store_item
                  EXPORTING
                    iv_password          = lv_pass
                  IMPORTING
                    ev_shared_secret_ref = lv_shared_secret_ref.
  catch cx_arbfnd_frw .
    sy-subrc = 4.
  endtry.
  if sy-subrc eq 0.
    write: / 'Successfully entered into Securestore'.
    wa_ancred-cred_domain = 'AN-ID'.
    wa_ancred-cred_identity = anid.
    wa_ancred-shared_secret = lv_shared_secret_ref.

    modify arbfnd_c_ancred from wa_ancred.

    if sy-subrc eq 0.
      write: / 'Successfully created credentials in table ARBFND_C_ANCRED'.
    else.
      write: / 'Error creating credentials in table ARBFND_C_ANCRED'.
    endif.
  else.
    write: / 'Error entering into Securestore'.
  endif.




ENDFORM.                    " SET_ARIBA_CREDENTIALS
*&---------------------------------------------------------------------*
*&      Form  ADAPT_ARIBA_TABLES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ADAPT_ARIBA_TABLES .
* Assign company code
  format color col_heading.
  Write: / 'Assigning company code to ANID'.
  format color col_background.
  wa_ccanid-cred_domain = 'AN-ID'.
  wa_ccanid-cred_identity = anid.
  wa_ccanid-bukrs = '3000'.
  insert arberp_c_ccanid from wa_ccanid.
  if sy-subrc eq 0.
    write: / 'Successfully assigned company code in table ARBERP_C_CCANID'.
  else.
    write: / 'Error assigning company code in table ARBERP_C_CCANID'.
  endif.
* Polling Agent
format color col_heading.
  Write: / 'Create entries for polling agent'.
  format color col_background.
  wa_plclnt-cred_domain = 'AN-ID'.
  wa_plclnt-cred_identity = anid.
  wa_plclnt-system_id = 'T90CLNT090'.
  wa_plclnt-max_messages = 10.
  wa_plclnt-cxml_msg_type = 'CONF'.
  wa_plclnt-lp_name = 'OUT_POLLCLNT_ORDCONF'.
  modify arbfnd_c_plclnt from wa_plclnt.
  if sy-subrc eq 0.
    write: / 'Successfully created CONF entry in table ARBFND_C_PLCNTL'.
  else.
    write: / 'Error creating CONF entry in table ARBFND_C_PLCNTL'.
  endif.
  wa_plclnt-cxml_msg_type = 'INVC'.
  wa_plclnt-lp_name = 'OUT_POLLCLNT_INVC'.
  modify arbfnd_c_plclnt from wa_plclnt.
  if sy-subrc eq 0.
    write: / 'Successfully created INVC entry in table ARBFND_C_PLCNTL'.
  else.
    write: / 'Error creating INVC entry in table ARBFND_C_PLCNTL'.
  endif.
  wa_plclnt-cxml_msg_type = 'SHIP'.
  wa_plclnt-lp_name = 'OUT_POLLCLNT_SHIPNOT'.
  modify arbfnd_c_plclnt from wa_plclnt.
  if sy-subrc eq 0.
    write: / 'Successfully created SHIP entry in table ARBFND_C_PLCNTL'.
  else.
    write: / 'Error creating SHIP entry in table ARBFND_C_PLCNTL'.
  endif.
ENDFORM.                    " ADAPT_ARIBA_TABLES
