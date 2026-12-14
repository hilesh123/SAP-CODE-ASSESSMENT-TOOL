*****           Implementation of object type ZERC_CDCY            *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      PLVAR LIKE HROBJECT-PLVAR,
      OTYPE LIKE HROBJECT-OTYPE,
      HROBJID LIKE HROBJECT-OBJID,
  END OF KEY,
      EMAIL_ADDR TYPE SZA5_D0700-SMTP_ADDR,
      EMP_NAME TYPE ADDR3_DATA-NAME_TEXT,
      POSI_TEXT TYPE HRP1000-STEXT.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZTRIGGER_HIRED_WF CHANGING CONTAINER.
* find recipients, create event
  tables: hrp5131.
  data: xhrp5131 like hrp5131 occurs 0 with header line.
  data: event_key like SWEINSTCOU-objkey.
  data: HR_ADMIN like wfsyst-agent.
  swc_container local_container.
  swc_create_container local_container.
* move object-key to event_key.

*-> find Requisition from Candidacy
  data: NB_ID like hrp1001-varyf.        "requisition
  select single varyf into NB_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = object-key+2(2)    and
                 objid = object-key+4(8)    and
                 rsign = 'A'                and
                 relat = '654'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
*-> find HR_ADMIN for the Requisition
  NB_ID = NB_ID+2.
  select * into table xhrp5131
           from hrp5131
           where plvar = object-key(2)      and
                 otype = 'NB'               and
                 objid = NB_ID              and
                 begda <= syst-datum and
                 endda >= syst-datum and
                 role = '0095'.
*-> find URL of the Candidate, not the Candidacy
  data: cand_hrobject type HROBJECT.
  data: cand_overview_url type STRING.
  data: URL like BRFWBSETTINGS-url.
*move object-key to cand_hrobject.               "wrong. should move NA

  data: NA_ID like hrp1001-varyf.        "candidate
  select single varyf into NA_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = object-key+2(2)    and
                 objid = object-key+4(8)    and
                 rsign = 'B'                and
                 relat = '656'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
  move object-key(2) to cand_hrobject(2).
  move NA_ID to cand_hrobject+2(10).
  move cand_hrobject to event_key.   "send candidate, not candidacy
*move '01NB50003907' to req_hrobject.
  call method cl_hrrcf_global_context=>GET_URL_CAND_OVERVIEW
    EXPORTING
      p_cand_hrobject = cand_hrobject
    IMPORTING
      p_url          = cand_overview_url.
  cand_overview_url = cand_overview_url+4.

  concatenate
'http://iwdf1717.wdf.sap.corp:51180/sap(bD1lbiZjPTgwMCZkPW1pbg==)'
  cand_overview_url into url.

  data: USER_NAME like ADDR3_DATA-NAME_TEXT.
  data: uname like syst-uname.
  loop at xhrp5131 where sclas = 'US'.
    refresh local_container.
    concatenate 'US' xhrp5131-sobid into HR_ADMIN.
*-> find HR Admin's user name
    clear user_name.
    move xhrp5131-sobid to uname.
    CALL FUNCTION 'ZGET_USER_NAME'
      EXPORTING
        UNAME                 = uname
      IMPORTING
        FIRST_LAST_NAME       = user_name
      EXCEPTIONS
        OTHERS                = 1.
    swc_set_element local_container 'USER_NAME' user_name.
    swc_set_element local_container 'HR_ADMIN' HR_ADMIN.
    swc_set_element local_container 'URL' URL.
    CALL FUNCTION 'ZSWE_EVENT_CREATE'
      DESTINATION 'R/3_00_800'
      EXPORTING
        OBJTYPE                       = 'ERC_OBJECT'
        OBJKEY                        = event_key
        EVENT                         = 'HIRED'
      TABLES
        EVENT_CONTAINER               = local_container
      EXCEPTIONS
        OBJTYPE_NOT_FOUND             = 1
        OTHERS                        = 2.
  endloop.


END_METHOD.

BEGIN_METHOD DISPLAYPDF CHANGING CONTAINER.



END_METHOD.

GET_PROPERTY EMAIL_ADDR CHANGING CONTAINER.

*-> find Requisition from Candidacy
  data: NB_ID like hrp1001-varyf.        "requisition
  select single varyf into NB_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = object-key+2(2)    and
                 objid = object-key+4(8)    and
                 rsign = 'A'                and
                 relat = '654'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.

*-> find NA Candidate from NE Candidacy
  data: NA_ID like hrp1001-varyf.        "candidate
  select single varyf into NA_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = object-key+2(2)    and
                 objid = object-key+4(8)    and
                 rsign = 'B'                and
                 relat = '656'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
*-> find CP from NA Candidate
  data: CP_ID like hrp1001-varyf.
  NA_ID = NA_ID+2.
  select single varyf into CP_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = 'NA'               and
                 objid = NA_ID              and
                 rsign = 'A'                and
                 relat = '650'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
*-> find P from CP
  data: P_ID like hrp1001-varyf.
  CP_ID = CP_ID+2.
  select single varyf into P_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = 'CP'               and
                 objid = CP_ID              and
                 rsign = 'B'                and
                 relat = '209'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.

*-> find manager of P
*-> find applicant (=Pernr)'s manager's user ID
  TYPES: BEGIN OF t_email_address,
           address LIKE soxna-fullname,
         END OF t_email_address.
  DATA: it_email TYPE t_email_address OCCURS 0 WITH HEADER LINE.
  data: actor_tab like SWHACTOR occurs 0 with header line.
  swc_container lt_container.
  swc_create_container lt_container.
  swc_set_element lt_container 'Org_Object'  P_ID.
  CALL FUNCTION 'SWX_GET_MANAGER'
       TABLES
            actor_tab    = actor_tab
            ac_container = lt_container
       EXCEPTIONS
            nobody_found = 1
            OTHERS       = 2.
  loop at actor_tab where otype = 'US'.
*-> get the email addr
    CALL FUNCTION 'EFG_GEN_GET_USER_EMAIL'
         EXPORTING
           i_uname           = actor_tab-objid
         IMPORTING
           e_email_address   = it_email-address
         EXCEPTIONS
           not_qualified     = 1
           user_not_found    = 2
           address_not_found = 3
           OTHERS            = 4.
     if sy-subrc = 0.
       exit.
     endif.
  endloop.

  if it_email-address is initial.
*-> get the email addr
    CALL FUNCTION 'EFG_GEN_GET_USER_EMAIL'
         EXPORTING
           i_uname           = 'HRESOURCENA'
         IMPORTING
           e_email_address   = it_email-address
         EXCEPTIONS
           not_qualified     = 1
           user_not_found    = 2
           address_not_found = 3
           OTHERS            = 4.
  endif.

  move it_email-address to object-Email_Addr.
  SWC_SET_ELEMENT CONTAINER 'EMAIL_ADDR' OBJECT-EMAIL_ADDR.
END_PROPERTY.

GET_PROPERTY EMP_NAME CHANGING CONTAINER.

*-> find Requisition from Candidacy
  data: NB_ID like hrp1001-varyf.        "requisition
  select single varyf into NB_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = object-key+2(2)    and
                 objid = object-key+4(8)    and
                 rsign = 'A'                and
                 relat = '654'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.

*-> find NA Candidate from NE Candidacy
  data: NA_ID like hrp1001-varyf.        "candidate
  select single varyf into NA_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = object-key+2(2)    and
                 objid = object-key+4(8)    and
                 rsign = 'B'                and
                 relat = '656'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
*-> find CP from NA Candidate
  data: CP_ID like hrp1001-varyf.
  NA_ID = NA_ID+2.
  select single varyf into CP_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = 'NA'               and
                 objid = NA_ID              and
                 rsign = 'A'                and
                 relat = '650'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
*-> find P from CP
  data: P_ID like hrp1001-varyf.
  CP_ID = CP_ID+2.
  select single varyf into P_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = 'CP'               and
                 objid = CP_ID              and
                 rsign = 'B'                and
                 relat = '209'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.

*-> find US from P
  data: U_ID like syst-uname.
  P_ID = P_ID+2.
  select single usrid into U_ID
           from PA0105
           where pernr = p_ID               and
                 subty = '0001'             and
                 begda <= syst-datum and
                 endda >= syst-datum.

*-> find user name from US
  CALL FUNCTION 'ZGET_USER_NAME'
      EXPORTING
        UNAME                 = U_ID
      IMPORTING
        FIRST_LAST_NAME       = OBJECT-EMP_NAME
      EXCEPTIONS
        OTHERS                = 1.

  SWC_SET_ELEMENT CONTAINER 'EMP_NAME' OBJECT-EMP_NAME.
END_PROPERTY.

GET_PROPERTY POSI_TEXT CHANGING CONTAINER.

*-> find Requisition from Candidacy
  data: NB_ID like hrp1001-varyf.        "requisition
  select single varyf into NB_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = object-key+2(2)    and
                 objid = object-key+4(8)    and
                 rsign = 'A'                and
                 relat = '654'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.

*-> find Position from Requisition
  data: S_ID like hrp1001-varyf.        "position
  NB_ID = NB_ID+2.
  select single varyf into S_ID
           from hrp1001
           where plvar = object-key(2)      and
                 otype = 'NB'               and
                 objid = NB_ID              and
                 rsign = 'B'                and
                 relat = '657'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
*-> find Position Text
  S_ID = S_ID+2.
  select single stext into OBJECT-POSI_TEXT
           from hrp1000
           where plvar = object-key(2)      and
                 otype = 'S'                and
                 objid = S_ID               and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
  SWC_SET_ELEMENT CONTAINER 'POSI_TEXT' OBJECT-POSI_TEXT.
END_PROPERTY.
