*&---------------------------------------------------------------------*
*& Report  ZQBUTEST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZDEFINE_LDAP_JOB.

data: ldapjob type tbtcjob,
      instance(12),
      ldap_server(15),
      startdate type dats,
      starttime type SYUZEIT,
      startint type i,
      released.
call 'C_SAPGPARAM' id 'NAME'  field 'rdisp/myname'
                   id 'VALUE' field instance.

concatenate 'LDAP_JOB_' sy-mandt into ldapjob-jobname.
concatenate 'LDAP_' sy-sysid 'CLNT' sy-mandt into ldap_server.

CALL FUNCTION 'JOB_OPEN'
  EXPORTING
    JOBNAME          = ldapjob-jobname
    JOBCLASS         = 'A'
  IMPORTING
    JOBCOUNT         = ldapjob-jobcount
  EXCEPTIONS
    CANT_CREATE_JOB  = 1
    INVALID_JOB_DATA = 2
    JOBNAME_MISSING  = 3
    OTHERS           = 4.
IF SY-SUBRC <> 0.
  message 'Error opening job' type 'E'.
ENDIF.

SUBMIT ZSDC_LDAP_ACTIVE_UP_BATCH
        WITH PCONN   = 'LDAP_CONNECTOR'
        WITH PSERVER = instance
        via job ldapjob-jobname number ldapjob-jobcount user 'SDCAUTO'
        and return.

SUBMIT RSLDAPSYNC_USER
*       WITH CLASS    =
        WITH FLAG10   = ' '
        WITH FLAG11   = 'X'
        WITH FLAG12   = ' '
        WITH FLAG21   = 'X'
        WITH FLAG22   = ' '
        WITH FLAG23   = ' '
        WITH FLAG31   = ' '
        WITH FLAG32   = ' '
        WITH FLAG33   = ' '
        WITH FLAG34   = 'X'
        WITH FLAGX    = ' '
        WITH GF_CALLD = ' '
        WITH GF_LANGU = ' '
        WITH GF_USFLT = ' '
        WITH LDAPCON  = 'LDAP_CONNECTOR'
        WITH SERVERID = ldap_server
*       WITH USERIDS  =
*       WITH USTYP    =
        via job ldapjob-jobname number ldapjob-jobcount user 'SDCAUTO'
        and return.
SUBMIT ZSDC_LDAP_USER_CHANGE4
        WITH LDAPUSER = space
        WITH SMANDT   = space
        via job ldapjob-jobname number ldapjob-jobcount user 'SDCAUTO'
        and return.

startdate = sy-datum.
starttime = startint = sy-uzeit.
add 30 to startint.
add 30 to starttime.
if startint ge 86400.
  add 1 to startdate.
endif.

CALL FUNCTION 'JOB_CLOSE'
  EXPORTING
*   AT_OPMODE                         = ' '
*   AT_OPMODE_PERIODIC                = ' '
*   CALENDAR_ID                       = ' '
*   EVENT_ID                          = ' '
*   EVENT_PARAM                       = ' '
*   EVENT_PERIODIC                    = ' '
    JOBCOUNT                          = ldapjob-jobcount
    JOBNAME                           = ldapjob-jobname
*   LASTSTRTDT                        = NO_DATE
*   LASTSTRTTM                        = NO_TIME
*   PRDDAYS                           = 0
*   PRDHOURS                          = 0
    PRDMINS                           = 5
*   PRDMONTHS                         = 0
*   PRDWEEKS                          = 0
*   PREDJOB_CHECKSTAT                 = ' '
*   PRED_JOBCOUNT                     = ' '
*   PRED_JOBNAME                      = ' '
   SDLSTRTDT                         = startdate
   SDLSTRTTM                         = starttime
*   STARTDATE_RESTRICTION             = BTC_PROCESS_ALWAYS
*   STRTIMMED                         = ' '
*   TARGETSYSTEM                      = ' '
*   START_ON_WORKDAY_NOT_BEFORE       = SY-DATUM
*   START_ON_WORKDAY_NR               = 0
*   WORKDAY_COUNT_DIRECTION           = 0
*   RECIPIENT_OBJ                     =
*   TARGETSERVER                      = ' '
*   DONT_RELEASE                      = ' '
*   TARGETGROUP                       = ' '
*   DIRECT_START                      =
 IMPORTING
    JOB_WAS_RELEASED                  = released
* CHANGING
*   RET                               =
 EXCEPTIONS
    CANT_START_IMMEDIATE              = 1
    INVALID_STARTDATE                 = 2
    JOBNAME_MISSING                   = 3
    JOB_CLOSE_FAILED                  = 4
    JOB_NOSTEPS                       = 5
    JOB_NOTEX                         = 6
    LOCK_FAILED                       = 7
    INVALID_TARGET                    = 8
    OTHERS                            = 9
          .
IF SY-SUBRC <> 0.
  message 'Error closing job' type 'E'.
ENDIF.

if released = 'X'.
  message 'Job released successfully' type 'S'.
else.
  message 'Jobs is not released' type 'E'.
endif.
