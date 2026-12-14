*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_10001
*&
*&---------------------------------------------------------------------
*& ###################
*& ###    #YASUSHI SYOUJI
*& ####  #2004/3/11
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*&   ######(TAB##)##########
*&   #########################
*&
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2004/3/9                Y.SYOJI
*& ##
*& #101  2005/10/01  VISK900691  D.Hayashi  Unicode##
*&---------------------------------------------------------------------
REPORT   ZHRBPJP_PA_10001  NO STANDARD PAGE HEADING
                           LINE-SIZE   170
                           LINE-COUNT  58.
************************************************************************
* ## INCLUDE ####
************************************************************************
*----- ########
INCLUDE ZHRBPJPIN_00001.
************************************************************************
*  #######
************************************************************************

*&---------------------------------*
* ####### ##
*----------------------------------*
INFOTYPES: 0000,                " #######
           0002,                " #######
           0128.                " ####

*&---------------------------------*
* ######## ##
*----------------------------------*
TABLES:   SSCRFIELDS.           " #######(#######)

*&---------------------------------*
* ###### ###
*----------------------------------*
*----- #########
TYPES : BEGIN OF TYP_UPDATA,
          PERNR(008)  TYPE C,                " #####
          OBNAM(070)  TYPE C,                               " #####70
          ORDNO(003)  TYPE C,                " ##
          TXT01(100)  TYPE C,                               " ####1
          TXT02(100)  TYPE C,                               " ####2
          TXT03(100)  TYPE C,                               " ####3
        END   OF TYP_UPDATA.
*----- ######
TYPES : BEGIN OF TYP_PERNR,
          TABIX       TYPE I,
          PERNR(08)   TYPE C,                " #####
          ENAME       TYPE P0001-ENAME,      " #####
          OBNAM       TYPE P0128-OBNAM,                     " #####70
          ORDNO       TYPE P0128-ORDNO,      " ##
          TXT01(072)  TYPE C,                               " ####1
          TXT02(072)  TYPE C,                               " ####2
          TXT03(072)  TYPE C,                               " ####3
          BEGDA       TYPE P0128-BEGDA,      " ###
          ENDDA       TYPE P0128-ENDDA,      " ###
          ERROR(082)  TYPE C,                " #####
          SEQNR       TYPE P0128-SEQNR,      " ##
          FLGER(01)   TYPE C,                " ######
        END   OF TYP_PERNR.
*----- P0128######
TYPES : BEGIN OF TYP_P0128_DATA,
          SPRSL TYPE  P0128-SPRSL,           "##
          OBNAM TYPE  P0128-OBNAM,                          "#####70
          SEQNR TYPE  P0128-SEQNR,           "##
        END   OF TYP_P0128_DATA.

***** START(#101) ADD: 2005/10/01 D.Hayashi
DATA: GV_CDPAGE         TYPE CPCODEPAGE,             " ######
      GV_ZZFLGUC        TYPE ZHRBPJPT_CDPAGE-ZZFLGUC," UC##
      GV_ICPCOMMENT     TYPE ZHRBPJPT_CDPAGE-CPCOMMENT." ######
CONSTANTS:GC_X          TYPE C VALUE 'X',            " ###ON
          GC_FLG_Y(1)   TYPE C VALUE 'Y'.            " Yes
***** E N D(#101) ADD: 2005/10/01 D.Hayashi

*&---------------------------------*
* ##### ###
*----------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK B_PARA01
                 WITH FRAME TITLE CMNT_T_1.    " #####
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  COMMENT  01(10) WK_TXP01.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:     P_SUB01  TYPE C  RADIOBUTTON GROUP SUB DEFAULT 'X'.
SELECTION-SCREEN  COMMENT  18(10)  FOR FIELD P_SUB01.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_SUB02  TYPE C  RADIOBUTTON GROUP SUB.
SELECTION-SCREEN  COMMENT  18(10) FOR FIELD P_SUB02.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA01.
*
SELECTION-SCREEN BEGIN OF BLOCK B_PARA02
                 WITH FRAME TITLE CMNT_T_2.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  COMMENT  01(10) WK_TXP02.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_SEL01  TYPE C  RADIOBUTTON GROUP SEL DEFAULT 'X'.
SELECTION-SCREEN  COMMENT  18(10)  FOR FIELD P_SEL01.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_SEL02  TYPE C  RADIOBUTTON GROUP SEL.
SELECTION-SCREEN  COMMENT  18(10)  FOR FIELD P_SEL02.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_SEL03  TYPE C  AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN  COMMENT  18(10)  FOR FIELD  P_SEL03.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA02.
*
*----- #####
SELECTION-SCREEN BEGIN OF BLOCK B_PARA03
                 WITH FRAME TITLE CMNT_T_3.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  COMMENT  01(10) WK_TXP03.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_DATE01  TYPE C  RADIOBUTTON GROUP DATE DEFAULT 'X'.
SELECTION-SCREEN  COMMENT  18(10)  FOR FIELD  P_DATE01.
SELECTION-SCREEN  COMMENT  28(08) FOR FIELD  P_DATUM1.
PARAMETERS:    P_DATUM1(06)  TYPE N .

SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_DATE02  TYPE C  RADIOBUTTON GROUP DATE.
SELECTION-SCREEN  COMMENT  18(10) FOR FIELD  P_DATE02.
SELECTION-SCREEN  COMMENT  28(06) FOR FIELD  P_DATUM2.
SELECTION-SCREEN  POSITION 37.
PARAMETERS:    P_DATUM2 TYPE  SY-DATUM.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_DATE03  TYPE C  RADIOBUTTON GROUP DATE.
SELECTION-SCREEN  COMMENT  18(10) FOR FIELD P_DATE03.
SELECTION-SCREEN  COMMENT  28(06) FOR FIELD P_DATUM3.
SELECTION-SCREEN  POSITION 37.
PARAMETERS:    P_DATUM3  TYPE  SY-DATUM.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  POSITION 16.
PARAMETERS:    P_DATE04  TYPE C  RADIOBUTTON GROUP DATE.
SELECTION-SCREEN  COMMENT  18(10) FOR FIELD P_DATE04.
SELECTION-SCREEN  COMMENT  28(06) FOR FIELD P_DATUM4.
SELECTION-SCREEN  POSITION 37.
PARAMETERS:    P_DATUM4  TYPE  SY-DATUM.

SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA03.
*----- #######
SELECTION-SCREEN BEGIN OF BLOCK B_PARA04
                 WITH FRAME TITLE CMNT_T_4.
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  COMMENT  01(14) FOR FIELD P_FILE01.
PARAMETERS:    P_FILE01   TYPE RLGRAP-FILENAME OBLIGATORY .
SELECTION-SCREEN  END   OF LINE.

***** START(#101) ADD: 2005/10/01 D.Hayashi
* #####
SELECTION-SCREEN  BEGIN OF LINE.
SELECTION-SCREEN  COMMENT  01(14) FOR FIELD P_ICDPG .
PARAMETERS: P_ICDPG TYPE CPCODEPAGE OBLIGATORY
                    MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 23(40) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
SELECTION-SCREEN  END   OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA04.
***** E N D(#101) ADD: 2005/10/01 D.Hayashi

*----- ############
SELECTION-SCREEN BEGIN OF BLOCK B_PARA1
                 WITH FRAME TITLE CMNT_T_5.
SELECTION-SCREEN BEGIN OF LINE.
* ----- #######
PARAMETERS : P_SEL05 RADIOBUTTON GROUP RA3 DEFAULT 'X' USER-COMMAND UC1.
SELECTION-SCREEN COMMENT 4(14) WK_TXP05 FOR FIELD P_SEL05.
" #######
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) WK_TXP06.     " ######
SELECTION-SCREEN POSITION 23.
*----- #######
PARAMETERS: P_SNAME TYPE APQI-GROUPID
            MODIF ID 001.
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
*----- ##########
PARAMETERS: P_SEL04 RADIOBUTTON GROUP RA3.
SELECTION-SCREEN COMMENT 4(20) WK_TXP04 FOR FIELD P_SEL04.
" ##########
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) WK_TXP07.   " #####
SELECTION-SCREEN POSITION 23.
*----- #####
PARAMETERS: P_MODE TYPE BDC_STRUC-BDCMODE VALUE CHECK
            MODIF ID 002.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA1.
*&---------------------------------*
* ###### ###
*----------------------------------*
*----- #####
DATA : TAB_UPDATA  TYPE STANDARD TABLE OF TYP_UPDATA.
*----- ##############
DATA : TAB_DBCHEK  TYPE STANDARD TABLE OF TYP_UPDATA,
       TAB_DBCHEK2 TYPE STANDARD TABLE OF TYP_UPDATA.
*----- ######
DATA : TAB_PERNR  TYPE STANDARD TABLE OF TYP_PERNR,
       TAB_BDC    TYPE STANDARD TABLE OF TYP_PERNR.
*----- ####### 'READ_TEXT' #
DATA : TAB_LINES   TYPE STANDARD TABLE OF TLINE.
*                     INITIAL SIZE 50.
*----- P0128######
DATA : TAB_P0128_DATA  TYPE STANDARD TABLE OF TYP_P0128_DATA.
*----- ##############BDC#########
DATA  : TAB_BDCDATA TYPE    STANDARD TABLE OF BDCDATA.
*                     INITIAL SIZE  10000.

*&---------------------------------*
* ### ###
*----------------------------------*
DATA: STR_UPDATA        TYPE TYP_UPDATA,        " ##########
      STR_DBCHEK        TYPE TYP_UPDATA,  " ##############
      STR_TXT_LENGTH    TYPE TYP_UPDATA,        " TXT######
      STR_PERNR         TYPE TYP_PERNR,         " ######
      STR_BDC           TYPE TYP_PERNR,         " BDC####
      STR_LINES         TYPE TLINE,             " ###
      STR_HEADER        TYPE THEAD,             " ####
      STR_P0128_DATA    TYPE TYP_P0128_DATA,                " P0128
      STR_BDCDATA       TYPE BDCDATA.           " ########
*&---------------------------------*
* ## ###
*----------------------------------*
DATA:  WK_ERR_FLG(01)     TYPE C,            " ######
       WK_TABIX           TYPE I,           " ##
       WK_SY_SUBRC        TYPE SY-SUBRC,    " CALL TARN########
       WK_MSG(120)        TYPE C ,          " CALL TARN# #####
       WK_BEGDA           TYPE SY-DATUM,    " ######
       WK_ENDDA           TYPE SY-DATUM,    " ######
       WK_HYODAI(12)      TYPE C,           " ##
       WK_PAYTY           TYPE P0128-PAYTY, " #######
       WK_PAYID           TYPE P0128-PAYID, " ######
       WK_SUBTY           TYPE P0128-SUBTY, " #####
       WK_OBJCT           TYPE P0128-OBJCT, " ######ID
       WK_TXTID           TYPE P0128-TXTID, " ####ID
       WK_ANS(01)         TYPE C   VALUE IS INITIAL, " POPUP IMPORT
       WK_MSG_CALL(120)   TYPE C,           " UPLOAD######
       WK_LONG            TYPE I.           " TEXT_SPLIT####
*&---------------------------------*
* ###### ###
*----------------------------------*
DATA: CNT_ALL           TYPE I,
      CNT_ERR           TYPE I,
      CNT_OK            TYPE I,
      CNT_TXT_ERR       TYPE I.
*&---------------------------------*
* ##### ###
*----------------------------------*
DATA: FLG_HEAD_ZERO(01)   TYPE C,
      FLG_P0128_TXTER(01) TYPE C,
      FLG_BATCH(01)       TYPE C,
      FLG_DEL(01)         TYPE C,
      FLG_BDC_ZERO        TYPE C,
      FLG_WRITE(01)       TYPE C,
      FLG_ERR(01)         TYPE C.


*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
*----- POPUP
  CNS_TITLEBAR(08)       TYPE C     VALUE '####',
  CNS_POPTEXT_01(30)     TYPE C
                         VALUE '###############',
  CNS_POPL(01)           TYPE C      VALUE '1', " ##
  CNS_POPR(01)           TYPE C      VALUE '2', " ###
  CNS_POPA(01)           TYPE C      VALUE 'A', " ##
*----- ON
  CNS_X(01)              TYPE C      VALUE 'X',
  CNS_Y(01)              TYPE C      VALUE 'Y',
  CNS_N(01)              TYPE C      VALUE 'N',
*----- ###
  CNS_BEGIN(02)          TYPE C      VALUE '01',
  CNS_MOP01(02)          TYPE C      VALUE '+1',            " +1##
*----- ####
  CNS_ONLI(04)           TYPE C      VALUE 'ONLI',
*----- #########
  CNS_OBJ_IPPA(04)       TYPE C      VALUE 'TEXT',
  CNS_OBJ_KOJI(06)       TYPE C      VALUE 'HRMESS',
  CNS_ID_IPPA(04)        TYPE C      VALUE 'HR_G',
  CNS_ID_KOJI(04)        TYPE C      VALUE 'HR_P',
*----- SPACE
  CNS_ZSPACE(02)         TYPE C      VALUE '  ',
*------ P0128#####
  CNS_SUBTY_01           TYPE P0128-SUBTY    VALUE '1',
  CNS_SUBTY_02           TYPE P0128-SUBTY    VALUE '2',
*----- #########
  CNS_MSG_TXT02          TYPE T100-TEXT     VALUE '#####',
  CNS_MSG_TXT03          TYPE T100-TEXT     VALUE '#####',
  CNS_MSG_TXT04          TYPE T100-TEXT     VALUE '####1',
  CNS_MSG_TXT05          TYPE T100-TEXT     VALUE '#####',
*----- #######/######
  CNS_PAYTY_GETU         TYPE P0128-PAYTY    VALUE '',
  CNS_PAYID_GETU         TYPE P0128-PAYID    VALUE '',
  CNS_PAYTY_TEI          TYPE P0128-PAYTY    VALUE 'A',
  CNS_PAYID_TEI          TYPE P0128-PAYID    VALUE 'S',
  CNS_PAYTY_RIN          TYPE P0128-PAYTY    VALUE 'A',
  CNS_PAYID_RIN          TYPE P0128-PAYID    VALUE 'N',
  CNS_PAYTY_TAI          TYPE P0128-PAYTY    VALUE 'A',
  CNS_PAYID_TAI          TYPE P0128-PAYID    VALUE 'R',
*----- #########
  CNS_SKIP(11)   TYPE C      VALUE '         - ', " ######
*----- ##############
  CNS_HTYPE(04)          TYPE C              VALUE 'NUMC',
*----- ############
  CNS_UPDATE(01)         TYPE C              VALUE 'S',  "
  CNS_INFO_0128          TYPE RP50G-CHOIC    VALUE '0128',
*----- #######
  CNS_TYPE(10)            TYPE C  VALUE 'ASC',
*----- ##
  CNS_KARA(02)           TYPE C   VALUE '#',
  CNS_MASC(10)           TYPE C   VALUE '____/__/__',
  CNS_SPRSL(02)          TYPE C   VALUE 'JA',
  CNS_ASTER(01)          TYPE C   VALUE '*',
*----- #########
  CNS_TITLE_1(10)        TYPE C   VALUE '#####',
  CNS_TITLE_2(08)        TYPE C   VALUE '####',
  CNS_TITLE_3(08)        TYPE C   VALUE '####',
  CNS_TITLE_4(08)        TYPE C   VALUE '####',
  CNS_TITLE_5(12)        TYPE C   VALUE '######',
*----- ####
  CNS_TXT_TUKI(02)       TYPE C   VALUE '#',
  CNS_TXT_HEAD02(12)     TYPE C   VALUE '######',
  CNS_TXT_HEAD03(10)     TYPE C   VALUE '#####',
  CNS_TXT_HEAD04(12)     TYPE C   VALUE '######',
  CNS_TXT_HEAD05(14)     TYPE C   VALUE '#######',
  CNS_TXT_HEAD06(10)     TYPE C   VALUE '#####',
  CNS_TXT_HEAD07(16)     TYPE C   VALUE '########',
  CNS_TXT_HEAD08(10)     TYPE C   VALUE '#####',
  CNS_TXT_HEAD09(04)     TYPE C   VALUE '##',
  CNS_TXT_HEAD11(04)     TYPE C   VALUE '##',
  CNS_TXT_HEAD12(10)     TYPE C   VALUE '#####',
  CNS_TXT_HEAD13(08)     TYPE C   VALUE '####',
  CNS_TXT_HEAD14(10)     TYPE C   VALUE '#####',
  CNS_TXT_HEAD15(04)     TYPE C   VALUE '##',
  CNS_TXT_HEAD16(04)     TYPE C   VALUE '##',
  CNS_TXT_HEAD17(06)     TYPE C   VALUE '###',
  CNS_TXT_HEAD18(14)     TYPE C   VALUE '##',
  CNS_TXT_HEAD19(08)     TYPE C   VALUE '####',
  CNS_TXT_HEAD20(08)     TYPE C   VALUE '####',
  CNS_TXT_HEAD21(08)     TYPE C   VALUE '####',
  CNS_TXT_HEAD22(06)     TYPE C   VALUE '###',
  CNS_TXT_HEAD23(10)     TYPE C   VALUE '#####',
  CNS_TXT_HEAD24(08)     TYPE C   VALUE '####',
  CNS_TXT_HEAD26(10)     TYPE C   VALUE '#####',
  CNS_TXT_HEAD30(05)     TYPE C   VALUE 'LINE',
*----- ###2
CNS_TXT_SUB(10)        TYPE C   VALUE '#####',
CNS_TXT_SYO(10)        TYPE C   VALUE '####',
CNS_TXT_TAI(10)        TYPE C   VALUE '#####',
CNS_TXT_BATCH(20)      TYPE C   VALUE '##########',
CNS_TXT_SHORI(10)      TYPE C   VALUE '#####',
CNS_TXT_SESSION(14)    TYPE C   VALUE '#######',
CNS_TXT_SNAME(12)      TYPE C   VALUE '######',
CNS_TXT_KOSIN(10)      TYPE C   VALUE '#####',
*----- ########
CNS_DYNPRO_FLG(01)     TYPE C   VALUE 'X'," #####
CNS_TCODE              TYPE TSTC-TCODE  VALUE 'PA30',
                                          " ###########
*----- ##########
CNS_PARA_0(1)          TYPE C VALUE '0',        " ####
CNS_PARA_1(1)          TYPE C VALUE '1',        " ####
CNS_P_SNAME(07)        TYPE C VALUE 'P_SNAME',  " ######
CNS_P_MODE(06)         TYPE C VALUE 'P_MODE',   " #####

*----- ########
CNS_T01                TYPE STRING  VALUE '########',
 "####
CNS_PATH(03)           TYPE C  VALUE 'C:\',  "######
CNS_TXT(30)            TYPE C  VALUE
'######## (*.TXT)|*.TXT',
CNS_GR8(03)            TYPE C  VALUE 'GR8',
CNS_GR9(03)            TYPE C  VALUE 'GR9',
*----- #####
CNS_MODE_N(1)          TYPE C VALUE 'N',   "###
*----- ###########
CNS_OK_INS             TYPE SY-UCOMM
                            VALUE '=INS',      " ##
CNS_OK_SAVE            TYPE SY-UCOMM
                            VALUE '=UPD',      " ##
CNS_OK_DEL             TYPE SY-UCOMM
                            VALUE '=DEL',      " ##
CNS_OK_UPDL            TYPE SY-UCOMM
                            VALUE '=UPDL',     " ##
CNS_OK_BACK            TYPE SY-UCOMM
                            VALUE '/EBCK'.     " ###

************************************************************************
*  #####
************************************************************************

*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
*----- ##########
  PERFORM INIT_PARAMETER.
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
*----- #######
  IF SSCRFIELDS-UCOMM = CNS_ONLI OR
     SSCRFIELDS-UCOMM = SPACE.
*----- ######
    IF P_DATE01 = CNS_X.
      SET CURSOR FIELD 'P_DATUM1'.
      PERFORM CHECK_OBLIGATORY USING P_DATUM1.
      PERFORM GD_CHECK_YYYYMM USING P_DATUM1.               "1800#
    ELSEIF P_DATE02 = CNS_X.
      SET CURSOR FIELD 'P_DATUM2'.
      PERFORM CHECK_OBLIGATORY USING P_DATUM2.
      PERFORM GD_CHECK_YYYY USING P_DATUM2+0(4).            "1800#
    ELSEIF P_DATE03 = CNS_X.
      SET CURSOR FIELD 'P_DATUM3'.
      PERFORM CHECK_OBLIGATORY USING P_DATUM3.
      PERFORM GD_CHECK_YYYY USING P_DATUM3+0(4).            "1800#
    ELSEIF P_DATE04 = CNS_X.
      SET CURSOR FIELD 'P_DATUM4'.
      PERFORM CHECK_OBLIGATORY USING P_DATUM4.
      PERFORM GD_CHECK_YYYY USING P_DATUM4+0(4).            "1800#
    ENDIF.
  ENDIF.
*----- #######
  IF SSCRFIELDS-UCOMM = CNS_ONLI.
    CLEAR: WK_ANS.
    PERFORM CHECK_PARAMETERS.              " ############
  ENDIF.
***** START(#101) ADD: 2005/10/01 D.Hayashi
* ###########
  SELECT SINGLE CPCODEPAGE ZZFLGUC
  FROM ZHRBPJPT_CDPAGE INTO (GV_CDPAGE,GV_ZZFLGUC)
  WHERE CPCODEPAGE = P_ICDPG.
  IF SY-SUBRC <> 0.
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E609(ZHRBPJP) WITH  TEXT-E98.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 D.Hayashi
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FILE01.
  PERFORM INC_GET_FILENAME                 " ###########
           CHANGING WK_ERR_FLG.
  IF NOT ( WK_ERR_FLG IS INITIAL ).
    EXIT.
  ENDIF.

AT SELECTION-SCREEN OUTPUT.
  PERFORM INPUT_SCREEN_CONTROL.            " ######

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




*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.

  IF P_SEL03 = CNS_X.
*----- PC ##########
    PERFORM FILE_UPLOAD.
  ELSE.
*----- ##########
    PERFORM POPUP_STEP.
    IF WK_ANS = CNS_POPR OR
       WK_ANS = CNS_POPA.
    ELSE.
*----- PC ##########
      PERFORM FILE_UPLOAD.
    ENDIF.
  ENDIF.

*----- 0#####
  PERFORM CHECK_ZERO.

*----- #######################
  PERFORM GET_DATE.

*&---------------------------------------------------------------------*
*  #############
*----------------------------------------------------------------------*
*----- ######################
  TAB_DBCHEK[] = TAB_UPDATA[].

  LOOP AT TAB_UPDATA INTO STR_UPDATA.
*----- #####
    PERFORM  CLEAR_PROC.
*----- ##
    WK_TABIX = SY-TABIX.
*----- ######
    PERFORM  FILE_MOVE.

*----- ########
    PERFORM  READ_INFO.
*-----#########
    IF STR_PERNR-FLGER  =  CNS_X.
      CLEAR : STR_PERNR.    " ##############
      CONTINUE.
    ENDIF.

*----- ########
    PERFORM  FILE_CHECK.
*----- #########
    IF STR_PERNR-FLGER  =  CNS_X.
      CLEAR : STR_PERNR.    " ##############
      CONTINUE.
    ENDIF.

*----- #########
    PERFORM CHECK_DATA.
*-----#########
    IF STR_PERNR-FLGER  =  CNS_X.
      CLEAR : STR_PERNR.    " ##############
      CONTINUE.
    ENDIF.

*----- #######
    PERFORM READ_P128.
*-----#########
    IF STR_PERNR-FLGER  =  CNS_X.
      CLEAR : STR_PERNR.    " ##############
      CONTINUE.
    ENDIF.


*----- #######/########
    PERFORM MATCH_PROC.

  ENDLOOP.

*----- #################
  PERFORM CHECK_BDC_CNT.
  CHECK P_SEL03 <> CNS_X.                   " ####
  CHECK FLG_BDC_ZERO <> CNS_X.              " #######0#####

*----- ##########
  IF P_SEL05 = CNS_X.
    PERFORM BDC_OPEN.
  ENDIF.
  CLEAR: STR_BDC.

  LOOP AT TAB_BDC INTO STR_BDC.
    PERFORM BATCH_EXEC.
    CLEAR: STR_BDC.
  ENDLOOP.
*----- ##########
  IF P_SEL05 = CNS_X.
    PERFORM BDC_CLOSE.
  ENDIF.
*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
*----- #########################
  IF FLG_ERR <> CNS_X.
    PERFORM WRITE_LOG.
  ENDIF.
*&---------------------------------------------------------------------*
*  #######
*----------------------------------------------------------------------*
TOP-OF-PAGE.

*----- #####
  PERFORM WRITE_HEADER0.

************************************************************************
*  ######
***********************************************************************
*&---------------------------------------------------------------------*
*&      Form  INIT_PARAMETER
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM INIT_PARAMETER.

*----- #########
  CMNT_T_1 = CNS_TITLE_1.     "#####
  CMNT_T_2 = CNS_TITLE_2.     "####
  CMNT_T_3 = CNS_TITLE_3.     "####
  CMNT_T_4 = CNS_TITLE_4.     "####
  CMNT_T_5 = CNS_TITLE_5.     "######
  WK_TXP01 = CNS_TXT_SUB.     " #####
  WK_TXP02 = CNS_TXT_SYO.     " ####
  WK_TXP03 = CNS_TXT_TAI.     " #####
  WK_TXP04 = CNS_TXT_BATCH.   " ########
  WK_TXP05 = CNS_TXT_SESSION. " #######
  WK_TXP06 = CNS_TXT_SNAME.   " ######
  WK_TXP07 = CNS_TXT_KOSIN.   " #####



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


ENDFORM.                    " INIT_PARAMETER
*&---------------------------------------------------------------------*
*&      Form  INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM INPUT_SCREEN_CONTROL.

*----- ############
  IF P_SEL05 = CNS_X.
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
  ELSEIF P_SEL04 = CNS_X.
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


ENDFORM.                    " INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM CHECK_PARAMETERS.

  IF P_SEL05 = CNS_X.                      "##########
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
*&      FORM CHANGE_INPUT_STAT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->$_IN_MODID   MODIFY ID
*      -->$_IN_STATUS  SCREEN-INPUT#####
*----------------------------------------------------------------------*
FORM CHANGE_INPUT_STAT
     USING VALUE($_IN_MODID)  TYPE ANY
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
    $_OT_ERR = CNS_X.                           " ########
  ELSE.
    READ TABLE LWK_FILE INDEX 1 INTO P_FILE01.   " #######
  ENDIF.

*----- SPACE######ID#SET
  SET PARAMETER ID CNS_GR8 FIELD SPACE.
  SET PARAMETER ID CNS_GR9 FIELD SPACE.


ENDFORM.                                         " INC_GET_FILENAME
*&---------------------------------------------------------------------*
*&      Form  FILE_UPLOAD
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM FILE_UPLOAD.
*---- #########
  DATA : LWK_FILE TYPE STRING.
  LWK_FILE = P_FILE01.            " ######
***** START(#101) ADD: 2005/10/01 D.Hayashi
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 D.Hayashi
  LWK_FILE = P_FILE01.
***** START(#101) ADD: 2005/10/01 D.Hayashi
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 D.Hayashi


*----- ##########
  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LWK_FILE  "######
      FILETYPE                = CNS_TYPE  "ASC
      HAS_FIELD_SEPARATOR     = CNS_X
***** START(#101) ADD: 2005/10/01 D.Hayashi
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM               = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 D.Hayashi

    TABLES
      DATA_TAB                = TAB_UPDATA "#########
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
    CLEAR : SSCRFIELDS-UCOMM.
    MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.
    " ####################
    WRITE /1 WK_MSG_CALL.
    STOP.
  ENDIF.

ENDFORM.                    " FILE_UPLOAD
*&---------------------------------------------------------------------*
*&      Form  FILE_CHECK
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM FILE_CHECK.

  IF P_SUB01 = CNS_X.  " ####
*----- ###########
    PERFORM DATA_CHECK_OBNAM.

  ELSE.              " #####
*----- ####1######
    PERFORM DATA_CHECK_TXT01.
*----- ###########73##########
    IF STR_PERNR-FLGER  =  CNS_X.
      EXIT.
    ENDIF.
    PERFORM DATA_CHECK_LENGTH.
  ENDIF.

ENDFORM.                    " FILE_CHECK
*&---------------------------------------------------------------------*
*&      Form  READ_INFO
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM READ_INFO.

*----- ###########
  PERFORM DATA_CHECK_PERNR.
*----- #########
  IF STR_PERNR-FLGER  =  CNS_X.
    EXIT.
  ENDIF.

*----- ##########
  PERFORM READ_P0000.
*----- #########
  IF STR_PERNR-FLGER  =  CNS_X.
    EXIT.
  ENDIF.

*----- ##########
  PERFORM READ_P0002.
*----- #########
  IF STR_PERNR-FLGER  =  CNS_X.
    EXIT.
  ENDIF.

ENDFORM.                    " READ_INFO
*&---------------------------------------------------------------------*
*&      Form  READ_P128
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM READ_P128.

*----- #######
  IF P_SUB01 = CNS_X.  " ####
    PERFORM READ_P0128_IPPAN.
  ELSE.                " #####
    PERFORM READ_P0128_KOJIN.
  ENDIF.

ENDFORM.                                                    "READ_P128
*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER0
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM WRITE_HEADER0.

  PERFORM GD_WRITE_HEADER.

  SKIP.

*----- ######0####
  IF FLG_HEAD_ZERO = CNS_X.
*----- ###########
  ELSEIF FLG_WRITE <> CNS_X
         AND FLG_ERR <> CNS_X.

    PERFORM WRITE_HEADER_2.  " ######

  ENDIF.

ENDFORM.                    " WRITE_HEADER0
*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER_2
*&---------------------------------------------------------------------*
*       ####
*----------------------------------------------------------------------*
FORM WRITE_HEADER_2.

*----- #########
  DATA : LWK_SUBTY(10)    TYPE C,   " #####
         LWK_SYORI(04)    TYPE C,   " ####
         LWK_JMODE(08)    TYPE C,   " #####
         LWK_SYUBE(08)    TYPE C,   " ######
         LWK_MTEXT(10)    TYPE C,   " ######
         LWK_BATCH(22)    TYPE C.   " #######

*----- #####
  IF P_SUB01 = CNS_X.               " #####
    LWK_SUBTY = CNS_TXT_HEAD13.
    LWK_MTEXT = CNS_TXT_HEAD23.     " #####',
  ELSE.
    LWK_SUBTY = CNS_TXT_HEAD14.
    LWK_MTEXT = CNS_TXT_HEAD24.     " ####',
  ENDIF.

  IF P_SEL01 = CNS_X.               " ####
    LWK_SYORI = CNS_TXT_HEAD15.     " ##
  ELSE.
    LWK_SYORI = CNS_TXT_HEAD16.     " ##
  ENDIF.

  IF P_SEL03 = CNS_X.               " #####
    LWK_JMODE = CNS_TXT_HEAD17.     " ###
  ELSE.
    LWK_JMODE = CNS_TXT_HEAD18.     " ##
    IF FLG_BDC_ZERO = CNS_X.
      LWK_JMODE = '####'.
    ENDIF.
  ENDIF.

  IF P_SEL04 = CNS_X.               " #######
    LWK_BATCH = TEXT-004.           " Call transaction
  ELSE.
    LWK_BATCH = CNS_TXT_HEAD26.     " #####
  ENDIF.

  IF P_DATE01 = CNS_X.
    LWK_SYUBE = CNS_TXT_HEAD19.     " ####
  ELSEIF P_DATE02 = CNS_X.
    LWK_SYUBE = CNS_TXT_HEAD20.     " ####',
  ELSEIF P_DATE03 = CNS_X.
    LWK_SYUBE = CNS_TXT_HEAD21.     " ####',
  ELSEIF P_DATE04 = CNS_X.
    LWK_SYUBE = CNS_TXT_HEAD22.     " ###',
  ENDIF.

  WK_LONG = 80.
  PERFORM TEXT_ADJEST USING     P_FILE01
                                WK_LONG
                      CHANGING  P_FILE01.


  WRITE :/001 CNS_TXT_HEAD02,       " #####:
          013 LWK_SUBTY,
          025 CNS_TXT_HEAD05,       " ######:
          039 LWK_SYUBE,
          049 CNS_TXT_HEAD06,       " ####:
          059 WK_BEGDA  USING EDIT MASK CNS_MASC,
          069 CNS_KARA,
          071 WK_ENDDA  USING EDIT MASK CNS_MASC,
          170 SPACE.


  NEW-LINE.
  WRITE :/001     CNS_TXT_HEAD03,       " ####:
          011     LWK_SYORI,
          017     CNS_TXT_HEAD04,       " #####:
          029     LWK_JMODE,
          039     CNS_TXT_SHORI,        " ####
          049     LWK_BATCH,
          067     CNS_TXT_HEAD07,        "#######
          083(80) P_FILE01,
          170     SPACE.

  WRITE :/001(255) SY-ULINE.

  IF ( CNT_ERR <> 0 )  .    " ERR##
    FORMAT INTENSIFIED ON COLOR COL_HEADING.
    WRITE :/001(05) CNS_TXT_HEAD30,                " ##
            008     CNS_TXT_HEAD08,     " #####
            020     CNS_TXT_HEAD09,     " ##
            044     CNS_TXT_HEAD11,     " ##
            050     LWK_MTEXT,          " ####
            098     CNS_TXT_HEAD12,     " #####
            170 SPACE.

    WRITE :/001(255) SY-ULINE.

  ENDIF.

ENDFORM.                    " WRITE_HEADER_2
*&---------------------------------------------------------------------*
*&      Form  READ_P0002
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM READ_P0002.

  CLEAR   P0002.
  REFRESH P0002.
  RP-READ-INFOTYPE  STR_UPDATA-PERNR            " #########
                    0002                        " IT0002(#######)
                    P0002                       " #####P0002
                    WK_ENDDA                    " ###
                    WK_ENDDA.                   " ###
  IF  SY-SUBRC <> 0.
  ELSE.
    SORT P0002 BY ENDDA DESCENDING.
    LOOP AT P0002.
      CONCATENATE P0002-NACHN P0002-VORNA INTO STR_PERNR-ENAME
                                     SEPARATED BY CNS_ZSPACE.
      EXIT.
    ENDLOOP.
  ENDIF.

ENDFORM.                    " READ_P0002
*&---------------------------------------------------------------------*
*&      Form  READ_P0128_KOJIN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM READ_P0128_KOJIN.

  CLEAR   P0128.
  REFRESH P0128.
  RP-READ-INFOTYPE  STR_UPDATA-PERNR           " ######
                    0128                       " IT0128(####)
                    P0128                      " #####P0128
                    WK_BEGDA                   " ###
                    WK_ENDDA.                  " ###

  LOOP AT P0128 WHERE  PERNR = STR_UPDATA-PERNR
                 AND   SUBTY = WK_SUBTY
                 AND   BEGDA = WK_BEGDA
                 AND   ENDDA = WK_ENDDA
                 AND   OBJCT = WK_OBJCT        " ####
                 AND   PAYTY = WK_PAYTY
                 AND   PAYID = WK_PAYID.

    STR_P0128_DATA-SPRSL =  P0128-SPRSL.
    STR_P0128_DATA-OBNAM =  P0128-OBNAM.
    STR_P0128_DATA-SEQNR =  P0128-SEQNR.
    APPEND : STR_P0128_DATA TO TAB_P0128_DATA.
    CLEAR  : STR_P0128_DATA.
  ENDLOOP.
  IF SY-SUBRC <> 0.
*----- #########
    IF P_SEL02 = CNS_X.
      MESSAGE E614(ZHRBPJP_PY) INTO WK_MSG.
      STR_PERNR-ERROR  =  WK_MSG.  " ###############
      STR_PERNR-FLGER  =  CNS_X.
      APPEND : STR_PERNR TO TAB_PERNR.
      CNT_ERR = CNT_ERR + 1.
      EXIT.
    ELSE.
*------ ##########

    ENDIF.
  ENDIF.
ENDFORM.                    " READ_P0128
*&---------------------------------------------------------------------*
*&      Form  BATCH_INPUT
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM BATCH_INPUT.

  APPEND STR_PERNR TO TAB_BDC.

  IF P_SEL03 = CNS_X.
    CNT_OK = CNT_OK + 1.
  ENDIF.

ENDFORM.                    " BATCH_INPUT
*&---------------------------------------------------------------------*
*&      Form  BDC_SCREEN1_INS
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM BDC_SCREEN1_INS.

  PERFORM INC_BDC_DYNPRO USING 'SAPMP50A'    '1000'.
  PERFORM INC_BDC_FIELD  USING 'RP50G-PERNR' STR_BDC-PERNR.
  " #####
  PERFORM INC_BDC_FIELD  USING 'RP50G-BEGDA' STR_BDC-BEGDA. " ###
  PERFORM INC_BDC_FIELD  USING 'RP50G-ENDDA' STR_BDC-ENDDA. " ###
  PERFORM INC_BDC_FIELD  USING 'RP50G-TIMR6' CNS_X.           " ##
  PERFORM INC_BDC_FIELD  USING 'RP50G-CHOIC' CNS_INFO_0128.
  " #######
  PERFORM INC_BDC_FIELD  USING 'RP50G-SUBTY' WK_SUBTY.     " #####
  PERFORM INC_BDC_FIELD  USING 'BDC_OKCODE'  CNS_OK_INS.   " ##

ENDFORM.                    " BDC_SCREEN1_INS
*&---------------------------------------------------------------------*
*&      Form  BDC_SCREEN2_INS
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM BDC_SCREEN2_INS.

  PERFORM INC_BDC_DYNPRO USING 'MP012800'      '2000'.
  PERFORM INC_BDC_FIELD  USING 'P0128-BEGDA'   STR_BDC-BEGDA.
  PERFORM INC_BDC_FIELD  USING 'P0128-ENDDA'   STR_BDC-ENDDA.
  PERFORM INC_BDC_FIELD  USING 'P0128-SPRSL'   CNS_SPRSL.        " ##
  PERFORM INC_BDC_FIELD  USING 'P0128-PAYTY'   WK_PAYTY.
  PERFORM INC_BDC_FIELD  USING 'P0128-PAYID'   WK_PAYID.
  PERFORM INC_BDC_FIELD  USING 'P0128-ORDNO'   STR_BDC-ORDNO.  " ##

  IF P_SUB01 = CNS_X.   " ####
    PERFORM INC_BDC_FIELD  USING 'Q0128-OBNAM'   STR_BDC-OBNAM.
  ELSE.                 " #####
    PERFORM INC_BDC_FIELD  USING 'Q0128-TDTITLE'        WK_HYODAI.
*----- ####1
    IF NOT ( STR_BDC-TXT01 IS INITIAL ).
      PERFORM INC_BDC_FIELD  USING 'Q0128-TDFORMAT(01)'   CNS_ASTER.
      PERFORM INC_BDC_FIELD  USING 'Q0128-TDLINE(01)'  STR_BDC-TXT01.
    ENDIF.
*----- ####2
    IF NOT ( STR_BDC-TXT02 IS INITIAL ).
      PERFORM INC_BDC_FIELD  USING 'Q0128-TDFORMAT(02)'   CNS_ASTER.
      PERFORM INC_BDC_FIELD  USING 'Q0128-TDLINE(02)'  STR_BDC-TXT02.
    ENDIF.
*----- ####3
    IF NOT ( STR_BDC-TXT03 IS INITIAL ).
      PERFORM INC_BDC_FIELD  USING 'Q0128-TDFORMAT(03)'   CNS_ASTER.
      PERFORM INC_BDC_FIELD  USING 'Q0128-TDLINE(03)'  STR_BDC-TXT03.
    ENDIF.

  ENDIF.

  PERFORM INC_BDC_FIELD  USING 'BDC_OKCODE'  CNS_OK_SAVE. " ##


ENDFORM.                    " BDC_SCREEN2_INS
*&---------------------------------------------------------------------*
*&      Form  BDC_SCREEN1_DEL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM BDC_SCREEN1_DEL.

  PERFORM INC_BDC_DYNPRO USING 'SAPMP50A'    '1000'.
  PERFORM INC_BDC_FIELD  USING 'RP50G-PERNR' STR_BDC-PERNR.
  " #####
  PERFORM INC_BDC_FIELD  USING 'RP50G-BEGDA' STR_BDC-BEGDA. " ###
  PERFORM INC_BDC_FIELD  USING 'RP50G-ENDDA' STR_BDC-ENDDA. " ###
  PERFORM INC_BDC_FIELD  USING 'RP50G-TIMR6' CNS_X.           " ##

  PERFORM INC_BDC_FIELD  USING 'RP50G-CHOIC' CNS_INFO_0128.
  " #######
  PERFORM INC_BDC_FIELD  USING 'RP50G-SUBTY'  WK_SUBTY.
  " #####
  PERFORM INC_BDC_FIELD  USING 'RP50G-SEQNR'
                                STR_P0128_DATA-SEQNR.        " ##
  PERFORM INC_BDC_FIELD  USING 'BDC_OKCODE'  CNS_OK_DEL.     " ##

ENDFORM.                    " BDC_SCREEN1_DEL
*&---------------------------------------------------------------------*
*&      Form  BDC_SCREEN2_DEL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM BDC_SCREEN2_DEL.

  PERFORM INC_BDC_DYNPRO USING 'MP012800'     '2000'.
  PERFORM INC_BDC_FIELD  USING 'BDC_OKCODE'
                                CNS_OK_UPDL.                 " ##
  PERFORM INC_BDC_DYNPRO USING 'MP012800'     '2000'.
  PERFORM INC_BDC_FIELD  USING 'BDC_OKCODE'
                                CNS_OK_BACK.  " /EBCK

ENDFORM.                    " BDC_SCREEN2_DEL
*&---------------------------------------------------------------------*
*&      Form  DATA_CHECK_PERNR
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM DATA_CHECK_PERNR.

*----- ######
  DATA : LWK_HTYPE         TYPE DD01V-DATATYPE.

*----- ###########
  IF STR_UPDATA-PERNR IS INITIAL.
*----- ###
    CLEAR : WK_MSG.
    MESSAGE E609(ZHRBPJP) WITH CNS_MSG_TXT02 INTO WK_MSG.
    STR_PERNR-ERROR  =  WK_MSG.
    " ##############
    STR_PERNR-FLGER  =  CNS_X.
    APPEND : STR_PERNR TO TAB_PERNR.
    CNT_ERR = CNT_ERR + 1.
    EXIT.
  ENDIF.
*----- ######
  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      STRING_IN = STR_UPDATA-PERNR
    IMPORTING
      HTYPE     = LWK_HTYPE.

  IF LWK_HTYPE <> CNS_HTYPE OR
    STR_UPDATA-PERNR IS INITIAL.
*----- #########
    CLEAR : WK_MSG.
    MESSAGE E609(ZHRBPJP) WITH CNS_MSG_TXT02 INTO WK_MSG.
    STR_PERNR-ERROR  =  WK_MSG.    "##############
    STR_PERNR-FLGER  =  CNS_X.
    APPEND : STR_PERNR TO TAB_PERNR.
    CNT_ERR = CNT_ERR + 1.
    EXIT.
  ENDIF.

ENDFORM.                    " DATA_CHECK_PERNR
*&---------------------------------------------------------------------*
*&      Form  FILE_MOVE
*&---------------------------------------------------------------------*
*       ##
*----------------------------------------------------------------------*
FORM FILE_MOVE.

  STR_PERNR-TABIX = WK_TABIX.
  STR_PERNR-PERNR = STR_UPDATA-PERNR.    " #####
  STR_PERNR-OBNAM = STR_UPDATA-OBNAM.    " #####
  STR_PERNR-ORDNO = STR_UPDATA-ORDNO.    " ##
  STR_PERNR-BEGDA = WK_BEGDA.            " ###
  STR_PERNR-ENDDA = WK_ENDDA.            " ###
  STR_PERNR-TXT01 = STR_UPDATA-TXT01.    " ####
  STR_PERNR-TXT02 = STR_UPDATA-TXT02.    " ####
  STR_PERNR-TXT03 = STR_UPDATA-TXT03.    " ####

ENDFORM.                    " FILE_MOVE
*&---------------------------------------------------------------------*
*&      Form  DATA_CHECK_OBNAM
*&---------------------------------------------------------------------*
*       #####70##############
*----------------------------------------------------------------------*
FORM DATA_CHECK_OBNAM.

*----- ###########
  IF STR_UPDATA-OBNAM IS INITIAL.
*----- ###
    CLEAR : WK_MSG.
    MESSAGE E609(ZHRBPJP) WITH CNS_MSG_TXT03 INTO WK_MSG.
    STR_PERNR-ERROR  =  WK_MSG.  " ################
    STR_PERNR-FLGER  =  CNS_X.
    APPEND : STR_PERNR TO TAB_PERNR.
    CNT_ERR = CNT_ERR + 1.
    EXIT.
  ENDIF.

ENDFORM.                    " DATA_CHECK_OBNAM
*&---------------------------------------------------------------------*
*&      Form  DATA_CHECK_TXT01
*&---------------------------------------------------------------------*
*       ####1####
*----------------------------------------------------------------------*
FORM DATA_CHECK_TXT01.
*----- ####01######
  IF STR_UPDATA-TXT01 IS INITIAL.
*----- ###
    CLEAR : WK_MSG.
    MESSAGE E609(ZHRBPJP) WITH CNS_MSG_TXT04 INTO WK_MSG.
    STR_PERNR-ERROR  =  WK_MSG.  " ####1###########
    STR_PERNR-FLGER  =  CNS_X.
    APPEND : STR_PERNR TO TAB_PERNR.
    CNT_ERR = CNT_ERR + 1.
    EXIT.
  ENDIF.

ENDFORM.                    " DATA_CHECK_TXT01
*&---------------------------------------------------------------------*
*&      Form  DATA_CHECK_LENGTH
*&---------------------------------------------------------------------*
*       ##########(73################)
*----------------------------------------------------------------------*
FORM DATA_CHECK_LENGTH.

*----- #######################
  STR_TXT_LENGTH-TXT01 = STR_UPDATA-TXT01.
  IF STR_UPDATA-TXT02 IS NOT INITIAL.
    STR_TXT_LENGTH-TXT02 = STR_UPDATA-TXT02.
  ENDIF.
  IF STR_UPDATA-TXT03 IS NOT INITIAL.
    STR_TXT_LENGTH-TXT03 = STR_UPDATA-TXT03.
  ENDIF.
*----- 73################
  IF STR_TXT_LENGTH-TXT01+72(28) IS INITIAL
     AND STR_TXT_LENGTH-TXT02+72(28) IS INITIAL
     AND STR_TXT_LENGTH-TXT03+72(28) IS INITIAL.
  ELSE.
    MESSAGE E609(ZHRBPJP) WITH CNS_MSG_TXT05 INTO WK_MSG.
    STR_PERNR-ERROR = WK_MSG.  " ################
    STR_PERNR-FLGER = CNS_X.
    APPEND : STR_PERNR TO TAB_PERNR.
    CNT_ERR = CNT_ERR + 1.
    EXIT.
  ENDIF.
ENDFORM.                    "DATA_CHECK_LENGTH
*&---------------------------------------------------------------------*
*&      Form  GET_DATE
*&---------------------------------------------------------------------*
*       #######################
*----------------------------------------------------------------------*
FORM GET_DATE.
*----- ######
  DATA : LWK_TXT(08)   TYPE C,
         LWK_DATUM     TYPE SY-DATUM.

*----- ######
*----- #########
  IF P_DATE01 = CNS_X.
    WK_BEGDA+0(06) = P_DATUM1.
    WK_BEGDA+6(2)  = CNS_BEGIN.
    PERFORM CALL_MONTH USING    WK_BEGDA
                                CNS_MOP01   " +1
                       CHANGING LWK_DATUM.
    WK_ENDDA = LWK_DATUM - 1.
*----- #########
  ELSEIF P_DATE02 = CNS_X.
    WK_BEGDA  = P_DATUM2.
    WK_ENDDA = P_DATUM2.
*----- #########
  ELSEIF P_DATE03 = CNS_X.
    WK_BEGDA  = P_DATUM3.
    WK_ENDDA = P_DATUM3.
*----- ########
  ELSE.
    WK_BEGDA  = P_DATUM4.
    WK_ENDDA = P_DATUM4.
  ENDIF.

*------ P0128#####
  IF P_SUB01 = CNS_X.          " ####
    WK_SUBTY = CNS_SUBTY_01.
    WK_OBJCT = CNS_OBJ_IPPA.
    WK_TXTID = CNS_ID_IPPA.
  ELSE.                        " #####
    WK_SUBTY = CNS_SUBTY_02.
    WK_OBJCT = CNS_OBJ_KOJI.
    WK_TXTID = CNS_ID_KOJI.
  ENDIF.

*----- #######/######
  IF P_DATE01 = CNS_X.
    WK_PAYTY = CNS_PAYTY_GETU.
    WK_PAYID = CNS_PAYID_GETU.
    LWK_TXT   = CNS_TXT_HEAD19.   " ####
  ELSEIF P_DATE02 = CNS_X.
    WK_PAYTY = CNS_PAYTY_TEI.
    WK_PAYID = CNS_PAYID_TEI.
    LWK_TXT   = CNS_TXT_HEAD20.   " ####
  ELSEIF P_DATE03 = CNS_X.
    WK_PAYTY = CNS_PAYTY_RIN.
    WK_PAYID = CNS_PAYID_RIN.
    LWK_TXT   = CNS_TXT_HEAD21.   " ####
  ELSE.
    WK_PAYTY = CNS_PAYTY_TAI.
    WK_PAYID = CNS_PAYID_TAI.
    LWK_TXT   = CNS_TXT_HEAD22.   " ###
  ENDIF.

*----- ##
  IF P_SUB01 = CNS_X.
    WK_HYODAI = SPACE.
  ELSE.
    WK_HYODAI+0(02) = WK_BEGDA+4(02).
    WK_HYODAI+2(02) = CNS_TXT_TUKI.
    WK_HYODAI+4(08) = LWK_TXT.
  ENDIF.

ENDFORM.                    " GET_DATE
*&---------------------------------------------------------------------*
*&      Form  CLEAR_PROC
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM CLEAR_PROC.

  CLEAR :
          STR_PERNR,          " ######
          STR_DBCHEK,         " #######
          STR_P0128_DATA,                                   " P0128###
          FLG_BATCH,          " #######
          FLG_DEL,            " ########
          FLG_P0128_TXTER,    " #########
          WK_SY_SUBRC,        " #######
          WK_MSG.             " ########

  REFRESH:
         TAB_P0128_DATA.                                    " P0128###


ENDFORM.                    " CLEAR_PROC
*&---------------------------------------------------------------------*
*&      Form  WRITE_LOG
*&---------------------------------------------------------------------*
*        ####
*----------------------------------------------------------------------*
FORM WRITE_LOG.
*----- ######0#######
  IF CNT_ALL <> 0.

*----- #############
    IF CNT_ERR <> 0.
      LOOP AT TAB_PERNR INTO STR_PERNR
                      WHERE FLGER = CNS_X.
*----- ####
        PERFORM WRITE_PROC.
      ENDLOOP.
*----- ########################
      FLG_WRITE = CNS_X.
      FORMAT RESET.
      NEW-PAGE.
      PERFORM WRITE_COUNT.
*----- ########
    ELSE.
      FORMAT RESET.
      FLG_WRITE = CNS_X.
      PERFORM WRITE_COUNT.
    ENDIF.

  ENDIF.

ENDFORM.                    " WRITE_LOG
*&---------------------------------------------------------------------*
*&      Form  WRITE_PROC
*&---------------------------------------------------------------------*
*       ####
*----------------------------------------------------------------------*
FORM WRITE_PROC.
  FORMAT INTENSIFIED OFF COLOR COL_NORMAL.
*----- ######
  IF P_SUB01 = CNS_X.
    PERFORM WRITE_IPPAN.
*----- #######
  ELSE.
    PERFORM WRITE_KOJIN.
  ENDIF.
ENDFORM.                    " WRITE_PROC
*&---------------------------------------------------------------------*
*&      Form  MATCH_PROC
*&---------------------------------------------------------------------*
*       ####### # ##########
*----------------------------------------------------------------------*
FORM MATCH_PROC.

  CLEAR : FLG_DEL.

  IF P_SEL01 = CNS_X.   " ##
    IF TAB_P0128_DATA[] IS INITIAL.
*----- ########
      PERFORM  BATCH_INPUT.
    ELSE.
      PERFORM  INSERT_PROC.
    ENDIF.
  ELSE.              " ##
    IF TAB_P0128_DATA[] IS INITIAL.
    ELSE.
      IF P_SUB01 = CNS_X.        " ####
        PERFORM  DELETE_IPPAN.
      ELSE.
        PERFORM  DELETE_PROC.  " #####
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.                    " MATCH_PROC
*&---------------------------------------------------------------------*
*&      Form  CALL_READ_TEXT
*&---------------------------------------------------------------------*
*       P0128#######################
*----------------------------------------------------------------------*
FORM CALL_READ_TEXT.
*SAPscript: ######
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      ID                      = WK_TXTID   " ####ID
      LANGUAGE                = STR_P0128_DATA-SPRSL " ##
      NAME                    = STR_P0128_DATA-OBNAM " #####
      OBJECT                  = WK_OBJCT       " ######
    IMPORTING
      HEADER                  = STR_HEADER     " ####
    TABLES
      LINES                   = TAB_LINES      " #####
    EXCEPTIONS
      ID                      = 1
      LANGUAGE                = 2
      NAME                    = 3
      NOT_FOUND               = 4
      OBJECT                  = 5
      REFERENCE_CHECK         = 6
      WRONG_ACCESS_TO_ARCHIVE = 7
      OTHERS                  = 8.

  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    " CALL_READ_TEXT
*&---------------------------------------------------------------------*
*&      Form  MATCH_KOJIN
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM MATCH_KOJIN.

  LOOP AT TAB_LINES INTO STR_LINES.
    CASE SY-TABIX.
      WHEN 1.

        PERFORM TEXT_CHECK USING STR_LINES-TDLINE
                                 STR_UPDATA-TXT01.
      WHEN 2.
        PERFORM TEXT_CHECK USING STR_LINES-TDLINE
                                 STR_UPDATA-TXT02.
      WHEN 3.
        PERFORM TEXT_CHECK USING STR_LINES-TDLINE
                                 STR_UPDATA-TXT03.
    ENDCASE.
  ENDLOOP.
ENDFORM.                    " MATCH_KOJIN
*&---------------------------------------------------------------------*
*&      Form  TEXT_CHECK
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*  -->  $_IN_TXT1        #######
*  -->  $_IN_TXT2        #######
*----------------------------------------------------------------------*
*FORM TEXT_CHECK USING $_IN_TXT1
*                      $_IN_TXT2.
FORM TEXT_CHECK USING VALUE($_IN_TXT1) TYPE C
                      VALUE($_IN_TXT2) TYPE C.
*----- #####
  IF P_SEL01 = CNS_X.   " ##

    IF $_IN_TXT1 <> $_IN_TXT2.
      CNT_TXT_ERR = CNT_TXT_ERR + 1. " #######
    ENDIF.
*----- #####
  ELSE.  " ##
    IF $_IN_TXT1 <> $_IN_TXT2.
      CNT_TXT_ERR = CNT_TXT_ERR + 1. " #######
      FLG_P0128_TXTER = CNS_X.
    ELSE.
    ENDIF.
  ENDIF.

ENDFORM.                    " TEXT_CHECK
*&---------------------------------------------------------------------*
*&      Form  CALL_MONTH
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
*      -->$_IN_date_stand  ###
*      -->$_IN_CNS_MONTH     #
*      <--$_OT_date_get    ####
*----------------------------------------------------------------------*
FORM CALL_MONTH  USING   VALUE($_IN_DATE_STAND) TYPE SY-DATUM
                         VALUE($_IN_CNS_MONTH)  TYPE C
                CHANGING VALUE($_OT_DATE_GET)   TYPE SY-DATUM.

*----- ########
  DATA : LWK_DATE  TYPE SY-DATUM.

  LWK_DATE = $_IN_DATE_STAND + 1.
*----- ###############
  CALL FUNCTION 'MONTH_PLUS_DETERMINE'
    EXPORTING
      MONTHS  = $_IN_CNS_MONTH
      OLDDATE = LWK_DATE
    IMPORTING
      NEWDATE = $_OT_DATE_GET.

  $_OT_DATE_GET = $_OT_DATE_GET - 1.

ENDFORM.                    " CALL_MONTH
*&---------------------------------------------------------------------*
*&      Form  INSERT_PROC
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM INSERT_PROC.

  LOOP AT TAB_P0128_DATA INTO STR_P0128_DATA.
*----- #####
    CLEAR :  CNT_TXT_ERR.

*----- #######
    PERFORM CALL_READ_TEXT.

    IF P_SUB01 = CNS_X.
    ELSE.
*----- ########(##########)
      PERFORM MATCH_HYODAI.
    ENDIF.
*----- ##########
    PERFORM MATCH_KOJIN.
*----- ############################
*      ##############
    IF CNT_TXT_ERR >= 1.
      " ####

*----- #########+####1#4########### ##
*      ##############
    ELSE.
      FLG_P0128_TXTER = CNS_X.
      EXIT.
    ENDIF.
  ENDLOOP.

  IF FLG_P0128_TXTER = CNS_X.                " #####
    CLEAR : WK_MSG.
    MESSAGE E613(ZHRBPJP_PY) INTO WK_MSG.
    STR_PERNR-ERROR  =  WK_MSG.  " #############
    STR_PERNR-FLGER  =  CNS_X.
    APPEND : STR_PERNR TO TAB_PERNR.
    CNT_ERR = CNT_ERR + 1.
    EXIT.

  ELSE.
*----- ##############################
*      ################
*----- ########
    PERFORM  BATCH_INPUT.

  ENDIF.

ENDFORM.                    " INSERT_PROC
*&---------------------------------------------------------------------*
*&      Form  DELETE_PROC
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM DELETE_PROC.
*----- #########
  DATA :  L_CNT_ERR TYPE I.
  LOOP AT TAB_P0128_DATA INTO STR_P0128_DATA.
*----- #####
    CLEAR :  CNT_TXT_ERR,
             FLG_P0128_TXTER.

*----- #######
    PERFORM CALL_READ_TEXT.
    IF P_SUB01 = CNS_X.
    ELSE.
*----- ########(##########)
      PERFORM MATCH_HYODAI.
    ENDIF.

    IF FLG_P0128_TXTER = CNS_X.   " #############
      CLEAR : FLG_P0128_TXTER.
      " ##############################
      CONTINUE.
    ENDIF.

*----- ##########
    PERFORM MATCH_KOJIN.
*----- ################################
    IF CNT_TXT_ERR >= 1.
      " ##############################
      L_CNT_ERR = L_CNT_ERR + 1.
      CONTINUE.
    ELSE.
*----- ###############
*----- ########
      FLG_BATCH = CNS_X.   " ######OK###
      APPEND STR_PERNR TO TAB_BDC.
      IF FLG_DEL  =  CNS_N.
        EXIT.
      ELSE.
        " #################
      ENDIF.

    ENDIF.
  ENDLOOP.
*----- FLG_BATCH:#########1##########ON####
*###FLG_BATCH <> CNS_X ####################
  IF FLG_BATCH <> CNS_X.  " ###########
    CLEAR : WK_MSG.
    MESSAGE E614(ZHRBPJP_PY) INTO WK_MSG.
    STR_PERNR-ERROR  =  WK_MSG. " ###############
    STR_PERNR-FLGER  =  CNS_X.
    STR_PERNR-TABIX  =  WK_TABIX.
    APPEND : STR_PERNR TO TAB_PERNR.
    CLEAR  : STR_PERNR .
    FLG_DEL  = CNS_N.   " ###########[N]

  ENDIF.
*----- ###########################1
*      ################1
  IF  L_CNT_ERR = 0.
    CNT_OK = CNT_OK + 1.
    APPEND : STR_PERNR TO TAB_PERNR.
    CLEAR  : STR_PERNR .
  ELSE.
    CNT_ERR = CNT_ERR + 1.
  ENDIF.

ENDFORM.                    " DELETE_PROC
*&---------------------------------------------------------------------*
*&      Form  WRITE_COUNT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM WRITE_COUNT.

  PERFORM GD_WRITE_RESULT USING CNT_ALL
                             CNT_ERR
                             CNS_SKIP
                             CNT_OK
                             P_SEL03.


ENDFORM.                    " WRITE_COUNT
*&---------------------------------------------------------------------*
*&      Form  MATCH_HYODAI
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM MATCH_HYODAI.

  PERFORM TEXT_CHECK  USING STR_HEADER-TDTITLE
                            WK_HYODAI.

ENDFORM.                    " MATCH_HYODAI
*&---------------------------------------------------------------------*
*&      Form  READ_P0128_IPPAN
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM READ_P0128_IPPAN.

  CLEAR   P0128.
  REFRESH P0128.
  RP-READ-INFOTYPE  STR_UPDATA-PERNR            " ######
                    0128                        " IT0128(####)
                    P0128                       " #####P0128
                    WK_BEGDA                    " ###
                    WK_ENDDA.                   " ###

  LOOP AT P0128 WHERE  PERNR = STR_UPDATA-PERNR
                 AND   SUBTY = WK_SUBTY
                 AND   BEGDA = WK_BEGDA
                 AND   ENDDA = WK_ENDDA
                 AND   OBJCT = WK_OBJCT           " ####
                 AND   PAYTY = WK_PAYTY
                 AND   PAYID = WK_PAYID
                 AND   OBNAM = STR_UPDATA-OBNAM.  " ######

    STR_P0128_DATA-SPRSL =  P0128-SPRSL.          " ##
    STR_P0128_DATA-OBNAM =  P0128-OBNAM.          " #####
    STR_P0128_DATA-SEQNR =  P0128-SEQNR.          " ##
    APPEND : STR_P0128_DATA TO TAB_P0128_DATA.
    CLEAR  : STR_P0128_DATA.

  ENDLOOP.
  IF SY-SUBRC <> 0.
    IF P_SEL02 = CNS_X.  " ##
*----- #########
      CLEAR : WK_MSG.
      MESSAGE E614(ZHRBPJP_PY) INTO WK_MSG.
      STR_PERNR-ERROR  =  WK_MSG.  " ###############
      STR_PERNR-FLGER  =  CNS_X.
      APPEND : STR_PERNR TO TAB_PERNR.
      CNT_ERR = CNT_ERR + 1.
      EXIT.
    ELSE.  " ##

    ENDIF.
  ELSE.
    IF P_SEL02 = CNS_X.  " ##
*----- ##############

    ELSE.
*----- ###########
      CLEAR : WK_MSG.
      MESSAGE E613(ZHRBPJP_PY) INTO WK_MSG.
      STR_PERNR-ERROR  =  WK_MSG.  "#############
      STR_PERNR-FLGER  =  CNS_X.
      APPEND : STR_PERNR TO TAB_PERNR.
      CNT_ERR = CNT_ERR + 1.
      EXIT.
    ENDIF.
  ENDIF.

ENDFORM.                    " READ_P0128_IPPAN

*&---------------------------------------------------------------------*
*&      Form  CHECK_OBLIGATORY
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->$_IN_P_DATUM######
*----------------------------------------------------------------------*
FORM CHECK_OBLIGATORY USING  VALUE($_IN_P_DATUM) TYPE ANY.

  IF $_IN_P_DATUM IS INITIAL .
    MESSAGE E612(ZHRBPJP_PY).           " ###############
  ENDIF.

ENDFORM.                    " CHECK_OBLIGATORY
*&---------------------------------------------------------------------*
*&      Form  WRITE_IPPAN
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM WRITE_IPPAN.
*----- #########
  RESERVE 1 LINES.
  WRITE :/001(05)  STR_PERNR-TABIX
                   NO-SIGN
                   RIGHT-JUSTIFIED,  " ##
          008(08)  STR_PERNR-PERNR.  " #####
*----- TEXT_SPLIT
  WK_LONG = 20.
  PERFORM TEXT_ADJEST USING     STR_PERNR-ENAME
                                WK_LONG
                      CHANGING  STR_PERNR-ENAME.

  WK_LONG = 46.
  PERFORM TEXT_ADJEST USING     STR_PERNR-OBNAM
                                WK_LONG
                      CHANGING  STR_PERNR-OBNAM.

  WRITE : 020(20)  STR_PERNR-ENAME,        " #####
          044(03)  STR_PERNR-ORDNO,        " ##
          052(46)  STR_PERNR-OBNAM,        " ####
          098(82)  STR_PERNR-ERROR.        " ########

ENDFORM.                    " WRITE_IPPAN
*&---------------------------------------------------------------------*
*&      Form  WRITE_KOJIN
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM WRITE_KOJIN.
*----- #########
  DATA: LWK_SPACE(084) TYPE C.
  RESERVE 3 LINES.
  WRITE :/001(05)  STR_PERNR-TABIX, " ##
          008(08)  STR_PERNR-PERNR. " #####

*----- ############
  WK_LONG = 20.
  PERFORM TEXT_ADJEST USING STR_PERNR-ENAME WK_LONG
                      CHANGING  STR_PERNR-ENAME.
  WK_LONG = 46.
  PERFORM TEXT_ADJEST USING STR_PERNR-TXT01 WK_LONG
                      CHANGING  STR_PERNR-TXT01.
  WRITE : 020(20)  STR_PERNR-ENAME,            " #####
          044(03)  STR_PERNR-ORDNO,            " ##
          052(46)  STR_PERNR-TXT01,                         " ####01
          098(82)  STR_PERNR-ERROR.            " ########
*###
  IF STR_PERNR-TXT02 IS INITIAL.
  ELSE.
    CLEAR : WK_LONG.
    WK_LONG = 72.
    PERFORM TEXT_ADJEST USING STR_PERNR-TXT02 WK_LONG
                        CHANGING  STR_PERNR-TXT02.
    WRITE :/052(46)  STR_PERNR-TXT02,                       " ####02
            098(82)  LWK_SPACE.
  ENDIF.
*###
  IF STR_PERNR-TXT03 IS INITIAL.
  ELSE.
    CLEAR : WK_LONG.
    WK_LONG = 72.
    PERFORM TEXT_ADJEST USING STR_PERNR-TXT03 WK_LONG
                        CHANGING  STR_PERNR-TXT03.
    WRITE :/052(46)  STR_PERNR-TXT03,                       " ####03
            098(82)  LWK_SPACE.
  ENDIF.
ENDFORM.                    " WRITE_KOJIN
*&---------------------------------------------------------------------*
*&      Form  TEXT_ADJEST
*&---------------------------------------------------------------------*
*       ###########TEXT_SPLIT###
*----------------------------------------------------------------------*
FORM TEXT_ADJEST USING      VALUE($_IN_TEXT) TYPE ANY
                            VALUE($_IN_LENGTH) TYPE ANY
                 CHANGING   VALUE($_IN_RETURN) TYPE ANY.
  CALL FUNCTION 'TEXT_SPLIT'
    EXPORTING
      LENGTH = $_IN_LENGTH
      TEXT   = $_IN_TEXT
    IMPORTING
      LINE   = $_IN_RETURN.

ENDFORM.                   "TEXT_ADJEST
*&---------------------------------------------------------------------*
*&      Form  READ_P0000
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM READ_P0000.

  CLEAR   P0000.
  REFRESH P0000.
  RP-READ-INFOTYPE  STR_UPDATA-PERNR            " #########
                    0000                        " IT0000(#######)
                    P0000                                   " ####P0000
                    WK_ENDDA                    " ###
                    WK_ENDDA.                   " ###
  IF  SY-SUBRC <> 0.
*----- ###
    CLEAR : WK_MSG.
    MESSAGE E000(ZHRBPJP) INTO WK_MSG.
    STR_PERNR-ERROR  =  WK_MSG.   " ###############
    STR_PERNR-FLGER  =  CNS_X.
    APPEND : STR_PERNR TO TAB_PERNR.
    CNT_ERR = CNT_ERR + 1.
    EXIT.
  ELSE.
  ENDIF.

ENDFORM.                    " READ_P0000
*&---------------------------------------------------------------------*
*&      Form  DELETE_IPPAN
*&---------------------------------------------------------------------*
*       #########################
*----------------------------------------------------------------------*
FORM DELETE_IPPAN.
*----- #########
  DATA : L_CNT_OK TYPE I.
  CLEAR : FLG_DEL.
  LOOP AT TAB_P0128_DATA INTO STR_P0128_DATA.
*----- #####
    CLEAR :  CNT_TXT_ERR,
             FLG_P0128_TXTER.

    FLG_BATCH = CNS_X.   " ######OK###
*----- ########
    APPEND STR_PERNR TO TAB_BDC.

    IF FLG_DEL  =  CNS_N.
      EXIT.  "
    ELSE.
      " #################
      L_CNT_OK = L_CNT_OK + 1.
    ENDIF.

  ENDLOOP.

*----- ###########################1
*      ################1
  IF  L_CNT_OK <> 0.
    CNT_OK = CNT_OK + 1.
    APPEND : STR_PERNR TO TAB_PERNR.
    CLEAR  : STR_PERNR .
  ELSE.
    CNT_ERR = CNT_ERR + 1.
  ENDIF.

ENDFORM.                    " DELETE_IPPAN
*&---------------------------------------------------------------------*
*&      Form  POPUP_STEP
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM POPUP_STEP.
  DATA: LWK_TXT(30) TYPE C.
*----- ####
  IF P_SEL02 = CNS_X.

    IF P_SEL05 = CNS_X.
      LWK_TXT = '##########'.
    ELSE.
      LWK_TXT = CNS_POPTEXT_01.
    ENDIF.

    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        TITLEBAR       = CNS_TITLEBAR " ####
        TEXT_QUESTION  = LWK_TXT " ###########
      IMPORTING
        ANSWER         = WK_ANS
      EXCEPTIONS
        TEXT_NOT_FOUND = 1
        OTHERS         = 2.
    IF SY-SUBRC <> 0.
*   MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*           WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*----- NO#########
    IF WK_ANS <> CNS_POPL.
      CLEAR : SSCRFIELDS-UCOMM.
      LEAVE LIST-PROCESSING.
    ENDIF.
  ENDIF.

ENDFORM.                    " POPUP_STEP
*&---------------------------------------------------------------------*
*&      Form  CHECK_ZERO
*&---------------------------------------------------------------------*
*       0#####
*----------------------------------------------------------------------*
FORM CHECK_ZERO.
*----- ########
  DATA : LWK_MSG    TYPE T100-TEXT.

  DESCRIBE TABLE TAB_UPDATA LINES CNT_ALL.
  IF CNT_ALL <> 0.
  ELSE.
    CLEAR : SSCRFIELDS-UCOMM.
    MESSAGE E605(ZHRBPJP)
      INTO LWK_MSG .                                        "######0###

    FLG_HEAD_ZERO = CNS_X.   " #####
    FLG_ERR = CNS_X.         "######
    WRITE : LWK_MSG.
    STOP.
  ENDIF.

ENDFORM.                    " CHECK_ZERO
*&---------------------------------------------------------------------*
*&      FORM  BDC_DYNPRO
*&---------------------------------------------------------------------*
*       Program##Dynpro####
*----------------------------------------------------------------------*
*      -->$_IN_PROGRAM  ######
*      -->$_IN_DYNPRO   #######
*----------------------------------------------------------------------*
FORM INC_BDC_DYNPRO USING VALUE($_IN_PROGRAM) TYPE ANY
                          VALUE($_IN_DYNPRO) TYPE ANY.

*----- #####
  CLEAR  STR_BDCDATA.
*----- BDC#########
  STR_BDCDATA-PROGRAM  = $_IN_PROGRAM.       " ######
  STR_BDCDATA-DYNPRO   = $_IN_DYNPRO.        " Dynpor##
  STR_BDCDATA-DYNBEGIN = CNS_DYNPRO_FLG.     " ######
  APPEND STR_BDCDATA TO TAB_BDCDATA.

ENDFORM.                    " BDC_DYNPRO

*&---------------------------------------------------------------------*
*&      FORM  BDC_FIELD
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->$_IN_FNAM   ###########
*      -->$_IN_FVAL   ####
*----------------------------------------------------------------------*
FORM INC_BDC_FIELD USING VALUE($_IN_FNAM) TYPE C
                         VALUE($_IN_FVAL) TYPE ANY.

*----- #####
  CLEAR  STR_BDCDATA.

  STR_BDCDATA-FNAM = $_IN_FNAM.             " ###
  STR_BDCDATA-FVAL = $_IN_FVAL.             " ###
  APPEND STR_BDCDATA TO TAB_BDCDATA.

ENDFORM.                    " BDC_FIELD
*&---------------------------------------------------------------------*
*&      Form  CALL_TRAN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM CALL_TRAN .
  IF P_SEL01 = CNS_X.  " ##

    PERFORM BDC_SCREEN1_INS.
    PERFORM BDC_SCREEN2_INS.
*----- #######
    IF P_SEL03 <> CNS_X.
      PERFORM CALL_TRAN_EXEC USING     P_MODE
                                       CNS_UPDATE
                             CHANGING  WK_SY_SUBRC.
    ENDIF.
    IF WK_SY_SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO WK_MSG.
      STR_BDC-FLGER  =  CNS_X.
      STR_BDC-ERROR  =  WK_MSG.
      APPEND : STR_BDC TO TAB_PERNR.
      CLEAR  : STR_BDC.
      CNT_ERR = CNT_ERR + 1.
      EXIT.
    ELSE.   " ##
      APPEND : STR_BDC TO TAB_PERNR.
      CLEAR  : STR_BDC.
      CNT_OK = CNT_OK + 1.
    ENDIF.
*----- ##
  ELSE.              " ##
    PERFORM BDC_SCREEN1_DEL.
    PERFORM BDC_SCREEN2_DEL.
*----- #######
    IF P_SEL03 <> CNS_X.
      PERFORM CALL_TRAN_EXEC USING       P_MODE
                                         CNS_UPDATE
                             CHANGING    WK_SY_SUBRC.
    ENDIF.
    IF WK_SY_SUBRC <> 0.
*----- ###########
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO WK_MSG.
      STR_BDC-FLGER  =  CNS_X.
      STR_BDC-ERROR  =  WK_MSG.
      APPEND : STR_BDC TO TAB_PERNR.
      CNT_OK  = CNT_OK - 1.
      CNT_ERR = CNT_ERR + 1.
      CLEAR  : STR_BDC.
      FLG_DEL  = CNS_N.   " ###########[N]
      " #####
    ELSE.
      FLG_DEL  = CNS_Y.   " ###########[Y]
      " #####
    ENDIF.
  ENDIF.

ENDFORM.                    " CALL_TRAN
*&---------------------------------------------------------------------*
*&      Form  SESSION_EXEC
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
FORM SESSION_EXEC .
  IF P_SEL01 = CNS_X.  " ##

    PERFORM BDC_SCREEN1_INS.
    PERFORM BDC_SCREEN2_INS.
*----- #######
    IF P_SEL03 <> CNS_X .
*----- BDC######
      CALL FUNCTION 'BDC_INSERT'
        EXPORTING
          TCODE            = CNS_TCODE                      " PA30
        TABLES
          DYNPROTAB        = TAB_BDCDATA  " BDC####
        EXCEPTIONS
          INTERNAL_ERROR   = 1
          NOT_OPEN         = 2
          QUEUE_ERROR      = 3
          TCODE_INVALID    = 4
          PRINTING_INVALID = 5
          POSTING_INVALID  = 6
          OTHERS           = 7.
      WK_SY_SUBRC = SY-SUBRC.
    ENDIF.
*----- #########
    CLEAR   TAB_BDCDATA.
    REFRESH TAB_BDCDATA.

    IF WK_SY_SUBRC <> 0.
*----- #######
      CLEAR : WK_MSG.
      MESSAGE E602(ZHRBPJP) INTO WK_MSG.
      FLG_ERR = CNS_X.         " ######
      WRITE: WK_MSG.           " BDC_INSERT###
      STOP.
    ELSE.   " ##
      APPEND : STR_BDC TO TAB_PERNR.
      CLEAR  : STR_BDC.
      CNT_OK = CNT_OK + 1.
    ENDIF.
*----- ##
  ELSE.              " ##
    PERFORM BDC_SCREEN1_DEL.
    PERFORM BDC_SCREEN2_DEL.
*----- #######
    IF P_SEL03 <> CNS_X.
*----- ###############
      CALL FUNCTION 'BDC_INSERT'
        EXPORTING
          TCODE            = CNS_TCODE                      "PA30
        TABLES
          DYNPROTAB        = TAB_BDCDATA  "BDCDATA
        EXCEPTIONS
          INTERNAL_ERROR   = 1
          NOT_OPEN         = 2
          QUEUE_ERROR      = 3
          TCODE_INVALID    = 4
          PRINTING_INVALID = 5
          POSTING_INVALID  = 6
          OTHERS           = 7.
      WK_SY_SUBRC = SY-SUBRC.                   "###
    ENDIF.

*----- #########
    CLEAR   TAB_BDCDATA.
    REFRESH TAB_BDCDATA.

    IF WK_SY_SUBRC <> 0.
*----- #######
      CLEAR : WK_MSG.
      MESSAGE E602(ZHRBPJP) INTO WK_MSG.
      FLG_ERR = CNS_X.         " ######
      WRITE: WK_MSG.           " BDC_INSERT###
      STOP.
    ELSE.
      FLG_DEL  = CNS_Y.   " ###########[Y]
      " #####
    ENDIF.
  ENDIF.

ENDFORM.                    " SESSION_EXEC
*&---------------------------------------------------------------------*
*&      Form  CALL_TRAN_EXEC
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      -->$_IN_WK_MODE       ###
*      -->$_IN_CNS_UPDATE    #####
*      <--$_OT_WK_SY_SUBRC   ###
*----------------------------------------------------------------------*
FORM CALL_TRAN_EXEC USING   VALUE($_IN_WK_MODE) TYPE BDC_STRUC-BDCMODE
                            VALUE($_IN_CNS_UPDATE) TYPE C
                    CHANGING VALUE($_OT_WK_SY_SUBRC) TYPE SY-SUBRC.

*----- #####
  CLEAR $_OT_WK_SY_SUBRC.       " ###

  CALL TRANSACTION CNS_TCODE USING   TAB_BDCDATA
                             MODE    $_IN_WK_MODE        " #####
                             UPDATE  $_IN_CNS_UPDATE.    " #####
*----- ########
  $_OT_WK_SY_SUBRC = SY-SUBRC.

*----- #########
  CLEAR   TAB_BDCDATA.
  REFRESH TAB_BDCDATA.

ENDFORM.                    " CALL_TRAN_EXEC
*&---------------------------------------------------------------------*
*&      Form  CHECK_DATA
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM CHECK_DATA .
*----- #########
  DATA:    LWK_CNT TYPE I.
  CLEAR :  STR_DBCHEK,       " ######
           LWK_CNT.          " ##########
  REFRESH: TAB_DBCHEK2.      " #######

*----- #############
  IF P_SUB01 = CNS_X.
    LOOP AT TAB_DBCHEK INTO STR_DBCHEK
                            WHERE PERNR = STR_UPDATA-PERNR  " #####
                            AND   OBNAM = STR_UPDATA-OBNAM. " #####
      APPEND STR_DBCHEK TO TAB_DBCHEK2.
      CLEAR: STR_DBCHEK.
    ENDLOOP.

    DESCRIBE TABLE TAB_DBCHEK2 LINES LWK_CNT.
*------ ################
    IF LWK_CNT >= 2.
      CLEAR : WK_MSG.
      MESSAGE E611(ZHRBPJP) INTO WK_MSG.
      STR_PERNR-ERROR  =  WK_MSG.  "##################
      STR_PERNR-FLGER  =  CNS_X.
      APPEND : STR_PERNR TO TAB_PERNR.
      CNT_ERR = CNT_ERR + 1.
*----- ##########
    ELSE.

    ENDIF.
*----- ##############
  ELSE.
    LOOP AT TAB_DBCHEK INTO STR_DBCHEK
                            WHERE PERNR = STR_UPDATA-PERNR " #####
                            AND   TXT01 = STR_UPDATA-TXT01  " ####1
                            AND   TXT02 = STR_UPDATA-TXT02  " ####2
                            AND   TXT03 = STR_UPDATA-TXT03. " ####3

      APPEND STR_DBCHEK TO TAB_DBCHEK2.
      CLEAR: STR_DBCHEK.
    ENDLOOP.

    DESCRIBE TABLE TAB_DBCHEK2 LINES LWK_CNT.
*----- ################
    IF LWK_CNT >= 2 .
      CLEAR : WK_MSG.
      MESSAGE E611(ZHRBPJP) INTO WK_MSG.
      STR_PERNR-ERROR  =  WK_MSG.  "##################
      STR_PERNR-FLGER  =  CNS_X.
      APPEND : STR_PERNR TO TAB_PERNR.
      CNT_ERR = CNT_ERR + 1.
      EXIT.
*----- ###########
    ELSE.

    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_DATA
*&---------------------------------------------------------------------*
*&      Form  BDC_OPEN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM BDC_OPEN .
*-----#############
  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
      CLIENT              = SY-MANDT    " ######
      GROUP               = P_SNAME     " ######
      KEEP                = CNS_X       " 'X'
      USER                = SY-UNAME    " ####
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

  IF SY-SUBRC <> 0.
    CLEAR : WK_MSG.
    MESSAGE E601(ZHRBPJP) INTO WK_MSG.
    FLG_ERR = CNS_X.         " ######
    WRITE: WK_MSG.           " BDC_OPEN###
    STOP.
  ENDIF.
ENDFORM.                    " BDC_OPEN
*&---------------------------------------------------------------------*
*&      Form  BDC_CLOSE
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM BDC_CLOSE .
*----- ############
  CALL FUNCTION 'BDC_CLOSE_GROUP'
    EXCEPTIONS
      NOT_OPEN    = 1
      QUEUE_ERROR = 2
      OTHERS      = 3.

  IF SY-SUBRC <> 0.
    CLEAR : WK_MSG.
    MESSAGE E603(ZHRBPJP) INTO WK_MSG.
    FLG_ERR = CNS_X.  " ######
    WRITE: WK_MSG.    " BDC_CLOSE###
    STOP.
  ENDIF.
ENDFORM.                    " BDC_CLOSE
*&---------------------------------------------------------------------*
*&      Form  CHECK_BDC_CNT
*&---------------------------------------------------------------------*
*       0#####
*----------------------------------------------------------------------*
FORM CHECK_BDC_CNT.
  DATA: LWK_CNT TYPE I.     " ########

  DESCRIBE TABLE TAB_BDC LINES LWK_CNT.

  IF LWK_CNT <> 0.
  ELSE.

    FLG_BDC_ZERO = CNS_X.   " #####

  ENDIF.

ENDFORM.                    " CHECK_BDC_CNT
*&---------------------------------------------------------------------*
*&      Form  BATCH_EXEC
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM BATCH_EXEC.

*----- #############
  IF P_SEL04 = CNS_X.
    PERFORM CALL_TRAN.
*----- #######
  ELSE.
    PERFORM SESSION_EXEC.
  ENDIF.

ENDFORM.                    " BATCH_EXEC
