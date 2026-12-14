REPORT zhd_user_bapi03.


DATA:wa_addrs TYPE bapiaddr3,
     it_return TYPE TABLE OF bapiret2.


CALL FUNCTION 'BAPI_USER_GET_DETAIL'
  EXPORTING
    username             = sy-uname
*   CACHE_RESULTS        = 'X'
 IMPORTING
*   LOGONDATA            =
*   DEFAULTS             =
    address              = wa_addrs
*   COMPANY              =
*   SNC                  =
*   REF_USER             =
*   ALIAS                =
*   UCLASS               =
*   LASTMODIFIED         =
*   ISLOCKED             =
*   IDENTITY             =
*   ADMINDATA            =
  TABLES
*   PARAMETER            =
*   PROFILES             =
*   ACTIVITYGROUPS       =
    return               = it_return
*   ADDTEL               =
*   ADDFAX               =
*   ADDTTX               =
*   ADDTLX               =
*   ADDSMTP              =
*   ADDRML               =
*   ADDX400              =
*   ADDRFC               =
*   ADDPRT               =
*   ADDSSF               =
*   ADDURI               =
*   ADDPAG               =
*   ADDCOMREM            =
*   PARAMETER1           =
*   GROUPS               =
*   UCLASSSYS            =
*   EXTIDHEAD            =
*   EXTIDPART            =
*   SYSTEMS              =
  .
if wa_addrs is not initial.

 WRITE:wa_addrs-prefix1.
 ENDIF.
