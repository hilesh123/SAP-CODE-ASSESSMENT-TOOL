*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_10002
*&
*&---------------------------------------------------------------------*
*& ################
*& ###    #Makiko KOMPARU
*& ####  #2003/01/13
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*&   ######(TAB##)###############
*&   #########################
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###      ####
*& ##  2003/01/13             M.KOMPARU    ####
*& #001  2004/08/03  VISK900098 C.KAGUCHI    ######
*& #101  2005/10/01  VISK900691 N.MURAMATSU  Unicode##
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PA_10002  NO STANDARD PAGE HEADING
                          LINE-SIZE  170
                          LINE-COUNT  58.
************************************************************************
*  ########
************************************************************************
*----- ################
INCLUDE ZHRBPJPIN_00001.
************************************************************************
*  ######
************************************************************************
*&---------------------------------*
* #### ###
*----------------------------------*
TABLES SSCRFIELDS.
*&---------------------------------*
* ###### ###
*----------------------------------*
**-----  ######################
TYPES: BEGIN OF TYP_UPLOAD,
         DATA(1000) TYPE C,
       END   OF TYP_UPLOAD.
*-----  #################
TYPES: BEGIN OF TYP_INFO,
         KUBUN(01)      TYPE C,            " ####
         PERNR(08)      TYPE C,            " #####
         SUBTY(04)      TYPE C,            " #####
         BEGDA(08)      TYPE C,            " #####
         ENDDA(08)      TYPE C,            " #####
         BETRG(09)      TYPE C,            " ##
         WAERS(05)      TYPE C,            " #####
         ANZHL(09)      TYPE C,            " ##
         EITXT(08)      TYPE C,            " ##/####
         ZUORD(20)      TYPE C,            " ####
         ZFPER(02)      TYPE C,            " ##########
         ZDATE(08)      TYPE C,            " ######
         ZNPER(02)      TYPE C,            " ######
         ZANZL(02)      TYPE C,            " ##########
         ZEITX(08)      TYPE C,            " ##/####
         PREAS(02)      TYPE C,            " ##########
         BEGDA_OLD(08)  TYPE C,            " ######
         ENDDA_OLD(08)  TYPE C,            " ######
       END   OF TYP_INFO.
*-----   ###########
TYPES: BEGIN OF TYP_ERR,
         LINES          TYPE I,            " #####
         KUBUN(01)      TYPE C,            " #######
         PERNR(08)      TYPE C,            " #####
         SUBTY(04)      TYPE C,            " #####
         BEGDA(08)      TYPE C,            " #####
         ENDDA(08)      TYPE C,            " #####
         BEGDA_OLD(08)  TYPE C,            " ######
         ENDDA_OLD(08)  TYPE C,            " ######
         MESSAGE(100)   TYPE C,            " #######
       END   OF TYP_ERR.
*&---------------------------------*
* ##### ###
*----------------------------------*
*-----  ###### : ##################
SELECTION-SCREEN BEGIN OF BLOCK FR_U_1
          WITH FRAME TITLE WK_U01.           " ####

*****START(#001) DEL:2004/08/03 C.KAGUCHI
**-- #########PC OR UNIX##
*SELECTION-SCREEN BEGIN OF LINE.
*SELECTION-SCREEN COMMENT (29)  WK_U09.       " ########
*SELECTION-SCREEN POSITION 33.
** ######PC######
*PARAMETER P_PC_U RADIOBUTTON GROUP RA_U
*                             DEFAULT 'X'.
*SELECTION-SCREEN COMMENT 36(14) WK_U03       " ######PC
*                 FOR FIELD P_PC_U.
*SELECTION-SCREEN POSITION 57.
** R/3##########
*PARAMETER P_SERV_U RADIOBUTTON GROUP RA_U.
*SELECTION-SCREEN COMMENT 60(11) WK_U02       " R/3####
*                 FOR FIELD P_SERV_U.
*SELECTION-SCREEN END   OF LINE.
**-- ####
*****END  (#001) DEL:2004/08/03 C.KAGUCHI

*****START(#001) ADD:2004/08/03 C.KAGUCHI
*-- #########PC OR SERVER##
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)  WK_U09.       " ########
SELECTION-SCREEN POSITION 33.
* ######PC######
PARAMETER P_PC_U RADIOBUTTON GROUP RA_U
                             DEFAULT 'X'.
SELECTION-SCREEN COMMENT 36(14) WK_U03       " ######PC
                 FOR FIELD P_PC_U.
SELECTION-SCREEN POSITION 57.
* R/3##########
PARAMETER P_SERV_U RADIOBUTTON GROUP RA_U.
SELECTION-SCREEN COMMENT 60(11) WK_U02       " R/3####
                 FOR FIELD P_SERV_U.
SELECTION-SCREEN END   OF LINE.
*-- ####
*****END  (#001) ADD:2004/08/03 C.KAGUCHI

*-- ########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)  WK_U04.       " ######
SELECTION-SCREEN POSITION 33.
* ###########
PARAMETERS P_FNAM_U TYPE RLGRAP-FILENAME     " ########
                         OBLIGATORY.
SELECTION-SCREEN END   OF LINE.
*-- ####

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
*--######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (14) WK_U05.
SELECTION-SCREEN POSITION 33.
PARAMETERS P_ICDPG TYPE CPCODEPAGE           "#######
                        OBLIGATORY
                        MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(40) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
SELECTION-SCREEN END OF LINE.
*--####
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

*-- ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(10) WK_T02.       " #####
SELECTION-SCREEN POSITION 33.
* #############
PARAMETERS P_TEST AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF LINE.
*-- ####
SELECTION-SCREEN END   OF BLOCK FR_U_1.
*-----  #######
*-----  ###### : #########
SELECTION-SCREEN BEGIN OF BLOCK CHOICE_1
                 WITH FRAME TITLE WK_S01.    " ######
*-- ########
SELECTION-SCREEN BEGIN OF LINE.
* #############
PARAMETERS: P_SES RADIOBUTTON GROUP RA_B
            DEFAULT 'X' USER-COMMAND UC1.
SELECTION-SCREEN COMMENT 4(20) WK_S03        " #######
                 FOR FIELD P_SES.
SELECTION-SCREEN END OF LINE.
*-- ####
*-- #######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) WK_S04.      " ######
SELECTION-SCREEN POSITION 23.
*----- #############
PARAMETERS: P_SNAME TYPE APQI-GROUPID
            MODIF ID 001.
SELECTION-SCREEN END OF LINE.
*-- ####
*-- #########
SELECTION-SCREEN BEGIN OF LINE.
* ################
PARAMETERS: P_TRAN RADIOBUTTON GROUP RA_B.
SELECTION-SCREEN COMMENT 4(20) WK_S02        " ##########
                 FOR FIELD P_TRAN.
SELECTION-SCREEN END   OF LINE.
*-- ####
*-- #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(10) WK_S05.      " #####
SELECTION-SCREEN POSITION 23.
* ############
PARAMETERS: P_MODE TYPE BDC_STRUC-BDCMODE
                   VALUE CHECK MODIF ID 002 . "
SELECTION-SCREEN END OF LINE.
*-- ####
SELECTION-SCREEN END OF BLOCK CHOICE_1.
*----- #######
*&---------------------------------*
* ###### ###
*----------------------------------*
**----- ######################
DATA: TAB_UPLOAD  TYPE STANDARD TABLE OF TYP_UPLOAD INITIAL SIZE 1000,
      STR_UPLOAD  TYPE TYP_UPLOAD.
*----- #################
DATA: TAB_INFO    TYPE STANDARD TABLE OF TYP_INFO   INITIAL SIZE 1000,
      STR_INFO    TYPE TYP_INFO.
*----- ##############BDC#####
DATA: TAB_BDCDATA TYPE STANDARD TABLE OF BDCDATA    INITIAL SIZE 10000,
      STR_BDCDATA TYPE BDCDATA.
*----- ####################
DATA: TAB_BDCMSG  TYPE STANDARD TABLE OF BDCMSGCOLL INITIAL SIZE 1000,
      STR_BDCMSG  TYPE BDCMSGCOLL.
*----- ###########
DATA: TAB_ERR     TYPE STANDARD TABLE OF TYP_ERR    INITIAL SIZE 1000,
      STR_ERR     TYPE TYP_ERR.
*&---------------------------------*
* ###### ###
*----------------------------------*
DATA: WK_DATE          TYPE PA0014-BEGDA,
      WK_LINES         TYPE I,
      WK_MSG_CALL(200) TYPE C.       " #####
*&---------------------------------*
* ### ###
*----------------------------------*
DATA: FLG_LIST         TYPE C,       " ##
      FLG_ERR          TYPE C,       " ######
      FLG_OPEN         TYPE C,
      FLG_STOP         TYPE C.       " ####
*&---------------------------------*
* ##### ###
*----------------------------------*
DATA: CNT_IN           TYPE I,       " ########
      CNT_NG           TYPE I,       " ########
      CNT_OK           TYPE I.       " #########

*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
*----- #########
      CNS_U01(8)       TYPE C VALUE '####' ,
*****START(#001) DEL:2004/08/03 C.KAGUCHI
*      CNS_U09(16)      TYPE C VALUE '########' ,
*      CNS_U02(11)      TYPE C VALUE 'R/3####' ,
*      CNS_U03(14)      TYPE C VALUE '######PC' ,
*****END  (#001) DEL:2004/08/03 C.KAGUCHI

*****START(#001) ADD:2004/08/03 C.KAGUCHI
      CNS_U09(16)      TYPE C VALUE '########' ,
      CNS_U02(11)      TYPE C VALUE 'R/3####' ,
      CNS_U03(14)      TYPE C VALUE '######PC' ,
*****END  (#001) ADD:2004/08/03 C.KAGUCHI

      CNS_U04(14)      TYPE C VALUE '#######' ,
      CNS_T02(10)      TYPE C VALUE '#####',
      CNS_S01(12)      TYPE C VALUE '######' ,

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
      GC_U05(14)         TYPE C VALUE '#######',
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

      CNS_S03(14)      TYPE C VALUE '#######' ,
      CNS_S04(12)      TYPE C VALUE '######' ,
      CNS_S02(20)      TYPE C VALUE '##########' ,
      CNS_S05(10)      TYPE C VALUE '#####' ,
*----- ##########
*     #####
      CNS_GR8(3)       TYPE C VALUE 'GR8',
      CNS_GR9(3)       TYPE C VALUE 'GR9',
*     #########
      CNS_T01          TYPE STRING VALUE '########', "####
*     #######(####)
      CNS_TXT(30)      TYPE C VALUE '######## (*.TXT)|*.TXT',
*     ###########
      CNS_PATH(3)      TYPE C VALUE 'C:\',
*     #######
      CNS_TYPE(10)     TYPE C VALUE 'ASC',
*----- ##########
      CNS_PARA_0(01)   TYPE C VALUE '0',       " ####
      CNS_PARA_1(01)   TYPE C VALUE '1',       " ####
      CNS_P_SNAME(07)  TYPE C VALUE 'P_SNAME', " ######
      CNS_P_MODE(06)   TYPE C VALUE 'P_MODE',  " #####
      CNS_ONLI(04)     TYPE C VALUE 'ONLI',    " #####:##
*----- ID
      CNS_NAME_ID(03)  TYPE C VALUE '001',   " ######ID
      CNS_MODE_ID(03)  TYPE C VALUE '002',   " #####
      CNS_MODE_N       TYPE C VALUE 'N',     " #####
*----- #####
      CNS_KUBUN(4)     TYPE C VALUE '1234',    " ######
      CNS_NUMC(4)      TYPE C VALUE 'NUMC',    " #####
      CNS_PRIOD        TYPE C VALUE '.',       " ####
      CNS_MINUS        TYPE C VALUE '-',       " ####
      CNS_ZERO         TYPE C VALUE '0',       " #####
      CNS_ITYNR(4)     TYPE C VALUE '0014',    " #########
      CNS_MOLGA(2)     TYPE C VALUE '22',      " ###
*----- FLAG #########
      CNS_ON(1)          TYPE C VALUE 'X',
*----- BATCH INPUT #####
      CNS_BI_INSERT(1)   TYPE C VALUE '1',     " ##
      CNS_BI_COPY(1)     TYPE C VALUE '2',     " #####
      CNS_BI_MODIFY(1)   TYPE C VALUE '3',     " ##
      CNS_BI_DELIMIT(1)  TYPE C VALUE '4',     " ####
*----- BATCH INPUT # OKCODE
      CNS_OK_INSERT(5)   TYPE C VALUE '=INS',  " ##
      CNS_OK_COPY(5)     TYPE C VALUE '=COP',  " #####
      CNS_OK_MODIFY(5)   TYPE C VALUE '=MOD',  " ##
      CNS_OK_DELIMIT(5)  TYPE C VALUE '=LIS9', " #### ( 1## )
      CNS_OK_DLIM(5)     TYPE C VALUE '=DLIM', " #### ( 2## )
      CNS_OK_SAVE(5)     TYPE C VALUE '=UPD',  " #### ( 2## )
      CNS_OK_ENTER(5)    TYPE C VALUE '/00',   " ENTER ##
*----- ############
      CNS_CT_SYNC        TYPE C VALUE 'S',     " ####
      CNS_TRC            TYPE TSTC-TCODE VALUE 'PA30',
                                               " #############'PA30'
      CNS_STAT2          TYPE C VALUE '0',     " #########0:##
      CNS_MT_ERR         TYPE C VALUE 'E',     " #############
*----- #########
      CNS_SK(11)         TYPE C VALUE '         - ',
*----- #######
      CNS_P_LI(03)       TYPE C VALUE '001',   " LINE
      CNS_P_17(03)       TYPE C VALUE '008',   " ####
      CNS_P_18(03)       TYPE C VALUE '019',   " #####
      CNS_P_19(03)       TYPE C VALUE '030',   " #####
      CNS_P_20(03)       TYPE C VALUE '041',   " #####
      CNS_P_21(03)       TYPE C VALUE '052',   " #####
      CNS_P_22(03)       TYPE C VALUE '063',   " ######
      CNS_P_23(03)       TYPE C VALUE '076',   " ######
      CNS_P_25(03)       TYPE C VALUE '089',   " #####
      CNS_P_EN(03)       TYPE C VALUE '170',   " (######)
*----- ######
      CNS_H_LI(4)        TYPE C VALUE 'LINE',
      CNS_H_17(8)        TYPE C VALUE '####',
      CNS_H_18(10)       TYPE C VALUE '#####',
      CNS_H_19(10)       TYPE C VALUE '#####',
      CNS_H_20(10)       TYPE C VALUE '#####',
      CNS_H_21(10)       TYPE C VALUE '#####',
      CNS_H_22(12)       TYPE C VALUE '######',
      CNS_H_23(12)       TYPE C VALUE '######',
      CNS_H_25(10)       TYPE C VALUE '#####',
      CNS_H_26(4)        TYPE C VALUE '##',
      CNS_H_27(10)       TYPE C VALUE '#####',
      CNS_H_28(4)        TYPE C VALUE '##',
      CNS_H_29(8)        TYPE C VALUE '####'.

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
*-----UNICODE###
DATA: GV_CDPAGE         TYPE CPCODEPAGE,                       " ######
      GV_ZZFLGUC        TYPE ZHRBPJPT_CDPAGE-ZZFLGUC,          " UC##
      GV_ZZFLGSV        TYPE ZHRBPJPT_CDPAGE-ZZFLGSV,          " #######
      GV_ICPCOMMENT     TYPE ZHRBPJPT_CDPAGE-CPCOMMENT.        " ######

CONSTANTS:GC_X          TYPE C VALUE 'X',            " ###ON
          GC_FLG_Y(1)   TYPE C VALUE 'Y',            " Yes
          GC_MCLASS(7)    TYPE C VALUE 'ZHRBPJP'.    "########
***** E N D(#101) ADD: 2005/10/01 N.MURAMASU


************************************************************************
*  #####
************************************************************************
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
*-----  ##############
  PERFORM SET_COMMENT_BI.
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
*&---------------------------------*
*  F4###
*----------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FNAM_U.
*-----  ########
  PERFORM GET_FILENAME.                 " <########>
*
*&---------------------------------*
*  ######
*----------------------------------*
AT SELECTION-SCREEN OUTPUT.
*----- ########
  PERFORM INPUT_SCREEN_CONTROL.

AT SELECTION-SCREEN.
  IF SSCRFIELDS = CNS_ONLI.
*----- ############
    PERFORM CHECK_PARAMETERS.
  ENDIF.

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
* ###########
  SELECT SINGLE CPCODEPAGE ZZFLGUC ZZFLGSV
  FROM ZHRBPJPT_CDPAGE INTO (GV_CDPAGE,GV_ZZFLGUC,GV_ZZFLGSV)
  WHERE CPCODEPAGE = P_ICDPG.

  IF SY-SUBRC <> 0.
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E609(ZHRBPJP) WITH TEXT-E98.
    "##################
  ENDIF.
  IF P_SERV_U = GC_X AND GV_ZZFLGSV <> GC_X. "########ON
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E633(ZHRBPJP).
    "##################
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.
*-----  ###########
  PERFORM UP_LOAD.                      " <#########>
* ############
  LOOP AT TAB_INFO INTO STR_INFO.
    CLEAR: WK_LINES,                    " ##
           FLG_ERR.                     " #######
    WK_LINES = SY-TABIX.
*-----  ##############
    PERFORM DATA_CHECK.                 " <#######>
*----- ##########
    PERFORM BATCH.                      " <##########>
  ENDLOOP.
*----- BDC######
  PERFORM INC_BDC_CLOSE.              " <BDC######>
*
*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
* ##############END-OF-SELECTION###
  CHECK FLG_STOP IS INITIAL.             " ##########
*----- #######
  DESCRIBE TABLE TAB_ERR LINES CNT_NG.
*----- ##############
  IF P_TEST = CNS_ON.
    CNT_OK = CNT_IN - CNT_NG.           " ########
  ENDIF.
*----- ########
  PERFORM WRITE_ERR.                    " <########>
*----- ######
  PERFORM GD_WRITE_RESULT               " <########>
          USING CNT_IN                  " ######
                CNT_NG                  " #####
                CNS_SK                  " ######(##)
                CNT_OK                  " ######
                P_TEST.                 " #######
*&---------------------------------------------------------------------*
*  #######
*----------------------------------------------------------------------*
TOP-OF-PAGE.
*----- #######
  PERFORM GD_WRITE_HEADER.              " ###########
  SKIP.
*----- ###########
  CHECK FLG_LIST = CNS_ON.              " #########
  PERFORM  WRITE_HEADER.                " ###########
************************************************************************
* ######
************************************************************************
*&---------------------------------------------------------------------*
*&      FORM  SET_COMMENT_BI
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM SET_COMMENT_BI .

  WK_U01 = CNS_U01.        " '####'

*****START(#001) DEL:2004/08/03 C.KAGUCHI
*  WK_U09 = CNS_U09.        " '########'
*  WK_U02 = CNS_U02.        " 'R/3####'
*  WK_U03 = CNS_U03.        " '######PC'
*****END  (#001) DEL:2004/08/03 C.KAGUCHI

*****START(#001) ADD:2004/08/03 C.KAGUCHI
  WK_U09 = CNS_U09.        " '########'
  WK_U02 = CNS_U02.        " 'R/3####'
  WK_U03 = CNS_U03.        " '######PC'
*****END  (#001) ADD:2004/08/03 C.KAGUCHI

  WK_U04 = CNS_U04.        " '#######'
  WK_T02 = CNS_T02.        " '#####'
  WK_S01 = CNS_S01.        " '######'
  WK_S03 = CNS_S03.        " '#######'
  WK_S04 = CNS_S04.        " '######'
  WK_S02 = CNS_S02.        " '##########'
  WK_S05 = CNS_S05.        " '#####'

*****START(#101) ADD:2005/10/01 N.MURAMATSU
  WK_U05 = GC_U05.         " '#######'
*****END  (#101) ADD:2005/10/01 N.MURAMATSU

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
*-----##########
  SELECT SINGLE CPCODEPAGE
  FROM ZHRBPJPT_CDPAGE INTO GV_CDPAGE
  WHERE ZZFLGCP = GC_X.

  IF SY-SUBRC = 0.
    P_ICDPG = GV_CDPAGE.
  ELSE.
    MESSAGE I607(ZHRBPJP) WITH TEXT-I99.
    "###################
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

*
ENDFORM.                    "SET_COMMENT_BI
*&---------------------------------------------------------------------*
*&      Form  GET_FILENAME
*&---------------------------------------------------------------------*
*       F4############
*----------------------------------------------------------------------*
*       ->  $_IN_TEXT      F4#######
*       <-  $_OT_FILE      #######
*       <-  $_OT_PATH       ###
*----------------------------------------------------------------------*
FORM GET_FILENAME.
*----- ########
  DATA: LWK_FILTER TYPE STRING,       " ###########
        LWK_FILE   TYPE FILETABLE,    " #####
        LWK_RC     TYPE SY-SUBRC.     " #######
*----- #######
  LWK_FILTER = CNS_TXT.               " ######## (*.TXT)|*.TXT
*----- #####ID##
  SET PARAMETER ID CNS_GR8 FIELD CNS_PATH. "C:\
  SET PARAMETER ID CNS_GR9 FIELD CNS_PATH. "C:\
*
*----- ########
*      ###   CL_GUI_FRONTEND_SERVICES
*      #### FILE_OPEN_DIALOG
  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = CNS_T01         "#########
      FILE_FILTER             = LWK_FILTER      "######
    CHANGING
      FILE_TABLE              = LWK_FILE        "#####
      RC                      = LWK_RC          "#######
    EXCEPTIONS
      FILE_OPEN_DIALOG_FAILED = 1
      CNTL_ERROR              = 2
      ERROR_NO_GUI            = 3
      NOT_SUPPORTED_BY_GUI    = 4
      OTHERS                  = 5.
*----- ####
  IF SY-SUBRC <> 0.                             " #######
  ELSE.                                         " #######
    READ TABLE LWK_FILE INDEX 1 INTO P_FNAM_U.  " #######
  ENDIF.
*----- #####ID##
  SET PARAMETER ID CNS_GR8 FIELD SPACE.
  SET PARAMETER ID CNS_GR9 FIELD SPACE.

ENDFORM.                    " GET_FILENAME
*&---------------------------------------------------------------------*
*&      Form  INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM INPUT_SCREEN_CONTROL.
*----- ############
  IF P_SES = CNS_ON.
    PERFORM CHANGE_INPUT_STAT
            USING CNS_NAME_ID            " ######
                  CNS_PARA_1.            " ###
    PERFORM CHANGE_INPUT_STAT
            USING CNS_MODE_ID            " #####
                  CNS_PARA_0.            " ####
    IF P_SNAME IS INITIAL.
      P_SNAME = SY-REPID+8(8).           " ###########
    ENDIF.
*----- ################
  ELSE.
    PERFORM CHANGE_INPUT_STAT
            USING CNS_NAME_ID            " ######
                  CNS_PARA_0.            " ####
    PERFORM CHANGE_INPUT_STAT
            USING CNS_MODE_ID            " #####
                  CNS_PARA_1.            " ###
    IF P_MODE IS INITIAL.
      P_MODE = CNS_MODE_N.               " ##########
    ENDIF.
  ENDIF.

*****START(#101) ADD:2005/10/01 N.MURAMATSU
*-----################
  IF P_ICDPG IS NOT INITIAL.
    SELECT SINGLE CPCOMMENT FROM ZHRBPJPT_CDPAGE
                  INTO (GV_ICPCOMMENT)
                  WHERE CPCODEPAGE = P_ICDPG.
    P_ICPTXT = GV_ICPCOMMENT.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

ENDFORM.                    " INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM CHECK_PARAMETERS.

  IF P_SES = CNS_ON.                      "##########
    IF P_SNAME IS INITIAL.
      SET CURSOR FIELD CNS_P_SNAME.
      MESSAGE E610(ZHRBPJP) WITH TEXT-014.
      "###############
    ENDIF.
  ELSE.                                   "CALL TRANSACTION###
    IF P_MODE IS INITIAL.
      SET CURSOR FIELD CNS_P_MODE.
      MESSAGE E610(ZHRBPJP) WITH TEXT-015.
      "##############
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_PARAMETERS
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
*&      Form  UP_LOAD
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
*****START(#001) DEL:2004/08/03 C.KAGUCHI
*FORM UP_LOAD.
*  CLEAR FLG_STOP.                     "#####OFF
**  CASE CNS_ON.
***----- ##############
**    WHEN P_PC_U.                           " #########
*      PERFORM PC_UPLOAD.                   " <PC#####UPLOAD>
***----- ###########
**    WHEN P_SERV_U.                         " ######
**      PERFORM SERV_UPLOAD.                 " <########UPLOAD>
**  ENDCASE.
**----- ##########
*  DESCRIBE TABLE TAB_INFO LINES CNT_IN.
**----- 0##################
*  IF CNT_IN = 0.
*    FLG_STOP = CNS_ON.                      " #######
*    CLEAR WK_MSG_CALL.
*    MESSAGE E605(ZHRBPJP) INTO WK_MSG_CALL. " #######
*    WRITE /1 WK_MSG_CALL.                   " #######
*    " ######0###
*    STOP.                                   " ####
*  ENDIF.
*ENDFORM.                    " UP_LOAD
*****END  (#001) DEL:2004/08/03 C.KAGUCHI

*****START(#001) ADD:2004/08/03 C.KAGUCHI
FORM UP_LOAD.
  CLEAR FLG_STOP.                     "#####OFF
  CASE CNS_ON.
*----- ##############
    WHEN P_PC_U.                           " #########
      PERFORM PC_UPLOAD.                   " <PC#####UPLOAD>
*----- ###########
    WHEN P_SERV_U.                         " ######
      PERFORM SERV_UPLOAD.                 " <########UPLOAD>
  ENDCASE.
*----- ##########
  DESCRIBE TABLE TAB_INFO LINES CNT_IN.
*----- 0##################
  IF CNT_IN = 0.
    FLG_STOP = CNS_ON.                      " #######
    CLEAR WK_MSG_CALL.
    MESSAGE E605(ZHRBPJP) INTO WK_MSG_CALL. " #######
    WRITE /1 WK_MSG_CALL.                   " #######
    " ######0###
    STOP.                                   " ####
  ENDIF.
ENDFORM.                    " UP_LOAD
*****END  (#001) ADD:2004/08/03 C.KAGUCHI
*&---------------------------------------------------------------------*
*&  Form  PC_UPLOAD  :  PC############
*&---------------------------------------------------------------------*
FORM PC_UPLOAD.
*---- #########
  DATA: LWK_FILE TYPE STRING.
***** START(#101) ADD: 2005/10/01 N.MURAMATSU
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

* #######
  LWK_FILE =  P_FNAM_U.
***** START(#101) ADD: 2005/10/01 N.MURAMATSU
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

*----- #################
  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LWK_FILE      "#####
      FILETYPE                = CNS_TYPE      "#######
      HAS_FIELD_SEPARATOR     = CNS_ON        "SEPARATOR##
***** START(#101) ADD: 2005/10/01 N.MURAMATSU
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM               = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU
    TABLES
      DATA_TAB                = TAB_INFO      "######
    EXCEPTIONS
      FILE_OPEN_ERROR         = 1
      FILE_READ_ERROR         = 2
      NO_BATCH                = 3
      GUI_REFUSE_FILETRANSFER = 4
      INVALID_TYPE            = 5
      NO_AUTHORITY            = 6
      UNKNOWN_ERROR           = 7
      BAD_DATA_FORMAT         = 8
      HEADER_NOT_ALLOWED      = 9
      SEPARATOR_NOT_ALLOWED   = 10
      HEADER_TOO_LONG         = 11
      UNKNOWN_DP_ERROR        = 12
      ACCESS_DENIED           = 13
      DP_OUT_OF_MEMORY        = 14
      DISK_FULL               = 15
      DP_TIMEOUT              = 16
      OTHERS                  = 17.
*----- ####
  IF SY-SUBRC <> 0.                           " #######
    FLG_STOP = CNS_ON.                        " #######
    CLEAR WK_MSG_CALL.
    MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.   " #######
    WRITE /1 WK_MSG_CALL.                     " #######
    " ##################
    STOP.                                     " ####
  ENDIF.
ENDFORM.                              " PC_UPLOAD
*&---------------------------------------------------------------------
*&      Form  SERV_UPLOAD
*&---------------------------------------------------------------------
*       ###############
*----------------------------------------------------------------------
*****START (#001) DEL:2004/08/03 C.KAGUCHI
*FORM SERV_UPLOAD.
**----- ###############
*  OPEN DATASET P_FNAM_U IN LEGACY TEXT MODE FOR INPUT.  " ####OPEN
**----- ####
*  IF SY-SUBRC <> 0.                           " #######
*    FLG_STOP = CNS_ON.                        " #######
*    CLEAR WK_MSG_CALL.
*    MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.   " #######
*    WRITE /1 WK_MSG_CALL.                     " #######
*    " ##################
*    STOP.                                     " ####
*  ENDIF.
**----- #############
*  DO.
**----- ########
*    READ DATASET P_FNAM_U INTO STR_UPLOAD.
**----- ####
*    IF  SY-SUBRC = 0.                         " #######
*      APPEND STR_UPLOAD TO TAB_UPLOAD.        " #########
*    ELSEIF SY-SUBRC = 4.                      " #########
*      CLOSE DATASET P_FNAM_U.                 " ##########
*      EXIT.                                   " #######
*    ELSE.                                     " ######
*      FLG_STOP = CNS_ON.                      " #######
*      CLEAR WK_MSG_CALL.
*      MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL. " #######
*      WRITE /1 WK_MSG_CALL.                   " #######
*      " ##################
*      STOP.                                   " ####
*    ENDIF.
*  ENDDO.
**
**----- #############
*  PERFORM EDIT_TAB_INFO
*          TABLES TAB_UPLOAD                   " #########
*                 TAB_INFO                     " ##########
*          USING  STR_UPLOAD
*                 STR_INFO.
*
*ENDFORM.                    "SERV_UPLOAD
*****END  (#001) DEL:2004/08/03 C.KAGUCHI

*****START(#001) ADD:2004/08/03 C.KAGUCHI
FORM SERV_UPLOAD.
*----- ###############

*****START (#101) DEL:2005/10/01 N.MURAMATSU
*  OPEN DATASET P_FNAM_U IN LEGACY TEXT MODE FOR INPUT.  " ####OPEN
*****E N D(#101) DEL: 2005/10/01 N.MURAMATSU

*****START(#101) ADD: 2005/10/01 N.MURAMATAU
  CATCH SYSTEM-EXCEPTIONS CONVT_CODEPAGE      = 1
                          CONVT_CODEPAGE_INIT = 2
                          OTHERS              = 3.

    IF GV_ZZFLGUC = GC_X. "##########ON
      OPEN DATASET P_FNAM_U IN TEXT MODE ENCODING UTF-8 FOR INPUT.
    ELSE.
      OPEN DATASET P_FNAM_U IN LEGACY TEXT MODE CODE PAGE P_ICDPG
      FOR INPUT.
    ENDIF.
    "########
*****END   (#101) ADD:2005/10/01 N.MURAMATSU

*----- ####
    IF SY-SUBRC <> 0.                           " #######
      FLG_STOP = CNS_ON.                        " #######
      CLEAR WK_MSG_CALL.
      MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.   " #######
      WRITE /1 WK_MSG_CALL.                     " #######
      " ##################
      STOP.                                     " ####
    ENDIF.

*----- #############
    DO.
*----- ########
      READ DATASET P_FNAM_U INTO STR_UPLOAD.
*----- ####
      IF  SY-SUBRC = 0.                         " #######
        APPEND STR_UPLOAD TO TAB_UPLOAD.        " #########
      ELSEIF SY-SUBRC = 4.                      " #########
        CLOSE DATASET P_FNAM_U.                 " ##########
        EXIT.                                   " #######
      ELSE.                                     " ######
        FLG_STOP = CNS_ON.                      " #######
        CLEAR WK_MSG_CALL.
        MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL. " #######
        WRITE /1 WK_MSG_CALL.                   " #######
        " ##################
        STOP.                                   " ####
      ENDIF.
    ENDDO.

***** START(#101) ADD: 2005/10/01 N.MURAMATAU
  ENDCATCH.

  IF SY-SUBRC <> 0.
    FLG_STOP = GC_FLG_Y.
    CLEAR WK_MSG_CALL.
    MESSAGE E634(ZHRBPJP) INTO WK_MSG_CALL.   " #######
    "#######################
    WRITE /1 WK_MSG_CALL.                     " #######
    STOP.
  ENDIF.
*****E N D(#101) DEL: 2005/10/01 N.MURAMATSU

*----- #############
  PERFORM EDIT_TAB_INFO
          TABLES TAB_UPLOAD                   " #########
                 TAB_INFO                     " ##########
          USING  STR_UPLOAD
                 STR_INFO.

ENDFORM.                    "SERV_UPLOAD
*****END  (#001) ADD:2004/08/03 C.KAGUCHI
*&---------------------------------------------------------------------
*&      FORM  EDIT_TAB_INFO : TAB_INFO###
*&---------------------------------------------------------------------
*       TAB_INFILE#####TAB#########TAB_INFO###
*----------------------------------------------------------------------
*       <-  $_OT_TAB_INFO      ###########
*       ->  $_IN_TAB_UP        ########
*       ->  $_IN_STR_INFO
*       ->  $_IN_STR_UP
*----------------------------------------------------------------------
*****START(#001) DEL:2004/08/03 C.KAGUCHI
*FORM EDIT_TAB_INFO
*               TABLES $_OT_TAB_UP
*                      $_OT_TAB_INFO
*               USING VALUE($_IN_STR_UP)   TYPE TYP_UPLOAD
*                     VALUE($_IN_STR_INFO) TYPE TYP_INFO.
**----- #########
*  TYPES: BEGIN OF TYP_SPLIT,             " ###############
*           DATA(120) TYPE C,
*         END   OF TYP_SPLIT.
*  DATA: LTAB_SPLIT TYPE STANDARD TABLE OF TYP_SPLIT " #######TABLE
*                        INITIAL SIZE 8,
*        LSTR_SPLIT TYPE TYP_SPLIT.                  " ###########
*  FIELD-SYMBOLS <FS>.
*  DATA: L_LEN TYPE SY-FDPOS.
**----- TAB#################
*  LOOP AT $_OT_TAB_UP INTO $_IN_STR_UP.
*    CLEAR: $_IN_STR_INFO.
**----- TAB######SPLIT##
*    SPLIT $_IN_STR_UP-DATA AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
*          INTO TABLE LTAB_SPLIT.
**----- ####################
*    LOOP AT LTAB_SPLIT INTO LSTR_SPLIT.
**     #######################
*      ASSIGN COMPONENT SY-TABIX OF STRUCTURE $_IN_STR_INFO TO <FS>.
**     ##########
*      L_LEN = STRLEN( LSTR_SPLIT-DATA ).
**     #######0#####
*      IF L_LEN <> 0.
**       #############
*        MOVE LSTR_SPLIT-DATA(L_LEN) TO <FS>.
*      ENDIF.
*    ENDLOOP.
**
**----- #########
*    CNT_IN = CNT_IN + 1.                      " ##########
*    APPEND $_IN_STR_INFO TO $_OT_TAB_INFO.    " ##
*    CLEAR  $_IN_STR_INFO.
*  ENDLOOP.
**
*ENDFORM.                               "EDIT_TAB_INFO
*****END  (#001) DEL:2004/08/03 C.KAGUCHI

*****START(#001) ADD:2004/08/03 C.KAGUCHI
FORM EDIT_TAB_INFO
               TABLES $_OT_TAB_UP
                      $_OT_TAB_INFO
               USING VALUE($_IN_STR_UP)   TYPE TYP_UPLOAD
                     VALUE($_IN_STR_INFO) TYPE TYP_INFO.
*----- #########
  TYPES: BEGIN OF TYP_SPLIT,             " ###############
           DATA(120) TYPE C,
         END   OF TYP_SPLIT.
  DATA: LTAB_SPLIT TYPE STANDARD TABLE OF TYP_SPLIT " #######TABLE
                        INITIAL SIZE 8,
        LSTR_SPLIT TYPE TYP_SPLIT.                  " ###########
  FIELD-SYMBOLS <FS>.
  DATA: L_LEN TYPE SY-FDPOS.
*----- TAB#################
  LOOP AT $_OT_TAB_UP INTO $_IN_STR_UP.
    CLEAR: $_IN_STR_INFO.
*----- TAB######SPLIT##
    SPLIT $_IN_STR_UP-DATA AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
          INTO TABLE LTAB_SPLIT.
*----- ####################
    LOOP AT LTAB_SPLIT INTO LSTR_SPLIT.
*     #######################
      ASSIGN COMPONENT SY-TABIX OF STRUCTURE $_IN_STR_INFO TO <FS>.
*     ##########
      L_LEN = STRLEN( LSTR_SPLIT-DATA ).
*     #######0#####
      IF L_LEN <> 0.
*       #############
        MOVE LSTR_SPLIT-DATA(L_LEN) TO <FS>.
      ENDIF.
    ENDLOOP.
*
*----- #########
    CNT_IN = CNT_IN + 1.                      " ##########
    APPEND $_IN_STR_INFO TO $_OT_TAB_INFO.    " ##
    CLEAR  $_IN_STR_INFO.
  ENDLOOP.
*
ENDFORM.                               "EDIT_TAB_INFO
*****END  (#001) ADD:2004/08/03 C.KAGUCHI
*&---------------------------------------------------------------------*
*&      Form  DATA_CHECK
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM DATA_CHECK .
*----- #1########
  PERFORM FIRST_SCREEN_CHECK.
*----- #############
  CHECK FLG_ERR IS INITIAL.
  PERFORM TAB_INFO_CHECK.
ENDFORM.                    " DATA_CHECK
*&--------------------------------------------------------------------*
*&      FORM  FIRST_SCREEN_CHECK
*&--------------------------------------------------------------------*
*       ######1######
*       #1##########
*       ##############X###########
*---------------------------------------------------------------------*
FORM FIRST_SCREEN_CHECK.
*----- ########
  PERFORM MODIFICATION_TYPE_CHECK.
*
*----- #########
  CHECK FLG_ERR IS INITIAL.
  PERFORM PERNR_CHECK.
*
*----- #########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN <> CNS_BI_DELIMIT.     " ####
    PERFORM NEW_BEGDA_CHECK.
  ENDIF.
*
*----- #########
  CHECK FLG_ERR IS INITIAL.
  PERFORM NEW_ENDDA_CHECK.
*
*----- #################
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN = CNS_BI_INSERT.       " #####
    PERFORM NO_OLD_DATE_CHECK.
  ELSE.                                    " #######
    PERFORM OLD_DATE_CHECK.
  ENDIF.
*
*----- ###########(#############)
  CHECK FLG_ERR IS INITIAL.
  CASE STR_INFO-KUBUN.
    WHEN CNS_BI_INSERT.                    " ###
      WK_DATE = STR_INFO-BEGDA.            " #####
    WHEN CNS_BI_COPY.                      " ######
      WK_DATE = STR_INFO-BEGDA.            " #####
    WHEN CNS_BI_MODIFY.                    " ###
      WK_DATE = STR_INFO-BEGDA.            " #####
    WHEN CNS_BI_DELIMIT.                   " #####
      WK_DATE = STR_INFO-BEGDA_OLD.        " ######
  ENDCASE.
*
*----- #########
  PERFORM SUBTY_CHECK.
*
*----- ######
  CHECK FLG_ERR IS INITIAL.
  PERFORM ZAISEKI_CHECK.
*
*----- ##########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN <> CNS_BI_INSERT.   " ####
    PERFORM RECORD_CHECK.
  ENDIF.
*
ENDFORM.                    " FIRST_SCREEN_CHECK
*&--------------------------------------------------------------------*
*&      Form  MODIFICATION_TYPE_CHECK
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
FORM MODIFICATION_TYPE_CHECK .
*----- ##########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_INIT
          USING    STR_INFO-KUBUN
                   TEXT-001.                       " ####
*----- ##########
  CHECK FLG_ERR IS INITIAL.
  IF CNS_KUBUN NA STR_INFO-KUBUN.
    MESSAGE E601(ZHRBPJP_PA) INTO STR_ERR-MESSAGE  " #######
                             WITH TEXT-001         " ####
                                  STR_INFO-KUBUN.  " ######
    " #### STR_INFO-KUBUN ########
*   ########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*
ENDFORM.                    " MODIFICATION_TYPE_CHECK
*&--------------------------------------------------------------------*
*&      Form  PERNR_CHECK
*&--------------------------------------------------------------------*
*       ############
*       #####################
*---------------------------------------------------------------------*
FORM PERNR_CHECK.
*----- #########
  DATA: LSTR_PA0003    TYPE PA0003.               " #########
*----- ###########
  PERFORM CHECK_INIT
          USING    STR_INFO-PERNR
                   TEXT-002.                           " #####
*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_NUMERIC_ONLY USING STR_INFO-PERNR
                                   TEXT-002.           " #####
*----- ###########
  CHECK FLG_ERR IS INITIAL.
* #################
  SELECT SINGLE * FROM PA0003
                  INTO LSTR_PA0003
                  WHERE PERNR = STR_INFO-PERNR.
* ####
  IF SY-SUBRC <> 0.
    CLEAR STR_ERR-MESSAGE.
    MESSAGE E606(ZHRBPJP) WITH TEXT-002               " #####
                          INTO STR_ERR-MESSAGE.
    " ############
*   ##########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*
ENDFORM.                    " PERNR_CHECK
*&--------------------------------------------------------------------*
*&      Form  NEW_BEGDA_CHECK
*&--------------------------------------------------------------------*
*       #########
*---------------------------------------------------------------------*
FORM NEW_BEGDA_CHECK.
*----- ###########
  PERFORM CHECK_INIT
            USING    STR_INFO-BEGDA
                     TEXT-004.                " #####
*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_VALID_DATE
            USING    STR_INFO-BEGDA
                     TEXT-004.                " #####
*
ENDFORM.                    " NEW_BEGDA_CHECK
*&--------------------------------------------------------------------*
*&      Form  NEW_ENDDA_CHECK
*&--------------------------------------------------------------------*
*       #########
*---------------------------------------------------------------------*
FORM NEW_ENDDA_CHECK.
*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_INIT
            USING    STR_INFO-ENDDA
                     TEXT-005.                " #####
*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_VALID_DATE
            USING    STR_INFO-ENDDA
                     TEXT-005.                " #####
*
ENDFORM.                    " NEW_ENDDA_CHECK
*&--------------------------------------------------------------------*
*&      FORM  CHECK_INIT
*&--------------------------------------------------------------------*
*       ###################
*       ##############
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM            ######
*       ->  $_IN_TEXT            ###
*---------------------------------------------------------------------*
FORM CHECK_INIT USING VALUE($_IN_ITEM) TYPE ANY
                      VALUE($_IN_TEXT) TYPE C.
*----- #######
  IF $_IN_ITEM IS INITIAL.                    " ####
*----- #######
    MESSAGE E609(ZHRBPJP_PA) WITH $_IN_TEXT
              INTO STR_ERR-MESSAGE.           " #######
    " ############
    PERFORM EDIT_ERR.                         " #############
  ENDIF.
*
ENDFORM.                    " CHECK_INIT
*&--------------------------------------------------------------------*
*&      FORM  EDIT_ERR : #########
*&--------------------------------------------------------------------*
*       #########################APPEND##
*---------------------------------------------------------------------*
FORM EDIT_ERR.
*----- ##########
  FLG_ERR = CNS_ON.                          " ##########
*----- ####
  STR_ERR-LINES     = WK_LINES.
*----- #########################
  STR_ERR-KUBUN     = STR_INFO-KUBUN.        " ####
  STR_ERR-PERNR     = STR_INFO-PERNR.        " #####
  STR_ERR-SUBTY     = STR_INFO-SUBTY.        " #####
  STR_ERR-BEGDA     = STR_INFO-BEGDA.        " #####
  STR_ERR-ENDDA     = STR_INFO-ENDDA.        " #####
  STR_ERR-BEGDA_OLD = STR_INFO-BEGDA_OLD.    " ######
  STR_ERR-ENDDA_OLD = STR_INFO-ENDDA_OLD.    " ######
*----- #############
  APPEND: STR_ERR TO TAB_ERR.
  CLEAR: STR_ERR,
         WK_LINES.
*
ENDFORM.                                   "EDIT_ERR
*&--------------------------------------------------------------------*
*&      FORM  CHECK_VALID_DATE
*&--------------------------------------------------------------------*
*       ########(#########2003#2#29###)##
*       ##############
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM            ####
*       ->  $_IN_TEXT            ###
*---------------------------------------------------------------------*
FORM CHECK_VALID_DATE USING VALUE($_IN_ITEM) TYPE ANY
                            VALUE($_IN_TEXT) TYPE C.
*----- #########
  DATA: LWK_DATUM TYPE D.                    " ########
*----- #############
  CHECK NOT $_IN_ITEM IS INITIAL.
*----- #######
  LWK_DATUM = $_IN_ITEM.
*----- ####
  IF LWK_DATUM = 0.
    MESSAGE E609(ZHRBPJP) WITH $_IN_TEXT
              INTO STR_ERR-MESSAGE.          " #######
    " #############
*   ##########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*
ENDFORM.                                " CHECK_VALID_DATE
*&--------------------------------------------------------------------*
*&      FORM  CHECK_NUMERIC_ONLY
*&--------------------------------------------------------------------*
*       ###########(0123456789)########
*       ######################
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM            ###
*       ->  $_IN_MSG             #####
*---------------------------------------------------------------------*
FORM  CHECK_NUMERIC_ONLY   USING VALUE($_IN_ITEM) TYPE ANY
                                 VALUE($_IN_MSG)  TYPE C.
*----- #########
  DATA LFLG_ERR TYPE C .
*----- #############
  CHECK   NOT $_IN_ITEM IS INITIAL.
*----- ######
  PERFORM CHECK_NUMERIC
                USING    $_IN_ITEM
                CHANGING LFLG_ERR.
*----- ####
  IF   LFLG_ERR = CNS_ON
    OR SY-SUBRC <> 0.                               " ######
    MESSAGE E607(ZHRBPJP_PA) INTO STR_ERR-MESSAGE   " #######
                             WITH $_IN_MSG.
    " ##################
*   ########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*
ENDFORM.                    " CHECK_NUMERIC_ONLY
*&--------------------------------------------------------------------*
*&      FORM  CHECK_NUMERIC
*&--------------------------------------------------------------------*
*       #######################
*---------------------------------------------------------------------*
*       ->  $_IN_NUMERIC            ###
*       <-  $_OT_ERR                #######
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC USING    VALUE($_IN_NUMERIC) TYPE ANY
                   CHANGING VALUE($_OT_ERR) TYPE C.
*----- #########
  DATA LWK_TYPE TYPE DD01V-DATATYPE .
*----- #################
  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      STRING_IN = $_IN_NUMERIC
    IMPORTING
      HTYPE     = LWK_TYPE.
*----- ####
  IF   LWK_TYPE <> CNS_NUMC.                " #########
    $_OT_ERR  = CNS_ON.                     " #######
  ENDIF.
*
ENDFORM.                    " CHECK_NUMERIC
*&--------------------------------------------------------------------*
*&      FORM  CHECK_NUMERIC_SYMBOL
*&--------------------------------------------------------------------*
*       ########################1#######
*       ######################
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM               ##
*       ->  $_IN_MSG                ###
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC_SYMBOL USING VALUE($_IN_ITEM) TYPE ANY
                                VALUE($_IN_MSG)  TYPE C.
*----- #########
  DATA : LFLG_ERR TYPE C .
*----- #############
  CHECK   NOT $_IN_ITEM IS INITIAL.
*----- '.'###(0)###
  REPLACE CNS_PRIOD WITH CNS_ZERO INTO $_IN_ITEM.
*----- 1###'-'#######(0)###
  IF $_IN_ITEM+0(1) = CNS_MINUS.
    REPLACE CNS_MINUS WITH CNS_ZERO INTO $_IN_ITEM.
  ENDIF.
*----- #########
  PERFORM CHECK_NUMERIC
                USING    $_IN_ITEM                 " ##
                CHANGING LFLG_ERR.                 "######
*----- ####
  IF LFLG_ERR = CNS_ON.                            " ######
    MESSAGE E615(ZHRBPJP_PA) INTO STR_ERR-MESSAGE
                             WITH $_IN_MSG.        " ###
    " ## #########################
*   ########
    PERFORM EDIT_ERR.                              " #############
  ENDIF.
*
ENDFORM.                    " CHECK_NUMERIC_SYMBOL
*&--------------------------------------------------------------------*
*&      Form  NO_OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*       ###################
*---------------------------------------------------------------------*
FORM NO_OLD_DATE_CHECK .
*----- #####1:##
  IF   STR_INFO-BEGDA_OLD IS NOT INITIAL           " ########
    OR STR_INFO-ENDDA_OLD IS NOT INITIAL.          " ########
    MESSAGE E612(ZHRBPJP_PA) WITH TEXT-017         " ##
                                  TEXT-021         " ########
                     INTO STR_ERR-MESSAGE.
    " ####################
*   ########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*
ENDFORM.                    " NO_OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*&      Form  OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*       ##############
*---------------------------------------------------------------------*
FORM OLD_DATE_CHECK.
*----- #########
  DATA: LWK_TEXT(10) TYPE C.                  " ########
*----- ##############
  IF STR_INFO-BEGDA_OLD IS INITIAL OR
     STR_INFO-ENDDA_OLD IS INITIAL .
*   ######
    CASE STR_INFO-KUBUN.
      WHEN CNS_BI_COPY.
        LWK_TEXT = TEXT-018.                 " #####
      WHEN CNS_BI_MODIFY.
        LWK_TEXT = TEXT-019.                 " ##
      WHEN CNS_BI_DELIMIT.
        LWK_TEXT = TEXT-020.                 " ####
    ENDCASE.
*   #######
    MESSAGE E613(ZHRBPJP_PA) WITH LWK_TEXT   "######
                                  TEXT-021   " ########
                     INTO STR_ERR-MESSAGE.   "#######
    " #######################
*   ########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*----- ############
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_VALID_DATE
            USING    STR_INFO-BEGDA_OLD
                     TEXT-012.               " ######
*----- ############
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_VALID_DATE
            USING    STR_INFO-ENDDA_OLD
                     TEXT-013.               " ######
*
ENDFORM.                    " OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*&      Form  SUBTY_CHECK
*&--------------------------------------------------------------------*
*       #####################
*---------------------------------------------------------------------*
FORM SUBTY_CHECK.
*----- #########
  DATA: LSTR_T512Z TYPE T512Z.          " HR ####################
*----- ###########
  PERFORM CHECK_INIT
            USING    STR_INFO-SUBTY
                     TEXT-003.          " #####
*----- ##############
  CHECK FLG_ERR IS INITIAL.
  SELECT * FROM T512Z INTO LSTR_T512Z
                      UP TO 1 ROWS
                      WHERE INFTY = CNS_ITYNR
                      AND   MOLGA = CNS_MOLGA
                      AND   LGART = STR_INFO-SUBTY
                      AND   ENDDA >= WK_DATE
                      AND   BEGDA <= WK_DATE.
  ENDSELECT.
*----- ####
  IF SY-SUBRC <> 0.
    MESSAGE E606(ZHRBPJP) WITH TEXT-016 INTO STR_ERR-MESSAGE.
    " ##############
    PERFORM EDIT_ERR.                         " <##############>
  ENDIF.
ENDFORM.                             " SUBTY_CHECK
*&--------------------------------------------------------------------*
*&      FORM  ZAISEKI_CHECK
*&--------------------------------------------------------------------*
*       ##########
*---------------------------------------------------------------------*
FORM   ZAISEKI_CHECK.
*----- RP-READ-INFOTYPE#####
  DATA: LTAB_P0000 TYPE TABLE OF P0000,       "#######
        LSTR_P0000  TYPE         P0000.       "###
*----- ###########
  RP-READ-INFOTYPE STR_INFO-PERNR 0000 LTAB_P0000
                   WK_DATE WK_DATE.
  LOOP AT LTAB_P0000 INTO LSTR_P0000. "#########
    EXIT.
  ENDLOOP.
*----- ####
* ##############
  IF SY-SUBRC <> 0.                          " ######:###
    MESSAGE E610(ZHRBPJP_PA) INTO STR_ERR-MESSAGE
                             WITH WK_DATE.
    " ????/??/??(###)###########
*   ########
    PERFORM EDIT_ERR.                        " #############
* ###########
  ELSEIF LSTR_P0000-STAT2 = CNS_STAT2.       " ####=0:##
    MESSAGE E611(ZHRBPJP_PA) INTO STR_ERR-MESSAGE
                             WITH WK_DATE.
    " ????/??/??(###)##########
*   ########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*
ENDFORM.                             " ZAISEKI_CHECK
*&--------------------------------------------------------------------*
*&      Form  RECORD_CHECK
*&--------------------------------------------------------------------*
*       ############
*---------------------------------------------------------------------*
FORM RECORD_CHECK .
*----- #########
  DATA: LSTR_PA0014    TYPE PA0014.                " ########
*----- ################
  SELECT * FROM PA0014 INTO LSTR_PA0014
                       UP TO 1 ROWS
           WHERE PERNR = STR_INFO-PERNR
             AND SUBTY = STR_INFO-SUBTY
             AND BEGDA = STR_INFO-BEGDA_OLD
             AND ENDDA = STR_INFO-ENDDA_OLD.
  ENDSELECT.
*----- ####
  IF SY-SUBRC <> 0.                                " ####
    MESSAGE E600(ZHRBPJP_PA) INTO STR_ERR-MESSAGE. " #######
    " #############################
*   ########
    PERFORM EDIT_ERR.                              " #############
  ENDIF.
*
ENDFORM.                    " RECORD_CHECK
*&--------------------------------------------------------------------*
*&      FORM  TAB_INFO_CHECK : ###############
*&--------------------------------------------------------------------*
*       ###############
*---------------------------------------------------------------------*
FORM TAB_INFO_CHECK.
* ########
  PERFORM CHECK_NUMERIC_SYMBOL USING STR_INFO-BETRG
                                     TEXT-006.       " ##
* ########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_NUMERIC_SYMBOL USING STR_INFO-ANZHL
                                     TEXT-007.       " ##
* ################
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_NUMERIC_ONLY USING STR_INFO-ZFPER
                                   TEXT-008.  " ##########
* ############
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_VALID_DATE USING STR_INFO-ZDATE
                                 TEXT-009.        " ######
* ############
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_NUMERIC_ONLY USING STR_INFO-ZNPER
                                   TEXT-010.         " ######
* ################
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_NUMERIC_ONLY USING STR_INFO-ZANZL
                                   TEXT-011.   " ##########
*
ENDFORM.                             " TAB_INFO_CHECK
*&---------------------------------------------------------------------*
*&      Form  BATCH
*&---------------------------------------------------------------------*
*       ###########
*&---------------------------------------------------------------------*
FORM BATCH .
*----- ##################
  CHECK     FLG_ERR IS INITIAL               "###
        AND P_TEST  IS INITIAL.              "###
*----- BDC######
  PERFORM EDIT_GAMEN.                        " <BDC#####>
*----- ##########
  CASE CNS_ON.
*----- #######
    WHEN P_SES.
*----- BDC######
      PERFORM INC_BDC_OPEN.                  " <BDC######>
*----- BDC#######
      PERFORM INC_BDC_INSERT.                " <#######>
*----- #############
    WHEN P_TRAN.
*----- ###########
      PERFORM CALL_TRAN.                     " <##############>
  ENDCASE.
*
ENDFORM.                    " BATCH
*&---------------------------------------------------------------------*
*&      FORM  EDIT_GAMEN : ##############
*&---------------------------------------------------------------------*
FORM EDIT_GAMEN.
*----- #########
  DATA: LWK_BEGDA(8)  TYPE C,
        LWK_ENDDA(8)  TYPE C,
        LWK_OKCODE(5) TYPE C.
*----- ########/####OKCODE##
  CASE    STR_INFO-KUBUN .
    WHEN  CNS_BI_INSERT.                        " #####'1'
      LWK_BEGDA  = STR_INFO-BEGDA.              " ########
      LWK_ENDDA  = STR_INFO-ENDDA.              " ########
      LWK_OKCODE = CNS_OK_INSERT.
    WHEN  CNS_BI_COPY.                          " ########'2'
      LWK_BEGDA = STR_INFO-BEGDA_OLD.           " #########
      LWK_ENDDA = STR_INFO-ENDDA_OLD.           " #########
      LWK_OKCODE = CNS_OK_COPY.
    WHEN  CNS_BI_MODIFY.                        " #####'3'
      LWK_BEGDA  = STR_INFO-BEGDA_OLD.          " #########
      LWK_ENDDA  = STR_INFO-ENDDA_OLD.          " #########
      LWK_OKCODE = CNS_OK_MODIFY.
    WHEN  CNS_BI_DELIMIT.                       " #######'4'
      LWK_BEGDA  = STR_INFO-BEGDA_OLD.          " #########
      LWK_ENDDA  = STR_INFO-ENDDA_OLD.          " #########
      LWK_OKCODE = CNS_OK_DELIMIT.
    WHEN OTHERS .
  ENDCASE .
*
*----- BDC#####
* ########
  CLEAR   STR_BDCDATA.
  REFRESH TAB_BDCDATA.
*----- #1####
  PERFORM BDC_DYNPRO                            " <########>
          USING  'SAPMP50A' '1000'.             " ######
  PERFORM BDC_FIELD:                            " <#########>
          USING  'RP50G-PERNR' STR_INFO-PERNR,  " #####
          USING  'RP50G-SUBTY' STR_INFO-SUBTY,  " #####
          USING  'RP50G-BEGDA' LWK_BEGDA,       " #####
          USING  'RP50G-ENDDA' LWK_ENDDA,       " #####
          USING  'RP50G-CHOIC' '0014',          " #########
          USING  'BDC_OKCODE'  LWK_OKCODE.      " OKCODE
*----- #2####
  IF STR_INFO-KUBUN = CNS_BI_DELIMIT.           " ####
    PERFORM EDIT_DELIMIT.                       " #####'4'###
  ELSE.
    PERFORM EDIT_BDC .                          " #################
  ENDIF.
ENDFORM.                               " EDIT_KUBUN
*&---------------------------------------------------------------------*
*&      FORM  EDIT_DELIMIT : ###############
*&---------------------------------------------------------------------*
*       #### ='4'(####)#######################        *
*----------------------------------------------------------------------*
FORM EDIT_DELIMIT.
*----- #########
  DATA: LWK_ENDDA  TYPE D.
*----- ####
  LWK_ENDDA = STR_INFO-ENDDA.                 " ####(####)
  LWK_ENDDA = LWK_ENDDA + 1.                  " #### + 1
*----- ######
  PERFORM BDC_DYNPRO                          " <########>
          USING  'MP001400'    '3000'.        " ######
  PERFORM BDC_FIELD:                          " <#########>
          USING  'RP50M-ABGRD' LWK_ENDDA,     " ####
          USING  'BDC_OKCODE'  CNS_OK_ENTER.  " OKCODE (ENTER##)
*
  PERFORM BDC_DYNPRO                          " <########>
          USING  'MP001400'    '3000'.        " ######
  PERFORM BDC_FIELD:                          " <#########>
          USING  'RP50M-SELE2(01)' 'X',       " ######
          USING  'BDC_OKCODE'  CNS_OK_DLIM.   " OK####(####)
*
ENDFORM.                                      " EDIT_DELIMIT
*&---------------------------------------------------------------------*
*&      FORM  BDC_DYNPRO  :  #####
*&---------------------------------------------------------------------*
*            ############################
*----------------------------------------------------------------------*
*       ->  $_IN_PROGRAM       #####ID
*       ->  $_IN_DYNPRO        DYNPRO##
*----------------------------------------------------------------------*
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
*&---------------------------------------------------------------------*
*&      FORM  BDC_FIELD  :  #####
*&---------------------------------------------------------------------*
*            #############################
*----------------------------------------------------------------------*
*       ->  $_IN_FNAM          ###
*       ->  $_IN_FVAL          ###
*----------------------------------------------------------------------*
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
*&---------------------------------------------------------------------*
*&      FORM  BDC_OKCODE  :  #####
*&---------------------------------------------------------------------*
*            OKCODE########################
*----------------------------------------------------------------------*
*       ->  $_IN_OKCODE       OKCODE
*----------------------------------------------------------------------*
*FORM BDC_OKCODE
*     USING VALUE($_IN_OKCODE) TYPE C.            " OKCODE
**----- ######
*  CLEAR STR_BDCDATA.
**----- ####
*  STR_BDCDATA-FNAM = 'BDC_OKCODE'.
*  STR_BDCDATA-FVAL = $_IN_OKCODE.
**----- #####
*  APPEND STR_BDCDATA TO TAB_BDCDATA.
**
*ENDFORM.                                             "BDC_OKCODE
*&---------------------------------------------------------------------*
*&      FORM  INC_BDC_OPEN
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM INC_BDC_OPEN.
*----- #######OK####1#####
  CHECK  FLG_OPEN IS INITIAL.
*----- BDC##############
  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
      CLIENT              = SY-MANDT              " ######
      GROUP               = P_SNAME               " ######
      KEEP                = CNS_ON
      " ###########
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
    FLG_STOP = CNS_ON.                            " #######
    CLEAR WK_MSG_CALL.
    MESSAGE E601(ZHRBPJP) INTO WK_MSG_CALL.       " #######
    WRITE /1 WK_MSG_CALL.                         " #######
    " BDC_OPEN###
    STOP.                                         " ####
  ENDIF.
*----- #######OK####2#####OPEN####
  FLG_OPEN = CNS_ON.
*
ENDFORM.                    " INC_BDC_OPEN
*&---------------------------------------------------------------------*
*&      FORM  INC_BDC_INSERT
*&---------------------------------------------------------------------*
*       BDC#############
*----------------------------------------------------------------------*
FORM INC_BDC_INSERT.                              " #############
*----- BDC###############
  CALL FUNCTION 'BDC_INSERT'
    EXPORTING
      TCODE            = CNS_TRC                  " #############
    TABLES
      DYNPROTAB        = TAB_BDCDATA              " BDC####
    EXCEPTIONS
      INTERNAL_ERROR   = 1
      NOT_OPEN         = 2
      QUEUE_ERROR      = 3
      TCODE_INVALID    = 4
      PRINTING_INVALID = 5
      POSTING_INVALID  = 6
      OTHERS           = 7.
*----- #####
  IF SY-SUBRC = 0.
    CNT_OK = CNT_OK + 1.                          " ###########
*----- #####
  ELSE.
    FLG_STOP = CNS_ON.                            " #######
    CLEAR WK_MSG_CALL.
    MESSAGE E602(ZHRBPJP) INTO WK_MSG_CALL.       " #######
    WRITE /1 WK_MSG_CALL.                         " #######
    " BDC_INSERT###
    STOP.                                         " ####
  ENDIF.
*
ENDFORM.                    " INC_BDC_INSERT
*&---------------------------------------------------------------------*
*&      FORM  INC_BDC_CLOSE
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM INC_BDC_CLOSE.
*----- #########################
  CHECK FLG_OPEN = CNS_ON.
*----- BDC##############
  CALL FUNCTION 'BDC_CLOSE_GROUP'
    EXCEPTIONS
      NOT_OPEN    = 1
      QUEUE_ERROR = 2
      OTHERS      = 3.
*----- ####
  IF SY-SUBRC <> 0.
    FLG_STOP = CNS_ON.                         " #######
    CLEAR WK_MSG_CALL.
    MESSAGE E603(ZHRBPJP) INTO WK_MSG_CALL.       " #######
    WRITE /1 WK_MSG_CALL.                         " #######
    " BDC_CLOSE###
    STOP.                                         " ####
  ENDIF.
*----- FLG###
  CLEAR: FLG_OPEN.
*
ENDFORM.                    " INC_BDC_CLOSE
*&---------------------------------------------------------------------*
*&      FORM  CALL_TRAN  :  #############
*&---------------------------------------------------------------------*
*            #################
*----------------------------------------------------------------------*
FORM CALL_TRAN.
*----- #########
  DATA: LWK_CTU_PARAMS TYPE CTU_PARAMS.        " BI#####
*-----
  LWK_CTU_PARAMS-DEFSIZE = CNS_ON.          " ##DYNPRO### = ON
  LWK_CTU_PARAMS-DISMODE = P_MODE.          " #####
  LWK_CTU_PARAMS-UPDMODE = CNS_CT_SYNC.     " #####S:####
*-----
  CLEAR:   STR_BDCMSG,
           STR_ERR-MESSAGE.
  REFRESH: TAB_BDCMSG.
*----- #############
  CALL TRANSACTION   CNS_TRC           " #################
       USING         TAB_BDCDATA       " ###############
       OPTIONS  FROM LWK_CTU_PARAMS    " BI#####
       MESSAGES INTO TAB_BDCMSG.       " ########################
*----- #####
  IF SY-SUBRC = 0.
    CNT_OK = CNT_OK + 1.                 " ###########
  ELSE.                            " #######
    PERFORM GET_TRAN_EMESSAGE.
    FLG_ERR = CNS_ON.                    " ##########
*      ########
    PERFORM EDIT_ERR.                    " <##############>
  ENDIF .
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
          WHERE MSGTYP = CNS_MT_ERR.            " ###'E'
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
          INTO   STR_ERR-MESSAGE .
*
ENDFORM.                    " GET_TRAN_EMESSAGE
*&---------------------------------------------------------------------*
*&      FORM  EDIT_BDC : ################
*&---------------------------------------------------------------------*
*       #################                             *
*----------------------------------------------------------------------*
FORM EDIT_BDC .

  PERFORM BDC_DYNPRO                              " <########>
          USING  'MP001400'                       " #####ID
                 '2000'.                          " DYNPRO##
  PERFORM BDC_FIELD:                              " <#########>
          USING  'P0014-BEGDA' STR_INFO-BEGDA,    " #######
          USING  'P0014-ENDDA' STR_INFO-ENDDA.    " #######
*----- ##
  IF NOT STR_INFO-BETRG IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING  'Q0014-BETRG' STR_INFO-BETRG.  " ## P0014-BETRG
  ENDIF.
*----- #####
  IF NOT STR_INFO-WAERS IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'P0014-WAERS' STR_INFO-WAERS.   " #######
  ENDIF.
*----- ##
  IF NOT STR_INFO-ANZHL IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'P0014-ANZHL' STR_INFO-ANZHL.   " ####
  ENDIF.
*----- ##/####
  IF NOT STR_INFO-EITXT IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'Q0014-EITXT' STR_INFO-EITXT.   " ##/######
  ENDIF.
*----- ####
  IF NOT STR_INFO-ZUORD IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'P0014-ZUORD' STR_INFO-ZUORD.   " ######
  ENDIF.
*----- ##########
  IF NOT STR_INFO-ZFPER IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'P0014-ZFPER' STR_INFO-ZFPER.   " ##########
  ENDIF.
*----- ######
  IF NOT STR_INFO-ZDATE IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'P0014-ZDATE' STR_INFO-ZDATE.   " ######
  ENDIF.
*----- ######
  IF NOT STR_INFO-ZNPER IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'Q0014-ZNPER' STR_INFO-ZNPER.   " ######
  ENDIF.
*----- ##########
  IF NOT STR_INFO-ZANZL IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'Q0014-ZANZL' STR_INFO-ZANZL.   " ##########
  ENDIF.
*----- ##/####
  IF NOT STR_INFO-ZEITX IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'Q0014-ZEITX' STR_INFO-ZEITX.   " ##/####
  ENDIF.
*----- ##########
  IF NOT STR_INFO-PREAS IS INITIAL.               " #######
    PERFORM BDC_FIELD:                            " <#########>
            USING 'P0014-PREAS' STR_INFO-PREAS.   " ##########
  ENDIF.
*----- OK####
  PERFORM BDC_FIELD                               " <#########>
          USING 'BDC_OKCODE' CNS_OK_SAVE.         " OK####'=UPD'
*
ENDFORM.                               " EDIT_BDC
*&---------------------------------------------------------------------*
*&      FORM  WRITE_ERR : ######(#######)##
*&---------------------------------------------------------------------*
*       ######(#######)#####
*----------------------------------------------------------------------*
FORM WRITE_ERR.
*----- ########
  FLG_LIST = CNS_ON.                             " #########
*----- ####
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
  LOOP AT TAB_ERR INTO STR_ERR.
*----- ####
    WRITE AT /CNS_P_LI(5) STR_ERR-LINES
          NO-SIGN
          RIGHT-JUSTIFIED.
*----- ##########&##
    IF     STR_ERR-KUBUN = CNS_BI_INSERT.          " 1:#####
      WRITE AT CNS_P_17 CNS_H_26.                  " ##
    ELSEIF STR_ERR-KUBUN = CNS_BI_COPY.            " 2:########
      WRITE AT CNS_P_17 CNS_H_27.                  " #####
    ELSEIF STR_ERR-KUBUN = CNS_BI_MODIFY.          " 3:#####
      WRITE AT CNS_P_17 CNS_H_28.                  " ##
    ELSEIF STR_ERR-KUBUN = CNS_BI_DELIMIT.         " 4:#######
      WRITE AT CNS_P_17 CNS_H_29.                  " ####
    ELSE.                                          " #####
      WRITE AT CNS_P_17 STR_ERR-KUBUN.             " ###
    ENDIF.
*----- #########
    WRITE: AT  CNS_P_18 STR_ERR-PERNR,             " #####
           AT  CNS_P_19 STR_ERR-SUBTY,             " #####
           AT  CNS_P_20 STR_ERR-BEGDA,             " #####
           AT  CNS_P_21 STR_ERR-ENDDA,             " #####
           AT  CNS_P_22 STR_ERR-BEGDA_OLD,         " ######
           AT  CNS_P_23 STR_ERR-ENDDA_OLD,         " ######
           AT  CNS_P_25 STR_ERR-MESSAGE,           " ########
           AT  CNS_P_EN SPACE.                     " (######)
  ENDLOOP.
*----- ########
  FORMAT COLOR OFF.
*----- ########
  CLEAR FLG_LIST.
*----- 2########
  NEW-PAGE.    "2########

ENDFORM.                                         "WRITE_ERR
*&---------------------------------------------------------------------*
*&      FORM  WRITE_HEADER : ##############
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM WRITE_HEADER.
*----- #########
  FORMAT COLOR COL_HEADING.
*----- #########
  ULINE.                                         " ###
  WRITE: AT /CNS_P_LI CNS_H_LI,                  " LINE
         AT  CNS_P_17 CNS_H_17,                  " ####
         AT  CNS_P_18 CNS_H_18,                  " #####
         AT  CNS_P_19 CNS_H_19,                  " #####
         AT  CNS_P_20 CNS_H_20,                  " #####
         AT  CNS_P_21 CNS_H_21,                  " #####
         AT  CNS_P_22 CNS_H_22,                  " ######
         AT  CNS_P_23 CNS_H_23,                  " ######
         AT  CNS_P_25 CNS_H_25,                  " #####
         AT  CNS_P_EN SPACE.                     " (######)
  ULINE.                                         " ###
*----- ########
  FORMAT COLOR OFF.
ENDFORM.                               "WRITE_HEADER
