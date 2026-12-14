REPORT ZACOMM .


TABLES: CMPWLH, CMPWL, E070, E071.

DATA: BEGIN OF ICMPWL OCCURS 0,
OBJECTNAME LIKE CMPWL-OBJECTNAME,
OBJECTTYPE LIKE CMPWL-OBJECTTYPE.
DATA: END OF ICMPWL.

DATA: BEGIN OF IE071 OCCURS 0.
INCLUDE STRUCTURE E071.
DATA: END OF IE071.

DATA: BEGIN OF IE071K OCCURS 0.
INCLUDE STRUCTURE E071K.
DATA: END OF IE071K.

DATA:
  WL_REQUEST LIKE E070-TRKORR,
  WL_TASK    LIKE E070-TRKORR,
  OBJ_NAME_FILLED TYPE C,
  NUMLINES TYPE I.

PARAMETERS:
WLID LIKE CMPWL-WLID.


CALL FUNCTION 'SCT4_CHECK_WORK_LIST_EXIST'
     EXPORTING
          IV_WORK_LIST_ID     = WLID
*    EXCEPTIONS
*         WORK_LIST_NOT_FOUND = 1
*         WORK_LIST_EMPTY     = 2
*         OTHERS              = 3
          .
IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
WRITE: / 'Worklist ', WLID, ' not found or empty!'.
EXIT.
ENDIF.

* Select COMM
CALL FUNCTION 'TR_ORDER_CHOICE_CORRECTION'
     EXPORTING
          IV_CATEGORY            = 'CUST'
*         IV_CLI_DEP             = 'X'
     IMPORTING
          EV_ORDER               = WL_REQUEST
          EV_TASK                = WL_TASK
*    EXCEPTIONS
*         INVALID_CATEGORY       = 1
*         NO_CORRECTION_SELECTED = 2
*         OTHERS                 = 3
          .
IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
 WRITE: / 'Error during Commandfile selection.'.
 EXIT.
ENDIF.


* select entries from worklist
SELECT DISTINCT OBJECTNAME OBJECTTYPE FROM CMPWL INTO TABLE ICMPWL
  WHERE WLID = WLID.
 BREAK-POINT.
IF SY-SUBRC <> 0.
 WRITE: / 'Error during DB access (CMPWL)'.
 EXIT.
ENDIF.

LOOP AT ICMPWL.

IE071-TRKORR = WL_TASK.
CALL FUNCTION 'CTO_OBJECT_GET_TROBJECT'
     EXPORTING
          IV_OBJECTNAME       = ICMPWL-OBJECTNAME
          IV_OBJECTTYPE       = ICMPWL-OBJECTTYPE
    IMPORTING
          EV_PGMID            = IE071-PGMID
          EV_OBJECT           = IE071-OBJECT
          EV_OBJ_NAME         = IE071-OBJ_NAME
          EV_OBJ_NAME_FILLED  = OBJ_NAME_FILLED
*    EXCEPTIONS
*         NO_TRANSPORT_OBJECT = 1
*         OTHERS              = 2
          .
IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
WRITE: /'Error converting ', ICMPWL-OBJECTNAME, '!'.
EXIT.
ENDIF.

* REPLACE = Vollselektion
ie071-objfunc = 'R'.
APPEND IE071.

ENDLOOP.

CALL FUNCTION 'TR_APPEND_TO_COMM'
     EXPORTING
*         WI_SIMULATION                  = ' '
          WI_SUPPRESS_KEY_CHECK          = 'X'
          WI_TRKORR                      = WL_TASK
     TABLES
          WT_E071                        = IE071
          WT_E071K                       = IE071K
*    EXCEPTIONS
*         KEY_CHAR_IN_NON_CHAR_FIELD     = 1
*         KEY_CHECK_KEYSYNTAX_ERROR      = 2
*         KEY_INTTAB_TABLE               = 3
*         KEY_LONGER_FIELD_BUT_NO_GENERC = 4
*         KEY_MISSING_KEY_MASTER_FIELDS  = 5
*         KEY_MISSING_KEY_TABLEKEY       = 6
*         KEY_NON_CHAR_BUT_NO_GENERIC    = 7
*         KEY_NO_KEY_FIELDS              = 8
*         KEY_STRING_LONGER_CHAR_KEY     = 9
*         KEY_TABLE_HAS_NO_FIELDS        = 10
*         KEY_TABLE_NOT_ACTIV            = 11
*         KEY_UNALLOWED_KEY_FUNCTION     = 12
*         KEY_UNALLOWED_KEY_OBJECT       = 13
*         KEY_UNALLOWED_KEY_OBJNAME      = 14
*         KEY_UNALLOWED_KEY_PGMID        = 15
*         KEY_WITHOUT_HEADER             = 16
*         OB_CHECK_OBJ_ERROR             = 17
*         OB_DEVCLASS_NO_EXIST           = 18
*         OB_EMPTY_KEY                   = 19
*         OB_GENERIC_OBJECTNAME          = 20
*         OB_ILL_DELIVERY_TRANSPORT      = 21
*         OB_ILL_LOCK                    = 22
*         OB_ILL_PARTS_TRANSPORT         = 23
*         OB_ILL_SOURCE_SYSTEM           = 24
*         OB_ILL_SYSTEM_OBJECT           = 25
*         OB_ILL_TARGET                  = 26
*         OB_INTTAB_TABLE                = 27
*         OB_LOCAL_OBJECT                = 28
*         OB_LOCKED_BY_OTHER             = 29
*         OB_MODIF_ONLY_IN_MODIF_ORDER   = 30
*         OB_NAME_TOO_LONG               = 31
*         OB_NO_APPEND_OF_CORR_ENTRY     = 32
*         OB_NO_APPEND_OF_C_MEMBER       = 33
*         OB_NO_CONSOLIDATION_TRANSPORT  = 34
*         OB_NO_ORIGINAL                 = 35
*         OB_NO_SHARED_REPAIRS           = 36
*         OB_NO_SYSTEMNAME               = 37
*         OB_NO_SYSTEMTYPE               = 38
*         OB_NO_TADIR                    = 39
*         OB_NO_TADIR_NOT_LOCKABLE       = 40
*         OB_PRIVAT_OBJECT               = 41
*         OB_REPAIR_ONLY_IN_REPAIR_ORDER = 42
*         OB_RESERVED_NAME               = 43
*         OB_SYNTAX_ERROR                = 44
*         OB_TABLE_HAS_NO_FIELDS         = 45
*         OB_TABLE_NOT_ACTIV             = 46
*         TR_ENQUEUE_FAILED              = 47
*         TR_ERRORS_IN_ERROR_TABLE       = 48
*         TR_ILL_KORRNUM                 = 49
*         TR_LOCKMOD_FAILED              = 50
*         TR_LOCK_ENQUEUE_FAILED         = 51
*         TR_NOT_OWNER                   = 52
*         TR_NO_SYSTEMNAME               = 53
*         TR_NO_SYSTEMTYPE               = 54
*         TR_ORDER_NOT_EXIST             = 55
*         TR_ORDER_RELEASED              = 56
*         TR_ORDER_UPDATE_ERROR          = 57
*         TR_WRONG_ORDER_TYPE            = 58
*         OB_INVALID_TARGET_SYSTEM       = 59
*         TR_NO_AUTHORIZATION            = 60
*         OB_WRONG_TABLETYP              = 61
*         OB_WRONG_CATEGORY              = 62
*         OB_SYSTEM_ERROR                = 63
*         OB_UNLOCAL_OBJEKT_IN_LOCAL_ORD = 64
*         TR_WRONG_CLIENT                = 65
*         OB_WRONG_CLIENT                = 66
*         KEY_WRONG_CLIENT               = 67
*         OTHERS                         = 68
          .
IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
WRITE: / 'Error writing Commandfile ', WL_TASK.
EXIT.
ENDIF.

DESCRIBE TABLE IE071 LINES NUMLINES.
WRITE: / NUMLINES, ' entries inserted into Commandfile ', WL_TASK.
