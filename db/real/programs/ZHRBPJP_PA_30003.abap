*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_30003
*&
*&---------------------------------------------------------------------*
*& #####: ##############
*& #####: ATSUSHI HANZAWA
*& #####: 2004/10/28
*& #####:
*& #####:
*&---------------------------------------------------------------------*
*& ####&
*&   ######################
*&
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2004/10/28              A.HANZAWA
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PA_30003 NO STANDARD PAGE HEADING
                         LINE-SIZE 170
                         LINE-COUNT 58.

************************************************************************
*  ######
************************************************************************
*&----------------------------------*
*$ ###### ##
*$----------------------------------*
* ######
TYPES: BEGIN OF TYP_ERR,
         PERNR   TYPE P0000-PERNR,
         MESSAGE TYPE BAPIRETURN1-MESSAGE,
       END   OF TYP_ERR.

* ##############
TYPES: BEGIN OF TYP_INFTY,
         INFTY   TYPE T582A-INFTY,
       END   OF TYP_INFTY.

*&----------------------------------*
*$ ###### ##
*$----------------------------------*
* ###############
DATA: GT_ITLOG TYPE STANDARD TABLE OF ZHRBPJPT_ITLOG.

* ######
DATA: GT_ERR   TYPE STANDARD TABLE OF TYP_ERR.

* ##############
DATA: GT_INFTY TYPE STANDARD TABLE OF TYP_INFTY.

*&----------------------------------*
*$ ### ##
*$----------------------------------*
DATA: GS_ERR        TYPE TYP_ERR.

*&----------------------------------*
*$ ## ##
*$----------------------------------*
DATA: GV_PERNR        TYPE ZHRBPJPT_ITLOG-PERNR,
      GV_INFTY        TYPE T582S-INFTY,
      GV_MESSAGE(100) TYPE C.

*&----------------------------------*
*$ #### ##
*$----------------------------------*
DATA: GV_CTR_IN  TYPE I,  " ####
      GV_CTR_OK  TYPE I,  " ######
      GV_CTR_ERR TYPE I.  " #####

*&----------------------------------*
*$ ### ##
*$----------------------------------*
DATA: GV_FLG_ERR  TYPE C.

*&----------------------------------*
*$ ## ##
*$----------------------------------*
CONSTANTS: GC_ON TYPE C VALUE 'X'.

*&----------------------------------*
*$ ##### ##
*$----------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK BLPAR WITH FRAME TITLE TEXT-000.
SELECT-OPTIONS: SO_PERNR FOR GS_ERR-PERNR,    " #####
                SO_PERID FOR SY-DATUM NO-EXTENSION, " ####
                SO_INFTY FOR GV_INFTY OBLIGATORY.
                                    " #########
SELECTION-SCREEN END   OF BLOCK BLPAR.

SELECTION-SCREEN BEGIN OF BLOCK BLTEST WITH FRAME TITLE TEXT-001
                                                  NO INTERVALS.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(30) TEXT-002.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_TEST AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END   OF BLOCK BLTEST.

***********************************************************************
* INCLUDE ##
***********************************************************************
INCLUDE ZHRBPJPIN_00001.    " ########

************************************************************************
*    ####
************************************************************************
INITIALIZATION.
* ###
  PERFORM INIT.

************************************************************************
*    ######
************************************************************************
AT SELECTION-SCREEN.
* ###################
  PERFORM CHECK_INFOTYPE.

************************************************************************
*    ###
************************************************************************
START-OF-SELECTION.

* #########################
  PERFORM GET_LOG_DATA TABLES GT_ITLOG.

* ####################
  IF GT_ITLOG IS NOT INITIAL.

*   ######
    DESCRIBE TABLE GT_ITLOG LINES GV_CTR_IN.

*   ######
    IF P_TEST IS INITIAL.
*     ##########
      PERFORM ENQUEUE_TABLE CHANGING GV_FLG_ERR
                                     GV_MESSAGE.
      CHECK GV_FLG_ERR <> GC_ON.

*     #####
      PERFORM DELETE_DATA CHANGING GV_PERNR
                                   GV_CTR_ERR
                                   GV_CTR_OK.
*     #########
      PERFORM DEQUEUE_TABLE.

    ENDIF.

* ######0####
  ELSE.
    GV_FLG_ERR = GC_ON.
    MESSAGE E606(ZHRBPJP) WITH TEXT-005 INTO GV_MESSAGE.
                               " ############
  ENDIF.

************************************************************************
*    ###
************************************************************************
END-OF-SELECTION.

* ##########
  IF GV_FLG_ERR = GC_ON.
    WRITE: GV_MESSAGE.
    EXIT.
  ENDIF.

* #######
  IF GT_ERR IS NOT INITIAL.
    WRITE /077 TEXT-007 .  " **#####**
    ULINE.
    LOOP AT GT_ERR INTO GS_ERR.
      WRITE: /  GS_ERR-PERNR,
              9 GS_ERR-MESSAGE.
    ENDLOOP.
  ENDIF.

  NEW-PAGE.

* ######
  PERFORM GD_WRITE_RESULT USING GV_CTR_IN
                                GV_CTR_ERR
                                TEXT-006
                                GV_CTR_OK
                                P_TEST.

************************************************************************
*    #######
************************************************************************
TOP-OF-PAGE.
* #######
  PERFORM GD_WRITE_HEADER.
  SKIP 1.

************************************************************************
*    ######
***********************************************************************
*&---------------------------------------------------------------------*
*&      Form  CHECK_INFOTYPE
*&---------------------------------------------------------------------*
*       ###################
*----------------------------------------------------------------------*
FORM CHECK_INFOTYPE.

* #############
  SELECT INFTY
         FROM  T582A
         INTO  CORRESPONDING FIELDS OF TABLE GT_INFTY
         WHERE INFTY IN SO_INFTY.

  IF SY-SUBRC <> 0.
    MESSAGE E606(ZHRBPJP) WITH TEXT-003.
                          " ##############
  ENDIF.

ENDFORM.                    " CHECK_INFOTYPE
*
*&---------------------------------------------------------------------*
*&      Form  GET_LOG_DATA
*&---------------------------------------------------------------------*
*       #########################
*----------------------------------------------------------------------*
*      <--ET_ITLOG  #########
*      -->IV_INFTY  #########
*----------------------------------------------------------------------*
FORM GET_LOG_DATA  TABLES   ET_ITLOG.

  SELECT * FROM ZHRBPJPT_ITLOG
           INTO CORRESPONDING FIELDS OF TABLE ET_ITLOG
           WHERE INFTY IN SO_INFTY
           AND   PERNR IN SO_PERNR
           AND   CDATE IN SO_PERID.

ENDFORM.                    " GET_LOG_DATA
*&---------------------------------------------------------------------*
*&      Form  ENQUEUE_TABLE
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      <--EV_FLG_ERR  ######
*      <--EV_MESSAGE  ########
*----------------------------------------------------------------------*
FORM ENQUEUE_TABLE CHANGING  EV_FLG_ERR
                             EV_MESSAGE.

  CALL FUNCTION 'ENQUEUE_EZHRBPJPT_ITLOG'
    EXPORTING
      MODE_ZHRBPJPT_ITLOG       = 'E'
      _SCOPE                    = '2'
      _WAIT                     = ' '
      _COLLECT                  = ' '
    EXCEPTIONS
      FOREIGN_LOCK              = 1
      SYSTEM_FAILURE            = 2
      OTHERS                    = 3
            .
  IF SY-SUBRC <> 0.
    EV_FLG_ERR = GC_ON.
    MESSAGE E624(ZHRBPJP) WITH TEXT-004 INTO EV_MESSAGE.
        "########################
  ENDIF.

ENDFORM.                    " ENQUEUE_TABLE
*&---------------------------------------------------------------------*
*&      Form  DEQUEUE_TABLE
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM DEQUEUE_TABLE .

  CALL FUNCTION 'DEQUEUE_EZHRBPJPT_ITLOG'
    EXPORTING
      MODE_ZHRBPJPT_ITLOG       = 'E'
      _SCOPE                    = '3'
      _SYNCHRON                 = ' '
      _COLLECT                  = ' '
            .

ENDFORM.                    " DEQUEUE_TABLE
*&---------------------------------------------------------------------*
*&      Form  LOCK_PERNR
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
*      -->IV_PERNR       #####
*      <->XV_PERNR_SAVE  #####(####)
*      <--EV_FLG_LOCK    #########
*----------------------------------------------------------------------*
FORM LOCK_PERNR  USING    VALUE(IV_PERNR)
                 CHANGING XV_PERNR_SAVE
                          EV_FLG_LOCK.

DATA: LS_RETURN  TYPE BAPIRETURN1,    " ##########
      LS_ERR     TYPE TYP_ERR.        " ######

  CLEAR: LS_RETURN,
         LS_ERR.

  IF XV_PERNR_SAVE <> IV_PERNR.
    IF XV_PERNR_SAVE IS NOT INITIAL.

*     ##########
      CALL FUNCTION 'BAPI_EMPLOYEE_DEQUEUE'
        EXPORTING
          NUMBER              = XV_PERNR_SAVE
                .
    ENDIF.

    XV_PERNR_SAVE = IV_PERNR.

*   ########
    CALL FUNCTION 'BAPI_EMPLOYEET_ENQUEUE'
      EXPORTING
        NUMBER              = XV_PERNR_SAVE
        VALIDITYBEGIN       = SY-DATUM
      IMPORTING
        RETURN              = LS_RETURN
              .

*   ##############
    IF LS_RETURN IS INITIAL.
      CLEAR EV_FLG_LOCK.

*   ###########
    ELSE.
      EV_FLG_LOCK = GC_ON.
      LS_ERR-PERNR = IV_PERNR.
      LS_ERR-MESSAGE = LS_RETURN-MESSAGE.
      APPEND LS_ERR TO GT_ERR.
    ENDIF.

  ENDIF.

ENDFORM.                    " LOCK_PERNR
*&---------------------------------------------------------------------*
*&      Form  INIT
*&---------------------------------------------------------------------*
*       ###
*----------------------------------------------------------------------*
FORM INIT .

  REFRESH: GT_ITLOG,
           GT_ERR,
           GT_INFTY.

  CLEAR: GS_ERR,
         GV_PERNR,
         GV_CTR_IN,
         GV_CTR_OK,
         GV_CTR_ERR,
         GV_FLG_ERR.

ENDFORM.                    " INIT
*&---------------------------------------------------------------------*
*&      Form  DELETE_DATA
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
*      <--EV_PERNR    #####
*      <--EV_CTR_ERR  #####
*      <--EV_CTR_OK   ######
*----------------------------------------------------------------------*
FORM DELETE_DATA  CHANGING EV_PERNR
                           EV_CTR_ERR
                           EV_CTR_OK.

DATA: LS_ITLOG    TYPE ZHRBPJPT_ITLOG,    " ##########
      LV_FLG_LOCK TYPE C.                 " #############

  CLEAR: LS_ITLOG,
         LV_FLG_LOCK.

  SORT GT_ITLOG BY PERNR.

  LOOP AT GT_ITLOG INTO LS_ITLOG.

*   #############
    PERFORM LOCK_PERNR USING    LS_ITLOG-PERNR
                       CHANGING EV_PERNR
                                LV_FLG_LOCK.

    IF  LV_FLG_LOCK = GC_ON.
      EV_CTR_ERR = EV_CTR_ERR + 1.
      CONTINUE.
    ENDIF.

    DELETE ZHRBPJPT_ITLOG FROM LS_ITLOG.
    IF SY-SUBRC = 0.
      EV_CTR_OK = EV_CTR_OK + 1.
    ENDIF.

  ENDLOOP.

* ############
  CALL FUNCTION 'BAPI_EMPLOYEE_DEQUEUE'
    EXPORTING
      NUMBER              = GV_PERNR
            .

ENDFORM.                    " DELETE_DATA
