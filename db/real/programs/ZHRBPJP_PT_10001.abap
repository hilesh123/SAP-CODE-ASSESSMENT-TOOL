*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PT_10001                                            *
*&                                                                     *
*&---------------------------------------------------------------------*
*& ############
*& ###    #Makiko KOMPARU
*& ####  #2003/02/16
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*&   #######(2006)#########(06#####)#
*&   ####(07#######)#####
*&   ########(07#######)####
*&   #######(2006)######
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2003/02/16             M.KOMPARU  ####
*& #001
*& #002
*& #101  2005/10/01  VISK900691  Y.ISHII   Unicode##
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PT_10001 NO STANDARD PAGE HEADING
                         LINE-SIZE   170
                         LINE-COUNT   58.
************************************************************************
*  ######
************************************************************************
*&---------------------------------*
* ####### ##
*----------------------------------*
INFOTYPES:
           0001 NAME TAB_0001,             " ####
           2006 NAME TAB_2006.             " #######
*&---------------------------------*
* ######## ##
*----------------------------------*
TABLES:    PERNR,
           SSCRFIELDS.
NODES:     PERAS.
*&---------------------------------*
* ###### ###
*----------------------------------*
*-----   #######
TYPES: BEGIN OF TYP_INFO,
         WERKS          TYPE PERSA,        " ####
         BTRTL          TYPE BTRTL,        " ######
         PERNR          TYPE PERSNO,       " #####
         ENAME          TYPE EMNAM,        " #####
         ADD_DAYS       TYPE PTM_QUONUM,   " #######
         OLD_DAYS       TYPE PTM_QUONUM,   " #######
         NEW_DAYS       TYPE PTM_QUONUM,   " ####
         PRE_DAYS       TYPE PTM_QUONUM,   " #####
         MODE           TYPE C,            " ####
       END   OF TYP_INFO.
*-----   #######
TYPES: BEGIN OF TYP_OUT,
         WERKS          TYPE PERSA,        " ####
         BTRTL          TYPE BTRTL,        " ######
         PERNR          TYPE PERSNO,       " #####
         SNAME(16)      TYPE C,            " #####(#)
         NEW_DAYS       TYPE I,            " ####
         PRE_DAYS       TYPE I,            " #####
         MODE           TYPE C,            " ####
         RESULT(06)     TYPE C,            " ####
         MESSAGE(88)    TYPE C,            " #####
       END   OF TYP_OUT.
*----- ########
TYPES : BEGIN OF TYP_T500P,
          PERSA  TYPE PERSA,               " ####
          NAME1  TYPE PBTXT,               " ########
        END   OF TYP_T500P.
*----- ##########
TYPES : BEGIN OF TYP_T001P,
          WERKS  TYPE PERSA,               " ####
          BTRTL  TYPE BTRTL,               " ######
          BTEXT  TYPE BTRTX,               " ############
        END   OF TYP_T001P.
*&---------------------------------*
* ##### ###
*----------------------------------*
*-----  ###### : ######
SELECTION-SCREEN BEGIN OF BLOCK INPUT_MAX
                 WITH FRAME TITLE WK_M01.     " ####
*----- #########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(16) WK_M02.        " ######
SELECTION-SCREEN POSITION 33.
*----- #############
PARAMETERS P_ACMAX(02) TYPE N OBLIGATORY.
SELECTION-SCREEN END OF LINE.
*----- ############
SELECTION-SCREEN END OF BLOCK INPUT_MAX.
*----- #######
*-----  ###### : ##########
SELECTION-SCREEN BEGIN OF BLOCK CHOICE_TEST
                 WITH FRAME TITLE WK_T01.     " #######
*----- ########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(10) WK_T02.        " #####
SELECTION-SCREEN POSITION 33.
*----- #############
PARAMETERS P_TEST AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF LINE.
*----- ###########
SELECTION-SCREEN END OF BLOCK CHOICE_TEST.
*----- #######
*-----  ###### : #########
SELECTION-SCREEN BEGIN OF BLOCK CHOICE_1
                 WITH FRAME TITLE WK_S01.     " ######
*----- ############
SELECTION-SCREEN BEGIN OF LINE.
*----- #############
PARAMETERS: P_SES RADIOBUTTON GROUP RA_B
               DEFAULT 'X' USER-COMMAND UC1.
SELECTION-SCREEN COMMENT 4(14) WK_S03         " #######
                 FOR FIELD P_SES.
SELECTION-SCREEN END OF LINE.
*----- #############
*----- ###########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) WK_S04.       " ######
SELECTION-SCREEN POSITION 23.
*----- #############
PARAMETERS: P_SNAME TYPE APQI-GROUPID
            MODIF ID 001.
SELECTION-SCREEN END OF LINE.
*----- ############
*----- #############
SELECTION-SCREEN BEGIN OF LINE.
*----- ################
PARAMETERS: P_TRAN RADIOBUTTON GROUP RA_B.
SELECTION-SCREEN COMMENT 4(20) WK_S02         " ##########
                 FOR FIELD P_TRAN.
SELECTION-SCREEN END   OF LINE.
*----- ##############
*----- ##########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(10) WK_S05.       " #####
SELECTION-SCREEN POSITION 23.
*----- ############
PARAMETERS: P_MODE TYPE BDC_STRUC-BDCMODE
                   VALUE CHECK MODIF ID 002 .
SELECTION-SCREEN END OF LINE.
*----- ###########
SELECTION-SCREEN END OF BLOCK CHOICE_1.
*----- #######
*&---------------------------------*
* ###### ###
*----------------------------------*
*----- ############
DATA: TAB_T500P   TYPE STANDARD TABLE OF TYP_T500P  INITIAL SIZE 100,
      STR_T500P   TYPE TYP_T500P.
*----- ##############
DATA: TAB_T001P   TYPE STANDARD TABLE OF TYP_T001P  INITIAL SIZE 100,
      STR_T001P   TYPE TYP_T001P.
*----- #######
DATA: TAB_INFO    TYPE STANDARD TABLE OF TYP_INFO   INITIAL SIZE 100,
      STR_INFO    TYPE TYP_INFO.
*----- ##########
DATA: TAB_OUT     TYPE STANDARD TABLE OF TYP_OUT    INITIAL SIZE 100,
      STR_OUT     TYPE TYP_OUT.
*----- ##############BDC#####
DATA: TAB_BDCDATA TYPE STANDARD TABLE OF BDCDATA    INITIAL SIZE 100,
      STR_BDCDATA TYPE BDCDATA.
*----- ####################
DATA: TAB_BDCMSG  TYPE STANDARD TABLE OF BDCMSGCOLL INITIAL SIZE 10,
      STR_BDCMSG  TYPE BDCMSGCOLL.
*&---------------------------------*
* ###### ###
*----------------------------------*
DATA:
*----- ####
      WK_BEGDA         TYPE DATUM,        " #####
      WK_ENDDA         TYPE DATUM,        " #####
      WK_EXPRE         TYPE DATUM,        " #####
      WK_PAIDE         TYPE DATUM,        " #########
*----- #####
      WK_MSG_CALL(200) TYPE C,            " #####
*----- #######
      WK_LEN           TYPE I.            " #####-1###
*&---------------------------------*
* ### ###
*----------------------------------*
DATA:
      FLG_NO_OLD     TYPE C,              " ##########
      FLG_NO_ADD     TYPE C,              " ######
      FLG_LIST       TYPE C.              " #######
*&---------------------------------*
* ##### ###
*----------------------------------*
DATA:
*----- ########
      CNT_IN         TYPE I,       " ########
*----- IN CNT_IN
      CNT_BATCH      TYPE I,       " ####
      CNT_NO_BATCH   TYPE I,       " ###
*----- IN CNT_BATCH
      CNT_INSERT     TYPE I,       " ####
      CNT_MODIFY     TYPE I,       " ####
*----- IN CNT_BATCH
      CNT_OK         TYPE I,       " ######
      CNT_NG         TYPE I.       " #####
*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
*----- #####(#####)
  CNS_PAIDL(04)      TYPE C VALUE '06  ',  " #####
  CNS_ACCML(04)      TYPE C VALUE '07  ',  " #####
*----- FLAG #########
  CNS_ON(1)          TYPE C VALUE 'X',
*----- #########
  CNS_APR1ST(4)      TYPE C VALUE '0401',
  CNS_M01(08)        TYPE C VALUE '####',
  CNS_M02(12)        TYPE C VALUE '######',
  CNS_T01(14)        TYPE C VALUE '#######',
  CNS_T02(10)        TYPE C VALUE '#####',
  CNS_S01(12)        TYPE C VALUE '######' ,
  CNS_S03(14)        TYPE C VALUE '#######' ,
  CNS_S04(12)        TYPE C VALUE '######' ,
  CNS_S02(20)        TYPE C VALUE '##########' ,
  CNS_S05(10)        TYPE C VALUE '#####' ,
*----- ##########
  CNS_PARA_0(01)     TYPE C VALUE '0',       " ##
  CNS_PARA_1(01)     TYPE C VALUE '1',       " ##
  CNS_P_SNAME(07)    TYPE C VALUE 'P_SNAME', " ######
  CNS_P_MODE(06)     TYPE C VALUE 'P_MODE',  " #####
  CNS_ONLI(04)       TYPE C VALUE 'ONLI',    " #####:##
*----- ######
  CNS_NAME_ID(03)    TYPE C VALUE '001',   "
*----- #####
  CNS_MODE_ID(03)    TYPE C VALUE '002',   "
  CNS_MODE_N(01)     TYPE C VALUE 'N',     " ###
*----- #######
  CNS_BASED          TYPE C VALUE 'K',     " ###
  CNS_OTHER          TYPE C VALUE 'I',     " ######
*----- #######
  CNS_DAYS(02)       TYPE N VALUE '00',    " 0#
  CNS_MONTHS(02)     TYPE N VALUE '00',    " 0##
  CNS_YEARS(02)      TYPE N VALUE '01',    " 1#
  CNS_MINUS          TYPE C VALUE '-',     " 1##
  CNS_PLUSS          TYPE C VALUE '+',     " 1##
*----- #######
  CNS_MOLGA(02)      TYPE C VALUE '22',    "
*----- BATCH INPUT #####
  CNS_BI_INSERT(1)   TYPE C VALUE '1',     " ##
  CNS_BI_MODIFY(1)   TYPE C VALUE '3',     " ##
  CNS_BI_DONE(1)     TYPE C VALUE '6',     " ###
*----- ########
  CNS_BT_INSERT(4)   TYPE C VALUE '##',
  CNS_BT_MODIFY(4)   TYPE C VALUE '##',
  CNS_BT_DONE(6)     TYPE C VALUE '###',
*----- #######
  CNS_NAME_LEN(02)   TYPE N VALUE '16',
*----- ########
  CNS_RT_OK(4)       TYPE C VALUE '##',
  CNS_RT_ERR(6)      TYPE C VALUE '###',
  CNS_RT_TEST(6)     TYPE C VALUE '###',
  CNS_RT_OUT(6)      TYPE C VALUE '  -  ',       " ###
  CNS_NO_DATA(10)    TYPE C VALUE '         -',  " ######
*----- BATCH INPUT # OKCODE
  CNS_OK_INSERT(5)   TYPE C VALUE '=INS',        " ##
  CNS_OK_MODIFY(5)   TYPE C VALUE '=MOD',        " ##
  CNS_OK_SAVE(5)     TYPE C VALUE '=UPD',        " #### ( 2## )
*----- ############
  CNS_SYNC           TYPE C VALUE 'S',             " ####
  CNS_TRC            TYPE TSTC-TCODE VALUE 'PA30', " #############'PA30'
  CNS_ERR            TYPE C VALUE 'E',             " #############
*----- #######
  CNS_POS_H1(03)     TYPE C VALUE '002',
  CNS_POS_H2(03)     TYPE C VALUE '040',
  CNS_T_WERKS_C(24)  TYPE C VALUE '#######     : ',
  CNS_T_BTRTL_C(24)  TYPE C VALUE '######### : ',
  CNS_T_WERKS_T(25)  TYPE C VALUE '########     : ',
  CNS_T_BTRTL_T(25)  TYPE C VALUE '########## : ',
*----- ########
  CNS_POS_L1(03)     TYPE C VALUE '001',
  CNS_POS_L2(03)     TYPE C VALUE '004',
  CNS_POS_L4(03)     TYPE C VALUE '018',
  CNS_POS_OPEN(03)   TYPE C VALUE '036',
  CNS_POS_L5(03)     TYPE C VALUE '038',
  CNS_POS_L6(03)     TYPE C VALUE '046',
  CNS_POS_L7(03)     TYPE C VALUE '068',
  CNS_POS_L8(03)     TYPE C VALUE '076',
  CNS_POS_CLOSE(3)   TYPE C VALUE '092',
*----- ####
  CNS_KEN(2)         TYPE C VALUE '#',
  CNS_T_IN(16)       TYPE C VALUE '########',
  CNS_T_OPEN         TYPE C VALUE '(',
  CNS_T_CLOSE        TYPE C VALUE ')',
  CNS_T_BATCH(12)    TYPE C VALUE '######',
  CNS_T_INSERT(04)   TYPE C VALUE '##',
  CNS_T_MODIFY(04)   TYPE C VALUE '##',
  CNS_T_NO_BATCH(10) TYPE C VALUE '#####',
  CNS_T_OK(08)       TYPE C VALUE '####',
  CNS_T_NG(06)       TYPE C VALUE '###',
*----- ##########
  CNS_POS_01(03)     TYPE C VALUE '001',
  CNS_POS_02(03)     TYPE C VALUE '012',
  CNS_POS_03(03)     TYPE C VALUE '028',
  CNS_POS_04(03)     TYPE C VALUE '042',
  CNS_POS_I4(03)     TYPE C VALUE '043',
  CNS_POS_OP(03)     TYPE C VALUE '048',
  CNS_POS_CL(03)     TYPE C VALUE '055',
  CNS_POS_05(03)     TYPE C VALUE '062',
  CNS_POS_06(03)     TYPE C VALUE '072',
  CNS_POS_07(03)     TYPE C VALUE '082',
  CNS_POS_EN(03)     TYPE C VALUE '170',
*----- #####
  CNS_H_PERNR(10)    TYPE C VALUE '#####',
  CNS_H_ENAME(10)    TYPE C VALUE '#####',
  CNS_H_NEW(08)      TYPE C VALUE '####',
  CNS_H_PRE(14)      TYPE C VALUE '( ##### )',
  CNS_H_KUBUN(08)    TYPE C VALUE '####',
  CNS_H_RESULT(08)   TYPE C VALUE '####',
  CNS_H_MESSG(10)    TYPE C VALUE '#####'.
************************************************************************
*  ########
************************************************************************
*----- ################
INCLUDE ZHRBPJPIN_00001.
************************************************************************
*  #####
************************************************************************
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
*----- ########
  PERFORM SET_DEFAULT.
*----- ##############
  PERFORM SET_COMMENT.
*
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.
*----- ########
  PERFORM PNPCE_CONTROL.
*----- ##########
  PERFORM INPUT_SCREEN_CONTROL.

AT SELECTION-SCREEN.
  IF SSCRFIELDS-UCOMM = CNS_ONLI.
*----- ############
    PERFORM CHECK_PARAMETERS.
  ENDIF.
*
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.
*----- ####
  PERFORM SET_DATES.
*----- #############
  PERFORM SET_PNPCE.
*
*&---------------------------------------------------------------------*
*  GET PERAS
*----------------------------------------------------------------------*
GET PERAS.
*----- ###
  CLEAR: STR_INFO,
         FLG_NO_ADD,
         FLG_NO_OLD.
*----- #########
  PERFORM GET_ADD_DAYS.
*----- #########
  PERFORM GET_OLD_DAYS.
*----- ####
  PERFORM CHECK_REJECT.
*----- ######
  PERFORM GET_PA0001.
*----- ######
  PERFORM GET_NEW_DAYS.
*----- #######
  PERFORM GET_PRE_DAYS.
*----- #########
  APPEND STR_INFO TO TAB_INFO.
  CLEAR: STR_INFO,
         FLG_NO_ADD,
         FLG_NO_OLD.
*
*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
*----- ######
  PERFORM GET_COUNTS.
*----- ##################
  PERFORM BATCH_OUT_TAB.
*----- ########
  PERFORM WRITE_RESULT.
*
*&---------------------------------------------------------------------*
*  #######
*----------------------------------------------------------------------*
TOP-OF-PAGE.
*----- #######
  PERFORM GD_WRITE_HEADER.                "###########
  SKIP.
*----- ######
  CHECK FLG_LIST = CNS_ON.
*----- #############
  PERFORM WRITE_DIVISION_HEADER.
*----- ########
  PERFORM WRITE_LIST_HEADER.                " ###########
*
************************************************************************
* ######
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  SET_DEFAULT
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM SET_DEFAULT .
*----- #############
  PNPTIMED = CNS_BASED.                    " K:###
*----- ########
  PNPBEGDA      = SY-DATUM.
  PNPBEGDA+4(4) = CNS_APR1ST.
*----- ######### 0:####
  RP-SEL-EIN-AUS-INIT.
*
ENDFORM.                    " SET_DEFAULT
*&---------------------------------------------------------------------*
*&      FORM  SET_COMMENT
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM SET_COMMENT.
*----- #######
  WK_M01 = CNS_M01.        " ''
  WK_M02 = CNS_M02.        " ''
*----- ##########
  WK_T01 = CNS_T01.        " '#######'
  WK_T02 = CNS_T02.        " '#####'
*----- #########
  WK_S01 = CNS_S01.        " '######'
  WK_S03 = CNS_S03.        " '#######'
  WK_S04 = CNS_S04.        " '######'
  WK_S02 = CNS_S02.        " '##########'
  WK_S05 = CNS_S05.        " '#####'
*
ENDFORM.                    " SET_COMMENT
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM CHECK_PARAMETERS.

  IF P_SES = CNS_ON.                      "##########
    IF P_SNAME IS INITIAL.
      SET CURSOR FIELD CNS_P_SNAME.
      MESSAGE E610(ZHRBPJP) WITH TEXT-001.
      "###############
    ENDIF.
  ELSE.                                   "CALL TRANSACTION###
    IF P_MODE IS INITIAL.
      SET CURSOR FIELD CNS_P_MODE.
      MESSAGE E610(ZHRBPJP) WITH TEXT-002.
      "##############
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*&      Form  PNPCE_CONTROL
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM PNPCE_CONTROL.
*-----
  LOOP AT SCREEN.
    CASE SCREEN-NAME.
*---- ########
      WHEN 'PNPTIMED'.
        SCREEN-INPUT  = CNS_PARA_0.      " ######
        MODIFY SCREEN.
*---- #########
      WHEN 'CHNG_PER'.
        SCREEN-ACTIVE = CNS_PARA_0.      " ######
        MODIFY SCREEN.
      WHEN 'PNPBEGDA'.
        SCREEN-REQUIRED = CNS_PARA_1.    " ####
        MODIFY SCREEN.
    ENDCASE.
  ENDLOOP.
*
ENDFORM.                    " PNPCE_CONTROL
*&---------------------------------------------------------------------*
*&      Form  INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM INPUT_SCREEN_CONTROL.
*----- ############
  IF P_SES = CNS_ON.
    PERFORM CHANGE_INPUT_STAT
            USING CNS_NAME_ID            "######
                  CNS_PARA_1.            "###
    PERFORM CHANGE_INPUT_STAT
            USING CNS_MODE_ID            "#####
                  CNS_PARA_0.            "####
    IF P_SNAME IS INITIAL.
      P_SNAME = SY-REPID+8(8).           "###########
    ENDIF.
*----- ################
  ELSE.
    PERFORM CHANGE_INPUT_STAT
            USING CNS_NAME_ID            "######
                  CNS_PARA_0.            "####
    PERFORM CHANGE_INPUT_STAT
            USING CNS_MODE_ID            "#####
                  CNS_PARA_1.            "###
    IF P_MODE IS INITIAL.
      P_MODE = CNS_MODE_N.                 "##########
    ENDIF.
  ENDIF.
*
ENDFORM.                    " INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->$_IN_MODID   MODIFY ID
*      -->$_IN_STATUS  SCREEN-INPUT#####
*----------------------------------------------------------------------*
FORM CHANGE_INPUT_STAT USING VALUE($_IN_MODID)  TYPE C
                             VALUE($_IN_STATUS) TYPE C.
*
  FIELD-SYMBOLS: <FS_FIELD_VALUE> TYPE ANY.
*
  LOOP AT SCREEN.
    CHECK SCREEN-GROUP1 = $_IN_MODID.
    SCREEN-INPUT = $_IN_STATUS.
    IF $_IN_STATUS = CNS_PARA_0.          "#######
      ASSIGN (SCREEN-NAME) TO <FS_FIELD_VALUE>.
      CHECK <FS_FIELD_VALUE> IS ASSIGNED.
      CLEAR <FS_FIELD_VALUE>.             "#####
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.
*
ENDFORM.                    "CHANGE_INPUT_STAT
*&---------------------------------------------------------------------*
*&      FORM  SET_DATES
*&---------------------------------------------------------------------*
*       ####
*----------------------------------------------------------------------*
FORM SET_DATES.
*----- #######
  PERFORM GET_DATE
            USING    PN-BEGDA               " ###
                     CNS_MINUS              " 1##
            CHANGING WK_PAIDE.              " #######
*----- #####
  WK_EXPRE    = PN-BEGDA - 1.              " #####
*----- #####
  WK_BEGDA    = PN-BEGDA.                  " #####
*----- #####
  PERFORM GET_DATE
            USING    PN-BEGDA               " ###
                     CNS_PLUSS              " 1##
            CHANGING WK_ENDDA.              " #####
*
ENDFORM.                    " SET_DATES
*&---------------------------------------------------------------------*
*&      Form  GET_DATE
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*       --> $_IN_DATE      #####
*       --> $_IN_SIGN      ###/####
*       <-- $_OT_DATE      1##/1####
*----------------------------------------------------------------------*
FORM GET_DATE
       USING    VALUE($_IN_DATE) TYPE DATUM
                VALUE($_IN_SIGN) TYPE C
       CHANGING $_OT_DATE        TYPE DATUM.
*----- 1#####
  CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
    EXPORTING
      DATE            = $_IN_DATE
      DAYS            = CNS_DAYS                    " 0#
      MONTHS          = CNS_MONTHS                  " 0##
      SIGNUM          = $_IN_SIGN                   " #/#
      YEARS           = CNS_YEARS                   " 1#
    IMPORTING
      CALC_DATE       = $_OT_DATE.
*----- ####
   $_OT_DATE = $_OT_DATE - 1.
*
ENDFORM.                    " GET_DATE
*&---------------------------------------------------------------------*
*&      FORM  SET_PNPCE
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM SET_PNPCE.
*----- ######### (#############3#####)
  PNPTIMED = CNS_OTHER.                    " I:######
  PN-BEGDA = WK_PAIDE.                     " ######
  PN-ENDDA = WK_BEGDA.                     " #####
*----- ######### (#######)
  PNPTIMES = CNS_OTHER.                    " I:######
  PN-BEGPS = WK_BEGDA.                     " #####
  PN-ENDPS = WK_BEGDA.                     " #####
*----- #### 0:###########
  RP-SEL-EIN-AUS-INIT.
*
ENDFORM.                    " SET_PNPCE
*&---------------------------------------------------------------------*
*&      FORM  GET_ADD_DAYS
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM GET_ADD_DAYS.
*----- #########
  DATA: LWK_ADD_DAYS TYPE PTM_QUONUM.
*----- ############
  RP_PROVIDE_FROM_LAST TAB_2006             " ###IT####
                       CNS_PAIDL          " #######
                       WK_PAIDE         " ##########
                       WK_PAIDE.        " ##########
*----- #############
  IF PNP-SW-FOUND <> 1.                     "
    FLG_NO_ADD = CNS_ON.                    " #######=X
    EXIT.                                   " ##########
*----- #############
  ELSE.
*----- #######
    IF TAB_2006-DEEND = WK_EXPRE.        " #####
*----- #####(#### - ####)
      LWK_ADD_DAYS = TAB_2006-ANZHL - TAB_2006-KVERB.
    ELSE.                                   "
*     ###########
      FLG_NO_ADD = CNS_ON.                  " #######=X
      EXIT.                                 " ##########
    ENDIF.
  ENDIF.
*----- #########
  IF LWK_ADD_DAYS <> 0.
*    LWK_ADD_DAYS = LWK_ADD_DAYS / 1.
    LWK_ADD_DAYS = TRUNC( LWK_ADD_DAYS ).
  ENDIF.
*----- #####
  STR_INFO-ADD_DAYS = LWK_ADD_DAYS.
*
ENDFORM.                    " GET_ADD_DAYS
*&--------------------------------------------------------------------*
*&      FORM  GET_OLD_DAYS
*&--------------------------------------------------------------------*
*       #########
*---------------------------------------------------------------------*
FORM GET_OLD_DAYS.
*----- ############
  RP_PROVIDE_FROM_LAST TAB_2006             " #######
                       CNS_ACCML          " #######
                       WK_EXPRE          " #######3#31#
                       WK_EXPRE.         " #######3#31#
*----- ####
  IF PNP-SW-FOUND <> 1.                     " ######
    FLG_NO_OLD = CNS_ON.                    " #########=X
    EXIT.                                   " ##########
  ELSE.
*----- #######
    IF TAB_2006-DEEND = WK_EXPRE.        " #####
*----- #####(#### - ####)
      STR_INFO-OLD_DAYS =  TAB_2006-ANZHL - TAB_2006-KVERB.
    ELSE.
*     ###########
      FLG_NO_OLD = CNS_ON.                    " #######=X
      EXIT.                                   " ##########
    ENDIF.
  ENDIF.
*
ENDFORM.                    " GET_OLD_DAYS
*&---------------------------------------------------------------------*
*&      Form  CHECK_REJECT
*&---------------------------------------------------------------------*
*       ####################REJECT##
*----------------------------------------------------------------------*
FORM CHECK_REJECT .
*----- #######
  IF    FLG_NO_OLD = CNS_ON       " ##############
    AND FLG_NO_ADD = CNS_ON.      " ################
    REJECT.                       " ##########
  ENDIF.
*
ENDFORM.                    " CHECK_REJECT
*&--------------------------------------------------------------------*
*&      FORM  GET_PA0001
*&--------------------------------------------------------------------*
*       ######
*---------------------------------------------------------------------*
FORM GET_PA0001.
*----- ##########
  RP_PROVIDE_FROM_LAST TAB_0001                " ####
                       SPACE                   " #######
                       WK_BEGDA                " #####
                       WK_BEGDA.               " #####
*----- ######
  STR_INFO-WERKS = TAB_0001-WERKS.
*----- ########
  STR_INFO-BTRTL = TAB_0001-BTRTL.
*----- #######
  STR_INFO-PERNR = TAB_0001-PERNR.
*----- #######
  STR_INFO-ENAME = TAB_0001-ENAME.
*
ENDFORM.                    " GET_PA0001
*&--------------------------------------------------------------------*
*&      FORM  GET_NEW_DAYS
*&--------------------------------------------------------------------*
*       ######
*---------------------------------------------------------------------*
FORM GET_NEW_DAYS.
*----- #####################
  STR_INFO-NEW_DAYS = STR_INFO-OLD_DAYS + STR_INFO-ADD_DAYS.
*----- ######################
  IF STR_INFO-NEW_DAYS > P_ACMAX.
    STR_INFO-NEW_DAYS = P_ACMAX.
  ENDIF.
*
ENDFORM.                    " GET_NEW_DAYS
*&--------------------------------------------------------------------*
*&      FORM  GET_PRE_DAYS
*&--------------------------------------------------------------------*
*       #######
*---------------------------------------------------------------------*
FORM GET_PRE_DAYS.
*----- ############
  RP_PROVIDE_FROM_FRST TAB_2006                " #######
                       CNS_ACCML               " #######
                       WK_BEGDA                " #####
                       WK_BEGDA.               " #####
*----- ######
  IF PNP-SW-FOUND <> 1.                        " ########
    STR_INFO-MODE = CNS_BI_INSERT.             " ##
    CNT_INSERT = CNT_INSERT + 1.               " ########
*----- #########
  ELSE.
*----- #######
    STR_INFO-PRE_DAYS  = TAB_2006-ANZHL.
*----- ###########
    IF STR_INFO-PRE_DAYS <> STR_INFO-NEW_DAYS.
      STR_INFO-MODE = CNS_BI_MODIFY.           " ##
      CNT_MODIFY = CNT_MODIFY + 1.             " ########
*---- #######
    ELSE.
      STR_INFO-MODE = CNS_BI_DONE.             " ###
      CNT_NO_BATCH = CNT_NO_BATCH + 1.         " #########
    ENDIF.
  ENDIF.
ENDFORM.                    " GET_PRE_DAYS
*&---------------------------------------------------------------------*
*&      Form  GET_COUNTS
*&---------------------------------------------------------------------*
*       ####
*----------------------------------------------------------------------*
FORM GET_COUNTS .
*----- ######
  DESCRIBE TABLE TAB_INFO LINES CNT_IN.
*----- #########
  IF CNT_IN = 0.
    CLEAR WK_MSG_CALL.
    MESSAGE E000(ZHRBPJP) INTO WK_MSG_CALL.    " #######
    WRITE /1 WK_MSG_CALL.                      " #######
    " ############
    STOP.                                      " ####
  ENDIF.
*----- ########
  CNT_BATCH = CNT_INSERT + CNT_MODIFY.         " #### = ## + ##
*
ENDFORM.                    " GET_COUNTS
*&---------------------------------------------------------------------*
*&      Form  BATCH_OUT_TAB
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM BATCH_OUT_TAB .
*----- ###########
  IF CNT_BATCH = 0.
    PERFORM MAKE_NO_BATCH_LIST.           " ##########
*----- ######(########)
  ELSEIF P_TEST = CNS_ON.
    PERFORM MAKE_TEST_LIST.               " ##########
*----- ####(########)
  ELSE.
    PERFORM BATCH_INPUT.                  " ############
  ENDIF.
*
ENDFORM.                    " BATCH_OUT_TAB
*&---------------------------------------------------------------------*
*&      Form  MAKE_NO_BATCH_LIST
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM MAKE_NO_BATCH_LIST.
*----- #########
  LOOP AT TAB_INFO INTO STR_INFO.
    PERFORM MAKE_OUT_TAB              " <#########>
            USING CNS_RT_OUT.         " #####-(###)
  ENDLOOP.
*
ENDFORM.                    " MAKE_NO_BATCH_LIST
*&---------------------------------------------------------------------*
*&      Form  MAKE_TEST_LIST
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM MAKE_TEST_LIST.
*----- #########
  LOOP AT TAB_INFO INTO STR_INFO.
*----- #############
    IF STR_INFO-MODE <> CNS_BI_DONE.
      PERFORM MAKE_OUT_TAB              " <#########>
              USING CNS_RT_TEST.        " ########
*----- ###########
    ELSE.
      PERFORM MAKE_OUT_TAB              " <#########>
              USING CNS_RT_OUT.         " #####-(###)
    ENDIF.
  ENDLOOP.
*
ENDFORM.                    " MAKE_TEST_LIST
*&---------------------------------------------------------------------*
*&      Form  BATCH_INPUT
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM BATCH_INPUT.
*----- BDC######
  PERFORM BDC_OPEN.                   " <BDC######>
*----- TAB_INFO#####
  LOOP AT TAB_INFO INTO STR_INFO.
*----- #############
    IF STR_INFO-MODE <> CNS_BI_DONE.  " #####1###3##
*----- BDC######
      PERFORM MAKE_BDC_DATA.          " <BDC#######>
*----- #####
      PERFORM PROCESS_BATCH.          " <#####>
*----- ###########
    ELSE.                             " #####6###
*----- ############
      PERFORM MAKE_OUT_TAB            " <#########>
        USING CNS_RT_OUT.             " #####-(###)
      CONTINUE.                       " #######
    ENDIF.
*----- TAB_INFO #####
  ENDLOOP.
*----- BDC######
  PERFORM BDC_CLOSE.              " <BDC######>
*
ENDFORM.                    " BATCH_INPUT
*&---------------------------------------------------------------------*
*&      FORM  BDC_OPEN
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM   BDC_OPEN.
*----- ############BDC####
  CHECK  P_SES  = CNS_ON.                         " ########
*----- BDC##############
  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
      CLIENT              = SY-MANDT              " ######
      GROUP               = P_SNAME               " ######
      KEEP                = CNS_ON                " #######
      USER                = SY-UNAME              " ###ID
    EXCEPTIONS
      CLIENT_INVALID      = 1
      DESTINATION_INVALID = 2
      GROUP_INVALID       = 3
      GROUP_IS_LOCKED     = 4
      HOLDDATE_INVALID    = 5
      INTERNAL_ERROR      = 6
      QUEUE_ERROR         = 7
      RUNNING             = 8
      SYSTEM_LOCK_ERROR   = 9
      USER_INVALID        = 10
      OTHERS              = 11.
*----- ####
  IF SY-SUBRC <> 0.                               " ######
    CLEAR WK_MSG_CALL.
    MESSAGE E601(ZHRBPJP) INTO WK_MSG_CALL.       " #######
    WRITE /1 WK_MSG_CALL.                         " #######
    " BDC_OPEN###
    STOP.                                         " ####
  ENDIF.
*
ENDFORM.                    " BDC_OPEN
*&---------------------------------------------------------------------*
*&      Form  MAKE_BDC_DATA
*&---------------------------------------------------------------------*
*       BDC#####
*----------------------------------------------------------------------*
FORM MAKE_BDC_DATA.
*----- BDC#######
  CLEAR   STR_BDCDATA.
  REFRESH TAB_BDCDATA.
*----- #1#######
  PERFORM BDC_FIRST_SCREEN.
*----- #2#######
  PERFORM BDC_SECOND_SCREEN.
*
ENDFORM.                    " MAKE_BDC_DATA
*&---------------------------------------------------------------------*
*&      Form  BDC_FIRST_SCREEN
*&---------------------------------------------------------------------*
*       #1#######
*----------------------------------------------------------------------*
FORM BDC_FIRST_SCREEN .
*----- #1####
  PERFORM BDC_DYNPRO                             " <########>
          USING 'SAPMP50A' '1000'.               " ######
  PERFORM BDC_FIELD:                             " <#########>
          USING 'RP50G-PERNR' STR_INFO-PERNR,    " #####
          USING 'RP50G-SUBTY' CNS_ACCML,       " #####(####)
          USING 'RP50G-BEGDA' WK_BEGDA,           " #####
          USING 'RP50G-ENDDA' WK_ENDDA,          " #####
          USING 'RP50G-CHOIC' '2006'.            " #########
*----- #####OKCODE##
  IF  STR_INFO-MODE = CNS_BI_INSERT.             " '1'#####
    PERFORM BDC_OKCODE
            USING CNS_OK_INSERT.                 " ##'=INS'
  ELSEIF STR_INFO-MODE = CNS_BI_MODIFY.          " '3'#####
    PERFORM BDC_OKCODE
            USING CNS_OK_MODIFY.                 " ##'=MOD'
  ENDIF.
*
ENDFORM.                    " BDC_FIRST_SCREEN
*&---------------------------------------------------------------------*
*&      Form  BDC_SECOND_SCREEN
*&---------------------------------------------------------------------*
*       #2#######
*----------------------------------------------------------------------*
FORM BDC_SECOND_SCREEN.
*----- #2#####
  PERFORM BDC_DYNPRO                             " <########>
          USING 'MP200000'                       " #####ID
                '2250'.                          " DYNPRO##
  PERFORM BDC_FIELD:                             " <#########>
          USING 'P2006-ANZHL' STR_INFO-NEW_DAYS, " ######
          USING 'P2006-BEGDA' WK_BEGDA,           " #######
          USING 'P2006-ENDDA' WK_ENDDA.          " #######
  PERFORM BDC_OKCODE                             " <OKCODE####>
          USING CNS_OK_SAVE.                     " '=UPD' ##(2##)
*
ENDFORM.                    " BDC_SECOND_SCREEN
*&--------------------------------------------------------------------*
*&      FORM  BDC_DYNPRO  :  #####
*&--------------------------------------------------------------------*
*       ############################
*---------------------------------------------------------------------*
*       ->  $_IN_PROGRAM       #####ID
*       ->  $_IN_DYNPRO        DYNPRO##
*---------------------------------------------------------------------*
FORM BDC_DYNPRO
     USING VALUE($_IN_PROGRAM) TYPE BDCDATA-PROGRAM " #####ID
           VALUE($_IN_DYNPRO)  TYPE BDCDATA-DYNPRO. " ####
*----- ######
  CLEAR STR_BDCDATA .
*----- ####
  STR_BDCDATA-PROGRAM  = $_IN_PROGRAM.
  STR_BDCDATA-DYNPRO   = $_IN_DYNPRO.
  STR_BDCDATA-DYNBEGIN = CNS_ON.
*----- #####
  APPEND STR_BDCDATA TO TAB_BDCDATA .
*
ENDFORM.                                             "BDC_DYNPRO
*&--------------------------------------------------------------------*
*&      FORM  BDC_FIELD  :  #####
*&--------------------------------------------------------------------*
*       #############################
*---------------------------------------------------------------------*
*       ->  $_IN_FNAM          ###
*       ->  $_IN_FVAL          ###
*---------------------------------------------------------------------*
FORM BDC_FIELD
     USING VALUE($_IN_FNAM)   TYPE BDCDATA-FNAM " ###
           VALUE($_IN_FVAL)   TYPE ANY.         " ###
*----- ######
  CLEAR STR_BDCDATA .
*----- ####
  STR_BDCDATA-FNAM = $_IN_FNAM.
  STR_BDCDATA-FVAL = $_IN_FVAL.
*      #######################
  SHIFT STR_BDCDATA-FVAL LEFT DELETING LEADING SPACE.
*----- #####
  APPEND STR_BDCDATA TO TAB_BDCDATA.
*
ENDFORM.                                             "BDC_FIELD
*&--------------------------------------------------------------------*
*&      FORM  BDC_OKCODE  :  #####
*&--------------------------------------------------------------------*
*       OKCODE########################
*---------------------------------------------------------------------*
*       ->  $_IN_OKCODE       OKCODE
*---------------------------------------------------------------------*
FORM BDC_OKCODE
     USING VALUE($_IN_OKCODE) TYPE C.               " OKCODE
*----- ######
  CLEAR STR_BDCDATA.
*----- ####
  STR_BDCDATA-FNAM = 'BDC_OKCODE'.
  STR_BDCDATA-FVAL = $_IN_OKCODE.
*----- #####
  APPEND STR_BDCDATA TO TAB_BDCDATA.
*
ENDFORM.                                             "BDC_OKCODE
*&---------------------------------------------------------------------*
*&      Form  PROCESS_BATCH
*&---------------------------------------------------------------------*
*       #####################
*----------------------------------------------------------------------*
FORM PROCESS_BATCH .
*
  CASE CNS_ON.                               "
*----- ##########
    WHEN P_SES.
      PERFORM BDC_INSERT.                    " <#######>
*----- #############
    WHEN P_TRAN.
      PERFORM CALL_TRAN.                     " <##############>
  ENDCASE.
*
ENDFORM.                    " PROCESS_BATCH
*&---------------------------------------------------------------------*
*&      FORM  BDC_INSERT
*&---------------------------------------------------------------------*
*       BDC#############
*----------------------------------------------------------------------*
FORM BDC_INSERT.
*----- BDC###############
  CALL FUNCTION 'BDC_INSERT'
    EXPORTING
      TCODE            = CNS_TRC                    " #############
    TABLES
      DYNPROTAB        = TAB_BDCDATA                " BDC####
    EXCEPTIONS
      INTERNAL_ERROR   = 1
      NOT_OPEN         = 2
      QUEUE_ERROR      = 3
      TCODE_INVALID    = 4
      PRINTING_INVALID = 5
      POSTING_INVALID  = 6
      OTHERS           = 7.
*----- ####
  IF SY-SUBRC = 0.
*----- #####
    PERFORM MAKE_OUT_TAB                     " <#########>
            USING CNS_RT_OK.                 " #########
    CNT_OK = CNT_OK + 1.                     " ###########
*----- #####
  ELSE.
    CLEAR WK_MSG_CALL.
    MESSAGE E602(ZHRBPJP) INTO WK_MSG_CALL.    " #######
    WRITE /1 WK_MSG_CALL.                      " #######
    " BDC_INSERT###
    STOP.                                      " ####
  ENDIF.
*
ENDFORM.                    " BDC_INSERT
*&---------------------------------------------------------------------*
*&      Form  MAKE_OUT_TAB
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM MAKE_OUT_TAB
     USING $_IN_R_TEXT TYPE C.                 " ########

***** START(#101) ADD: 2005/10/01 Y.ISHII
  DATA: LV_NAME TYPE STRING.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII

***** START(#101) DEL: 2005/10/01 Y.ISHII
*----- ######
*  PERFORM GET_SNAME.
***** E N D(#101) DEL: 2005/10/01 Y.ISHII

*----- ########
  STR_OUT-WERKS    = STR_INFO-WERKS.           " ####
  STR_OUT-BTRTL    = STR_INFO-BTRTL.           " ######
  STR_OUT-PERNR    = STR_INFO-PERNR.           " #####
***** START(#101) DEL: 2005/10/01 Y.ISHII
*  STR_OUT-SNAME    = STR_INFO-ENAME(WK_LEN).   " #####(#)
***** E N D(#101) DEL: 2005/10/01 Y.ISHII
***** START(#101) ADD: 2005/10/01 Y.ISHII
  PERFORM GET_SNAME USING    STR_INFO-ENAME   " #####(#)
                    CHANGING LV_NAME.
  STR_OUT-SNAME    =  LV_NAME.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
  STR_OUT-NEW_DAYS = STR_INFO-NEW_DAYS.        " ######
  STR_OUT-PRE_DAYS = STR_INFO-PRE_DAYS.        " ########
  STR_OUT-MODE     = STR_INFO-MODE.            " ####
  STR_OUT-RESULT   = $_IN_R_TEXT.              " ##/###/###/-
*----- ###############
  APPEND STR_OUT TO TAB_OUT.
  CLEAR  STR_OUT.
*
ENDFORM.                    " MAKE_OUT_TAB
*&---------------------------------------------------------------------*
*&      Form  GET_SNAME
*&---------------------------------------------------------------------*
*       #######
*       ###########1################
*----------------------------------------------------------------------*
***** START(#101) ADD: 2005/10/01 Y.ISHII
*      --> IV_NAME  ###
*      <-- EV_NAME    ####### ##
*----------------------------------------------------------------------*
FORM GET_SNAME USING    VALUE(IV_NAME) TYPE C
               CHANGING EV_TEXT        TYPE STRING.

  CALL FUNCTION 'TEXT_SPLIT'
    EXPORTING
      LENGTH             = CNS_NAME_LEN
      TEXT               = IV_NAME
*     AS_CHARACTER       =
    IMPORTING
      LINE               = EV_TEXT
*     REST               =
            .
ENDFORM.                    " GET_SNAME
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
***** START(#101) DEL: 2005/10/01 Y.ISHII
*FORM GET_SNAME.
**----- ###
*  WK_LEN = CNS_NAME_LEN.
**----- ########
*  CALL FUNCTION 'HR_JP_ADJUST_STRING_LENGTH'
*    EXPORTING
*      IV_STRING = STR_INFO-ENAME              " ##40###
*    CHANGING
*      CV_LENGTH = WK_LEN.                     " 16###
**
*ENDFORM.                    " STRING_LENGT
***** E N D(#101) DEL: 2005/10/01 Y.ISHII
*&---------------------------------------------------------------------*
*&      FORM  CALL_TRAN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM CALL_TRAN.
*----- #########
  DATA: LWK_CTU_PARAMS TYPE CTU_PARAMS. " BI#####
*----- BI#######
  LWK_CTU_PARAMS-DEFSIZE = CNS_ON.      " ##DYNPRO###=ON
  LWK_CTU_PARAMS-DISMODE = P_MODE.      " #####
  LWK_CTU_PARAMS-UPDMODE = CNS_SYNC.    " #####S:####
*----- ###
  CLEAR:   STR_BDCMSG ,
           STR_OUT-MESSAGE.
  REFRESH: TAB_BDCMSG.
*----- #############
  CALL TRANSACTION   CNS_TRC            " ###########:PA30
       USING         TAB_BDCDATA        " ################
       OPTIONS  FROM LWK_CTU_PARAMS     " BI#####
       MESSAGES INTO TAB_BDCMSG.        " ########################
*----- #####
  IF SY-SUBRC = 0.
    PERFORM MAKE_OUT_TAB                " <#########>
            USING CNS_RT_OK.            " #######
    CNT_OK = CNT_OK + 1.                " ###########
*----- #######
  ELSE.
*----- ##########
    PERFORM GET_TRAN_EMESSAGE.
*----- #########
    PERFORM MAKE_OUT_TAB                " <#########>
            USING CNS_RT_ERR.           " ########
    CNT_NG = CNT_NG + 1.                " ##########
  ENDIF.
*
ENDFORM.                               " CALL_TRAN
*&---------------------------------------------------------------------*
*&      Form  GET_TRAN_EMESSAGE
*&---------------------------------------------------------------------*
*       ########################
*----------------------------------------------------------------------*
FORM GET_TRAN_EMESSAGE .
*----- ###########
  LOOP AT TAB_BDCMSG INTO STR_BDCMSG
          WHERE MSGTYP = CNS_ERR.            " ###'E'
    EXIT.
  ENDLOOP.
*----- ##############
  IF SY-SUBRC <> 0.
    LOOP AT TAB_BDCMSG INTO STR_BDCMSG.
      EXIT .                                 " ####
    ENDLOOP.
  ENDIF.
*----- #######
  MESSAGE ID     STR_BDCMSG-MSGID
          TYPE   STR_BDCMSG-MSGTYP
          NUMBER STR_BDCMSG-MSGNR
          WITH   STR_BDCMSG-MSGV1 STR_BDCMSG-MSGV2
                 STR_BDCMSG-MSGV3 STR_BDCMSG-MSGV4
          INTO   STR_OUT-MESSAGE .
*
ENDFORM.                    " GET_TRAN_EMESSAGE
*&---------------------------------------------------------------------*
*&      FORM  BDC_CLOSE
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM BDC_CLOSE.
*----- ############BDC####
  CHECK  P_SES  = CNS_ON.                      " ##########
*----- BDC##############
  CALL FUNCTION 'BDC_CLOSE_GROUP'
    EXCEPTIONS
      NOT_OPEN    = 1
      QUEUE_ERROR = 2
      OTHERS      = 3.
*----- ####
  IF SY-SUBRC <> 0.
    CLEAR WK_MSG_CALL.
    MESSAGE E603(ZHRBPJP) INTO WK_MSG_CALL.    " #######
    WRITE /1 WK_MSG_CALL.                      " #######
    " BDC_CLOSE###
    STOP.                                      " ####
  ENDIF.
*
ENDFORM.                    " BDC_CLOSE
*&---------------------------------------------------------------------*
*&      Form  GET_TEXT_TABLE
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM GET_TEXT_TABLE.
*----- ##############
  SELECT PERSA NAME1 FROM T500P
                     INTO TABLE TAB_T500P
                     WHERE MOLGA = CNS_MOLGA.     " ###:##22
*----- ################
  SELECT WERKS BTRTL BTEXT FROM T001P
                     INTO TABLE TAB_T001P
                     WHERE MOLGA = CNS_MOLGA.     " ###:##22
*
ENDFORM.                    " GET_TEXT_TABLE
*&---------------------------------------------------------------------*
*&      Form  WRITE_DIVISION_HEADER
*&---------------------------------------------------------------------*
*       ################
*----------------------------------------------------------------------*
FORM WRITE_DIVISION_HEADER.
*----- ######
  PERFORM GET_TEXT.
*----- ####
  ULINE.                                    " ###
  WRITE: AT /CNS_POS_H1 CNS_T_WERKS_C,      " #######     :
                        STR_T500P-PERSA.
  WRITE: AT  CNS_POS_H2 CNS_T_WERKS_T,      " ########     :
                        STR_T500P-NAME1.
  WRITE: AT /CNS_POS_H1 CNS_T_BTRTL_C,      " ######### :
                        STR_T001P-BTRTL.
  WRITE: AT  CNS_POS_H2 CNS_T_BTRTL_T,      " ########## :
                        STR_T001P-BTEXT.
  ULINE.                                    " ###
*
ENDFORM.                    " WRITE_DIVISION_HEADER
*&---------------------------------------------------------------------*
*&      Form  GET_TEXT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM GET_TEXT .
*----- ##########
  CLEAR STR_T500P.
  READ TABLE TAB_T500P INTO STR_T500P
                       WITH KEY PERSA = STR_OUT-WERKS.
*----- ############
  CLEAR STR_T001P.
  READ TABLE TAB_T001P INTO STR_T001P
                       WITH KEY WERKS = STR_OUT-WERKS
                                BTRTL = STR_OUT-BTRTL.
*
ENDFORM.                    " GET_TEXT
*&---------------------------------------------------------------------*
*&      FORM  WRITE_LIST_HEADER : ##############
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM WRITE_LIST_HEADER.
*----- #########
  FORMAT COLOR COL_HEADING.
*----- #########
  WRITE: AT /CNS_POS_01 CNS_H_PERNR,
         AT  CNS_POS_02 CNS_H_ENAME,
         AT  CNS_POS_03 CNS_H_NEW,               " ######
         AT  CNS_POS_04 CNS_H_PRE,               " ########
         AT  CNS_POS_05 CNS_H_KUBUN,             " ####
         AT  CNS_POS_06 CNS_H_RESULT,            " ####
         AT  CNS_POS_07 CNS_H_MESSG,             " #####
         AT  CNS_POS_EN SPACE.                   " (######)
*----- ###
  ULINE.
*----- ########
  FORMAT COLOR OFF.
ENDFORM.                               "WRITE_LIST_HEADER
*&---------------------------------------------------------------------*
*&      Form  WRITE_RESULT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM WRITE_RESULT.
*----- ######
  PERFORM WRITE_COUNT.
*----- #########
  PERFORM WRITE_LIST.
*
ENDFORM.                    " WRITE_RESULT
*&---------------------------------------------------------------------*
*&      Form  WRITE_COUNT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM WRITE_COUNT .
*----- ##########(##########)####
  IF P_TEST = CNS_ON.
    WRITE: / T_MODE.                         " '== ###### =='
  ENDIF.
*----- #####
  ULINE  AT /CNS_POS_L1(CNS_POS_CLOSE).
*----- ###
  WRITE: AT /CNS_POS_L1   CNS_T_IN,          " '########'
         AT  CNS_POS_L4   CNT_IN,
                          CNS_KEN.
*----- ######
  WRITE: AT /CNS_POS_L2   CNS_T_BATCH,       " '######'
         AT  CNS_POS_L4   CNT_BATCH,
                          CNS_KEN.
*----- ####(###########)
  IF CNT_BATCH > 0.                          " ########
    WRITE: AT  CNS_POS_OPEN CNS_T_OPEN.      " '('
*----- ####
    WRITE: AT  CNS_POS_L5   CNS_T_INSERT,    " '##'
           AT  CNS_POS_L6   CNT_INSERT,
                            CNS_KEN.
*----- ####
    WRITE: AT CNS_POS_L7    CNS_T_MODIFY,    " '##',
           AT CNS_POS_L8    CNT_MODIFY,
                            CNS_KEN.
    WRITE: AT CNS_POS_CLOSE CNS_T_CLOSE.     " ')'
*----- ####(##############)
    IF P_TEST IS INITIAL.                    " ####
      WRITE: AT /CNS_POS_OPEN CNS_T_OPEN.    " '('
*----- ######
      WRITE: AT  CNS_POS_L5   CNS_T_OK,      " '####'
             AT  CNS_POS_L6   CNT_OK,
                              CNS_KEN.
*----- #####
      WRITE: AT  CNS_POS_L7   CNS_T_NG,      " '###',
             AT  CNS_POS_L8   CNT_NG,
                              CNS_KEN.
      WRITE: AT CNS_POS_CLOSE CNS_T_CLOSE.   " ')'
    ENDIF.
  ENDIF.
*----- #####
  WRITE: AT /CNS_POS_L2 CNS_T_NO_BATCH,      " '#####'
         AT  CNS_POS_L4 CNT_NO_BATCH,
                        CNS_KEN.
*----- #####
  ULINE AT /CNS_POS_L1(CNS_POS_CLOSE).
*
ENDFORM.                    " WRITE_COUNT
*&---------------------------------------------------------------------*
*&      Form  WRITE_LIST
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM WRITE_LIST.
*----- ##########
  PERFORM GET_TEXT_TABLE.
*----- #######
  SORT TAB_OUT BY WERKS BTRTL PERNR.
*----- ########## ON
  FLG_LIST = CNS_ON.
*----- ####
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
*----- ##########
  LOOP AT TAB_OUT INTO STR_OUT.
*----- #########
    AT NEW BTRTL.
      NEW-PAGE.                            " ##
    ENDAT.
*----- ##############
    PERFORM WRITE_LINE.
*----- #########
    AT END OF BTRTL.
      ULINE.                               " ###
    ENDAT.
  ENDLOOP.
*----- ########
  FORMAT COLOR OFF.
*----- #######
  CLEAR FLG_LIST.
*
ENDFORM.                    " WRITE_LIST
*&---------------------------------------------------------------------*
*&      Form  WRITE_LINE
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM WRITE_LINE .
*----- ######
  WRITE: AT /CNS_POS_01 STR_OUT-PERNR,    " #####
         AT  CNS_POS_02 STR_OUT-SNAME,    " #####
         AT  CNS_POS_03 STR_OUT-NEW_DAYS. " ####
*----- #######
  IF STR_OUT-MODE <> CNS_BI_INSERT.       " ##/######
    WRITE AT CNS_POS_I4 STR_OUT-PRE_DAYS. " #####
  ELSE.                                   " #####
    WRITE AT CNS_POS_I4 CNS_NO_DATA.      " '-'
  ENDIF.
  WRITE: AT  CNS_POS_OP CNS_T_OPEN,       " (
         AT  CNS_POS_CL CNS_T_CLOSE.      "    )
*----- ######
  IF STR_OUT-MODE = CNS_BI_INSERT.
    WRITE: AT  CNS_POS_05 CNS_BT_INSERT.   " ##
  ELSEIF STR_OUT-MODE = CNS_BI_MODIFY.
    WRITE: AT  CNS_POS_05 CNS_BT_MODIFY.   " ##
  ELSEIF STR_OUT-MODE = CNS_BI_DONE.
    WRITE: AT  CNS_POS_05 CNS_BT_DONE.     " ###
  ENDIF.
*----- ######
  IF STR_OUT-MODE <> CNS_BI_DONE.          " ######
    WRITE: AT  CNS_POS_06 STR_OUT-RESULT.  " ######
  ELSE.                                    " ##/#####
    WRITE AT CNS_POS_06 CNS_RT_OUT.        " '-'
  ENDIF.
*----- #####
  WRITE: AT  CNS_POS_07 STR_OUT-MESSAGE.   " #####
*
ENDFORM.                    " WRITE_LINE
