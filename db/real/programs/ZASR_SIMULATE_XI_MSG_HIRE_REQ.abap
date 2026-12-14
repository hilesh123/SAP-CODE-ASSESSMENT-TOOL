*&---------------------------------------------------------------------*
*& Report  ZASR_SIMULATE_XI_MSG_HIRE_REQ
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZASR_SIMULATE_XI_MSG_HIRE_REQ.

types: begin of stru,
        sign,
        option(2),
        low type otjid,
        high type otjid,
       end of stru.

DATA input TYPE hrasr_hire_request.
DATA hire TYPE hrasr_hire.


DATA: class_name TYPE seoclsname.
DATA hire_request TYPE REF TO ii_hrasr_hire_request_in.

DATA: lt_cand_transfers type standard table of ZEREC_DATA_TRANS,
      ls_cand_transfer  type ZEREC_DATA_TRANS,
      ls_trans_range    type stru,
      lt_trans_range    type standard table of stru,
      lt_5140           type STANDARD TABLE OF RCF_S_DATA_TRANSFER_ACT_TXT,
      ls_hrobject       type hrobject,
      ls_cand_hrobject  type hrobject,
      lv_pernr_id       type p_pernr.
*
data: ls_cp_data  type BAPIBUS1006_CENTRAL_PERSON,
      ls_addr     type RCF_S_ADDRESSDATA_BP,
      ls_tel      type RCF_S_TELEFONDATA_BP,
      ls_email    type RCF_S_EMAILDATA_BP.
*
data: lo_cdcy_bl        type ref to CL_HRRCF_CANDIDACY_BL,
      lo_appl_bl        type ref to CL_HRRCF_APPLICATION_BL,
      lo_cand_bp_bl     type REF TO CL_HRRCF_CANDIDATE_BUPA_BL.

field-symbols: <trans> type zerec_data_trans,
               <5140>  type RCF_S_DATA_TRANSFER_ACT_TXT.

*class_name = 'ZCL_HRASR_HIRE_REQUEST_IN'.
*class_name = 'ZCL_HRASR_HIRE_REQUEST_IN_XI'.
*class_name = 'CL_HRASR_HIRE_REQUEST_IN'.
class_name = 'CL_HRASR_HIRE_REQUEST_IN'.
*delete from ZEREC_DATA_TRANS.
CREATE OBJECT hire_request TYPE (class_name).

******** candidate party
*******PARAMETERS pcandid TYPE p_pernr DEFAULT '12345678'.
*******
******** employee party
*******PARAMETERS pcurrper TYPE p_pernr. "current pernr
*******PARAMETERS pformper TYPE p_pernr. "former pernr
*******PARAMETERS pfirstnm TYPE text40 DEFAULT 'Charles'.  "first name
*******parameters pmidnm type text40.    "middle name
*******PARAMETERS plastnm TYPE text40 DEFAULT 'Candidate'.   "last name
*******PARAMETERS pbod TYPE gbdat DEFAULT '19500501'.       "date of birth
*******PARAMETERS pgender TYPE gesch DEFAULT '1'.    "gender (0 = not known; 1 = male;  2 = female; 9 = not specified)
*******
******** work agreement
*******PARAMETERS pwstart TYPE d DEFAULT sy-datum.
*******PARAMETERS pwend TYPE d.
*******PARAMETERS pworg TYPE orgeh.
*******PARAMETERS pwposit TYPE plans.
**********
** Prepare E-Recruiting Data
** Data Source for Candidate Data
Select * from ZEREC_DATA_TRANS into table lt_cand_transfers
where hire_date eq sy-datum.
*
ls_trans_range-sign = 'I'.
ls_trans_range-option = 'EQ'.
Loop at lt_cand_transfers assigning <trans>.
  clear ls_trans_range-low.
  CONCATENATE <trans>-otype <trans>-objid into ls_trans_range-low.
  CONDENSE ls_trans_range-low.
  append ls_trans_range to lt_trans_range.
endloop.
*
if lt_trans_range is not initial.
  select plvar otype objid hire_date HIRING_ORGUNIT NEW_POSITION
  from hrp5140
  into CORRESPONDING FIELDS OF TABLE lt_5140
  where otjid not in lt_trans_range
  and hire_date eq sy-datum
  and status eq '1'.
else.
  select plvar otype objid hire_date HIRING_ORGUNIT NEW_POSITION
  from hrp5140
  into CORRESPONDING FIELDS OF TABLE lt_5140
  where hire_date eq sy-datum
  and status eq '1'.
endif.
*
CALL METHOD CL_HRRCF_CANDIDACY_BL=>GET_INSTANCE
  RECEIVING
    RETURN = lo_cdcy_bl.
*
CALL METHOD CL_HRRCF_APPLICATION_BL=>GET_INSTANCE
  RECEIVING
    RETURN = lo_appl_bl.
*
CALL METHOD CL_HRRCF_CANDIDATE_BUPA_BL=>GET_INSTANCE
  RECEIVING
    RETURN = lo_cand_bp_bl.


Loop at lt_5140 ASSIGNING <5140>.
  MOVE-CORRESPONDING <5140> to ls_hrobject.
  MOVE-CORRESPONDING <5140> to ls_cand_transfer.
  clear: ls_cand_hrobject, input-hire_request.
  case <5140>-otype.
    when 'NE'. "Candidacy
      TRY.
          CALL METHOD LO_CDCY_BL->GET_CANDIDATE
            EXPORTING
              PS_CDCY_HROBJECT = ls_hrobject
            IMPORTING
              PS_CAND_HROBJECT = ls_cand_hrobject
              p_employeeid     = lv_pernr_id.
        CATCH CX_HRRCF.
*- Ignore.
          continue.
      ENDTRY.
    when 'ND'. "Application
      TRY.
          CALL METHOD LO_APPL_BL->GET_CANDIDATE
            EXPORTING
              PS_APPL_HROBJECT = ls_hrobject
            IMPORTING
              P_CAND_HROBJECT  = ls_cand_hrobject
              p_employeeid     = lv_pernr_id.
        CATCH CX_HRRCF .
*- Ignore.
          continue.
      ENDTRY.
  endcase.
*-
  TRY.
      CALL METHOD LO_CAND_BP_BL->GET_PERS_DATA
        EXPORTING
          PS_CAND_HROBJECT     = ls_cand_hrobject
        IMPORTING
          PS_CENTRALDATAPERSON = LS_CP_DATA.
*
      CALL METHOD LO_CAND_BP_BL->GET_PREFERRED_CONTACT_DATA
        EXPORTING
          PS_CAND_HROBJECT = ls_cand_hrobject
        IMPORTING
          PS_ADDRESSDATA   = ls_addr
          PS_TELEFONDATA   = ls_tel
          PS_EMAILDATA     = ls_email.

    CATCH CX_HRRCF .
*- Ignore
      CONTINUE.
  ENDTRY.
*  input-hire_request-hire-candidate_party-id-value = ls_cand_hrobject-objid.
*  input-hire_request-hire-employee_party-id-value = lv_pernr_id.
  input-hire_request-hire-employee_party-name-given_name = ls_cp_data-firstname.
  input-hire_request-hire-employee_party-name-family-family_name = ls_cp_data-lastname.
  input-hire_request-hire-employee_party-birth_date = ls_cp_data-birthdate.
* Gender
  CASE ls_cp_data-sex.
    WHEN ' '. "unknown
      input-hire_request-hire-employee_party-gender_code =  ' '.
    WHEN '1'. "female
      input-hire_request-hire-employee_party-gender_code = '2'.
    WHEN '2'. "male
      input-hire_request-hire-employee_party-gender_code = '1'.
    WHEN OTHERS. "should not occur
      input-hire_request-hire-employee_party-gender_code = ' '.
  ENDCASE.
*
  input-hire_request-hire-work_agreement-start_date = sy-datum.
  input-hire_request-hire-work_agreement-reporting_line_unit-id-value = <5140>-hiring_orgunit.
  input-hire_request-hire-work_agreement-position-id-value = <5140>-new_position.

  input-hire_request-hire-employee_party-address-physical_address-country_code = ls_addr-countryiso.
  input-hire_request-hire-employee_party-address-physical_address-street_postal_code =  ls_addr-postl_cod1.
  input-hire_request-hire-employee_party-address-physical_address-city_name = ls_addr-city.
  input-hire_request-hire-employee_party-address-physical_address-street_name = ls_addr-street.
  input-hire_request-hire-employee_party-address-physical_address-house_id = ls_addr-HOUSE_NO.

*  input-hire_request-hire-employee_party-address-communication-telephone-number-subscriber_id = ls_tel-TELEPHONE.
*  input-hire_request-hire-employee_party-address-communication-telephone-number-extension_id = ls_tel-EXTENSION.
  input-hire_request-hire-employee_party-address-communication-email-address = ls_email-E_mail.

* Overwrite HR -Admin
*  input-hire_request-hire-employee_party-name-name_title = ls_cp_data-title_aca1.
   input-hire_request-hire-employee_party-address-physical_address-REGION_CODE =        ls_addr-region.
   input-hire_request-hire-employee_party-address-physical_address-country_code = ls_addr-country.
* End Overwrite

*
  CALL METHOD hire_request->execute_asynchronous
    EXPORTING
      input = input.
* Insert
  Insert ZEREC_DATA_TRANS FROM ls_cand_transfer.
* Means something was updated in the table
  if sy-subrc = 0.
*    delete from pa0105 where subty = '0001' and usrid = 'TABASCOT'.
*    delete from pa0105 where subty = '0010' and usrid = 'TABASCOT'.
    delete from pa0105 where subty = '0010' and uname = 'HRESOURCENA'.
  endif.
endloop.
**********
** candidate party
*IF pcandid IS NOT INITIAL.
*  input-hire_request-hire-candidate_party-id-value = pcandid.
*ENDIF.
*
** employee party
*IF pcurrper IS NOT INITIAL.
*  input-hire_request-hire-employee_party-id-value = pcurrper.
*ENDIF.
*IF pformper IS NOT INITIAL.
*  input-hire_request-hire-employee_party-former_id-value = pformper.
*ENDIF.
*
*IF pfirstnm IS NOT INITIAL.
*  input-hire_request-hire-employee_party-name-given_name = pfirstnm.
*ENDIF.
**input-hire_request-hire-employee_party-name-middle_name = ''.
*IF plastnm IS NOT INITIAL.
*  input-hire_request-hire-employee_party-name-family-family_name = plastnm.
*ENDIF.
*IF pbod IS NOT INITIAL.
*  input-hire_request-hire-employee_party-birth_date = pbod.
*ENDIF.
*IF pgender IS NOT INITIAL.
*  input-hire_request-hire-employee_party-gender_code = pgender.
*ENDIF.
*
** work agreement
*IF pwstart IS NOT INITIAL.
*  input-hire_request-hire-work_agreement-start_date = pwstart.
*ENDIF.
*IF pwend IS NOT INITIAL.
*  input-hire_request-hire-work_agreement-end_date = pwend.
*ENDIF.
*IF pworg IS NOT INITIAL.
*  input-hire_request-hire-work_agreement-reporting_line_unit-id-value = pworg.
*ENDIF.
*IF pwposit IS NOT INITIAL.
*  input-hire_request-hire-work_agreement-position-id-value = pwposit.
*ENDIF.
*
** adress - fixed
*input-hire_request-hire-employee_party-address-physical_address-country_code = 'DE'.
*input-hire_request-hire-employee_party-address-physical_address-street_postal_code =  '76122'.
*input-hire_request-hire-employee_party-address-physical_address-city_name = 'Karlsruhe'.
*input-hire_request-hire-employee_party-address-physical_address-street_name = 'Zum Turmberg'.
*input-hire_request-hire-employee_party-address-physical_address-house_id = '89'.
*input-hire_request-hire-employee_party-address-communication-telephone-number-subscriber_id = '4711'.
*input-hire_request-hire-employee_party-address-communication-telephone-number-extension_id = '6365'.
*input-hire_request-hire-employee_party-address-communication-email-address = 'rohit.mahajan@sap.com'.


*CALL METHOD hire_request->execute_asynchronous
*  EXPORTING
*    input = input.
