*&---------------------------------------------------------------------*
*& Report  YTED1
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  YTED1.

*
*data: ac_container type SWCONT occurs 0.
*data: actor_tab type SWHACTOR occurs 0.
**break-point.
*CALL FUNCTION 'Z_QUOTE_AGENT_GET'
*  DESTINATION 'R/3_00_800'
*  TABLES
*    AC_CONTAINER           = ac_container
*    ACTOR_TAB              = actor_tab
* EXCEPTIONS
*   NO_ACTIVE_PLVAR        = 1
*   OBJTYP_NOT_VALID       = 2
*   NO_ACTOR_FOUND         = 3
*   OTHERS                 = 4.


CALL FUNCTION 'ZSWE_EVENT_CREATE'
*  DESTINATION 'IDT_00_800'
*  DESTINATION 'IDTCLNT800'
  DESTINATION 'R/3_00_800'
  EXPORTING
    OBJTYPE                       = 'LIKP'
    OBJKEY                        = '0080013947'
    EVENT                         = 'CREATED'
  EXCEPTIONS
    OBJTYPE_NOT_FOUND             = 1
    OTHERS                        = 2.

break-point.

IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.
