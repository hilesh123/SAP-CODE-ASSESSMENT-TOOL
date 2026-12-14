*****           Implementation of object type ZCATS                *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      ITEMID LIKE SWWWIHEAD-WI_ID,
  END OF KEY.
END_DATA OBJECT. " Do not change.. DATA is generated

BEGIN_METHOD ZINITIAL_APPROVE CHANGING CONTAINER.
data: workitemid like catsdb-workitemid.
data: trans_hr   like tcats-directhr.
data: mail       like  rcatstxx-rejection_mail.
if sy-uname = 'SOHN'. break-point. endif.

DATA: WORKITEMID_IMP LIKE OBJECT-KEY-ITEMID.
DATA: WI_CHCKWI LIKE SWWWIHEAD-WI_ID.
DATA: WORKITEM TYPE SWC_OBJECT.

  WORKITEMID_IMP = OBJECT-KEY-ITEMID.


*- get handle of actual workitem
  SWC_GET_ELEMENT CONTAINER '_WORKITEM' WORKITEM.

*- get workflow id
  SWC_GET_PROPERTY WORKITEM 'WorkitemReference' WI_CHCKWI.
  IF SY-SUBRC EQ 0 AND NOT WI_CHCKWI IS INITIAL.
    WORKITEMID_IMP = WI_CHCKWI.
  ENDIF.
  SWC_GET_ELEMENT CONTAINER 'WorkItemID' WORKITEMID_IMP.
*- invoke approval
* CALL FUNCTION 'CATS_WF_APPROVAL'
*    EXPORTING
*      WORKITEMID_IMP = WORKITEMID_IMP
*    TABLES
*      CONT_IMP = CONTAINER.
*- invoke approval
*   CALL FUNCTION 'CATS_WF_PARTIAL_APPROVAL'
*    EXPORTING
*     WORKITEMID_IMP = WORKITEMID_IMP
*    TABLES
*      CONT_IMP = CONTAINER.
*exit.

  DATA: PERNR_WF LIKE CATSFIELDS-PERNR,
        ENAME LIKE CATSFIELDS-ENAME,
        DATE  LIKE SY-DATUM,
        TIME  LIKE SY-UZEIT,
        UNAME LIKE SY-UNAME.
 DATA: PARTIAL_APPROVAL TYPE C.
* Makrodefinition for Container

* Transfer workitemid
*  WORKITEMID = WORKITEMID_IMP.

* FWE 763759 begin ****************************************************
* release lock on workitem
CALL FUNCTION 'DEQUEUE_E_WORKITEM'
  EXPORTING
*   MODE_SWWWIHEAD       = 'E'
*   CLIENT               = SY-MANDT
    WI_ID                = WORKITEMID_IMP.
*   X_WI_ID              = ' '
*   _SCOPE               = '3'
*   _SYNCHRON            = ' '
*   _COLLECT             = ' '

  SWC_GET_ELEMENT container 'TS_PERNR' PERNR_WF.
  SWC_GET_ELEMENT container 'TS_ENAME' ENAME.
  SWC_GET_ELEMENT container 'TS_DATE'  DATE.
  SWC_GET_ELEMENT container 'TS_TIME'  TIME.
  SWC_GET_ELEMENT container 'TS_UNAME' UNAME.




   submit RCATS_DISPLAY_ACTIVITIES
     with pnppernr eq pernr_wf
     with pnpbegda eq '19000101'
     with pnpendda eq '99991231'
     with ldbcatx  eq space
     with ldbcats  eq space
     with ldbcata  eq 'X'
     with ldbwitem eq WORKITEMID_IMP
     with ldbmail  eq mail
     with ldbhrtrf eq trans_hr
     with apprlite eq 'X'
   and return.


data: answer(1).
  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      TITLEBAR                    = 'Working Time '
*     DIAGNOSE_OBJECT             = ' '
      TEXT_QUESTION               = 'Approve or Reject'
      TEXT_BUTTON_1               = 'Approve'(001)
*     ICON_BUTTON_1               = ' '
      TEXT_BUTTON_2               = 'Reject'(002)
*     ICON_BUTTON_2               = ' '
*     DEFAULT_BUTTON              = '1'
      DISPLAY_CANCEL_BUTTON       = 'X'
*     USERDEFINED_F1_HELP         = ' '
*     START_COLUMN                = 25
*     START_ROW                   = 6
*     POPUP_TYPE                  =
*     IV_QUICKINFO_BUTTON_1       = ' '
*     IV_QUICKINFO_BUTTON_2       = ' '
    IMPORTING
      ANSWER                      = answer
*   TABLES
*     PARAMETER                   =
    EXCEPTIONS
      TEXT_NOT_FOUND              = 1
      OTHERS                      = 2.


* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.

 if answer = 'A'.
   exit_cancelled.
 elseif answer = '2'.
   exit.
 endif.

data: key like SWEINSTCOU-OBJKEY.
move WORKITEMID_IMP to key.
swc_set_element container 'WorkItemID' WORKITEMID_IMP.
*wc_set_element container 'Answer' Answer.

  CALL FUNCTION 'SWE_EVENT_CREATE'
    EXPORTING
      OBJTYPE                       = 'CATS'
      OBJKEY                        =  key
      EVENT                         = 'ZNEED_APPROVALS'
*      CREATOR                       = sy-uname.
*     TAKE_WORKITEM_REQUESTER       = ' '
*     START_WITH_DELAY              = ' '
*     START_RECFB_SYNCHRON          = ' '
*     NO_COMMIT_FOR_QUEUE           = ' '
*     DEBUG_FLAG                    = ' '
*     NO_LOGGING                    = ' '
*     IDENT                         =
*   IMPORTING
*     EVENT_ID                      =
    TABLES
      EVENT_CONTAINER               = container.
*   EXCEPTIONS
*     OBJTYPE_NOT_FOUND             = 1
*     OTHERS                        = 2
  commit work.









END_METHOD.

BEGIN_METHOD ZSECOND_APPROVE CHANGING CONTAINER.
DATA: WORKITEMID_IMP LIKE OBJECT-KEY-ITEMID.
DATA: WI_CHCKWI LIKE SWWWIHEAD-WI_ID.
DATA: WORKITEM TYPE SWC_OBJECT.

*  WORKITEMID_IMP = OBJECT-KEY-ITEMID.

*- get handle of actual workitem
* SWC_GET_ELEMENT CONTAINER '_WORKITEM' WORKITEM.
  SWC_GET_ELEMENT CONTAINER 'WorkItemID' WORKITEMID_IMP.


*- invoke approval
  CALL FUNCTION 'CATS_WF_APPROVAL'
    EXPORTING
      WORKITEMID_IMP = WORKITEMID_IMP
    TABLES
      CONT_IMP = CONTAINER.
if sy-uname = 'SOHN'. break-point. endif.



END_METHOD.

BEGIN_METHOD DISPLAY CHANGING CONTAINER.
  DATA KEY LIKE SWOTOBJID-OBJKEY.
  MOVE OBJECT-KEY TO KEY.
  CALL FUNCTION 'SWO_DIALOG_OBJECT_KEY_EDIT'
       EXPORTING
            DISPLAY = 'X'
            OBJTYPE = OBJECT-_OBJECTTYPENAME
            TITLE   = 'Objekt'(001)
            OBJKEY  = KEY.
END_METHOD.

BEGIN_METHOD TRIGGER_WF CHANGING CONTAINER.
data: workitemid like catsdb-workitemid.
data: trans_hr   like tcats-directhr.
data: mail       like  rcatstxx-rejection_mail.
if sy-uname = 'SOHN'. break-point. endif.

DATA: WORKITEMID_IMP LIKE OBJECT-KEY-ITEMID.
DATA: WI_CHCKWI LIKE SWWWIHEAD-WI_ID.
DATA: WORKITEM TYPE SWC_OBJECT.

  WORKITEMID_IMP = OBJECT-KEY-ITEMID.

*- get handle of actual workitem
  SWC_GET_ELEMENT CONTAINER '_WORKITEM' WORKITEM.

*- get workflow id
  SWC_GET_PROPERTY WORKITEM 'WorkitemReference' WI_CHCKWI.
  IF SY-SUBRC EQ 0 AND NOT WI_CHCKWI IS INITIAL.
    WORKITEMID_IMP = WI_CHCKWI.
  ENDIF.

  DATA: PERNR_WF LIKE CATSFIELDS-PERNR,
        ENAME LIKE CATSFIELDS-ENAME,
        DATE  LIKE SY-DATUM,
        TIME  LIKE SY-UZEIT,
        UNAME LIKE SY-UNAME.
 DATA: PARTIAL_APPROVAL TYPE C.
CALL FUNCTION 'DEQUEUE_E_WORKITEM'
  EXPORTING
*   MODE_SWWWIHEAD       = 'E'
*   CLIENT               = SY-MANDT
    WI_ID                = WORKITEMID_IMP.
*   X_WI_ID              = ' '
*   _SCOPE               = '3'
*   _SYNCHRON            = ' '
*   _COLLECT             = ' '

  SWC_GET_ELEMENT container 'TS_PERNR' PERNR_WF.
  SWC_GET_ELEMENT container 'TS_ENAME' ENAME.
  SWC_GET_ELEMENT container 'TS_DATE'  DATE.
  SWC_GET_ELEMENT container 'TS_TIME'  TIME.
  SWC_GET_ELEMENT container 'TS_UNAME' UNAME.


data: key like SWEINSTCOU-OBJKEY.
move WORKITEMID_IMP to key.
swc_set_element container 'WorkItemID' WORKITEMID_IMP.

  CALL FUNCTION 'SWE_EVENT_CREATE'
    EXPORTING
      OBJTYPE                       = 'CATS'
      OBJKEY                        =  key
      EVENT                         = 'ZNEED_APPROVALS'
*      CREATOR                       = sy-uname.
*     TAKE_WORKITEM_REQUESTER       = ' '
*     START_WITH_DELAY              = ' '
*     START_RECFB_SYNCHRON          = ' '
*     NO_COMMIT_FOR_QUEUE           = ' '
*     DEBUG_FLAG                    = ' '
*     NO_LOGGING                    = ' '
*     IDENT                         =
*   IMPORTING
*     EVENT_ID                      =
    TABLES
      EVENT_CONTAINER               = container.
*   EXCEPTIONS
*     OBJTYPE_NOT_FOUND             = 1
*     OTHERS                        = 2
  commit work.
END_METHOD.

BEGIN_METHOD ZCHECK_APPROVAL CHANGING CONTAINER.
tables: catsdb.
data: Second_WI_ID like SWWWIHEAD-wi_id.
data: key like SWEINSTCOU-OBJKEY.
data: loop_count like syst-tabix.
  SWC_GET_ELEMENT CONTAINER 'Second_WI_ID' Second_WI_ID.
*  SWC_GET_ELEMENT CONTAINER 'Loop_Count' Loop_Count.
   select single * from CATSDB
     where WORKITEMID = Second_WI_ID and
           status = '20'.
   if sy-subrc <> 0.
* create complete event
     move Second_WI_ID to key.
     CALL FUNCTION 'SWE_EVENT_CREATE'
       EXPORTING
         OBJTYPE                       = 'CATS'
         OBJKEY                        = key
         EVENT                         = 'COMPLETED'.
     commit work.
   endif.

*   loop_count = loop_count + 1.
*  SWC_SET_ELEMENT CONTAINER 'Loop_Count' Loop_Count.


END_METHOD.
