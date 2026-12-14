*****           Implementation of object type ZBUS7051             *****
INCLUDE <OBJECT>.
BEGIN_DATA OBJECT. " Do not change.. DATA is generated
* only private members may be inserted into structure private
DATA:
" begin of private,
"   to declare private attributes remove comments and
"   insert private attributes here ...
" end of private,
  BEGIN OF KEY,
      NUMBER LIKE VIQMEL-QMNUM,
  END OF KEY,
      SCENARIODESC TYPE VIQMEL-QMTXT,
      PERNRCREATEDBY TYPE PA0000-PERNR,
      PERNR_OFFICER TYPE WFSYST-AGENT.
END_DATA OBJECT. " Do not change.. DATA is generated

GET_PROPERTY SCENARIODESC CHANGING CONTAINER.
  tables: TQ81_T.
  data: auswirk like qmel-auswirk.
  select single AUSWIRK into auswirk from qmel
         where QMNUM = object-key.
  select single * from tq81_t
         where SPRAS = 'E' and
               AUSWIRK = AUSWIRK.
  if sy-subrc = 0.
    move tq81_t-AUSWIRKX to object-scenariodesc.
  else.
    move 'Description Not Found' to object-scenariodesc.
  endif.
  SWC_SET_ELEMENT CONTAINER 'ScenarioDesc' OBJECT-SCENARIODESC.
END_PROPERTY.

GET_PROPERTY PERNRCREATEDBY CHANGING CONTAINER.
  data: ernam like qmel-ernam,
        pernr like pa0000-pernr.
  select single ERNAM into ernam from qmel
         where QMNUM = object-key.
*get PERNR from User
  CALL FUNCTION 'HR_GETEMPLOYEEDATA_FROMUSER'
    EXPORTING
      username                  = ernam
      validbegin                = sy-datum
    IMPORTING
      employeenumber            = pernr
    EXCEPTIONS
      OTHERS                    = 18.
  if pernr is not initial.
    move pernr to OBJECT-PERNRCREATEDBY.
  endif.
  SWC_SET_ELEMENT CONTAINER 'PerNrCreatedBy' OBJECT-PERNRCREATEDBY.
END_PROPERTY.

GET_PROPERTY PERNR_OFFICER CHANGING CONTAINER.

  DATA: lt_special_data    TYPE qisrtspecial_param,
        ls_special_data    TYPE qisrsspecial_param,
        ls_qmel            TYPE qmel,
        l_notification     TYPE swc_object,
        l_notification_no  LIKE viqmel-qmnum,
        l_counter          TYPE int4.
  data: Pernr_Officer like wfsyst-agent.


* get notification from object
  move object-key to l_notification_no.

* read special data to get the personal number:
* try reading several times because of timing problems: notification
* creation - saving of isr xml file
  WHILE l_counter < 50.
    CALL FUNCTION 'ISR_SPECIAL_DATA_GET'
      EXPORTING
        notification_no               = l_notification_no
      IMPORTING
        special_data                  = lt_special_data
      EXCEPTIONS
        no_internal_service_request   = 1
        invalid_notif_number          = 2
        int_service_request_not_found = 3
        OTHERS                        = 4.

    IF sy-subrc <> 0.
      l_counter = l_counter + 1.
    ELSE.
      l_counter = 50.
    ENDIF.
  ENDWHILE.

* check if recruitment officer field is available on the form and filled

  READ TABLE lt_special_data INTO ls_special_data
                        WITH KEY fieldname = 'EREQ_RECRUITER_PERNR'.
  IF sy-subrc = 0.
    concatenate 'P' ls_special_data-fieldvalue into Pernr_Officer
                    separated by space.
  endif.
  move pernr_officer to object-pernr_officer.
  SWC_SET_ELEMENT CONTAINER 'PerNr_Officer' OBJECT-PERNR_OFFICER.

END_PROPERTY.

BEGIN_METHOD ZGETMESSAGE CHANGING CONTAINER.
data : message type char512.
import message from memory ID 'ZMESSAGE'.
swc_set_element CONTAINER 'Message' message.
END_METHOD.

BEGIN_METHOD CREATEPOSITION CHANGING CONTAINER.
DATA V_VIQMEL TYPE VIQMEL.

V_VIQMEL-QMNUM = OBJECT-KEY.
CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    INPUT         = V_VIQMEL-QMNUM
 IMPORTING
   OUTPUT        = V_VIQMEL-QMNUM.

CALL FUNCTION 'ZHRWPC_PCR_PCN_POSITION_CREATE'
 EXPORTING
   I_VIQMEL             = V_VIQMEL
 EXCEPTIONS
   ACTION_STOPPED       = 1
   OTHERS               = 2
          .
data: lt_special_Data type QISRTSPECIAL_PARAM.

CALL FUNCTION 'ZBAPI_READ_SPECIAL_DATA'
 EXPORTING
   I_VIQMEL              = V_VIQMEL
 IMPORTING
   LT_SPECIAL_DATA       = lt_special_Data
 EXCEPTIONS
   ACTION_STOPPED        = 1
   OTHERS                = 2
          .
IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.




DATA: L_POSITION TYPE HROBJECT-OBJID.


CALL FUNCTION 'ZHRWPC_PCR_PCN_POSITION_CREATE' DESTINATION 'L54CLNT800'
 EXPORTING
   I_VIQMEL             = V_VIQMEL
   LT_SPECIAL_DATA      =  lt_special_Data
  IMPORTING
  L_POSITION            = L_POSITION
 EXCEPTIONS
   ACTION_STOPPED       = 1
   OTHERS               = 2.


IF SY-SUBRC <> 0.
ENDIF.
SWC_SET_ELEMENT CONTAINER 'L_POSITION' L_POSITION.

















END_METHOD.

BEGIN_METHOD GETNEXTAPPROVER CHANGING CONTAINER.
DATA:
      LOOPINDEX TYPE SYST-INDEX,
      LASTAPPROVER TYPE WFSYST-AGENT,
      APPROVER TYPE WFSYST-AGENT,
      V_PERNR TYPE PERNR_D,
      I_DATA TYPE QISRTSPECIAL_PARAM,
      V_DATA LIKE LINE OF I_DATA,
      V_KEY TYPE QMNUM,
      V_UNAME type sy-UNAME.

V_KEY = OBJECT-KEY.

*CALL FUNCTION 'ISR_SPECIAL_DATA_GET'
*  EXPORTING
*    NOTIFICATION_NO                     = V_KEY
*  IMPORTING
*    SPECIAL_DATA                        = I_DATA
*          .
data     V_MUNAME LIKE SY-UNAME.
*READ TABLE I_DATA INTO V_DATA WITH KEY FIELDNAME = 'PERNR'.
*MOVE V_DATA-FIELDVALUE TO V_PERNR.

*  SWC_GET_PROPERTY SELF 'PerNrCreatedBy' V_PERNR.
  SWC_GET_ELEMENT CONTAINER 'LoopIndex' LOOPINDEX.
  SWC_GET_ELEMENT CONTAINER 'LastApprover' LASTAPPROVER.
*  if loopindex eq 1.
  V_UNAME = LASTAPPROVER+2(12).
*  else.
*V_UNAME = LASTAPPROVER.
*endif.
CALL FUNCTION 'HR_GETEMPLOYEEDATA_FROMUSER'
    EXPORTING
      USERNAME                  = V_UNAME
    IMPORTING
      EMPLOYEENUMBER            = V_PERNR
    EXCEPTIONS
      USER_NOT_FOUND            = 1
      COUNTRYGROUPING_NOT_FOUND = 2
      INFTY_NOT_FOUND           = 3
      OTHERS                    = 4.
  IF SY-SUBRC <> 0.
  ENDIF.

CALL FUNCTION 'Z_GET_MANAGER'
    EXPORTING
      PERNR = V_PERNR
    IMPORTING
      UNAME = V_MUNAME.

concatenate 'US' V_MUNAME into APPROVER.


SWC_SET_ELEMENT CONTAINER 'Approver' APPROVER.

END_METHOD.

BEGIN_METHOD CREATEGRIEVANCE CHANGING CONTAINER.
data : v_qmnum type qmel-qmnum.

v_qmnum = object-key.
CALL FUNCTION 'Z_CREATE_GRIEVANCE'
  EXPORTING
    QMNUM         = v_qmnum
          .

END_METHOD.

BEGIN_METHOD GETAPPROVER CHANGING CONTAINER.
DATA:
      USER TYPE WFSYST-INITIATOR.
DATA :SPECIAL_DATA TYPE QISRTSPECIAL_PARAM,
      LS_SPECIAL_DATA type QISRSSPECIAL_PARAM,
      NOTIFICATION_NO type QISRTSTATUS-QMNUM.

NOTIFICATION_NO = object-key-number.

CALL FUNCTION 'ISR_SPECIAL_DATA_GET'
  EXPORTING
    NOTIFICATION_NO                     = NOTIFICATION_NO
 IMPORTING
*   SCENARIO                            = 'ZREQ'
   SPECIAL_DATA                        = SPECIAL_DATA
 EXCEPTIONS
   NO_INTERNAL_SERVICE_REQUEST         = 1
   INVALID_NOTIF_NUMBER                = 2
   INT_SERVICE_REQUEST_NOT_FOUND       = 3
   OTHERS                              = 4
         .
IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

CLEAR LS_SPECIAL_DATA.
READ TABLE SPECIAL_DATA INTO LS_SPECIAL_DATA
        WITH KEY FIELDNAME = 'PERSON'.
USER = LS_SPECIAL_DATA-FIELDVALUE.

  SWC_SET_ELEMENT CONTAINER 'User' USER.
END_METHOD.

BEGIN_METHOD CREATECOMPLAINT CHANGING CONTAINER.

data : v_qmnum type qmel-qmnum.

v_qmnum = object-key.
CALL FUNCTION 'Z_CREATE_COMPLAINT'
  EXPORTING
    QMNUM         = v_qmnum
       .
    END_METHOD.

BEGIN_METHOD ZBAPIGETBUDGETSTATUS CHANGING CONTAINER.
DATA: T_CHECK TYPE CHAR1.
DATA: T_NOTIFICATION TYPE QMNUM.

MOVE OBJECT-KEY TO T_NOTIFICATION.
  CALL FUNCTION 'ZBAPI_GET_BUDGET_STATUS'
    EXPORTING
      NOTIFICATION_NUM = T_NOTIFICATION
    IMPORTING
      CHECK = T_CHECK
    EXCEPTIONS
      OTHERS = 01.
  CASE SY-SUBRC.
    WHEN 0.            " OK
    WHEN OTHERS.       " to be implemented
  ENDCASE.
 SWC_SET_ELEMENT CONTAINER 'W_CHECK' T_CHECK.
END_METHOD.

BEGIN_METHOD ZUPDATE_INFOTYPE CHANGING CONTAINER.
DATA: T_NOTIFICATION TYPE QMNUM.
MOVE OBJECT-KEY TO T_NOTIFICATION.
CALL FUNCTION 'ZBAPI_UPDATE_INFOTYPE_0076'
 EXPORTING
   QMNUM         = T_NOTIFICATION
* IMPORTING
*   SUBRC         =
*   MESSAGE       =
          .
CALL FUNCTION 'ZBAPI_UPDATE_INFOTYPE_0082'
 EXPORTING
   QMNUM         = T_NOTIFICATION
* IMPORTING
*   SUBRC         =
*   MESSAGE       =
          .



END_METHOD.
