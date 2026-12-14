*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_10007
*&
*&                                                                     *
*&---------------------------------------------------------------------*
*& ##### : #############
*& ###     : YASUSHI SYOJI
*& ####   : 2004/3/12
*& ####   :
*& ####   :
*&---------------------------------------------------------------------*
*& ####&
*&   ######(TAB##)###########
*&   #########################
*&
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###       ####
*& ##  2004/03/12              Y.SYOJI
*& #001  2004/08/03  VISK900098  M.ONO        ######
*& #101  2005/10/01  VISK900691  N.MURAMATSU  UNICODE##
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PA_10007 NO STANDARD PAGE HEADING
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
*&----------------------------------*
*  ####### ##
*-----------------------------------*
*&----------------------------------*
*  #### ##
*-----------------------------------*
TABLES SSCRFIELDS.
*&----------------------------------*
*  ###### ###
*-----------------------------------*
*----- ####################
TYPES: BEGIN OF KT_INFO,
        KUBUN(01)      TYPE C,            " ####
        PERNR(08)      TYPE C,            " #####
        BEGDA(08)      TYPE C,            " #####
        SUBTY(04)      TYPE C,            " #######
        STDAZ(05)      TYPE C,            " ###
        ANZHL(05)      TYPE C,            " ##
        EITXT(08)      TYPE C,            " ##
        BETRG(11)      TYPE C,            " ##
        WAERS(05)      TYPE C,            " #####
        AUFKZ(01)      TYPE C,            " ####
        BWGRL(13)      TYPE C,            " ##
        TRFGR(08)      TYPE C,            " #######
        TRFST(02)      TYPE C,            " ###
        OTYPE(02)      TYPE C,            " #####
        PLANS(08)      TYPE C,            " ###
        VERSL(01)      TYPE C,            " ######
        PRAKN(02)      TYPE C,            " #####(##)
        PRAKZ(04)      TYPE C,            " #####(##)
        EXBEL(08)      TYPE C,            " ######
        BEGDA_OLD(08)  TYPE C,            " ########
        ERR(200)       TYPE C,            " ##########
        MESSAGE(100)   TYPE C,           " #######
        FLG(001)       TYPE C,
       END OF KT_INFO.
*----- ###########
TYPES: BEGIN OF KT_ERR,
        KUBUN(01)      TYPE C,            " #######
        PERNR(08)      TYPE C,            " #####
        SUBTY(04)      TYPE C,            " #######
        BEGDA(08)      TYPE C,            " ####
        BEGDA_OLD(08)  TYPE C,            " #######
        KEKKA(06)      TYPE C,            " ####
        MESSAGE(100)   TYPE C,            " #######
        TABIX          TYPE I,            " #####
       END   OF KT_ERR.
*-----  ##########
TYPES: BEGIN OF KT_UPLOAD,
        DATA(1000) TYPE C,
       END   OF KT_UPLOAD.
*----- #######
TYPES  TT_UPLOAD
       TYPE    STANDARD TABLE OF KT_UPLOAD " ##
       WITH    NON-UNIQUE
       DEFAULT KEY
       INITIAL SIZE 100.
*&---------------------------------*
* ##### ###
*----------------------------------*
* ###### : ##################
SELECTION-SCREEN BEGIN OF BLOCK FR_U_1
                 WITH FRAME TITLE CMNT_U_1.      " ####

*****START(#001) DEL:2004/08/03 M.ONO
*SELECTION-SCREEN BEGIN OF LINE.
*SELECTION-SCREEN COMMENT (29) CMNT_L_1.      "########
*SELECTION-SCREEN POSITION 33.
*PARAMETERS P_PC_U RADIOBUTTON GROUP RA_U DEFAULT 'X'." ######PC
*SELECTION-SCREEN COMMENT 36(14) CMNT_U_3     " ######PC
*                                FOR FIELD P_PC_U.
*SELECTION-SCREEN POSITION 57.
*PARAMETERS P_SERV_U RADIOBUTTON GROUP RA_U.  " R/3####
*SELECTION-SCREEN COMMENT 60(11) CMNT_U_2     " R/3####
*                                FOR FIELD P_SERV_U.
*SELECTION-SCREEN END OF LINE.
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29) CMNT_L_1.      "########
SELECTION-SCREEN POSITION 33.
PARAMETERS P_PC_U RADIOBUTTON GROUP RA_U DEFAULT 'X'." ######PC
SELECTION-SCREEN COMMENT 36(14) CMNT_U_3     " ######PC
                                FOR FIELD P_PC_U.
SELECTION-SCREEN POSITION 57.
PARAMETERS P_SERV_U RADIOBUTTON GROUP RA_U.  " R/3####
SELECTION-SCREEN COMMENT 60(11) CMNT_U_2     " R/3####
                                FOR FIELD P_SERV_U.
SELECTION-SCREEN END OF LINE.
*****END  (#001) ADD:2004/08/03 M.ONO

* #######
PARAMETERS P_FNAM_U TYPE RLGRAP-FILENAME     " #######
                              OBLIGATORY.

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
* #######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (14) CMNT_U_4.
SELECTION-SCREEN POSITION 33.
PARAMETERS P_ICDPG TYPE CPCODEPAGE           "#######
                        OBLIGATORY
                        MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(40) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
SELECTION-SCREEN END OF LINE.
*--####
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

SELECTION-SCREEN BEGIN OF LINE.

SELECTION-SCREEN COMMENT 1(10) CMNT_T_1      " #####
                               FOR FIELD P_TEST.
SELECTION-SCREEN POSITION 33.
PARAMETERS P_TEST AS CHECKBOX DEFAULT 'X'." #####
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END   OF BLOCK FR_U_1.

SELECTION-SCREEN BEGIN OF BLOCK CHOICE_1 WITH FRAME TITLE CMNT_S_1.

*----- #######
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS : P_SES RADIOBUTTON GROUP GRP DEFAULT 'X' USER-COMMAND UC1.
SELECTION-SCREEN COMMENT 4(20) CMNT_S_3         " #######
                               FOR FIELD P_SES.
SELECTION-SCREEN END OF LINE.
*----- ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) CMNT_S_4.         " ######
SELECTION-SCREEN POSITION 23.
PARAMETERS: P_SNAME TYPE APQI-GROUPID
            MODIF ID 001.
SELECTION-SCREEN END OF LINE.
*----- ##########
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS:  P_TRAN RADIOBUTTON GROUP GRP.
SELECTION-SCREEN COMMENT 4(20) CMNT_S_2     " ##########
                 FOR FIELD P_TRAN.
SELECTION-SCREEN END   OF LINE.
* #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(10) CMNT_S_5.   "#####
SELECTION-SCREEN POSITION 23.
PARAMETERS: P_MODE TYPE BDC_STRUC-BDCMODE VALUE CHECK
            MODIF ID 002.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK CHOICE_1.

*&---------------------------------*
* ###### ###
*----------------------------------*
*----- #######
DATA : TAB_UPLOAD TYPE STANDARD TABLE OF KT_UPLOAD.
*----- ######################
DATA : TAB_BDCDATA TYPE STANDARD TABLE OF BDCDATA.
*----- ######
DATA : TAB_INFO TYPE STANDARD TABLE OF KT_INFO.
*----- ########
DATA : TAB_ERR TYPE STANDARD TABLE OF KT_ERR.
*&---------------------------------*
* ### ###
*----------------------------------*
*----- ####
DATA : STR_UPLOAD TYPE KT_UPLOAD.
*----- ##################
DATA : STR_BDCDATA TYPE BDCDATA.
*----- #####
DATA : STR_INFO TYPE KT_INFO.
*----- ######
DATA : STR_ERR TYPE KT_ERR.
*&---------------------------------*
* ## ###
*----------------------------------*
DATA : WK_ERR_FLG(01)      TYPE C,        " ######
       WK_DATE             TYPE PA2010-BEGDA,
       WK_MSG_CALL(200)    TYPE C,        "#####
       WK_TABIX(05)        TYPE C.
*&---------------------------------*
* ###### ###
*----------------------------------*
DATA : CNT_LINE            TYPE I,       "########
       CNT_IN              TYPE I,       " ########
       CNT_NG              TYPE I,       " ########
       CNT_OK              TYPE I.       " #########
*&---------------------------------*
* ##### ###
*----------------------------------*
DATA : FLG_NO_HEAD         TYPE C,       " ########
       FLG_ON_LIST         TYPE C,       " ##############
       FLG_ERR             TYPE C,       " ######
       FLG_STOP            TYPE C,       " ####
       FLG_OPEN            TYPE C.       " #####OPEN
*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS :
*----- FlAG #########
      CNS_ON(1)            TYPE C VALUE 'X',
*----- BATCH INPUT #####
      CNS_BI_INSERT(1)     TYPE C VALUE '1', "##
      CNS_BI_COPY(1)       TYPE C VALUE '2', "#####
      CNS_BI_MODIFY(1)     TYPE C VALUE '3', "##
      CNS_BI_DELETE(1)     TYPE C VALUE '5', "##
*----- BATCH INPUT # OKCODE
      CNS_OK_INSERT(5)     TYPE C VALUE '=INS',  "##
      CNS_OK_COPY(5)       TYPE C VALUE '=COP',  "#####
      CNS_OK_MODIFY(5)     TYPE C VALUE '=MOD',  "##
      CNS_OK_DELETE(5)     TYPE C VALUE '=DEL',  "## ##( 1## )
      CNS_OK_SAVE(5)       TYPE C VALUE '=UPD',  "#### ( 2## )
      CNS_OK_UPDL(5)       TYPE C VALUE '=UPDL', "#### ( 2## )
*----- CALL TRANSACTION ######
      CNS_CT_SYNC          TYPE C VALUE 'S', "####
*----- ##
      CNS_H17(08)          TYPE C VALUE '####' ,
      CNS_H18(10)          TYPE C VALUE '#####',
      CNS_H31(14)          TYPE C VALUE '#######',
      CNS_H20(10)          TYPE C VALUE '#####',
      CNS_H22(12)          TYPE C VALUE '######',
      CNS_H25(10)          TYPE C VALUE '#####',
      CNS_H26(04)          TYPE C VALUE '##',
      CNS_H27(10)          TYPE C VALUE '#####',
      CNS_H28(04)          TYPE C VALUE '##',
      CNS_H30(04)          TYPE C VALUE '##',
      CNS_H60(04)          TYPE C VALUE 'LINE',
*----- ########
      CNS_T01              TYPE STRING  VALUE '########',
      "####
      CNS_PATH(03)         TYPE C  VALUE 'C:\',  "######
      CNS_TXT(30)          TYPE C  VALUE
      '######## (*.TXT)|*.TXT',
      CNS_GR8(03)          TYPE C  VALUE 'GR8',
      CNS_GR9(03)          TYPE C  VALUE 'GR9',
*----- #########
      CNS_TXT_FITY(16)     TYPE C  VALUE '########',
      CNS_TXT_TET(10)      TYPE C  VALUE '#####',
      CNS_TXT_TOU(12)      TYPE C  VALUE '######' ,
      CNS_TXT_TRN(20)      TYPE C  VALUE '##########' ,
      CNS_TXT_SES(14)      TYPE C  VALUE '#######' ,
      CNS_TXT_SESN(12)     TYPE C  VALUE '######' ,
      CNS_TXT_MOD(10)      TYPE C  VALUE '#####' ,
      CNS_TXT_CHO(08)      TYPE C  VALUE '####' ,

*****START(#101) ADD:2005/10/01 N.MURAMATSU
      GC_TXT_UCODE(14) TYPE C VALUE '#######',
*****START(#101) ADD:2005/10/01 N.MURAMATSU

*****START(#001) DEL:2004/08/03 M.ONO
*      CNS_TXT_SERV(14)     TYPE C  VALUE 'R/3####' ,
*      CNS_TXT_CLPC(16)     TYPE C  VALUE '######PC' ,
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
      CNS_TXT_SERV(14)     TYPE C  VALUE 'R/3####' ,
      CNS_TXT_CLPC(16)     TYPE C  VALUE '######PC' ,
*****END  (#001) ADD:2004/08/03 M.ONO

*----- ##########
      CNS_PARA_0(1)        TYPE C  VALUE '0',      " ####
      CNS_PARA_1(1)        TYPE C  VALUE '1',      " ####
      CNS_P_SNAME(07)      TYPE C VALUE 'P_SNAME', " ######
      CNS_P_MODE(06)       TYPE C VALUE 'P_MODE',  " #####
      CNS_ONLI(04)         TYPE C VALUE 'ONLI',    " #####:##
*----- #########
       CNS_SKIP(11)   TYPE C      VALUE '         - ',
*----- #####
      CNS_MODE_N(1)        TYPE C  VALUE 'N',     "###
      CNS_FTYPE(10)        TYPE C  VALUE 'ASC',   "#######ASC
      CNS_SEPA(01)         TYPE C  VALUE SPACE,   "SEPARATOR
      CNS_TRC              TYPE TSTC-TCODE  VALUE 'PA30',
                                               " #############'PA30'
      CNS_STAT2            TYPE P0000-STAT2 VALUE '0',
                                                " ##########0##
      CNS_ITYNR(04)        TYPE C VALUE '2010',    "#########
      CNS_MOLGA(02)        TYPE C VALUE '22',      "######
*----- #######
      CNS_KUBUN(04)        TYPE C VALUE '1235',    "########
      CNS_PRIOD(01)    TYPE C VALUE '.',         " ####(###)
      CNS_MINUS(01)     TYPE C VALUE '-',         " ####
      CNS_ZERO(01)      TYPE C VALUE '0'.         " ###

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
*-----UNICODE###
DATA: GV_CDPAGE         TYPE CPCODEPAGE,                       " ######
      GV_ZZFLGUC        TYPE ZHRBPJPT_CDPAGE-ZZFLGUC,          " UC##
      GV_ZZFLGSV        TYPE ZHRBPJPT_CDPAGE-ZZFLGSV,          " #######
      GV_ICPCOMMENT     TYPE ZHRBPJPT_CDPAGE-CPCOMMENT.        " ######

CONSTANTS:GC_FLG_Y(1)   TYPE C VALUE 'Y',            " Yes
          GC_MCLASS(7)    TYPE C VALUE 'ZHRBPJP'.    "########
***** E N D(#101) ADD: 2005/10/01 N.MURAMASU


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
*----- ###########
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FNAM_U.
  PERFORM INC_GET_FILENAME                 " ###########
           CHANGING WK_ERR_FLG.
  IF NOT ( WK_ERR_FLG IS INITIAL ).
    EXIT.
  ENDIF.

AT SELECTION-SCREEN OUTPUT.
  PERFORM INPUT_SCREEN_CONTROL.     "######

AT SELECTION-SCREEN.
  IF SSCRFIELDS-UCOMM = CNS_ONLI.
    PERFORM CHECK_PARAMETERS.       " ############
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
  IF P_SERV_U = CNS_ON AND GV_ZZFLGSV <> CNS_ON. "########ON
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E633(ZHRBPJP).
    "##################
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.

*****START(#001) DEL:2004/08/03 M.ONO
**----- ############
*  PERFORM FILE_UPLOAD                  " ########
*          USING   P_FNAM_U.             " #########
**                  P_SERV_U.            " R/3#########
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
*----- ############
  PERFORM FILE_UPLOAD                  " ########
          USING   P_FNAM_U             " #########
                  P_SERV_U.            " R/3#########
*****END  (#001) ADD:2004/08/03 M.ONO

*----- 0#####
  PERFORM CHECK_ZERO.
*----- #####################
  PERFORM EDIT_TAB_INFO.              " <#####################>

*----------------------------------------------------------------------*
*    ##############
*----------------------------------------------------------------------*
  LOOP AT TAB_INFO INTO STR_INFO.

    WK_TABIX = SY-TABIX.
*----- ###########
    PERFORM DATA_CHECK.
*----- BDC#######
    IF P_TEST IS INITIAL                " ####
      AND FLG_ERR IS INITIAL.           " ############
      IF P_SES = CNS_ON
      AND FLG_OPEN IS INITIAL.         " #######
        PERFORM INC_BDC_OPEN.          " BDC#######
      ENDIF.
    ENDIF.
*----- SESSION/CALL TRANZACTION
    PERFORM BDC_EXE.

  ENDLOOP.

*----- BDC#######
  IF FLG_OPEN = CNS_ON.                 " #####OPEN###
    PERFORM INC_BDC_CLOSE.              " BDC#######
  ENDIF.
*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
* ##############END-OF-SELECTION###
  CHECK FLG_STOP IS INITIAL.            " ##########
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
                CNS_SKIP                   " ######(##)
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
  CLEAR FLG_ERR.
*----- ############
  PERFORM FIRST_SCREEN_CHECK.
*----- ############
  IF FLG_ERR <> CNS_ON.
    PERFORM OTHER_INFO_CHECK.
  ENDIF.
ENDFORM.                                      "DATA_CHECK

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
*----- #######'5'###########
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN <> CNS_BI_DELETE.
      PERFORM NEW_BEGDA_CHECK.
    ENDIF.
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
      WHEN 5.                                " ###
        WK_DATE = STR_INFO-BEGDA_OLD.        " ######
    ENDCASE.
  ENDIF.

*----- #####(#######)####
  IF FLG_ERR <> CNS_ON.
    PERFORM SUBTY_CHECK.
  ENDIF.

*----- ######
*----- ##'5'#########
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN <> CNS_BI_DELETE.
      PERFORM ZAISEKI_CHECK.
    ENDIF.
  ENDIF.

*----- ##########
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN <> CNS_BI_INSERT.
      PERFORM RECORD_CHECK.
    ENDIF.
  ENDIF.
ENDFORM.                                      "FORM FIRST_SCREEN_CHECK.
*&--------------------------------------------------------------------*
*&      Form  MODIFICATION_TYPE_CHECK
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
FORM MODIFICATION_TYPE_CHECK.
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
*&      Form  NO_OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*       ###################
*---------------------------------------------------------------------*
FORM NO_OLD_DATE_CHECK .
*----- #####1:##
  IF   STR_INFO-BEGDA_OLD IS NOT INITIAL.           " ########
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
  IF STR_INFO-BEGDA_OLD IS INITIAL.
*   ######
    CASE STR_INFO-KUBUN.
      WHEN 2.
        LWK_TEXT = TEXT-026.                 " #####
      WHEN 3.
        LWK_TEXT = TEXT-027.                 " ##
      WHEN 5.
        LWK_TEXT = TEXT-028.                 " ##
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
ENDFORM.                    " OLD_DATE_CHECK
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
*&      Form  SUBTY_CHECK
*&--------------------------------------------------------------------*
*       #####################
*---------------------------------------------------------------------*
FORM SUBTY_CHECK.
*----- #########
  DATA: LSTR_T512Z TYPE T512Z.          " HR ####################
*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_INIT
            USING    STR_INFO-SUBTY
                     TEXT-003.          " #####
*----- #############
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
*&      Form  RECORD_CHECK
*&--------------------------------------------------------------------*
*       ############
*---------------------------------------------------------------------*
FORM RECORD_CHECK .
*----- #########
  DATA:  LSTR_PA2010    TYPE PA2010.               " ##### JP
*----- ###############
  SELECT * FROM PA2010 INTO LSTR_PA2010
                       UP TO 1 ROWS
           WHERE PERNR = STR_INFO-PERNR
             AND SUBTY = STR_INFO-SUBTY
             AND BEGDA = STR_INFO-BEGDA_OLD.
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
*&    FORM OTHER_INFO_CHECK
*&--------------------------------------------------------------------*
*     ################
*---------------------------------------------------------------------*
FORM OTHER_INFO_CHECK.

*----- ##############
  IF FLG_ERR <> CNS_ON.
    PERFORM TAB_INFO_CHECK.               " ################
  ENDIF.

ENDFORM.                                       "OTHER_INFO_CHECK
*&--------------------------------------------------------------------*
*&      FORM WRITE_ERR
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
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
*&--------------------------------------------------------------------*
*&      FORM WRITE_RESULT
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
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

ENDFORM.                      " WRITE_RESULT
*&--------------------------------------------------------------------*
*&      FORM WRITE_ERR_DETAIL
*&--------------------------------------------------------------------*
*       #######
*---------------------------------------------------------------------*
*       -->$_IN_ERR : ERR TABLE
*---------------------------------------------------------------------*
FORM WRITE_ERR_DETAIL
     USING $_IN_ERR TYPE KT_ERR.


  WRITE : /001(05) $_IN_ERR-TABIX
                   NO-SIGN
                   RIGHT-JUSTIFIED.                 " ##
  IF     $_IN_ERR-KUBUN = CNS_BI_INSERT .
    WRITE 008  CNS_H26.                       " ##
  ELSEIF $_IN_ERR-KUBUN = CNS_BI_COPY   .
    WRITE 008  CNS_H27.                       " #####
  ELSEIF $_IN_ERR-KUBUN = CNS_BI_MODIFY .
    WRITE 008  CNS_H28.                       " ##
  ELSEIF $_IN_ERR-KUBUN = CNS_BI_DELETE.
    WRITE 008  CNS_H30.                       " ##
  ELSE.
    WRITE 008 $_IN_ERR-KUBUN.
  ENDIF.
  WRITE:  020     $_IN_ERR-PERNR,                  " #####
          032(14) $_IN_ERR-SUBTY,                  " #######
          048(10) $_IN_ERR-BEGDA,                  " ####
          060(10) $_IN_ERR-BEGDA_OLD,              " #######
          080 $_IN_ERR-MESSAGE.                    " ########

ENDFORM.                                     " FORM WRITE_ERR_DETAIL
*&--------------------------------------------------------------------*
*&      FORM CHECK_ZERO
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
FORM CHECK_ZERO.
  DESCRIBE TABLE TAB_UPLOAD LINES CNT_LINE.
  IF CNT_LINE = 0.
    MESSAGE E605(ZHRBPJP) INTO WK_MSG_CALL.
    " ######0###
    FLG_STOP = CNS_ON.
    WRITE /1 WK_MSG_CALL.
    STOP.
  ENDIF.

ENDFORM.                       " CHECK_ZERO
*&--------------------------------------------------------------------*
*&      FORM  TAB_INFO_CHECK
*&--------------------------------------------------------------------*
*       ###############
*---------------------------------------------------------------------*
FORM TAB_INFO_CHECK.
*----- #########

*----- '5'##################
  IF FLG_ERR <> CNS_ON.
    IF STR_INFO-KUBUN = CNS_BI_DELETE.
      PERFORM CHECK_VALID_DATE
                    USING    STR_INFO-BEGDA
                             TEXT-004.           " #####
    ENDIF.
  ENDIF.
*----- ##########
  IF FLG_ERR <> CNS_ON.
    PERFORM  CHECK_NUMERIC_SYMBOL USING STR_INFO-STDAZ
                                      TEXT-050. " ###
  ENDIF.
*----- #########
  IF FLG_ERR <> CNS_ON.
    PERFORM  CHECK_NUMERIC_SYMBOL USING STR_INFO-ANZHL
                                      TEXT-051. " ##
  ENDIF.
*----- #########
  IF FLG_ERR <> CNS_ON.
    PERFORM CHECK_NUMERIC_SYMBOL USING STR_INFO-BETRG
                                     TEXT-052. " ##
  ENDIF.
*----- #########
  IF FLG_ERR <> CNS_ON.
    PERFORM  CHECK_NUMERIC_SYMBOL USING STR_INFO-BWGRL
                                      TEXT-053. " ##
  ENDIF.
*----- ##########
  IF FLG_ERR <> CNS_ON.
    PERFORM CHECK_NUMERIC_SYMBOL USING STR_INFO-PLANS
                                     TEXT-054. " ###
  ENDIF.
*----- #####(##)#######
  IF FLG_ERR <> CNS_ON.
    PERFORM CHECK_NUMERIC_SYMBOL USING STR_INFO-PRAKZ
                                     TEXT-055. " #####(##)
  ENDIF.
ENDFORM.                             " TAB_INFO_CHECK
*&---------------------------------------------------------------------
*&      FORM EDIT_BDC : ################
*&---------------------------------------------------------------------
*       #################
*----------------------------------------------------------------------
*
FORM EDIT_BDC.

  PERFORM BDC_DYNPRO                            " <########>
          USING  'MP200000' '2450'.             " ######
  PERFORM BDC_FIELD:                            " <#########>
          USING  'P2010-BEGDA' STR_INFO-BEGDA,   " #####
          USING  'P2010-LGART' STR_INFO-SUBTY.   " #######
*----- ###
  IF NOT STR_INFO-STDAZ IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P2010-STDAZ' STR_INFO-STDAZ. " ###
  ENDIF.
*----- ##
  IF NOT STR_INFO-ANZHL IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P2010-ANZHL' STR_INFO-ANZHL. " ##
  ENDIF.
*----- ##
  IF NOT STR_INFO-EITXT IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'Q2010-EITXT' STR_INFO-EITXT. " ##
  ENDIF.
*----- ##
  IF NOT STR_INFO-BETRG IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P2010-BETRG' STR_INFO-BETRG.      " ##
  ENDIF.
*----- #####
  IF NOT STR_INFO-WAERS IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-WAERS' STR_INFO-WAERS.   " #####
  ENDIF.
*----- ####
  IF NOT STR_INFO-AUFKZ IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-AUFKZ' STR_INFO-AUFKZ.   " ####
  ENDIF.
*----- ##
  IF NOT STR_INFO-BWGRL IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P2010-BWGRL' STR_INFO-BWGRL. " ##
  ENDIF.
*----- #######
  IF NOT STR_INFO-TRFGR IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-TRFGR' STR_INFO-TRFGR.   " #######
  ENDIF.
*----- ###
  IF NOT STR_INFO-TRFST IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-TRFST' STR_INFO-TRFST.   " ###
  ENDIF.
*----- #####
  IF NOT STR_INFO-OTYPE IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-OTYPE' STR_INFO-OTYPE.   " #####
  ENDIF.
*----- ###
  IF NOT STR_INFO-PLANS IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P2010-PLANS' STR_INFO-PLANS. " ###
  ENDIF.
*----- ######
  IF NOT STR_INFO-VERSL IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-VERSL' STR_INFO-VERSL.   " ######
  ENDIF.
*----- #####(##)
  IF NOT STR_INFO-PRAKN IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-PRAKN' STR_INFO-PRAKN.   " #####(##)
  ENDIF.
*----- #####(##)
  IF NOT STR_INFO-PRAKZ IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
            USING  'P2010-PRAKZ' STR_INFO-PRAKZ. " #####(##)
  ENDIF.
*----- ######
  IF NOT STR_INFO-EXBEL IS INITIAL.
    PERFORM BDC_FIELD:                          " <#########>
          USING  'P2010-EXBEL' STR_INFO-EXBEL.   " ######
  ENDIF.
*----- OK CODE
  PERFORM BDC_FIELD
          USING 'BDC_OKCODE' CNS_OK_SAVE.       " OK_CODE

ENDFORM.                               " EDIT_BDC
*&---------------------------------------------------------------------*
*&      FORM EDIT_ERR : #########
*&---------------------------------------------------------------------*
*       #########################APPEND##
*----------------------------------------------------------------------*
FORM EDIT_ERR.
*----- ##########
  FLG_ERR = CNS_ON.                          " ##########
*----- #########################
  STR_ERR-TABIX     = WK_TABIX.                  " #####
  STR_ERR-KUBUN     = STR_INFO-KUBUN.        " ####
  STR_ERR-PERNR     = STR_INFO-PERNR.        " #####
  STR_ERR-SUBTY     = STR_INFO-SUBTY.         " #####
  STR_ERR-BEGDA     = STR_INFO-BEGDA.        " ####
  STR_ERR-BEGDA_OLD = STR_INFO-BEGDA_OLD.    " #######
*----- #############
  APPEND: STR_ERR TO TAB_ERR.
  CLEAR: STR_ERR.
*
ENDFORM.                                   "EDIT_ERR
*&---------------------------------------------------------------------
*
*&      FORM WRITE_HEADER: ##############
*&---------------------------------------------------------------------
*
*       ##############
*----------------------------------------------------------------------
*
FORM WRITE_HEADER.
  WRITE : /001(255) SY-ULINE.
  FORMAT INTENSIFIED ON COLOR COL_HEADING.
  WRITE: /001 CNS_H60,                " LINE
          008 CNS_H17,                " ####
          020 CNS_H18,                " #####
          032 CNS_H31,                " #######
          048 CNS_H20,                " #####
          060 CNS_H22,                " ######
          080 CNS_H25,                " #####
          170 SPACE.
  WRITE : /001(255) SY-ULINE.
ENDFORM.                               " WRITE_HEADER
*&---------------------------------------------------------------------*
*&      Form  INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM INPUT_SCREEN_CONTROL.

*----- ########
  IF P_SES = CNS_ON.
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
*&      Form  change_input_stat
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->$_IN_MODID   MODIFY ID
*      -->$_IN_STATUS  SCREEN-INPUT#####
*----------------------------------------------------------------------*
FORM CHANGE_INPUT_STAT
     USING VALUE($_IN_MODID) TYPE C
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

*&---------------------------------------------------------------------
*&      FORM SET_COMMENT_BI
*&---------------------------------------------------------------------
*           #############################
*----------------------------------------------------------------------

FORM SET_COMMENT_BI.

*****START(#001) DEL:2004/08/03 M.ONO
*  CMNT_L_1 = CNS_TXT_FITY.    "########
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
  CMNT_L_1 = CNS_TXT_FITY.    "########
*****END  (#001) ADD:2004/08/03 M.ONO

  CMNT_T_1 = CNS_TXT_TET.     "#####
  CMNT_S_1 = CNS_TXT_TOU.     "######
  CMNT_S_2 = CNS_TXT_TRN.     "##########
  CMNT_S_3 = CNS_TXT_SES.     "#######
  CMNT_S_4 = CNS_TXT_SESN.    "######
  CMNT_S_5 = CNS_TXT_MOD.     "#####
  CMNT_U_1 = CNS_TXT_CHO.     "####'

*****START(#001) DEL:2004/08/03 M.ONO
*  CMNT_U_2 = CNS_TXT_SERV.    "R/3####
*  CMNT_U_3 = CNS_TXT_CLPC.    "######PC
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
  CMNT_U_2 = CNS_TXT_SERV.    "R/3####
  CMNT_U_3 = CNS_TXT_CLPC.    "######PC
*****END  (#001) ADD:2004/08/03 M.ONO

*****START(#101) ADD:2005/10/01 N.MURAMATSU
  CMNT_U_4 = GC_TXT_UCODE.    "#######
*****END (#101) ADD:2005/10/01 N.MURAMATSU

***** START(#101) ADD: 2005/10/01 N.MURAMATSU
*-----##########
  SELECT SINGLE CPCODEPAGE
  FROM ZHRBPJPT_CDPAGE INTO GV_CDPAGE
  WHERE ZZFLGCP = CNS_ON.

  IF SY-SUBRC = 0.
    P_ICDPG = GV_CDPAGE.
  ELSE.
    MESSAGE I607(ZHRBPJP) WITH TEXT-I99.
    "###################
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU



ENDFORM.                    " SET_COMMENT_BI
*&---------------------------------------------------------------------*
*&      FORM EDIT_TAB_INFO : TAB_INFO###
*&---------------------------------------------------------------------*
*       TAB_INFILE#####TAB#########tab_info###        *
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
*----- ##############
  DATA : LTAB_SPRIT TYPE LTT_SPRIT.
  DATA : LWK_SPRIT TYPE LKT_SPRIT.

  FIELD-SYMBOLS <FS>.
  DATA: LWK_LEN TYPE SY-FDPOS.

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
    CLEAR  STR_INFO.
  ENDLOOP.

ENDFORM.                               " EDIT_TAB_INFO
*&---------------------------------------------------------------------*
*&      FORM INC_BDC_OPEN
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM INC_BDC_OPEN.

  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
      CLIENT              = SY-MANDT  " ######
      GROUP               = P_SNAME   " ######
      KEEP                = CNS_ON    " ###########
      USER                = SY-UNAME  " ###ID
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
  ELSE.
    FLG_OPEN = CNS_ON.        " #####OPEN#####
  ENDIF.

ENDFORM.                      " FORM INC_BDC_OPEN
*&---------------------------------------------------------------------
*
*&      FORM  INC_BDC_INSERT
*&---------------------------------------------------------------------
*
*       BDC#############
*----------------------------------------------------------------------
*
*       -->$_IN_TC :  ###########
*----------------------------------------------------------------------
*
FORM INC_BDC_INSERT
     USING    VALUE($_IN_TC)  TYPE TSTC-TCODE. " ###########

  CALL FUNCTION 'BDC_INSERT'
    EXPORTING
      TCODE            = $_IN_TC           " #############
    TABLES
      DYNPROTAB        = TAB_BDCDATA " BDC####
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
*&---------------------------------------------------------------------
*
*&      FORM INC_BDC_CLOSE
*&---------------------------------------------------------------------
*
*       BDC####
*----------------------------------------------------------------------
*
FORM INC_BDC_CLOSE.

  CALL FUNCTION 'BDC_CLOSE_GROUP'
    EXCEPTIONS
      NOT_OPEN    = 1
      QUEUE_ERROR = 2
      OTHERS      = 3.

  IF SY-SUBRC <> 0.
    FLG_STOP = CNS_ON.
    MESSAGE E603(ZHRBPJP) INTO WK_MSG_CALL.      "#####
    "BDC_CLOSE###
    WRITE /1 WK_MSG_CALL.
    STOP.
  ENDIF.

ENDFORM.                    " INC_BDC_CLOSE
*&---------------------------------------------------------------------*
*&    FORM  INC_GET_FILENAME : #########
*&---------------------------------------------------------------------*
*     #################
*     'CL_GUI_FRONTEND_SERVICES' #####'FILE_OPEN_DIALOG'#####
*----------------------------------------------------------------------*
*     <--$_OT_ERR    ######
*----------------------------------------------------------------------*
FORM INC_GET_FILENAME
     CHANGING VALUE($_OT_ERR)      TYPE C.

*----- ######
  DATA: LWK_FILE TYPE FILETABLE,
  "FILE SELECTOR ##########
        LWK_FILTER TYPE STRING,       "TEXT FILES (*.TXT)|*.TXT
        LWK_RC TYPE SY-SUBRC.         "#######

*----- DATA#
  LWK_FILTER = CNS_TXT.

*----- C:\######ID####
  SET PARAMETER ID CNS_GR8 FIELD CNS_PATH.
  SET PARAMETER ID CNS_GR9 FIELD CNS_PATH.

*----- CLASS 'CL_GUI_FRONTEND_SERVICES'#
*                             'METHOD 'FILE_OPEN_DIALOG'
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

  IF SY-SUBRC <> 0.                              " #######
    $_OT_ERR = CNS_ON.                           " ########
  ELSE.
    READ TABLE LWK_FILE INDEX 1 INTO P_FNAM_U.   " #######
  ENDIF.

*----- SPACE######ID#SET
  SET PARAMETER ID CNS_GR8 FIELD SPACE.
  SET PARAMETER ID CNS_GR9 FIELD SPACE.

ENDFORM.                                         " INC_GET_FILENAME
*&---------------------------------------------------------------------
*
*&      FORM BDC_DYNPRO  :  #####
*&---------------------------------------------------------------------
*
*       ############################
*----------------------------------------------------------------------
*
*       -->$_IN_PROGRAM
*       -->$_IN_DYNPRO
*----------------------------------------------------------------------
*
FORM BDC_DYNPRO
     USING VALUE($_IN_PROGRAM) TYPE BDCDATA-PROGRAM " #####ID
           VALUE($_IN_DYNPRO)  TYPE BDCDATA-DYNPRO. " ####

  CLEAR STR_BDCDATA .
  STR_BDCDATA-PROGRAM  = $_IN_PROGRAM.
  STR_BDCDATA-DYNPRO   = $_IN_DYNPRO.
  STR_BDCDATA-DYNBEGIN = CNS_ON.
  APPEND STR_BDCDATA TO TAB_BDCDATA .


ENDFORM.                                             " BDC_DYNPRO
*&---------------------------------------------------------------------
*
*&      FORM  BDC_FIELD  :  #####
*&---------------------------------------------------------------------
*
*       #############################
*----------------------------------------------------------------------
*
*       -->$_IN_FNAM : ###
*       -->$_IN_FVAL : BDC###
*----------------------------------------------------------------------
*
FORM BDC_FIELD
     USING VALUE($_IN_FNAM)   TYPE BDCDATA-FNAM " ###
           VALUE($_IN_FVAL)   TYPE ANY.         " BDC###

  CLEAR STR_BDCDATA.
  STR_BDCDATA-FNAM = $_IN_FNAM.
  STR_BDCDATA-FVAL = $_IN_FVAL.
*----- #######################
  SHIFT  STR_BDCDATA-FVAL LEFT DELETING LEADING SPACE.
  APPEND STR_BDCDATA TO TAB_BDCDATA.
ENDFORM.                                            " BDC_FIELD
*&---------------------------------------------------------------------
*
*&      Form  CALL_TRAN  :  #############
*&---------------------------------------------------------------------
*
*            #################
*----------------------------------------------------------------------
*
*      -->$_IN_TC      : ###########
*      -->$_IN_MODE    : #####
*      -->$_IN_UPDATE  : #####
*----------------------------------------------------------------------
*
FORM CALL_TRAN
     USING    VALUE($_IN_TC)     TYPE TSTC-TCODE
                                               " ###########
              VALUE($_IN_MODE)   TYPE C        " #####
              VALUE($_IN_UPDATE) TYPE C.       " #####
*----- ########
  DATA: LWK_CTU_PARAMS TYPE CTU_PARAMS.
  " #############
  LWK_CTU_PARAMS-DEFSIZE = CNS_ON.       " ##Dynpro### = on
  LWK_CTU_PARAMS-DISMODE = $_IN_MODE.    " #####
  LWK_CTU_PARAMS-UPDMODE = $_IN_UPDATE.  " ##########

*----- #############
  CALL TRANSACTION   $_IN_TC             " #################
       USING         TAB_BDCDATA       " ###############
       OPTIONS  FROM LWK_CTU_PARAMS.    " BI#####


  IF SY-SUBRC = 0.
    CNT_OK = CNT_OK + 1.
*----- ########0###
  ELSEIF SY-SUBRC <> 0.
    CNT_NG = CNT_NG + 1.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO WK_MSG_CALL.
    STR_ERR-MESSAGE = WK_MSG_CALL.
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                               " CALL_TRAN
*&---------------------------------------------------------------------*
*&   FORM FILE_UPLOAD  :  ######
*&---------------------------------------------------------------------*
*    #######################
*----------------------------------------------------------------------*
*    -->$_IN_P_SERVER : ######
*    -->$_IN_FILEPASS : PC###
*----------------------------------------------------------------------*
*****START(#001) DEL:2004/08/03 M.ONO
*FORM  FILE_UPLOAD
*     USING       VALUE($_IN_FILEPASS) TYPE RLGRAP-FILENAME.
*  " ########
**             VALUE($_IN_P_SERVER) TYPE C.             " #############
*                                                     " <#########>
*
***----- ###########
**  IF $_IN_P_SERVER = CNS_ON.
**    PERFORM UL_FM_SERVER               " <###########>
**            USING    $_IN_FILEPASS.       " ########
**  ELSE.                                " ######PC######
*
**----- ######PC######
*  PERFORM UL_FM_CLIENT               " <############>
*          USING    $_IN_FILEPASS.       " ########
**  ENDIF.
*ENDFORM.                               " FILE_UPLOAD
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
FORM  FILE_UPLOAD
     USING       VALUE($_IN_FILEPASS) TYPE RLGRAP-FILENAME
  " ########
             VALUE($_IN_P_SERVER) TYPE C.             " #############
  " <#########>

*----- ###########
  IF $_IN_P_SERVER = CNS_ON.
    PERFORM UL_FM_SERVER               " <###########>
            USING    $_IN_FILEPASS.       " ########
  ELSE.                                " ######PC######

*----- ######PC######
    PERFORM UL_FM_CLIENT               " <############>
            USING    $_IN_FILEPASS.       " ########
  ENDIF.
ENDFORM.                               " FILE_UPLOAD
*****END  (#001) ADD:2004/08/03 M.ONO
*&---------------------------------------------------------------------*
*&      FORM  UL_FM_SERVER  :  ############
*&---------------------------------------------------------------------*
*       #############################
*----------------------------------------------------------------------*
*       -->$_IN_FILEPATH : ########
*----------------------------------------------------------------------*
*****START(#001) DEL:2004/08/03 M.ONO
*FORM  UL_FM_SERVER
*     USING    VALUE($_IN_FILEPATH) TYPE RLGRAP-FILENAME.
*  "########
**----- ##########
*  OPEN DATASET $_IN_FILEPATH IN LEGACY TEXT MODE FOR INPUT. "4.7
**----- ############
*  IF SY-SUBRC <> 0.                           " #########0####
*    MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
*    " ##################
*    FLG_STOP = CNS_ON.
*    WRITE /1 WK_MSG_CALL.
*    STOP.                                        "####
*  ENDIF.
**----- ####################################
*  DO.
*    READ DATASET $_IN_FILEPATH INTO STR_UPLOAD.
*    IF SY-SUBRC = 0.
*      APPEND STR_UPLOAD TO TAB_UPLOAD.      " ####################
*      CLEAR  STR_UPLOAD.
*    ELSE.
*      IF SY-SUBRC = 4.                        " #########0####
*        CLOSE DATASET $_IN_FILEPATH.          " ##########
*        EXIT.                                 " DO#######
*      ELSE.
*        MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
*        " ##################
*        FLG_STOP = CNS_ON.
*        WRITE /1 WK_MSG_CALL.
*        STOP.                                        "####
*      ENDIF.
*    ENDIF.
*  ENDDO.
*ENDFORM.                               " FORM  UL_FM_SERVER
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
FORM  UL_FM_SERVER
     USING    VALUE($_IN_FILEPATH) TYPE RLGRAP-FILENAME.
  "########

*****START(#101) DEL:2005/10/01 N.MURAMATSU
*----- ##########
*  OPEN DATASET $_IN_FILEPATH IN LEGACY TEXT MODE FOR INPUT. "4.7
*****END(#101) DEL:2005/10/01 N.MURAMATSU

*****START(#101) ADD: 2005/10/01 N.MURAMATAU
*----- ##########

  CATCH SYSTEM-EXCEPTIONS CONVT_CODEPAGE      = 1
                          CONVT_CODEPAGE_INIT = 2
                          OTHERS              = 3.

    IF GV_ZZFLGUC = CNS_ON. "##########ON
      OPEN DATASET $_IN_FILEPATH IN TEXT MODE ENCODING UTF-8 FOR INPUT.
    ELSE.
      OPEN DATASET $_IN_FILEPATH IN LEGACY TEXT MODE CODE PAGE P_ICDPG
      FOR INPUT.
    ENDIF.
    "########
*****END   (#101) ADD:2005/10/01 N.MURAMATSU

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
        IF SY-SUBRC = 4.                        " #########0####
          CLOSE DATASET $_IN_FILEPATH.          " ##########
          EXIT.                                 " DO#######
        ELSE.
          MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
          " ##################
          FLG_STOP = CNS_ON.
          WRITE /1 WK_MSG_CALL.
          STOP.                                        "####
        ENDIF.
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

ENDFORM.                               " FORM  UL_FM_SERVER
*****END  (#001) ADD:2004/08/03 M.ONO
*&---------------------------------------------------------------------*
*&      FORM UL_FM_CLIENT  :  ######PC########
*&---------------------------------------------------------------------*
*       ################PC###############
*----------------------------------------------------------------------*
*       -->$_IN_FILEPATH : ########
*----------------------------------------------------------------------*
FORM UL_FM_CLIENT
     USING    VALUE($_IN_FILEPATH) TYPE RLGRAP-FILENAME.
  "########

  DATA : LWK_FILENAME TYPE STRING.
***** START(#101) ADD: 2005/10/01 N.MURAMATSU
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

  LWK_FILENAME = $_IN_FILEPATH.
***** START(#101) ADD: 2005/10/01 N.MURAMATSU
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU

*----- ##########
  CALL FUNCTION 'GUI_UPLOAD'                "<############>
    EXPORTING
      FILENAME                = LWK_FILENAME  "#####
      FILETYPE                = CNS_FTYPE     " #######
      HAS_FIELD_SEPARATOR     = CNS_SEPA      " SEPARATOR "4.7#
***** START(#101) ADD: 2005/10/01 N.MURAMATSU
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM               = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 N.MURAMATSU
   TABLES
      DATA_TAB                = TAB_UPLOAD         "##########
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

*?DELETE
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
*?DELETE
*&--------------------------------------------------------------------*
*&      FORM CHECK_NUMERIC
*&--------------------------------------------------------------------*
*       #######################
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC USING    VALUE($L_NUMERIC) TYPE ANY
                   CHANGING VALUE($O_ERR) TYPE C.

*----- ######
  DATA : $_L_TYPE TYPE DD01V-DATATYPE .

  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      STRING_IN = $L_NUMERIC
    IMPORTING
      HTYPE     = $_L_TYPE.
  IF  $_L_TYPE  <>  'NUMC' .
    $O_ERR  = CNS_ON.
  ENDIF.

ENDFORM.                    " CHECK_NUMERIC

*&--------------------------------------------------------------------*
*&      FORM  ZAISEKI_CHECK
*&--------------------------------------------------------------------*
*       ##########
*---------------------------------------------------------------------*
FORM   ZAISEKI_CHECK.

  DATA: LSTR_P0000 TYPE P0000,                 " ###
        LTAB_P0000 TYPE TABLE OF P0000.        " #######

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
  ELSEIF LSTR_P0000-STAT2 = CNS_STAT2.       " ####=0:##
    MESSAGE E611(ZHRBPJP_PA) INTO STR_ERR-MESSAGE
                             WITH WK_DATE.
    " ????/??/??(###)##########
*   ########
    PERFORM EDIT_ERR.                        " #############
  ENDIF.
*

ENDFORM.                             " ZAISEKI_CHECK
*&---------------------------------------------------------------------
*
*&      FORM  EDIT_GAMEN : ##############
*&---------------------------------------------------------------------
*
*       ##############
*----------------------------------------------------------------------
FORM EDIT_GAMEN.

  DATA: LWK_BEGDA(8) TYPE C,        " #######
        LWK_ENDDA(8) TYPE C,        " #######
        LWK_OKCODE   TYPE BDCDATA-FVAL.     " OKCODE###


  CLEAR   STR_BDCDATA.
  REFRESH TAB_BDCDATA.

*----- ##########
  CASE    STR_INFO-KUBUN.
    WHEN  CNS_BI_INSERT.                        " #####'1'
      LWK_BEGDA  = STR_INFO-BEGDA.               " ####
      LWK_ENDDA  = STR_INFO-BEGDA.               " ####
      LWK_OKCODE = CNS_OK_INSERT.                " OKCODE
    WHEN  CNS_BI_COPY.                          " ########'2'
      LWK_BEGDA  = STR_INFO-BEGDA_OLD.
      LWK_ENDDA  = STR_INFO-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_COPY.
    WHEN  CNS_BI_MODIFY.                        " #####'3'
      LWK_BEGDA  = STR_INFO-BEGDA_OLD.
      LWK_ENDDA  = STR_INFO-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_MODIFY.
    WHEN  CNS_BI_DELETE.                        " #####'5'
      LWK_BEGDA  = STR_INFO-BEGDA_OLD.
      LWK_ENDDA  = STR_INFO-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_DELETE.
    WHEN OTHERS .
  ENDCASE .

*----- ####
  PERFORM BDC_DYNPRO                          " <########>
          USING  'SAPMP50A' '1000'.           " ######
  PERFORM BDC_FIELD:                          " <#########>
          USING  'RP50G-PERNR' STR_INFO-PERNR,   " #####
          USING  'RP50G-SUBTY' STR_INFO-SUBTY ,  " #####
          USING  'RP50G-BEGDA' LWK_BEGDA,        " #####
          USING  'RP50G-ENDDA' LWK_ENDDA,        " #####
          USING  'RP50G-CHOIC' CNS_ITYNR,        " #########
          USING  'BDC_OKCODE'  LWK_OKCODE.       " OKCODE

*----- ####
  IF STR_INFO-KUBUN = CNS_BI_DELETE.     " ##
    PERFORM EDIT_KUBUN5.                 " #####'5'###
  ELSE.
    PERFORM EDIT_BDC.                    " #################
  ENDIF.

ENDFORM.                               " EDIT_GAMEN
*&---------------------------------------------------------------------
*
*&      FORM  EDIT_KUBUN5 : ###############
*&---------------------------------------------------------------------
*
*       #### ='5'(##)#######################
*----------------------------------------------------------------------
*
*----------------------------------------------------------------------
FORM EDIT_KUBUN5.

  PERFORM BDC_DYNPRO                              " <########>
          USING  'MP200000' '2450'.               " ######
  PERFORM BDC_FIELD
           USING 'BDC_OKCODE' CNS_OK_UPDL.

ENDFORM.                                        " EDIT_KUBUN5
*&--------------------------------------------------------------------*
*&      FORM BDC_EXE
*&--------------------------------------------------------------------*
*       BDC_EXE
*---------------------------------------------------------------------*
FORM BDC_EXE.

  IF FLG_ERR <> CNS_ON.
    IF P_TEST <> CNS_ON.
      PERFORM EDIT_GAMEN.
      PERFORM BI_OR_CT.
    ENDIF.
  ENDIF.

ENDFORM.                    " BDC_EXE
*&--------------------------------------------------------------------*
*&      FORM BI_OR_CT
*&--------------------------------------------------------------------*
*       BI_OR_CT
*---------------------------------------------------------------------*
FORM BI_OR_CT.

*----- BATCH INPUT
  IF P_SES = CNS_ON.
    PERFORM INC_BDC_INSERT
            USING    CNS_TRC .           " #######
  ELSE.
*----- CALL TRANZACTION
    PERFORM CALL_TRAN                 " <##############>
            USING    CNS_TRC          " #############
                     P_MODE           " ####################
                     CNS_CT_SYNC.     " ##################
  ENDIF .

ENDFORM.                                " BI_OR_CT
