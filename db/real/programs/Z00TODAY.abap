*&---------------------------------------------------------------------*
*& Report  Z00TODAY                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  Z00TODAY LINE-SIZE 512        .

INCLUDE RSWWINCL.

TABLES: Z00VHEACON. " view over SWWWIHEAD and _WF_INITIATOR

PARAMETERS: USER LIKE SY-UNAME DEFAULT SY-UNAME.

DATA: CAND_WIS  LIKE Z00VHEACON OCCURS 0 WITH HEADER LINE,
      INITIATOR LIKE SWHACTOR,
      LINE_NO   LIKE SY-TFILL.

* determine intitiator
INITIATOR-OTYPE = 'US'.
INITIATOR-OBJID = USER.

* search list of candidate wis
IF USER NE SPACE.                      " search for flows of this user
  WRITE: / 'Number of flows started today by user ', USER, ':'.
  SELECT * FROM Z00VHEACON INTO TABLE CAND_WIS
         WHERE WI_CD     EQ SY-DATUM AND
               WI_CHCKWI EQ SPACE AND  " top level flows only
               VALUE     EQ INITIATOR.
ELSE. " search for flows independent of user
  WRITE: / 'Number of flows started today by all users :'.
  SELECT * FROM Z00VHEACON INTO TABLE CAND_WIS
         WHERE WI_CD     EQ SY-DATUM AND
               WI_CHCKWI EQ SPACE.     " top level flows only
ENDIF.

DESCRIBE TABLE CAND_WIS LINES LINE_NO.
WRITE: LINE_NO.
SORT CAND_WIS BY WI_RH_TASK VALUE.
* display result list
LOOP AT CAND_WIS.
  WRITE : / CAND_WIS-WI_ID, CAND_WIS-WI_RH_TASK, CAND_WIS-WI_STAT,
            CAND_WIS-WI_CD, CAND_WIS-VALUE.
ENDLOOP.
