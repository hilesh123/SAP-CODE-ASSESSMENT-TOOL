*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_10004
*&
*&---------------------------------------------------------------------*
*& ##### : #############
*& ###     : YASUSHI SYOJI
*& ####   : 2004/3/10
*& ####   :
*& ####   :
*&---------------------------------------------------------------------*
*& ####&
*&   ######(TAB##)##########
*&   ##########################
*&
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2004/03/10              Y.SYOJI
*& #001  2004/08/03  VISK900098  M.ONO     ######
*& #101  2005/10/01  VISK900691  D.Hayashi  Unicode##
*&---------------------------------------------------------------------*
REPORT ZHRBPJP_PA_10004 NO STANDARD PAGE HEADING
                        LINE-SIZE  170
                        LINE-COUNT 58.
************************************************************************
* ## INCLUDE ####
************************************************************************
*----- ########
INCLUDE ZHRBPJPIN_00001.
************************************************************************
*  #######
************************************************************************
*&---------------------------------*
* #### ###
*----------------------------------*
TABLES SSCRFIELDS.
*&---------------------------------*
* ###### ###
*----------------------------------*
*----- ################
TYPES : BEGIN OF TYP_INFO,
         KUBUN(01)      TYPE C,           " ####
         PERNR(08)      TYPE C,           " #####
         BEGDA(08)      TYPE C,           " ###
         ENDDA(08)      TYPE C,           " ###
*    0142
         TAXYR(04)      TYPE C,           " #######
         TXAMF(09)      TYPE C,           " ########
         TXAMR(09)      TYPE C,           " ########
         FPYPR(02)      TYPE C,           " ###########
         TASNO(10)      TYPE C,           " ####
         PASNO(10)      TYPE C,           " #####
         PREAS(02)      TYPE C,           " ##########
         BEGDA_OLD(08)  TYPE C,           " ########
         ENDDA_OLD(08)  TYPE C,           " ########
         ERR(200)       TYPE C,           " ##########
         MESSAGE(100)   TYPE C,           " #######
         FLG(001)       TYPE C,
         TABIX          TYPE I,           " LINE
       END OF TYP_INFO.
*----- #######
TYPES : BEGIN OF TYP_ERR,
         KUBUN(01)      TYPE C,           " #######
         PERNR(08)      TYPE C,           " #####
         BEGDA(08)      TYPE C,           " ####
         ENDDA(08)      TYPE C,           " ####
         BEGDA_OLD(08)  TYPE C,           " #######
         ENDDA_OLD(08)  TYPE C,           " #######
         MESSAGE(100)   TYPE C,           " #######
         TABIX          TYPE I,           " #####
        END   OF TYP_ERR.
*----- ##########
TYPES : BEGIN OF TYP_UPLOAD,
         DATA(1000) TYPE C,
        END   OF TYP_UPLOAD.
*&---------------------------------*
* ##### ###
*----------------------------------*
*----- FRAME START : ##################
SELECTION-SCREEN BEGIN OF BLOCK FR_U_1
          WITH FRAME TITLE CMNT_U_1.              "####

*****START(#001) DEL:2004/08/03 M.ONO
** #########PC OR UNIX#
*SELECTION-SCREEN BEGIN OF LINE.
*SELECTION-SCREEN COMMENT (29)  CMNT_U_9.          "########
*SELECTION-SCREEN POSITION 33.
*PARAMETERS :   P_PCIN RADIOBUTTON GROUP RA_U DEFAULT 'X'.
*SELECTION-SCREEN COMMENT 36(14) CMNT_U_3             "######PC
*FOR FIELD P_PCIN.
*SELECTION-SCREEN POSITION 57.
*PARAMETERS :   P_UNIXIN RADIOBUTTON GROUP RA_U.
*SELECTION-SCREEN COMMENT 60(11) CMNT_U_2             "R/3####
*                 FOR FIELD P_UNIXIN.
*SELECTION-SCREEN END   OF LINE.
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
* #########PC OR SERVER#
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)  CMNT_U_9.          "########
SELECTION-SCREEN POSITION 33.
PARAMETERS :   P_PCIN RADIOBUTTON GROUP RA_U DEFAULT 'X'.
SELECTION-SCREEN COMMENT 36(14) CMNT_U_3             "######PC
FOR FIELD P_PCIN.
SELECTION-SCREEN POSITION 57.
PARAMETERS :   P_SERV RADIOBUTTON GROUP RA_U.
SELECTION-SCREEN COMMENT 60(11) CMNT_U_2                    "R/3####
                 FOR FIELD P_SERV.
SELECTION-SCREEN END   OF LINE.
*****END  (#001) ADD:2004/08/03 M.ONO

***** START(#101) ADD: 2005/10/01 D.Hayashi
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29) CMNT_U_5 .       " ######
SELECTION-SCREEN POSITION 33.
* ###########
PARAMETERS P_FILEIN TYPE RLGRAP-FILENAME     " ########
                         OBLIGATORY.
SELECTION-SCREEN END   OF LINE.
*****END  (#001) ADD:2004/08/03 M.ONO


*----- #######
*PARAMETERS : P_FILEIN TYPE RLGRAP-FILENAME OBLIGATORY.

***** START(#101) ADD: 2005/10/01 D.Hayashi
*--######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (14) CMNT_U_4.
SELECTION-SCREEN POSITION 33.
PARAMETERS P_ICDPG TYPE CPCODEPAGE           "#######
                        OBLIGATORY
                        MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(40) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
SELECTION-SCREEN END OF LINE.
*--####
***** E N D(#101) ADD: 2005/10/01 D.Hayashi

*----- #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(10) CMNT_T_2
                 FOR FIELD P_TEST.                  "#####
SELECTION-SCREEN POSITION 33.
PARAMETERS :   P_TEST AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END   OF BLOCK FR_U_1.
*----- FRAME END : ##################
*----- FRAME START :##########,####### ###
SELECTION-SCREEN BEGIN OF BLOCK CHOICE_1 WITH FRAME TITLE CMNT_S_1.
*----- #######
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS : P_BI RADIOBUTTON GROUP GRP DEFAULT 'X' USER-COMMAND UC1.
SELECTION-SCREEN COMMENT 4(20) CMNT_S_3           "#######
                               FOR FIELD P_BI.
SELECTION-SCREEN END OF LINE.
*----- ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) CMNT_S_4.         "######
SELECTION-SCREEN POSITION 23.
PARAMETERS: P_SNAME TYPE APQI-GROUPID
            MODIF ID 001.
SELECTION-SCREEN END OF LINE.
*----- ##########
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS  :  P_CALL RADIOBUTTON GROUP GRP.
SELECTION-SCREEN COMMENT 4(20) CMNT_S_2           "##########
                 FOR FIELD P_CALL.
SELECTION-SCREEN END   OF LINE.
*----- #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(10) CMNT_S_5.         "#####
SELECTION-SCREEN POSITION 23.
PARAMETERS: P_MODE LIKE BDC_STRUC-BDCMODE VALUE CHECK
            MODIF ID 002.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK CHOICE_1.
*----- FRAME END : ##########,####### ###
*&---------------------------------*
* ###### ###
*----------------------------------*
*----- #######
DATA : TAB_UPLOAD TYPE STANDARD TABLE OF TYP_UPLOAD.
*----- #################
DATA : TAB_BDCDATA TYPE STANDARD TABLE OF BDCDATA.
*----- ######(#####)
DATA : TAB_INFO TYPE STANDARD TABLE OF TYP_INFO. " ##
*----- ######(###)
DATA : TAB_BDC  TYPE STANDARD TABLE OF TYP_INFO.
*----- ########
DATA : TAB_ERR TYPE STANDARD TABLE OF TYP_ERR.   " ##
*&---------------------------------*
* ### ###
*----------------------------------*
*----- #####
DATA : STR_UPLOAD TYPE TYP_UPLOAD.               "#######
*----- #############
DATA : STR_BDCDATA TYPE BDCDATA.                "###########
*----- #######
DATA : STR_INFO TYPE TYP_INFO.                   " ##
*----- #####
DATA : STR_BDC  TYPE TYP_INFO.
*----- ######
DATA : STR_ERR TYPE TYP_ERR.                     " ##
*&---------------------------------*
* ######
*----------------------------------*
DATA : WK_ERR_FLG(01)      TYPE C,        " ######
       WK_PAGEA            TYPE I,        " ############
       WK_DATE             TYPE PA2010-BEGDA,
       WK_MSG_CALL(200)    TYPE C,        "#####
       WK_TABIX            TYPE I.
*&---------------------------------*
* #######
*----------------------------------*
DATA : CNT_LINE            TYPE I,       "########
       CNT_IN              TYPE I,       " ########
       CNT_NG              TYPE I,       " ########
       CNT_OK              TYPE I.       " #########
*&---------------------------------*
* ######
*----------------------------------*
DATA : FLG_NO_HEAD         TYPE C,       " ########
       FLG_ON_LIST         TYPE C,       " ##############
       FLG_ERR             TYPE C,       " ######
       FLG_BDC_ZERO        TYPE C,       " ###
       FLG_STOP            TYPE C.       " ####
*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
*----- FLAG######
       CNS_ON(1)          TYPE C VALUE 'X',
*----- BI#####
       CNS_BI_INSERT(1)   TYPE C VALUE '1', "##
       CNS_BI_COPY(1)     TYPE C VALUE '2', "#####
       CNS_BI_MODIFY(1)   TYPE C VALUE '3', "##
       CNS_BI_DELIMIT(1)  TYPE C VALUE '4', "####
*----- BI#OKCODE
       CNS_OK_INSERT(5)   TYPE C VALUE '=INS',  "##
       CNS_OK_COPY(5)     TYPE C VALUE '=COP',  "#####
       CNS_OK_MODIFY(5)   TYPE C VALUE '=MOD',  "##
       CNS_OK_DELIMIT(5)  TYPE C VALUE '=LIS9',             "#### (1##)
       CNS_OK_DLIM(5)     TYPE C VALUE '=DLIM',             "#### (2##)
       CNS_OK_SAVE(5)     TYPE C VALUE '=UPD',              "#### (2##)
       CNS_OK_ENTER(5)    TYPE C VALUE '/00',   "Enter ##
*----- Call Transaction ######
       CNS_CT_SYNC        TYPE C VALUE 'S',     "####
*----- ###########
       CNS_NAME(1)     TYPE C VALUE ' ',        "SEPARATOR
       CNS_FTYPE(10)   TYPE C VALUE 'ASC',      "#######
       CNS_NUMC(4)     TYPE C VALUE 'NUMC',     "####(NUMC)
       CNS_TRC     TYPE TSTC-TCODE  VALUE 'PA30',  "#############(PA30)
       CNS_STAT2   TYPE P0000-STAT2 VALUE '0',     "##########0##
*----- ########
       CNS_H17(08)     TYPE C         VALUE '####',
       CNS_H18(10)     TYPE C         VALUE '#####',
       CNS_H20(10)     TYPE C         VALUE '#####',
       CNS_H21(10)     TYPE C         VALUE '#####',
       CNS_H22(12)     TYPE C         VALUE '######',
       CNS_H23(12)     TYPE C         VALUE '######',
       CNS_H25(10)     TYPE C         VALUE '#####',
       CNS_H26(04)     TYPE C         VALUE '##',
       CNS_H27(10)     TYPE C         VALUE '#####',
       CNS_H28(04)     TYPE C         VALUE '##',
       CNS_H29(08)     TYPE C         VALUE '####',
       CNS_H60(04)     TYPE C         VALUE 'LINE',
*----- F4###
       CNS_T01         TYPE STRING VALUE '########',  "####
       CNS_PATH(3)     TYPE C  VALUE 'C:\',       "######
       CNS_TXT(30)     TYPE C  VALUE '######## (*.TXT)|*.TXT',
       CNS_GR8(3)      TYPE C  VALUE 'GR8',
       CNS_GR9(3)      TYPE C  VALUE 'GR9',
*----- #######
       CNS_PRIOD(01)   TYPE C  VALUE '.',         " ####(###)
       CNS_MINUS(01)   TYPE C  VALUE '-',         " ####
       CNS_ZERO(01)    TYPE C  VALUE '0',         " ###
*----- ##########
       CNS_PARA_0(1)   TYPE C  VALUE '0',         " ####
       CNS_PARA_1(1)   TYPE C  VALUE '1',         " ####
       CNS_P_SNAME(07) TYPE C  VALUE 'P_SNAME',   " ######
       CNS_P_MODE(06)  TYPE C  VALUE 'P_MODE',    " #####
       CNS_ONLI(04)    TYPE C  VALUE 'ONLI',      " #####:##
*----- #####
       CNS_MODE_N(1)   TYPE C  VALUE 'N',         "###
       CNS_ITYNR(04)   TYPE C  VALUE '0142',      "#########
*----- #########
       CNS_SKIP(11)   TYPE C   VALUE '         - ',
*----- ########
       CNS_TXT_TET(10)    TYPE C    VALUE '#####',
       CNS_TXT_TOU(12)    TYPE C    VALUE '######',
       CNS_TXT_TRN(20)    TYPE C    VALUE '##########',
       CNS_TXT_SES(14)    TYPE C    VALUE '#######',
       CNS_TXT_SESN(12)   TYPE C    VALUE '######',
       CNS_TXT_MOD(10)    TYPE C    VALUE '#####',
       CNS_TXT_CHO(08)    TYPE C    VALUE '####',
***** START(#101) ADD: 2005/10/01 D.Hayashi
       CNS_TXT_ENCO(14)   TYPE C    VALUE '#######',
       CNS_TXT_FILE(14)   TYPE C    VALUE '#######',
***** E N D(#101) ADD: 2005/10/01 D.Hayashi


*****START(#001) DEL:2004/08/03 M.ONO
*       CNS_TXT_FITY(16)   TYPE C    VALUE '########',
*       CNS_TXT_SERV(14)   TYPE C    VALUE 'R/3####',
*       CNS_TXT_CLPC(16)   TYPE C    VALUE '######PC',
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
       CNS_TXT_FITY(16)   TYPE C    VALUE '########',
       CNS_TXT_SERV(14)   TYPE C    VALUE 'R/3####',
       CNS_TXT_CLPC(16)   TYPE C    VALUE '######PC',
*****END  (#001) ADD:2004/08/03 M.ONO

       CNS_KUBUN(04)      TYPE C    VALUE '1234'. "########

***** START(#101) ADD: 2005/10/01 D.Hayashi
DATA: GV_CDPAGE         TYPE CPCODEPAGE,             " ######
      GV_ZZFLGUC        TYPE ZHRBPJPT_CDPAGE-ZZFLGUC," UC##
      GV_ZZFLGSV        TYPE ZHRBPJPT_CDPAGE-ZZFLGSV," #######
      GV_ICPCOMMENT     TYPE TCP00-CPCOMMENT.        " ######
CONSTANTS:GC_X          TYPE C VALUE 'X',            " ###ON
          GC_FLG_Y(1)   TYPE C VALUE 'Y'.            " Yes
***** E N D(#101) ADD: 2005/10/01 D.Hayashi



************************************************************************
*  #####
************************************************************************
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
*----- ##########
  PERFORM SET_COMMENT_BI.              " ##########################
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FILEIN.
*----- ###########
  PERFORM GET_FILENAME                    " ###########
              CHANGING WK_ERR_FLG.
  IF NOT ( WK_ERR_FLG IS INITIAL ).
    EXIT.
  ENDIF.

AT SELECTION-SCREEN OUTPUT.
  PERFORM INPUT_SCREEN_CONTROL.     "######

AT SELECTION-SCREEN.
  IF SSCRFIELDS-UCOMM = CNS_ONLI.
*----- ############
    PERFORM CHECK_PARAMETERS.
  ENDIF.

***** START(#101) ADD: 2005/10/01 D.Hayashi
* ###########
  SELECT SINGLE CPCODEPAGE ZZFLGUC ZZFLGSV
  FROM ZHRBPJPT_CDPAGE INTO (GV_CDPAGE,GV_ZZFLGUC,GV_ZZFLGSV)
  WHERE CPCODEPAGE = P_ICDPG.
  IF SY-SUBRC <> 0.
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E609(ZHRBPJP) WITH TEXT-E98.
  ENDIF.
  IF P_SERV = GC_X AND GV_ZZFLGSV <> GC_X. "########ON
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E633(ZHRBPJP).
  ENDIF.
  IF P_ICDPG IS NOT INITIAL.
    SELECT SINGLE CPCOMMENT FROM ZHRBPJPT_CDPAGE
                  INTO (GV_ICPCOMMENT)
                  WHERE CPCODEPAGE = P_ICDPG.
    P_ICPTXT = GV_ICPCOMMENT.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 D.Hayashi


*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.

*****START(#001) DEL:2004/08/03 M.ONO
**----- ############
*  PERFORM FILE_UPLOAD
*          USING    P_FILEIN.                  " #########
**                   P_UNIXIN.                 " R/3#########
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
*----- ############
  PERFORM FILE_UPLOAD
          USING    P_FILEIN                  " #########
                   P_SERV.                 " R/3#########
*****END  (#001) ADD:2004/08/03 M.ONO

*----- 0#####
  PERFORM CHECK_ZERO.
*----- ###################
  PERFORM EDIT_TAB_INFO.              " <#####################>

*&---------------------------------------------------------------------*
*      ########
*----------------------------------------------------------------------*

  LOOP AT TAB_INFO INTO STR_INFO.
*----- ###########
    PERFORM DATA_CHECK.
*----- ########
    IF FLG_ERR <> CNS_ON.
      APPEND STR_INFO TO TAB_BDC.
    ENDIF.
    CLEAR : STR_INFO.
  ENDLOOP.

*----- ###################
  PERFORM CHECK_BDC_CNT.
  CHECK P_TEST <> CNS_ON.         " ####
  CHECK FLG_BDC_ZERO <> CNS_ON.   " #######0#####

*----- ##########
  IF  P_BI = CNS_ON.
    PERFORM INC_BDC_OPEN.
  ENDIF.
*----- SESSION / CALL TRAN
  LOOP AT TAB_BDC INTO STR_BDC.
    PERFORM EDIT_GAMEN.
    PERFORM BDC_EXE.
    CLEAR : STR_BDC.
  ENDLOOP.
*----- BDC#######
  IF  P_BI = CNS_ON.
    PERFORM INC_BDC_CLOSE.
  ENDIF.
*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
* ##############END-OF-SELECTION###
  CHECK FLG_STOP IS INITIAL.
*----- #######
  DESCRIBE TABLE TAB_ERR LINES CNT_NG.
*----- ##############
  IF P_TEST = CNS_ON.
    CNT_OK = CNT_IN - CNT_NG.              " ########
  ENDIF.
*----- ########
  PERFORM WRITE_ERR.                       " <########>
*----- ######
  PERFORM GD_WRITE_RESULT                  " <########>
          USING CNT_IN                     " ######
                CNT_NG                     " #####
                CNS_SKIP
                CNT_OK                     " ######
                P_TEST.                    " #######
*&---------------------------------------------------------------------*
*  #######
*----------------------------------------------------------------------*
TOP-OF-PAGE.
  PERFORM GD_WRITE_HEADER.               " ###########
  SKIP.
*----- ##############
  IF FLG_STOP       = CNS_ON
     OR FLG_NO_HEAD = CNS_ON
     OR CNT_NG     = 0.
*----- #############
  ELSE.
    PERFORM  WRITE_HEADER.             " ###########
  ENDIF.

************************************************************************
* ######
************************************************************************
*&--------------------------------------------------------------------*
*&    FORM DATA_CHECK
*&--------------------------------------------------------------------*
*     ###########
*---------------------------------------------------------------------*
FORM DATA_CHECK.

  WK_TABIX = SY-TABIX.
  STR_INFO-TABIX = WK_TABIX.

  CLEAR FLG_ERR.
*----- ############
  PERFORM FIRST_SCREEN_CHECK.
*----- ############
  IF FLG_ERR <> CNS_ON.
    PERFORM OTHER_INFO_CHECK.
  ENDIF.

ENDFORM.                        "DATA_CHECK
*&--------------------------------------------------------------------*
*&    FORM FIRST_SCREEN_CHECK
*&--------------------------------------------------------------------*
*     ##########
*---------------------------------------------------------------------*
FORM FIRST_SCREEN_CHECK.

*----- ##########
  PERFORM MODIFICATION_TYPE_CHECK.

*----- #########
  IF FLG_ERR <> CNS_ON.
    PERFORM PERNR_CHECK.
  ENDIF.

*----- #########
*----- #########'4'###########
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN <> CNS_BI_DELIMIT.
      PERFORM NEW_BEGDA_CHECK.
    ENDIF.
  ENDIF.

*----- #########
  IF FLG_ERR <> CNS_ON.
    PERFORM NEW_ENDDA_CHECK.
  ENDIF.


*----- #################
*----- ####### 1 ############
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN = CNS_BI_INSERT.
      PERFORM NO_OLD_DATE_CHECK.
    ENDIF.
  ENDIF.
*----- ####### 1 #########
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN <> CNS_BI_INSERT.
      PERFORM OLD_DATE_CHECK.
    ENDIF.
  ENDIF.

*----- ###########(#############)
  IF FLG_ERR <> CNS_ON.
    CASE STR_INFO-KUBUN.
      WHEN 1.                                " ###
        WK_DATE = STR_INFO-BEGDA.            " #####
      WHEN 2.                                " ######
        WK_DATE = STR_INFO-BEGDA.            " #####
      WHEN 3.                                " ###
        WK_DATE = STR_INFO-BEGDA.            " #####
      WHEN 4.                                " ###
        WK_DATE = STR_INFO-BEGDA_OLD.        " ######
    ENDCASE.
  ENDIF.

*----- ####'4'#########
*----- ######
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN <> CNS_BI_DELIMIT.
      PERFORM ZAISEKI_CHECK.
    ENDIF.
  ENDIF.

*----- ##########
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN <> CNS_BI_INSERT.
      PERFORM RECORD_CHECK.
    ENDIF.
  ENDIF.

ENDFORM.                    "FIRST_SCREEN_CHECK
*&--------------------------------------------------------------------*
*&      Form  MODIFICATION_TYPE_CHECK
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
FORM MODIFICATION_TYPE_CHECK .
*----- ##########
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
  CHECK FLG_ERR IS INITIAL.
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
*&      Form  NEW_BEGDA_CHECK
*&--------------------------------------------------------------------*
*       #########
*---------------------------------------------------------------------*
FORM NEW_BEGDA_CHECK.
*----- ###########
  CHECK FLG_ERR IS INITIAL.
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
*&      Form  NO_OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*       ###################
*---------------------------------------------------------------------*
FORM NO_OLD_DATE_CHECK .
*----- #####1:##
  IF   STR_INFO-BEGDA_OLD IS NOT INITIAL           " ########
    OR STR_INFO-ENDDA_OLD IS NOT INITIAL.          " ########
    MESSAGE E612(ZHRBPJP_PA) WITH TEXT-025         " ##
                                  TEXT-029         " ########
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
      WHEN 2.
        LWK_TEXT = TEXT-026.                 " #####
      WHEN 3.
        LWK_TEXT = TEXT-027.                 " ##
      WHEN 4.
        LWK_TEXT = TEXT-030.                 " ####
    ENDCASE.
*   #######
    MESSAGE E613(ZHRBPJP_PA) WITH LWK_TEXT   "######
                                  TEXT-029   " ########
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
*&      FORM  ZAISEKI_CHECK
*&--------------------------------------------------------------------*
*       ##########
*---------------------------------------------------------------------*
FORM   ZAISEKI_CHECK.

  DATA: LSTR_P0000 TYPE P0000,          " ###
        LTAB_P0000 TYPE TABLE OF P0000. " #######

*----- ###########
  RP-READ-INFOTYPE STR_INFO-PERNR 0000 LTAB_P0000
                   WK_DATE WK_DATE.
  LOOP AT LTAB_P0000 INTO LSTR_P0000.          " #########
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
  ELSEIF LSTR_P0000-STAT2 = CNS_STAT2.                      " ####=0:##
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
  DATA:  LSTR_PA0142    TYPE PA0142.               " ##### JP
*----- ###########
  SELECT * FROM PA0142 INTO LSTR_PA0142
                       UP TO 1 ROWS
           WHERE PERNR = STR_INFO-PERNR
             AND BEGDA = STR_INFO-BEGDA_OLD
             AND ENDDA = STR_INFO-ENDDA_OLD.
  ENDSELECT.
*----- ####
  IF SY-SUBRC <> 0.                                " ####
    MESSAGE E600(ZHRBPJP_PA) INTO STR_ERR-MESSAGE. " #######
    " #############################
*   ########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*
ENDFORM.                    " RECORD_CHECK
*&--------------------------------------------------------------------*
*&      FORM OTHER_INFO_CHECK
*&--------------------------------------------------------------------*
*       ############
*---------------------------------------------------------------------*
FORM OTHER_INFO_CHECK.

*----- ##############
  IF FLG_ERR <> CNS_ON.
    PERFORM TAB_INFO_CHECK.
  ENDIF.

ENDFORM.        " OTHER_INFO_CHECK
*&--------------------------------------------------------------------*
*&      FORM  CHECK_NUMERIC
*&--------------------------------------------------------------------*
*       #######################
*---------------------------------------------------------------------*
*       ->  $_IN_NUMERIC            ###
*       <-  $_OT_ERR                #######
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC USING    VALUE($_IN_NUMERIC)  TYPE ANY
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
*&---------------------------------------------------------------------*
*&      Form  CHECK_BDC_CNT
*&---------------------------------------------------------------------*
*       0#####
*----------------------------------------------------------------------*
FORM CHECK_BDC_CNT.
*----- ########
  DATA: LWK_CNT TYPE I.     " ########

  DESCRIBE TABLE TAB_BDC LINES LWK_CNT.

  IF LWK_CNT <> 0.
  ELSE.
    FLG_BDC_ZERO = CNS_ON.   " #####
  ENDIF.

ENDFORM.                    " CHECK_BDC_CNT
*&---------------------------------------------------------------------*
*&      FORM CHECK_ZERO
*&---------------------------------------------------------------------*
*       0#####
*----------------------------------------------------------------------*
FORM CHECK_ZERO.

  DESCRIBE TABLE TAB_UPLOAD LINES CNT_LINE.
  IF CNT_LINE = 0.
    MESSAGE E605(ZHRBPJP) INTO WK_MSG_CALL.
    " ######0###
    FLG_STOP = CNS_ON.
    WRITE /1 WK_MSG_CALL.
    STOP.
  ENDIF.

ENDFORM.                             "CHECK_ZERO
*&--------------------------------------------------------------------*
*&      FORM TAB_INFO_CHECK: ###############
*&--------------------------------------------------------------------*
*       ###############
*---------------------------------------------------------------------*
FORM TAB_INFO_CHECK.

*----- #############
  IF STR_INFO-FLG  <> CNS_ON.
    PERFORM  CHECK_NUMERIC_ONLY USING STR_INFO-TAXYR
                                   TEXT-007.    "#######
  ENDIF.
*----- ##############
  IF STR_INFO-FLG  <> CNS_ON.
    PERFORM  CHECK_NUMERIC_SYMBOL USING STR_INFO-TXAMF
                                   TEXT-031.  "########
  ENDIF.
*----- ##############
  IF STR_INFO-FLG  <> CNS_ON.
    PERFORM  CHECK_NUMERIC_SYMBOL USING STR_INFO-TXAMR
                                   TEXT-032.  "########
  ENDIF.
*----- ##################
  IF STR_INFO-FLG  <> CNS_ON.
    PERFORM  CHECK_NUMERIC_ONLY USING STR_INFO-FPYPR
                                   TEXT-033.    "###########
  ENDIF.

ENDFORM.                             " TAB_INFO_CHECK
*&---------------------------------------------------------------------*
*&      FORM EDIT_BDC : ################
*&---------------------------------------------------------------------*
*       #################                             *
*----------------------------------------------------------------------*
FORM EDIT_BDC .

  PERFORM BDC_DYNPRO                            " <########>
          USING  'MP014200' '2000'.             " ######
  PERFORM BDC_FIELD:                            " <#########>
          USING  'P0142-BEGDA' STR_BDC-BEGDA,   " #####
          USING  'P0142-ENDDA' STR_BDC-ENDDA.   " #####

*----- #######
  IF NOT STR_BDC-TAXYR IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P0142-TAXYR' STR_BDC-TAXYR. " #######
  ENDIF.
*----- ########
  IF NOT STR_BDC-TXAMF IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P0142-TXAMF' STR_BDC-TXAMF. " ########
  ENDIF.
*----- ########
  IF NOT STR_BDC-TXAMR IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P0142-TXAMR' STR_BDC-TXAMR. " ########
  ENDIF.
*----- ###########
  IF NOT STR_BDC-FPYPR IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
           USING  'P0142-FPYPR' STR_BDC-FPYPR. " ###########
  ENDIF.
*----- ####
  IF NOT STR_BDC-TASNO IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
           USING  'P0142-TASNO' STR_BDC-TASNO. " ####
  ENDIF.
*----- #####
  IF NOT STR_BDC-PASNO IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P0142-PASNO' STR_BDC-PASNO. " #####
  ENDIF.
*----- ##########
  IF NOT STR_BDC-PREAS IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P0142-PREAS' STR_BDC-PREAS. " ##########
  ENDIF.
*----- OK CODE
  PERFORM BDC_FIELD
          USING 'BDC_OKCODE' CNS_OK_SAVE.       " OK CODE

ENDFORM.                               " EDIT_BDC
*&---------------------------------------------------------------------*
*&      FORM  EDIT_ERR : #########
*&---------------------------------------------------------------------*
*       #########################APPEND##
*----------------------------------------------------------------------*
FORM EDIT_ERR.
*----- ##########
  FLG_ERR = CNS_ON.                          " ##########
*----- #########################
  STR_ERR-TABIX     = STR_INFO-TABIX.           " #####
  STR_ERR-KUBUN     = STR_INFO-KUBUN.        " ####
  STR_ERR-PERNR     = STR_INFO-PERNR.        " #####
  STR_ERR-BEGDA     = STR_INFO-BEGDA.        " ####
  STR_ERR-ENDDA     = STR_INFO-ENDDA.        " ####
  STR_ERR-BEGDA_OLD = STR_INFO-BEGDA_OLD.    " #######
  STR_ERR-ENDDA_OLD = STR_INFO-ENDDA_OLD.    " #######
*----- #############
  APPEND: STR_ERR TO TAB_ERR.
  CLEAR: STR_ERR.
*
ENDFORM.                                   "EDIT_ERR
*&---------------------------------------------------------------------*
*&      FORM  EDIT_ERR_CT : #########
*&---------------------------------------------------------------------*
*       #########################APPEND##
*----------------------------------------------------------------------*
FORM EDIT_ERR_CT.
*----- ##########
  FLG_ERR = CNS_ON.                          " ##########
*----- #########################
  STR_ERR-TABIX     = STR_BDC-TABIX.        " #####
  STR_ERR-KUBUN     = STR_BDC-KUBUN.        " ####
  STR_ERR-PERNR     = STR_BDC-PERNR.        " #####
  STR_ERR-BEGDA     = STR_BDC-BEGDA.        " ####
  STR_ERR-ENDDA     = STR_BDC-ENDDA.        " ####
  STR_ERR-BEGDA_OLD = STR_BDC-BEGDA_OLD.    " #######
  STR_ERR-ENDDA_OLD = STR_BDC-ENDDA_OLD.    " #######
*----- #############
  APPEND: STR_ERR TO TAB_ERR.
  CLEAR: STR_ERR.
*
ENDFORM.                                   "EDIT_ERR_CT
*&---------------------------------------------------------------------*
*&      FORM WRITE_ERR
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM WRITE_ERR.
*----- ##########
  IF CNT_NG > 0.
    FLG_ON_LIST = CNS_ON.
  ENDIF.
*----- #################
  IF FLG_STOP <> CNS_ON.
    PERFORM WRITE_RESULT.
  ENDIF.

ENDFORM.                                                    "WRITE_ERR
*&---------------------------------------------------------------------*
*&      FORM WRITE_RESULT: ######
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM WRITE_RESULT.

  IF CNT_NG <> 0.
    FORMAT INTENSIFIED OFF COLOR COL_NORMAL.
*----- ########
    LOOP AT TAB_ERR INTO STR_ERR.
      PERFORM WRITE_ERR_DETAIL
              USING STR_ERR.
      CLEAR : STR_ERR.
    ENDLOOP.
  ENDIF.
  FLG_NO_HEAD = CNS_ON.
  FORMAT RESET.
*----- #########
  IF FLG_ON_LIST = CNS_ON.
    NEW-PAGE.
  ENDIF.

ENDFORM.                                           " WRITE_RESULT
*&---------------------------------------------------------------------*
*&      FORM WRITE_DETAIL: ######(#######)##
*&---------------------------------------------------------------------*
*       ######(#######)#####
*----------------------------------------------------------------------*
FORM WRITE_ERR_DETAIL
     USING $T_ERR TYPE TYP_ERR.

  WRITE: /001(05) $T_ERR-TABIX
                  NO-SIGN
                  RIGHT-JUSTIFIED.           " ##
  IF     $T_ERR-KUBUN = CNS_BI_INSERT .
    WRITE 008 CNS_H26.                          " ##
  ELSEIF $T_ERR-KUBUN = CNS_BI_COPY   .
    WRITE 008 CNS_H27.                          " #####
  ELSEIF $T_ERR-KUBUN = CNS_BI_MODIFY .
    WRITE 008 CNS_H28.                          " ##
  ELSEIF $T_ERR-KUBUN = CNS_BI_DELIMIT.
    WRITE 008 CNS_H29.                          " ####
  ELSE.
    WRITE 008 $T_ERR-KUBUN.
  ENDIF.
  WRITE:  018     $T_ERR-PERNR,                  " #####
          030(10) $T_ERR-BEGDA,                   " ####
          042(10) $T_ERR-ENDDA,                   " ####
          054(10) $T_ERR-BEGDA_OLD,               " #######
          070(10) $T_ERR-ENDDA_OLD,               " #######
          088 $T_ERR-MESSAGE.                    " ########

ENDFORM.                                      "FORM WRITE_ERR_DETAIL
*&---------------------------------------------------------------------*
*&      FORM WRITE_HEADER: ##############
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM WRITE_HEADER.

  WRITE : /001(255) SY-ULINE.
  FORMAT INTENSIFIED ON COLOR COL_HEADING.

  WRITE: /001 CNS_H60,                          " ##
          008 CNS_H17,                          " ####
          018 CNS_H18,                          " #####
          030 CNS_H20,                          " ####
          042 CNS_H21,                          " ####
          054 CNS_H22,                          " #######
          070 CNS_H23,                          " #######
          088 CNS_H25,                          " #####
          170 SPACE.
  WRITE : /001(255) SY-ULINE.

ENDFORM.                               " WRITE_HEADER
*&---------------------------------------------------------------------*
*&       FORM SET_COMMENT_BI
*&---------------------------------------------------------------------*
*           #############################
*----------------------------------------------------------------------*
FORM SET_COMMENT_BI.

  CMNT_T_2 = CNS_TXT_TET.
  CMNT_S_1 = CNS_TXT_TOU.
  CMNT_S_2 = CNS_TXT_TRN.
  CMNT_S_3 = CNS_TXT_SES.
  CMNT_S_4 = CNS_TXT_SESN.
  CMNT_S_5 = CNS_TXT_MOD.
  CMNT_U_1 = CNS_TXT_CHO.

*****START(#101) ADD:2005/10/01 D.Hayashi
  CMNT_U_4 = CNS_TXT_ENCO.  " '#######'
  CMNT_U_5 = CNS_TXT_FILE.  " '#######'
*****END  (#101) ADD:2005/10/01 D.Hayashi



*****START(#001) DEL:2004/08/03 M.ONO
*  CMNT_U_9 = CNS_TXT_FITY.
*  CMNT_U_2 = CNS_TXT_SERV.
*  CMNT_U_3 = CNS_TXT_CLPC.
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
  CMNT_U_9 = CNS_TXT_FITY.
  CMNT_U_2 = CNS_TXT_SERV.
  CMNT_U_3 = CNS_TXT_CLPC.
*****END  (#001) ADD:2004/08/03 M.ONO

***** START(#101) ADD: 2005/10/01 D.Hayashi
* ##########
  SELECT SINGLE CPCODEPAGE
  FROM ZHRBPJPT_CDPAGE INTO GV_CDPAGE
  WHERE ZZFLGCP = GC_X.

  IF SY-SUBRC = 0.
    P_ICDPG = GV_CDPAGE.
  ELSE.
    MESSAGE I607(ZHRBPJP) WITH TEXT-I99.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 D.Hyashi





ENDFORM.                    " SET_COMMENT_BI
*&---------------------------------------------------------------------*
*&       FORM EDIT_TAB_INFO: TAB_INFO###
*&---------------------------------------------------------------------*
*        TAB_INFILE#####TAB#########TAB_INFO###       *
*----------------------------------------------------------------------*
FORM EDIT_TAB_INFO.
*----- ######
  TYPES: BEGIN OF LKT_SPRIT,                 " ###############
         DATA(120) TYPE C,
         END   OF LKT_SPRIT.
  TYPES: LTT_SPRIT
         TYPE    STANDARD TABLE OF LKT_SPRIT
         WITH    NON-UNIQUE
         DEFAULT KEY
         INITIAL SIZE 8.

*-----  ########################
  DATA : LTAB_SPRIT TYPE LTT_SPRIT.
  DATA : LWK_SPRIT TYPE LKT_SPRIT.

  FIELD-SYMBOLS <FS>.
  DATA: LWK_LEN LIKE SY-FDPOS.

  LOOP AT TAB_UPLOAD INTO STR_UPLOAD.
*----- ####
    SPLIT STR_UPLOAD-DATA AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
                                              INTO TABLE LTAB_SPRIT.
*----- ####
    LOOP AT LTAB_SPRIT INTO LWK_SPRIT.
      ASSIGN COMPONENT SY-TABIX OF STRUCTURE STR_INFO TO <FS>.
      LWK_LEN = STRLEN( LWK_SPRIT-DATA ).
      IF LWK_LEN <> 0.
        MOVE LWK_SPRIT-DATA(LWK_LEN) TO <FS>.
      ENDIF.
      CLEAR : LWK_SPRIT.
    ENDLOOP.

    STR_INFO-ERR = STR_UPLOAD.
    CNT_IN = CNT_IN + 1.                " #########
    APPEND STR_INFO TO TAB_INFO.
    CLEAR : STR_INFO.
  ENDLOOP.

ENDFORM.                               "EDIT_TAB_INFO
*&---------------------------------------------------------------------*
*&      FORM INC_BDC_OPEN
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM INC_BDC_OPEN.
  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
      CLIENT              = SY-MANDT           " ######
      GROUP               = P_SNAME            " ######
      KEEP                = CNS_ON             " ###########
      USER                = SY-UNAME           " ###ID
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
*----- BDC_OPEN###
  IF SY-SUBRC <> 0.
    MESSAGE E601(ZHRBPJP) INTO WK_MSG_CALL.
    " BDC_OPEN###
    FLG_STOP = CNS_ON.
    WRITE /1 WK_MSG_CALL.
    STOP.
  ENDIF.

ENDFORM.                    " FORM INC_BDC_OPEN
*&---------------------------------------------------------------------*
*&      FORM INC_BDC_INSERT
*&---------------------------------------------------------------------*
*       BDC#############
*----------------------------------------------------------------------*
*       -->$_IN_INSERT #############
*----------------------------------------------------------------------*
FORM INC_BDC_INSERT
     USING  VALUE($_IN_TC)  TYPE  TSTC-TCODE.      " #############

  CALL FUNCTION 'BDC_INSERT'
    EXPORTING
      TCODE            = $_IN_TC                  " #############
    TABLES
      DYNPROTAB        = TAB_BDCDATA            " BDC####
    EXCEPTIONS
      INTERNAL_ERROR   = 1
      NOT_OPEN         = 2
      QUEUE_ERROR      = 3
      TCODE_INVALID    = 4
      PRINTING_INVALID = 5
      POSTING_INVALID  = 6
      OTHERS           = 7.

*----- BDC_INSERT OK
  IF SY-SUBRC = 0.
    CNT_OK = CNT_OK + 1.
*----- BDC_INSERT###
  ELSEIF SY-SUBRC <> 0.
    MESSAGE E602(ZHRBPJP) INTO WK_MSG_CALL.      "#####
    "BDC_INSERT###
    FLG_STOP = CNS_ON.
    WRITE /1 WK_MSG_CALL.
    STOP.

  ENDIF.

ENDFORM.                    " INC_BDC_INSERT
*&---------------------------------------------------------------------*
*&      FORM  INC_BDC_CLOSE
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM INC_BDC_CLOSE.

  CALL FUNCTION 'BDC_CLOSE_GROUP'
    EXCEPTIONS
      NOT_OPEN    = 1
      QUEUE_ERROR = 2
      OTHERS      = 3.
  IF SY-SUBRC <> 0.
    FLG_STOP = CNS_ON.
    MESSAGE E603(ZHRBPJP) INTO WK_MSG_CALL.      "#####
    WRITE /1 WK_MSG_CALL.                        "BDC_CLOSE###
    STOP.
  ENDIF.

ENDFORM.                    " INC_BDC_CLOSE
*&---------------------------------------------------------------------*
*&      FORM  GET_FILENAME
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*     #################
*     'CL_GUI_FRONTEND_SERVICES' #####'FILE_OPEN_DIALOG'#####
*     <--$_OT_ERR    ######
*----------------------------------------------------------------------*
FORM GET_FILENAME
     CHANGING VALUE($_OT_ERR)      TYPE C.

*----- ######
  DATA: LWK_FILE TYPE FILETABLE,     "FILE SELECTOR ##########
        LWK_FILTER TYPE STRING,      "TEXT FILES (*.TXT)|*.TXT
        LWK_RC TYPE SY-SUBRC.        "#######

*----- DATA#
  LWK_FILTER = CNS_TXT.

*----- C:\######ID####
  SET PARAMETER ID CNS_GR8 FIELD CNS_PATH.
  SET PARAMETER ID CNS_GR9 FIELD CNS_PATH.

*----- CLASS 'CL_GUI_FRONTEND_SERVICES'#
*               'METHOD 'FILE_OPEN_DIALOG'
  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = CNS_T01          "#########
      FILE_FILTER             = LWK_FILTER       "######
    CHANGING
      FILE_TABLE              = LWK_FILE         "###########
      RC                      = LWK_RC           "#######
    EXCEPTIONS
      FILE_OPEN_DIALOG_FAILED = 1
      CNTL_ERROR              = 2
      ERROR_NO_GUI            = 3
      NOT_SUPPORTED_BY_GUI    = 4
      OTHERS                  = 5.

  IF SY-SUBRC <> 0.                              "#######
    $_OT_ERR = CNS_ON.                           " ########
  ELSE.
    READ TABLE LWK_FILE INDEX 1 INTO P_FILEIN.   "#######
  ENDIF.

*----- SPACE######ID#SET
  SET PARAMETER ID CNS_GR8 FIELD SPACE.
  SET PARAMETER ID CNS_GR9 FIELD SPACE.
ENDFORM.                                       "GET_FILENAME
*&---------------------------------------------------------------------*
*&      FORM BDC_DYNPRO  :  #####
*&---------------------------------------------------------------------*
*       ############################
*----------------------------------------------------------------------*
*       -->$_IN_PROGRAM
*       -->$_IN_DYNPRO
*----------------------------------------------------------------------*
FORM BDC_DYNPRO
     USING VALUE($_IN_PROGRAM) TYPE BDCDATA-PROGRAM " #####ID
           VALUE($_IN_DYNPRO)  TYPE BDCDATA-DYNPRO. " ####

  CLEAR STR_BDCDATA .
  STR_BDCDATA-PROGRAM  = $_IN_PROGRAM.
  STR_BDCDATA-DYNPRO   = $_IN_DYNPRO.
  STR_BDCDATA-DYNBEGIN = CNS_ON.
  APPEND STR_BDCDATA TO TAB_BDCDATA .

ENDFORM.                                          " BDC_DYNPRO
*&---------------------------------------------------------------------*
*&      FORM  BDC_FIELD  :  #####
*&---------------------------------------------------------------------*
*       #############################
*----------------------------------------------------------------------*
*       -->$_IN_FNAM
*       -->$_IN_FVAL
*----------------------------------------------------------------------*
FORM BDC_FIELD
     USING VALUE($_IN_FNAM) TYPE BDCDATA-FNAM       " ###
           VALUE($_IN_FVAL) TYPE ANY.               " BDC###

  CLEAR STR_BDCDATA .
  STR_BDCDATA-FNAM = $_IN_FNAM.
  STR_BDCDATA-FVAL = $_IN_FVAL.

*----- #######################
  SHIFT STR_BDCDATA-FVAL LEFT DELETING LEADING SPACE.
  APPEND STR_BDCDATA TO TAB_BDCDATA.

ENDFORM.                                           " BDC_FIELD
*&---------------------------------------------------------------------*
*&      FORM  CALL_TRAN  :  #############
*&---------------------------------------------------------------------*
*       #################
*----------------------------------------------------------------------*
*       -->$_IN_TC      #############
*       -->$_IN_MODE    #####
*       -->$_IN_UPDATE  #####
*----------------------------------------------------------------------*
FORM CALL_TRAN
     USING    VALUE($_IN_TC)     TYPE TSTC-TCODE    " #############
              VALUE($_IN_MODE)   TYPE C             " #####
              VALUE($_IN_UPDATE) TYPE C.             " #####

*----- #############
*----- ######
  DATA: LWK_CTU_PARAMS TYPE CTU_PARAMS.
  LWK_CTU_PARAMS-DEFSIZE = CNS_ON.            " ##Dynpro### = on
  LWK_CTU_PARAMS-DISMODE = $_IN_MODE.           " #####
  LWK_CTU_PARAMS-UPDMODE = $_IN_UPDATE.         " ##########

*----- #############
  CALL TRANSACTION   $_IN_TC                    " #################
       USING         TAB_BDCDATA              " #############TBL
       OPTIONS  FROM LWK_CTU_PARAMS.           " BI#####

  IF SY-SUBRC = 0.
    CNT_OK = CNT_OK + 1.
*----- ########0###
  ELSEIF SY-SUBRC <> 0.
    CNT_NG = CNT_NG + 1.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO WK_MSG_CALL.
    STR_ERR-MESSAGE = WK_MSG_CALL.
    PERFORM EDIT_ERR_CT.
  ENDIF.
ENDFORM.                               " CALL_TRAN
*&---------------------------------------------------------------------*
*&      FORM  FILE_UPLOAD
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*       -->$_IN_P_SERVER
*       -->$_IN_FILEPATH
*----------------------------------------------------------------------*
*****START(#001) DEL:2004/08/03 M.ONO
*FORM FILE_UPLOAD
*     USING  VALUE($_IN_FILEPATH) LIKE RLGRAP-FILENAME.
*  " ########
**             VALUE($_IN_P_SERVER) TYPE C.             " #############
**                                                     "<#########>
*
*
**######################
**#########################
***----- ###########
**  IF $_IN_P_SERVER = CNS_ON.
**    PERFORM UL_FM_SERVER                    " <###########>
**            USING    $_IN_FILEPATH.            " ########
**  ELSE.
*
**----- ######PC######
*  PERFORM UL_FM_CLIENT                    " <############>
*          USING    $_IN_FILEPATH.            " ########
**  ENDIF.
*
*ENDFORM.                               " FILE_UPLOAD
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
FORM FILE_UPLOAD
     USING  VALUE($_IN_FILEPATH) LIKE RLGRAP-FILENAME
  " ########
             VALUE($_IN_P_SERVER) TYPE C.             " #############
  "<#########>


*----- ###########
  IF $_IN_P_SERVER = CNS_ON.
    PERFORM UL_FM_SERVER                    " <###########>
            USING    $_IN_FILEPATH.            " ########
  ELSE.

*----- ######PC######
    PERFORM UL_FM_CLIENT                    " <############>
            USING    $_IN_FILEPATH.            " ########
  ENDIF.

ENDFORM.                               " FILE_UPLOAD
*****END  (#001) ADD:2004/08/03 M.ONO

*&---------------------------------------------------------------------*
*&      Form  UL_FM_SERVER  :  ############
*&---------------------------------------------------------------------*
*       #############################
*----------------------------------------------------------------------*
*      --> $_IN_FILEPATH
*----------------------------------------------------------------------*
*****START(#001) DEL:2004/08/03 M.ONO
*FORM UL_FM_SERVER
*     USING   VALUE($_IN_FILEPATH) LIKE RLGRAP-FILENAME.
**  " ########
***----- ##########
*  OPEN DATASET $_IN_FILEPATH IN LEGACY TEXT MODE FOR INPUT. "4.7#
***----- ############
*  IF SY-SUBRC <> 0.                           " #########0####
*    MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
**    " ##################
*    FLG_STOP = CNS_ON.
*    WRITE /1 WK_MSG_CALL.
*    STOP.                                        "####
*  ENDIF.
**
***----- ####################################
*  DO.
*    READ DATASET $_IN_FILEPATH INTO STR_UPLOAD.
*    IF SY-SUBRC = 0.
*      APPEND STR_UPLOAD TO TAB_UPLOAD.      " ####################
*      CLEAR  STR_UPLOAD.
*    ELSE.
*      IF SY-SUBRC <> 0.                        " #########0####
*        CLOSE DATASET $_IN_FILEPATH.              "##########
*        EXIT.                                  " DO#######
*      ELSE.
*        MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
**        " ##################
*        FLG_STOP = CNS_ON.
*        WRITE /1 WK_MSG_CALL.
*        STOP.                                        "####
*      ENDIF.
*    ENDIF.
*  ENDDO.
*
*ENDFORM.                                    " UL_FM_SERVER
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
FORM UL_FM_SERVER
     USING   VALUE($_IN_FILEPATH) LIKE RLGRAP-FILENAME.
  " ########
*****START(#101) ADD:2004/08/03 D.Hayashi
*----- ##########
*OPEN DATASET $_IN_FILEPATH IN LEGACY TEXT MODE FOR INPUT. "4.7#
*****END  (#101) DEL:2004/08/03 D.Hayashi

*****START(#101) ADD: 2005/10/01 D.Hayashi
  CATCH SYSTEM-EXCEPTIONS CONVT_CODEPAGE      = 1
                          CONVT_CODEPAGE_INIT = 2
                          OTHERS              = 3.

    IF GV_ZZFLGUC = GC_X. "##########ON
      OPEN DATASET $_IN_FILEPATH IN TEXT MODE ENCODING UTF-8 FOR INPUT.
    ELSE.
      OPEN DATASET $_IN_FILEPATH IN LEGACY TEXT MODE CODE PAGE P_ICDPG
      FOR INPUT.
    ENDIF.
    "########
*****END   (#101) ADD:2005/10/01 D.Hayashi


*----- ############
    IF SY-SUBRC <> 0.                           " #########0####
      MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
      " ##################
      FLG_STOP = CNS_ON.
      WRITE /1 WK_MSG_CALL.
      STOP.                                        "####
    ENDIF.

*----- ####################################
    DO.
      READ DATASET $_IN_FILEPATH INTO STR_UPLOAD.
      IF SY-SUBRC = 0.
        APPEND STR_UPLOAD TO TAB_UPLOAD.      " ####################
        CLEAR  STR_UPLOAD.
      ELSE.
        IF SY-SUBRC <> 0.                        " #########0####
          CLOSE DATASET $_IN_FILEPATH.              "##########
          EXIT.                                  " DO#######
        ELSE.
          MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
          " ##################
          FLG_STOP = CNS_ON.
          WRITE /1 WK_MSG_CALL.
          STOP.                                        "####
        ENDIF.
      ENDIF.
    ENDDO.
***** START(#101) ADD: 2005/10/01 D.Hayashi
  ENDCATCH.

  IF SY-SUBRC <> 0.
    FLG_STOP = GC_FLG_Y.
    CLEAR WK_MSG_CALL.
    MESSAGE E634(ZHRBPJP) INTO WK_MSG_CALL.   " #######
    "#######################
    WRITE /1 WK_MSG_CALL.                     " #######
    STOP.
  ENDIF.
*****E N D(#101) DEL: 2005/10/01 D.Hayashi


ENDFORM.                                    " UL_FM_SERVER
*****END  (#001) ADD:2004/08/03 M.ONO
*&---------------------------------------------------------------------*
*&      FORM UL_FM_CLIENT  :  ######PC########
*&---------------------------------------------------------------------*
*         ################PC###############
*----------------------------------------------------------------------*
*      -->$_IN_FILEPATH
*----------------------------------------------------------------------*
FORM UL_FM_CLIENT
     USING    VALUE($_IN_FILEPATH) LIKE RLGRAP-FILENAME.
  " ########
*----- ######
  DATA : LWK_FILENAME TYPE STRING.
***** START(#101) ADD: 2005/10/01 D.Hayashi
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 D.Hayashi
  LWK_FILENAME = P_FILEIN.
***** START(#101) ADD: 2005/10/01 D.Hayashi
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 D.Hayashi


  LWK_FILENAME = $_IN_FILEPATH.

*----- ##########
  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LWK_FILENAME   " #####
      FILETYPE                = CNS_FTYPE      " #######
      HAS_FIELD_SEPARATOR     = CNS_NAME       " SEPARATOR "4.7#
***** START(#101) ADD: 2005/10/01 D.Hayashi
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM               = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 D.Hayashi
    TABLES
      DATA_TAB                = TAB_UPLOAD     " ##########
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

  IF SY-SUBRC <> 0.
    MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
    "##################
    FLG_STOP = CNS_ON.
    WRITE /1 WK_MSG_CALL.
    STOP.                                        "####
  ENDIF.

ENDFORM.                               " UL_FM_CLIENT
*&---------------------------------------------------------------------*
*&      Form  INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM INPUT_SCREEN_CONTROL.

  IF  P_BI = CNS_ON.
    PERFORM CHANGE_INPUT_STAT
            USING '001'                  "######
                  CNS_PARA_1.            "###
    PERFORM CHANGE_INPUT_STAT
            USING '002'                  "#####
                  CNS_PARA_0.            "####
    IF P_SNAME IS INITIAL.
      P_SNAME = SY-REPID+8(8).             "###########
    ENDIF.
*----- ################
  ELSE.
    PERFORM CHANGE_INPUT_STAT
            USING '001'                  "######
                  CNS_PARA_0.            "####
    PERFORM CHANGE_INPUT_STAT
            USING '002'                  "#####
                  CNS_PARA_1.            "###
    IF P_MODE IS INITIAL.
      P_MODE = CNS_MODE_N.                 "##########
    ENDIF.
  ENDIF.

***** START(#101) ADD: 2005/10/01 D.Hayashi
*&---------------------------------------------------------------------*
*&        ############
*&---------------------------------------------------------------------*
* ################
  IF P_ICDPG IS NOT INITIAL.
    SELECT SINGLE CPCOMMENT FROM ZHRBPJPT_CDPAGE
                  INTO (GV_ICPCOMMENT)
                  WHERE CPCODEPAGE = P_ICDPG.
    P_ICPTXT = GV_ICPCOMMENT.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 D.Hayashi




ENDFORM.                    " INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*&      Form  change_input_stat
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->$_IN_MODID   MODIFY ID
*      -->$_IN_STATUS  SCREEN-INPUT#####
*----------------------------------------------------------------------*
FORM CHANGE_INPUT_STAT
     USING VALUE($_IN_MODID)  TYPE C
           VALUE($_IN_STATUS) TYPE C.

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

ENDFORM.                        "CHANGE_INPUT_STAT
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM CHECK_PARAMETERS.

  IF P_BI = CNS_ON.                      "##########
    IF P_SNAME IS INITIAL.
      SET CURSOR FIELD CNS_P_SNAME.
      MESSAGE E610(ZHRBPJP) WITH TEXT-009.
      "###############
    ENDIF.
  ELSE.                                   "CALL TRANSACTION###
    IF P_MODE IS INITIAL.
      SET CURSOR FIELD CNS_P_MODE.
      MESSAGE E610(ZHRBPJP) WITH TEXT-010.
      "##############
    ENDIF.
  ENDIF.



ENDFORM.                    " CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*&      FORM EDIT_GAMEN
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM EDIT_GAMEN.

*----- ######
  DATA: LWK_BEGDA(8) TYPE C ,            " #######
        LWK_ENDDA(8) TYPE C ,            " #######
        LWK_OKCODE   TYPE BDCDATA-FVAL.  " OKCODE###

  CLEAR   TAB_BDCDATA.
  REFRESH TAB_BDCDATA.

*----- ##########
  CASE    STR_BDC-KUBUN.
    WHEN  CNS_BI_INSERT.                                    " #####'1'
      LWK_BEGDA  = STR_BDC-BEGDA.               " ####
      LWK_ENDDA  = STR_BDC-BEGDA.               " ####
      LWK_OKCODE = CNS_OK_INSERT.                " OKCODE
    WHEN  CNS_BI_COPY.                           " ########'2'
      LWK_BEGDA  = STR_BDC-BEGDA_OLD.
      LWK_ENDDA  = STR_BDC-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_COPY.
    WHEN  CNS_BI_MODIFY.                                    " #####'3'
      LWK_BEGDA  = STR_BDC-BEGDA_OLD.
      LWK_ENDDA  = STR_BDC-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_MODIFY.
    WHEN  CNS_BI_DELIMIT.                        " #######'4'
      LWK_BEGDA  = STR_BDC-BEGDA_OLD.
      LWK_ENDDA  = STR_BDC-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_DELIMIT.
    WHEN OTHERS.
  ENDCASE.

*----- ####
  PERFORM BDC_DYNPRO                            " <########>
          USING  'SAPMP50A' '1000'.              " ######
  PERFORM BDC_FIELD:                            " <#########>
          USING  'RP50G-PERNR' STR_BDC-PERNR,    " #####
          USING  'RP50G-SUBTY' ' ',    " #####
          USING  'RP50G-BEGDA' LWK_BEGDA,        " #####
          USING  'RP50G-ENDDA' LWK_ENDDA,        " #####
          USING  'RP50G-CHOIC' CNS_ITYNR,        " #########
          USING  'BDC_OKCODE'  LWK_OKCODE.       " OKCODE

*----- ####
  IF STR_BDC-KUBUN = CNS_BI_DELIMIT.            " ####
    PERFORM EDIT_KUBUN4 .                       " #####'4'###
  ELSE.
    PERFORM EDIT_BDC.                            " #################
  ENDIF.

ENDFORM.                               " FORM EDIT_GAMEN
*&---------------------------------------------------------------------*
*&      FORM EDIT_KUBUN4 : ###############
*&---------------------------------------------------------------------*
*       #### ='4'(####)#######################        *
*----------------------------------------------------------------------*
FORM EDIT_KUBUN4.

*----- ########
  DATA: LWK_ENDDA  TYPE D.              " #########(####)

  LWK_ENDDA = STR_BDC-ENDDA.
  LWK_ENDDA = LWK_ENDDA + 1.                                " ##### + 1


  PERFORM BDC_DYNPRO                          " <########>
          USING  'MP014200' '3000'.            " ######
  PERFORM BDC_FIELD:                          " <#########>
          USING  'RP50M-ABGRD' LWK_ENDDA,       " ####
          USING  'RP50M-PAGEA' WK_PAGEA,        " ##########
          USING  'BDC_OKCODE'  CNS_OK_ENTER.    " OK####(Enter##)
  PERFORM BDC_DYNPRO                          " <########>
          USING   'MP014200' '3000'.            " ######
  PERFORM BDC_FIELD:                          " <#########>
          USING  'RP50M-SELE2(01)' 'X',         " ######
          USING  'BDC_OKCODE'  CNS_OK_DLIM.     " OK####

ENDFORM.                     "  EDIT_KUBUN4
*&---------------------------------------------------------------------*
*&      FORM  BDC_EXE
*&---------------------------------------------------------------------*
*       ####
*----------------------------------------------------------------------*
FORM BDC_EXE.
*----- ########
  IF P_BI = CNS_ON.
    PERFORM INC_BDC_INSERT
            USING    CNS_TRC .            " #######
*----- ##############
  ELSE.
    PERFORM CALL_TRAN                     " <##############>
            USING    CNS_TRC              " #############
                     P_MODE               " #####
                     CNS_CT_SYNC.          " ##################
  ENDIF.
ENDFORM.               " BDC_EXE
