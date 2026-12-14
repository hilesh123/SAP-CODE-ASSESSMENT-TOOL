*&----------------------------------------------------------------------
*& Explicit triggering of Z00MARA.DEADLINETEST
*&----------------------------------------------------------------------

REPORT Z00EVTCR.

INCLUDE <CNTN01>.                      " include container macros

DATA: OBJKEY  LIKE SWEINSTCOU-OBJKEY,
      EVENTID LIKE SWEDUMEVID-EVTID.
DATA: EVENT_CONTAINER LIKE SWCONT OCCURS 0 WITH HEADER LINE.

PARAMETERS:
  OBJTYPE  LIKE SWETYPECOU-OBJTYPE DEFAULT 'Z00MARA',
  MATERIAL LIKE MARA-MATNR,
  EVENT    LIKE SWETYPECOU-EVENT   DEFAULT 'DEADLINETEST',
  END_DATE LIKE SYST-DATUM         DEFAULT SPACE.

OBJKEY = MATERIAL.

* write parameter into event container
IF EVENT EQ 'DEADLINETEST' AND END_DATE EQ SPACE.
  END_DATE = SY-DATUM + 1.
ENDIF.
SWC_SET_ELEMENT EVENT_CONTAINER 'LatestEndDate' END_DATE.

CALL FUNCTION 'SWE_EVENT_CREATE'
     EXPORTING
          OBJTYPE           = OBJTYPE
          OBJKEY            = OBJKEY
          EVENT             = EVENT
     IMPORTING
          EVENT_ID          = EVENTID
     TABLES
          EVENT_CONTAINER   = EVENT_CONTAINER
     EXCEPTIONS
          OBJTYPE_NOT_FOUND = 1.

IF SY-SUBRC NE 0.
  WRITE : / 'Object type', OBJTYPE, 'unknown'.
ELSE.
  IF EVENTID NE 0.
    WRITE : / 'At least one receiver found'.
    COMMIT WORK.
  ELSE.
    WRITE : / 'No receivers found'.
  ENDIF.
ENDIF.
