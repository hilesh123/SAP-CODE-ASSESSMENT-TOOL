*****           Implementation of object type ZERCOBJECT           *****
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
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZTRIGGERWF CHANGING CONTAINER.
* find recipients, create event
  tables: hrp5131.
  data: xhrp5131 like hrp5131 occurs 0 with header line.
  data: event_key like SWEINSTCOU-objkey.
  data: Interviewer_UID like wfsyst-agent.
  swc_container local_container.
  swc_create_container local_container.
  move object-key to event_key.
  select * into table xhrp5131
           from hrp5131
           where plvar = object-key-plvar and
                 otype = object-key-otype and
                 objid = object-key-hrobjid and
                 begda <= syst-datum and
                 endda >= syst-datum and
                 role = '0090'.

data: req_hrobject type HROBJECT.
data: req_overview_url type STRING.
data: URL like BRFWBSETTINGS-url.
move object-key to req_hrobject.
*move '01NB50003907' to req_hrobject.
call method cl_hrrcf_global_context=>get_url_req_data_overview
  EXPORTING
    p_req_hrobject = req_hrobject
  IMPORTING
    p_url          = req_overview_url.
req_overview_url = req_overview_url+4.

concatenate
'http://iwdf1717.wdf.sap.corp:51180/sap(bD1lbiZjPTgwMCZkPW1pbg==)'
req_overview_url into url.

  data: USER_NAME like ADDR3_DATA-NAME_TEXT.
  loop at xhrp5131 where sclas = 'US'.
    refresh local_container.
    concatenate 'US' xhrp5131-sobid into Interviewer_UID.
    swc_set_element local_container 'INTERVIEWER_UID' Interviewer_UID.
    swc_set_element local_container 'URL' URL.

*-> find user name
    clear user_name.
    data: uname like syst-uname.
    move xhrp5131-sobid to uname.
    CALL FUNCTION 'ZGET_USER_NAME'
      EXPORTING
        UNAME                 = uname
      IMPORTING
        FIRST_LAST_NAME       = user_name
      EXCEPTIONS
        OTHERS                = 1.
    swc_set_element local_container 'USER_NAME' user_name.

    CALL FUNCTION 'ZSWE_EVENT_CREATE'
      DESTINATION 'R/3_00_800'
      EXPORTING
        OBJTYPE                       = 'ERC_OBJECT'
        OBJKEY                        = event_key
        EVENT                         = 'Assigned'
      TABLES
        EVENT_CONTAINER               = local_container
      EXCEPTIONS
        OBJTYPE_NOT_FOUND             = 1
        OTHERS                        = 2.

  endloop.
END_METHOD.


BEGIN_METHOD ZTRIGGERWF_APP CHANGING CONTAINER.
* find recipients, create event
  tables: hrp5132,
          hrp5133,
          hrp1001.
  data: event_key like SWEINSTCOU-objkey.
  data: candidate_PID like hrp1001-varyf.
  data: NA_ID like hrp1001-varyf.
  data: CP_ID like hrp1001-varyf.
  data: p_id like hrp1001-varyf.
  data: Pernr(8) type n.
  swc_container local_container.
  swc_container lt_container.
  swc_create_container local_container.
  swc_create_container lt_container.

  select single varyf into NA_ID
           from hrp1001
           where plvar = object-key-plvar and
                 otype = object-key-otype and
                 objid = object-key-hrobjid and
                 rsign = 'B'                and
                 relat = '651'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
  na_id = na_id+2.
  select single varyf into CP_ID
           from hrp1001
           where plvar = object-key-plvar   and
                 otype = 'NA'               and
                 objid = na_id              and
                 rsign = 'A'                and
                 relat = '650'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
  cp_id = cp_id+2.
  select single varyf into p_id
           from hrp1001
           where plvar = object-key-plvar   and
                 otype = 'CP'               and
                 objid = cp_id              and
                 rsign = 'B'                and
                 relat = '209'              and
                 istat = '1'                and
                 begda <= syst-datum and
                 endda >= syst-datum.
  pernr = p_id+2.
  move object-key to event_key.
  refresh local_container.
  swc_set_element local_container 'Pernr' pernr.

*-> find applicant (=Pernr)'s manager's user name
  data: actor_tab like SWHACTOR occurs 0 with header line.
  data: USER_NAME like ADDR3_DATA-NAME_TEXT.
  data: P_objid like hrp1000-otjid.
  concatenate 'P' pernr into p_objid separated by space.
  swc_set_element lt_container 'Org_Object'  P_objid.
  CALL FUNCTION 'SWX_GET_MANAGER'
       DESTINATION 'R/3_00_800'
       TABLES
            actor_tab    = actor_tab
            ac_container = lt_container
       EXCEPTIONS
            nobody_found = 1
            OTHERS       = 2.
  loop at actor_tab where otype = 'US'.
    clear user_name.
    CALL FUNCTION 'ZGET_USER_NAME'
      EXPORTING
        UNAME                 = actor_tab-objid
      IMPORTING
        FIRST_LAST_NAME       = user_name
      EXCEPTIONS
        OTHERS                = 1.
    swc_set_element local_container 'USER_NAME' user_name.
    exit.
  endloop.

*-> find URL
data: App_hrobject type HROBJECT.
data: App_overview_url type STRING.
data: URL like BRFWBSETTINGS-url.
move object-key to app_hrobject.
call method cl_hrrcf_global_context=>GET_URL_APPL_DATA_OVERVIEW
  EXPORTING
    P_APPL_HROBJECT = app_hrobject
  IMPORTING
    p_url          = app_overview_url.
app_overview_url = app_overview_url+4.
concatenate
'http://iwdf1717.wdf.sap.corp:51180/sap(bD1lbiZjPTgwMCZkPW1pbg==)'
app_overview_url into url.
    swc_set_element local_container 'URL' URL.

*-> create event
    CALL FUNCTION 'ZSWE_EVENT_CREATE'
      DESTINATION 'R/3_00_800'
      EXPORTING
        OBJTYPE                       = 'ERC_OBJECT'
        OBJKEY                        = event_key
        EVENT                         = 'App_Created'
      TABLES
        EVENT_CONTAINER               = local_container
      EXCEPTIONS
        OBJTYPE_NOT_FOUND             = 1
        OTHERS                        = 2.

END_METHOD.

BEGIN_METHOD ZTRIGGER_HIRED_WF CHANGING CONTAINER.
* find recipients, create event
* tables: hrp5131.
  data: xhrp5131 like hrp5131 occurs 0 with header line.
  data: event_key like SWEINSTCOU-objkey.
  data: HR_ADMIN like wfsyst-agent.
  swc_container local_container.
  swc_create_container local_container.
  move object-key to event_key.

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
