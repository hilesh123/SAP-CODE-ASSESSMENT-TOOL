*&---------------------------------------------------------------------*
*& Report  Z00WEEKL                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  Z00WEEKL LINE-SIZE 512.

INCLUDE RSWWINCL.

TABLES: Z00VHEACON. " public view on work item header data

PARAMETERS: TASK     LIKE SWWWIHEAD-WI_RH_TASK,
            DAYS_AGO LIKE SWWWIHEAD-RETRY_CNT DEFAULT '07'.

DATA: CAND_WIS LIKE Z00VHEACON OCCURS 0 WITH HEADER LINE.

DATA: START_DATE LIKE SY-DATUM.

WRITE : / 'List of flows started longer than ', DAYS_AGO, ' days ago:'.

* determine start date for candidate work flows
START_DATE = SY-DATUM - DAYS_AGO.

* search list of candidate flows
IF TASK NE SPACE.                      " search for a specific task
  SELECT * FROM Z00VHEACON INTO TABLE CAND_WIS
         WHERE WI_RH_TASK EQ TASK       AND
               WI_CD      <= START_DATE AND
               WI_CHCKWI  EQ SPACE      AND  " top-level flows only
               ( WI_STAT  NE WI_STATUS_COMPLETED AND
                 WI_STAT  NE WI_STATUS_CANCELLED ) .
ELSE.                                  " search for all tasks
  SELECT * FROM Z00VHEACON INTO TABLE CAND_WIS
         WHERE WI_CD      <= START_DATE AND
               WI_CHCKWI  EQ SPACE      AND  " top-level flows only
               ( WI_STAT  NE WI_STATUS_COMPLETED AND
                 WI_STAT  NE WI_STATUS_CANCELLED ) .
ENDIF.

* display result list
LOOP AT CAND_WIS.
  WRITE : / CAND_WIS-WI_ID, CAND_WIS-WI_RH_TASK, CAND_WIS-WI_STAT,
            CAND_WIS-WI_CD, CAND_WIS-VALUE.
ENDLOOP.
