*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_10005
*&
*&---------------------------------------------------------------------*
*& ##############
*& ###    #Makiko KOMPARU
*& ####  #2003/01/26
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*&   ######(TAB##)#############
*&   ########################
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2003/01/26             M.KOMPARU  ####
*& #001  2003/08/03  VISK900098 M.ONO      ######
*& #002
*& #101  2005/10/01  VISK900691 H.Tokuyama  Unicode##
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PA_10005 NO STANDARD PAGE HEADING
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
*----------------------------------*
*  ######
*----------------------------------*
*#######
TABLES SSCRFIELDS.
*&---------------------------------*
* ###### ###
*----------------------------------*
*-----  ######################
TYPES: BEGIN OF TYP_UPLOAD,
         DATA(2000) TYPE C,
       END   OF TYP_UPLOAD.
*-----  ##########
TYPES: BEGIN OF TYP_SPLIT,
         DATA(120) TYPE C,                 " ###
       END   OF TYP_SPLIT.
*-----  #################
TYPES: BEGIN OF TYP_INFO,
*** #### ***
         KUBUN(01)           TYPE C,       " ####              1
         PERNR(08)           TYPE C,       " #####
         BEGDA(08)           TYPE C,       " #####
         ENDDA(08)           TYPE C,       " #####
         BEGDA_OLD(08)       TYPE C,       " ########      5
         ENDDA_OLD(08)       TYPE C,       " ########
*** #### ***   5 * 15
*1##
         I01_INSCC(02)       TYPE C,       " ########          7
         I01_INSCT(02)       TYPE C,       " ########
         I01_INSPR(02)       TYPE C,       " ####
         I01_ICNAM(18)       TYPE C,       " ######         10
         I01_IFWOD(07)       TYPE C,       " ###               11
*2##
         I02_INSCC(02)       TYPE C,       " ########         12
         I02_INSCT(02)       TYPE C,       " ########
         I02_INSPR(02)       TYPE C,       " ####
         I02_ICNAM(18)       TYPE C,       " ######
         I02_IFWOD(07)       TYPE C,       " ###               16
*3##
         I03_INSCC(02)       TYPE C,       " ########         17
         I03_INSCT(02)       TYPE C,       " ########
         I03_INSPR(02)       TYPE C,       " ####
         I03_ICNAM(18)       TYPE C,       " ######
         I03_IFWOD(07)       TYPE C,       " ###
*4##
         I04_INSCC(02)       TYPE C,       " ########         22
         I04_INSCT(02)       TYPE C,       " ########
         I04_INSPR(02)       TYPE C,       " ####
         I04_ICNAM(18)       TYPE C,       " ######
         I04_IFWOD(07)       TYPE C,       " ###
*5##
         I05_INSCC(02)       TYPE C,       " ########         27
         I05_INSCT(02)       TYPE C,       " ########
         I05_INSPR(02)       TYPE C,       " ####
         I05_ICNAM(18)       TYPE C,       " ######
         I05_IFWOD(07)       TYPE C,       " ###
*6##
         I06_INSCC(02)       TYPE C,       " ########         32
         I06_INSCT(02)       TYPE C,       " ########
         I06_INSPR(02)       TYPE C,       " ####
         I06_ICNAM(18)       TYPE C,       " ######
         I06_IFWOD(07)       TYPE C,       " ###
*7##
         I07_INSCC(02)       TYPE C,       " ########         37
         I07_INSCT(02)       TYPE C,       " ########
         I07_INSPR(02)       TYPE C,       " ####
         I07_ICNAM(18)       TYPE C,       " ######
         I07_IFWOD(07)       TYPE C,       " ###
*8##
         I08_INSCC(02)       TYPE C,       " ########         42
         I08_INSCT(02)       TYPE C,       " ########
         I08_INSPR(02)       TYPE C,       " ####
         I08_ICNAM(18)       TYPE C,       " ######
         I08_IFWOD(07)       TYPE C,       " ###
*9##
         I09_INSCC(02)       TYPE C,       " ########         47
         I09_INSCT(02)       TYPE C,       " ########
         I09_INSPR(02)       TYPE C,       " ####
         I09_ICNAM(18)       TYPE C,       " ######
         I09_IFWOD(07)       TYPE C,       " ###
*10##
         I10_INSCC(02)       TYPE C,       " ########         52
         I10_INSCT(02)       TYPE C,       " ########
         I10_INSPR(02)       TYPE C,       " ####
         I10_ICNAM(18)       TYPE C,       " ######
         I10_IFWOD(07)       TYPE C,       " ###
*11##
         I11_INSCC(02)       TYPE C,       " ########         57
         I11_INSCT(02)       TYPE C,       " ########
         I11_INSPR(02)       TYPE C,       " ####
         I11_ICNAM(18)       TYPE C,       " ######
         I11_IFWOD(07)       TYPE C,       " ###
*12##
         I12_INSCC(02)       TYPE C,       " ########         62
         I12_INSCT(02)       TYPE C,       " ########
         I12_INSPR(02)       TYPE C,       " ####
         I12_ICNAM(18)       TYPE C,       " ######
         I12_IFWOD(07)       TYPE C,       " ###
*13##
         I13_INSCC(02)       TYPE C,       " ########         67
         I13_INSCT(02)       TYPE C,       " ########
         I13_INSPR(02)       TYPE C,       " ####
         I13_ICNAM(18)       TYPE C,       " ######
         I13_IFWOD(07)       TYPE C,       " ###
*14##
         I14_INSCC(02)       TYPE C,       " ########         72
         I14_INSCT(02)       TYPE C,       " ########
         I14_INSPR(02)       TYPE C,       " ####
         I14_ICNAM(18)       TYPE C,       " ######
         I14_IFWOD(07)       TYPE C,       " ###
*15##
         I15_INSCC(02)       TYPE C,       " ########         77
         I15_INSCT(02)       TYPE C,       " ########
         I15_INSPR(02)       TYPE C,       " ####
         I15_ICNAM(18)       TYPE C,       " ######
         I15_IFWOD(07)       TYPE C,       " ###               81
*** ## ***   6 * 5
*1##
         PE1_INSCC(02)       TYPE C,       " ########         82
         PE1_INSCT(02)       TYPE C,       " ########
         PE1_INSPR(02)       TYPE C,       " ####
         PE1_ICNAM(18)       TYPE C,       " ######
         PE1_IFWOD(07)       TYPE C,       " ###
         PE1_SDPPP(08)       TYPE C,       " ####
*2##
         PE2_INSCC(02)       TYPE C,       " ########         88
         PE2_INSCT(02)       TYPE C,       " ########
         PE2_INSPR(02)       TYPE C,       " ####
         PE2_ICNAM(18)       TYPE C,       " ######
         PE2_IFWOD(07)       TYPE C,       " ###
         PE2_SDPPP(08)       TYPE C,       " ####
*3##
         PE3_INSCC(02)       TYPE C,       " ########         94
         PE3_INSCT(02)       TYPE C,       " ########
         PE3_INSPR(02)       TYPE C,       " ####
         PE3_ICNAM(18)       TYPE C,       " ######
         PE3_IFWOD(07)       TYPE C,       " ###
         PE3_SDPPP(08)       TYPE C,       " ####
*4##
         PE4_INSCC(02)       TYPE C,       " ########        100
         PE4_INSCT(02)       TYPE C,       " ########
         PE4_INSPR(02)       TYPE C,       " ####
         PE4_ICNAM(18)       TYPE C,       " ######
         PE4_IFWOD(07)       TYPE C,       " ###
         PE4_SDPPP(08)       TYPE C,       " ####
*5##
         PE5_INSCC(02)       TYPE C,       " ########        106
         PE5_INSCT(02)       TYPE C,       " ########
         PE5_INSPR(02)       TYPE C,       " ####
         PE5_ICNAM(18)       TYPE C,       " ######
         PE5_IFWOD(07)       TYPE C,       " ###
         PE5_SDPPP(08)       TYPE C,       " ####
*** #### ***   6 * 5
*1##
         SA1_INSCC(02)       TYPE C,       " ########        112
         SA1_INSCT(02)       TYPE C,       " ########
         SA1_INSPR(02)       TYPE C,       " ####
         SA1_ICNAM(18)       TYPE C,       " ######
         SA1_RMIND(01)       TYPE C,       " #####
         SA1_IFWOD(07)       TYPE C,       " ###
*2##
         SA2_INSCC(02)       TYPE C,       " ########        118
         SA2_INSCT(02)       TYPE C,       " ########
         SA2_INSPR(02)       TYPE C,       " ####
         SA2_ICNAM(18)       TYPE C,       " ######
         SA2_RMIND(01)       TYPE C,       " #####
         SA2_IFWOD(07)       TYPE C,       " ###
*3##
         SA3_INSCC(02)       TYPE C,       " ########        124
         SA3_INSCT(02)       TYPE C,       " ########
         SA3_INSPR(02)       TYPE C,       " ####
         SA3_ICNAM(18)       TYPE C,       " ######
         SA3_RMIND(01)       TYPE C,       " #####
         SA3_IFWOD(07)       TYPE C,       " ###
*4##
         SA4_INSCC(02)       TYPE C,       " ########        130
         SA4_INSCT(02)       TYPE C,       " ########
         SA4_INSPR(02)       TYPE C,       " ####
         SA4_ICNAM(18)       TYPE C,       " ######
         SA4_RMIND(01)       TYPE C,       " #####
         SA4_IFWOD(07)       TYPE C,       " ###
*5##
         SA5_INSCC(02)       TYPE C,       " ########        136
         SA5_INSCT(02)       TYPE C,       " ########
         SA5_INSPR(02)       TYPE C,       " ####
         SA5_ICNAM(18)       TYPE C,       " ######
         SA5_RMIND(01)       TYPE C,       " #####
         SA5_IFWOD(07)       TYPE C,       " ###
*** #### ***   6 * 5
*1##
         LA1_INSCC(02)       TYPE C,       " ########        142
         LA1_INSCT(02)       TYPE C,       " ########
         LA1_INSPR(02)       TYPE C,       " ####
         LA1_ICNAM(18)       TYPE C,       " ######
         LA1_RMIND(01)       TYPE C,       " #####
         LA1_IFWOD(07)       TYPE C,       " ###
*2##
         LA2_INSCC(02)       TYPE C,       " ########        148
         LA2_INSCT(02)       TYPE C,       " ########
         LA2_INSPR(02)       TYPE C,       " ####
         LA2_ICNAM(18)       TYPE C,       " ######
         LA2_RMIND(01)       TYPE C,       " #####
         LA2_IFWOD(07)       TYPE C,       " ###
*3##
         LA3_INSCC(02)       TYPE C,       " ########        154
         LA3_INSCT(02)       TYPE C,       " ########
         LA3_INSPR(02)       TYPE C,       " ####
         LA3_ICNAM(18)       TYPE C,       " ######
         LA3_RMIND(01)       TYPE C,       " #####
         LA3_IFWOD(07)       TYPE C,       " ###
*4##
         LA4_INSCC(02)       TYPE C,       " ########        160
         LA4_INSCT(02)       TYPE C,       " ########
         LA4_INSPR(02)       TYPE C,       " ####
         LA4_ICNAM(18)       TYPE C,       " ######
         LA4_RMIND(01)       TYPE C,       " #####
         LA4_IFWOD(07)       TYPE C,       " ###
*5##
         LA5_INSCC(02)       TYPE C,       " ########        166
         LA5_INSCT(02)       TYPE C,       " ########
         LA5_INSPR(02)       TYPE C,       " ####
         LA5_ICNAM(18)       TYPE C,       " ######
         LA5_RMIND(01)       TYPE C,       " #####
         LA5_IFWOD(07)       TYPE C,       " ###
*** ###### ***
         SPIID(01)           TYPE C,       " #######(CB)  172
         SPINC(13)           TYPE C,       " ######
*** #### ***
         AQUDT(08)           TYPE C,       " ####            174
         HSDED(13)           TYPE C,       " #########
*** ## ***   2 * 20
         LGART_01(04)        TYPE C,       " ##WT  01          176
         BETRG_01(09)        TYPE C,                        " ####01
         LGART_02(04)        TYPE C,                        " ##WT  02
         BETRG_02(09)        TYPE C,                        " ####02
         LGART_03(04)        TYPE C,       " ##WT  03          180
         BETRG_03(09)        TYPE C,                        " ####03
         LGART_04(04)        TYPE C,                        " ##WT  04
         BETRG_04(09)        TYPE C,                        " ####04
         LGART_05(04)        TYPE C,                        " ##WT  05
         BETRG_05(09)        TYPE C,       " ####05          185
         LGART_06(04)        TYPE C,                        " ##WT  06
         BETRG_06(09)        TYPE C,                        " ####06
         LGART_07(04)        TYPE C,                        " ##WT  07
         BETRG_07(09)        TYPE C,                        " ####07
         LGART_08(04)        TYPE C,       " ##WT  08          190
         BETRG_08(09)        TYPE C,                        " ####08
         LGART_09(04)        TYPE C,                        " ##WT  09
         BETRG_09(09)        TYPE C,                        " ####09
         LGART_10(04)        TYPE C,                        " ##WT  10
         BETRG_10(09)        TYPE C,       " ####10          195
         LGART_11(04)        TYPE C,                        " ##WT  11
         BETRG_11(09)        TYPE C,                        " ####11
         LGART_12(04)        TYPE C,                        " ##WT  12
         BETRG_12(09)        TYPE C,                        " ####12
         LGART_13(04)        TYPE C,       " ##WT  13          200
         BETRG_13(09)        TYPE C,                        " ####13
         LGART_14(04)        TYPE C,                        " ##WT  14
         BETRG_14(09)        TYPE C,                        " ####14
         LGART_15(04)        TYPE C,                        " ##WT  15
         BETRG_15(09)        TYPE C,       " ####15          205
         LGART_16(04)        TYPE C,                        " ##WT  16
         BETRG_16(09)        TYPE C,                        " ####16
         LGART_17(04)        TYPE C,                        " ##WT  17
         BETRG_17(09)        TYPE C,                        " ####17
         LGART_18(04)        TYPE C,       " ##WT  18          210
         BETRG_18(09)        TYPE C,                        " ####18
         LGART_19(04)        TYPE C,                        " ##WT  19
         BETRG_19(09)        TYPE C,                        " ####19
         LGART_20(04)        TYPE C,                        " ##WT  20
         BETRG_20(09)        TYPE C,       " ####20          215
       END OF TYP_INFO.
*-----   ###########
TYPES: BEGIN OF TYP_ERR,
         LINES               TYPE I,       " #####
         KUBUN(01)           TYPE C,       " #######
         PERNR(08)           TYPE C,       " #####
         BEGDA(08)           TYPE C,       " #####
         ENDDA(08)           TYPE C,       " #####
         BEGDA_OLD(08)       TYPE C,       " ######
         ENDDA_OLD(08)       TYPE C,       " ######
         MESSAGE(100)        TYPE C,       " #####
       END   OF TYP_ERR.
*----- #######
TYPES: BEGIN OF TYP_SET,
         INSCC(02)           TYPE C,       " ########
         INSCT(02)           TYPE C,       " ########
         INSPR(02)           TYPE C,       " ####
         ICNAM(18)           TYPE C,       " ######
         RMIND(01)           TYPE C,       " #####
         IFWOD(07)           TYPE C,       " ###
         SDPPP(08)           TYPE C,       " ######
       END   OF TYP_SET.


***** START(#101) ADD: 2005/10/01 H.Tokuyama
DATA: GV_CDPAGE         TYPE CPCODEPAGE,             " ######
      GV_ZZFLGUC        TYPE ZHRBPJPT_CDPAGE-ZZFLGUC," UC##
      GV_ZZFLGSV        TYPE ZHRBPJPT_CDPAGE-ZZFLGSV," #######
      GV_ICPCOMMENT     TYPE ZHRBPJPT_CDPAGE-CPCOMMENT.        " ######
CONSTANTS:GC_X          TYPE C VALUE 'X',            " ###ON
          GC_FLG_Y(1)   TYPE C VALUE 'Y'.           " Yes

***** E N D(#101) ADD: 2005/10/01 H.Tokuyama


*&---------------------------------*
* ##### ###
*----------------------------------*
*-----  ###### : ##################
SELECTION-SCREEN BEGIN OF BLOCK FR_U_1
          WITH FRAME TITLE WK_U01.              "####

*****START(#001) DEL:2004/08/03 M.ONO
***-- #########PC OR UNIX##
*SELECTION-SCREEN BEGIN OF LINE.
*SELECTION-SCREEN COMMENT (29)  WK_U09.          " ########
*SELECTION-SCREEN POSITION 33.
*** ######PC######
*PARAMETER P_PC_U RADIOBUTTON GROUP RA_U
*                             DEFAULT 'X'.
*SELECTION-SCREEN COMMENT 36(14) WK_U03          " ######PC
*                 FOR FIELD P_PC_U.
*SELECTION-SCREEN POSITION 57.
*** R/3##########
*PARAMETER P_SERV_U RADIOBUTTON GROUP RA_U.
*SELECTION-SCREEN COMMENT 60(11) WK_U02          " R/3####
*                 FOR FIELD P_SERV_U.
*SELECTION-SCREEN END   OF LINE.
***-- ####
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
*-- #########PC OR SERVER##
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)  WK_U09.          " ########
SELECTION-SCREEN POSITION 33.
* ######PC######
PARAMETER P_PC_U RADIOBUTTON GROUP RA_U
                             DEFAULT 'X'.
SELECTION-SCREEN COMMENT 36(14) WK_U03          " ######PC
                 FOR FIELD P_PC_U.
SELECTION-SCREEN POSITION 57.
* R/3##########
PARAMETER P_SERV_U RADIOBUTTON GROUP RA_U.
SELECTION-SCREEN COMMENT 60(11) WK_U02                      " R/3####
                 FOR FIELD P_SERV_U.
SELECTION-SCREEN END   OF LINE.
*-- ####
*****END  (#001) ADD:2004/08/03 M.ONO

*-- ########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)  WK_U04.         " ######
SELECTION-SCREEN POSITION 33.
* ###########
PARAMETERS P_FNAM_U TYPE RLGRAP-FILENAME       " ########
                         OBLIGATORY.
SELECTION-SCREEN END OF LINE.
*-- ####
***** START(#101) ADD: 2005/10/01 H.Tokuyama
* #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (14) WK_U10.
SELECTION-SCREEN POSITION 33.
PARAMETERS: P_ICDPG TYPE CPCODEPAGE OBLIGATORY
                    MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(40) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
SELECTION-SCREEN END OF LINE.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama
*-- ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(10) WK_T02.        " #####
SELECTION-SCREEN POSITION 33.
* #############
PARAMETERS P_TEST AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF LINE.
*-- ####
SELECTION-SCREEN END   OF BLOCK FR_U_1.
*-----  #######
*-----  ###### : #########
SELECTION-SCREEN BEGIN OF BLOCK CHOICE_1
                 WITH FRAME TITLE WK_S01.     " ######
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
* ######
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
                   VALUE CHECK MODIF ID 002. "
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
**----- ##########
DATA: TAB_SPLIT   TYPE STANDARD TABLE OF TYP_SPLIT  INITIAL SIZE 175,
      STR_SPLIT   TYPE TYP_SPLIT.
*----- #################
DATA: TAB_INFO    TYPE STANDARD TABLE OF TYP_INFO   INITIAL SIZE 100,
      STR_INFO    TYPE TYP_INFO.
*----- ##############BDC#####
DATA: TAB_BDCDATA TYPE STANDARD TABLE OF BDCDATA    INITIAL SIZE 100,
      STR_BDCDATA TYPE BDCDATA.
*----- ####################
DATA: TAB_BDCMSG  TYPE STANDARD TABLE OF BDCMSGCOLL INITIAL SIZE 10,
      STR_BDCMSG  TYPE BDCMSGCOLL.
*----- ###########
DATA: TAB_ERR     TYPE STANDARD TABLE OF TYP_ERR    INITIAL SIZE 100,
      STR_ERR     TYPE TYP_ERR.
*&---------------------------------*
* ###### ###
*----------------------------------*
DATA: WK_MSG_CALL(200)  TYPE C,            " #####
      WK_INAME(30)      TYPE C,            " #########
      WK_LINES          TYPE I,            " ##########
      WK_ITMNR(2)       TYPE N,            " #########
*----- #####
      WK_DATE           TYPE D,            " ########
      WK_INSPR(02)      TYPE C,            " ####
      WK_IFWOD(07)      TYPE C,            " ###
      WK_SDPPP(08)      TYPE C,            " ####
      WK_BETRG(09)      TYPE C.            " ####
*&---------------------------------*
* ### ###
*----------------------------------*
DATA: FLG_LIST          TYPE C,       " ##
      FLG_OPEN          TYPE C,       " BDC OPEN####
      FLG_ERR           TYPE C,       " ######
      FLG_STOP          TYPE C.       " ####
*&---------------------------------*
* ##### ###
*----------------------------------*
DATA:
*----- ########
      CNT_IN            TYPE I,       " ########
      CNT_NG            TYPE I,       " ########
      CNT_OK            TYPE I.       " #########
*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
*----- #########
      CNS_U01(8)        TYPE C VALUE '####' ,

*****START(#001) DEL:2004/08/03 M.ONO
*      CNS_U09(16)       TYPE C VALUE '########' ,
*      CNS_U02(11)       TYPE C VALUE 'R/3####' ,
*      CNS_U03(14)       TYPE C VALUE '######PC' ,
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
      CNS_U09(16)       TYPE C VALUE '########' ,
      CNS_U02(11)       TYPE C VALUE 'R/3####' ,
      CNS_U03(14)       TYPE C VALUE '######PC' ,
*****END  (#001) ADD:2004/08/03 M.ONO

      CNS_U04(14)       TYPE C VALUE '#######' ,
      CNS_T02(10)       TYPE C VALUE '#####',
      CNS_S01(12)       TYPE C VALUE '######' ,
      CNS_S03(14)       TYPE C VALUE '#######' ,
      CNS_S04(12)       TYPE C VALUE '######' ,
      CNS_S02(20)       TYPE C VALUE '##########' ,
      CNS_S05(10)       TYPE C VALUE '#####' ,
      CNS_U10(14)       TYPE C VALUE '#######',
*----- ##########
      CNS_PARA_0(01)    TYPE C VALUE '0',        " ####
      CNS_PARA_1(01)    TYPE C VALUE '1',        " ####
      CNS_P_SNAME(07)   TYPE C VALUE 'P_SNAME',  " ######
      CNS_P_MODE(06)    TYPE C VALUE 'P_MODE',   " #####
      CNS_ONLI(04)      TYPE C VALUE 'ONLI',     " #####:##
      CNS_NAME_ID(03)   TYPE C VALUE '001', "
      CNS_MODE_ID(03)   TYPE C VALUE '002', "
      CNS_MODE_N(01)    TYPE C VALUE 'N',   " ###
*----- ##########
*     #####
      CNS_GR8(3)        TYPE C VALUE 'GR8',
      CNS_GR9(3)        TYPE C VALUE 'GR9',
*     #########
      CNS_TTLIN         TYPE STRING VALUE '########',
*     #######(####)
      CNS_TXT(30)       TYPE C VALUE '######## (*.TXT)|*.TXT',
*     ###########
      CNS_PATH(3)       TYPE C VALUE 'C:\',
*     #######
      CNS_TYPE(10)      TYPE C VALUE 'ASC',
*----- #####
      CNS_KUBUN(4)      TYPE C VALUE '1235',   " ######
      CNS_NUMC(4)       TYPE C VALUE 'NUMC',   " #####
      CNS_PRIOD         TYPE C VALUE '.',      " ####
      CNS_MINUS         TYPE C VALUE '-',      " ####
      CNS_ZERO          TYPE C VALUE '0',      " #####
*----- FLAG #########
      CNS_ON(1)         TYPE C VALUE 'X',
*----- BATCH INPUT #####
      CNS_BI_INSERT(1)  TYPE C VALUE '1',     " ##
      CNS_BI_COPY(1)    TYPE C VALUE '2',     " #####
      CNS_BI_MODIFY(1)  TYPE C VALUE '3',     " ##
      CNS_BI_DELETE(1)  TYPE C VALUE '5',     " ##
*----- BATCH INPUT # OKCODE
      CNS_OK_INSERT(5)  TYPE C VALUE '=INS',  " ##
      CNS_OK_COPY(5)    TYPE C VALUE '=COP',  " #####
      CNS_OK_MODIFY(5)  TYPE C VALUE '=MOD',  " ##
      CNS_OK_DELETE(5)  TYPE C VALUE '=DEL',  " ##     ( 1## )
      CNS_OK_SAVE(5)    TYPE C VALUE '=UPD',  " #### ( 2## )
      CNS_OK_UPDL(5)    TYPE C VALUE '=UPDL', " #### ( 2## )
*----- ############
      CNS_CT_SYNC       TYPE C VALUE 'S',     " ####
      CNS_TRC           TYPE TSTC-TCODE VALUE 'PA30',
                                               " #############'PA30'
      CNS_MT_ERR        TYPE C VALUE 'E',     " #############
*----- #########
      CNS_SK(11)        TYPE C VALUE '         - ',
*----- ######
      CNS_POS_LINES(03) TYPE C VALUE '001',   " ##
      CNS_POS_KUBUN(03) TYPE C VALUE '010',   " ####
      CNS_POS_PERNR(03) TYPE C VALUE '022',   " #####
      CNS_POS_BEGDA(03) TYPE C VALUE '034',   " #####
      CNS_POS_ENDDA(03) TYPE C VALUE '044',   " #####
      CNS_POS_BEGDO(03) TYPE C VALUE '055',   " ######
      CNS_POS_ENDDO(03) TYPE C VALUE '070',   " ######
      CNS_POS_ERMSG(03) TYPE C VALUE '084',   " #####
      CNS_POS_ENDLI(03) TYPE C VALUE '170',   " ######
*----- ######
      CNS_H_LI(4)       TYPE C VALUE 'LINE',
      CNS_H_17(8)       TYPE C VALUE '####',
      CNS_H_18(10)      TYPE C VALUE '#####',
      CNS_H_20(8)       TYPE C VALUE '###',
      CNS_H_21(8)       TYPE C VALUE '###',
      CNS_H_22(14)      TYPE C VALUE '######',
      CNS_H_23(14)      TYPE C VALUE '######',
      CNS_H_25(10)      TYPE C VALUE '#####',
      CNS_H_26(4)       TYPE C VALUE '##',
      CNS_H_27(10)      TYPE C VALUE '#####',
      CNS_H_28(4)       TYPE C VALUE '##',
      CNS_H_29(4)       TYPE C VALUE '##',
***** START(#101) ADD: 2005/10/01 H.Tokuyama
      CNS_GC_X            TYPE C VALUE 'X'.
**** E N D(#101) ADD: 2005/10/01 H.Tokuyama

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
  PERFORM GET_FILENAME.                         " <########>
*
*&---------------------------------*
*  ########
*----------------------------------*
AT SELECTION-SCREEN OUTPUT.
*----- ########
  PERFORM INPUT_SCREEN_CONTROL.

AT SELECTION-SCREEN.
  IF SSCRFIELDS-UCOMM = CNS_ONLI.
*----- ############
    PERFORM CHECK_PARAMETERS.
  ENDIF.
***** START (#101) ADD: 2005/10/01 H.Tokuyama

  SELECT SINGLE CPCODEPAGE ZZFLGUC ZZFLGSV
FROM ZHRBPJPT_CDPAGE INTO (GV_CDPAGE,GV_ZZFLGUC,GV_ZZFLGSV)
WHERE CPCODEPAGE = P_ICDPG.
  IF SY-SUBRC <> 0.
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E609(ZHRBPJP) WITH WK_U10.
  ENDIF.
  IF P_SERV_U = GC_X AND GV_ZZFLGSV <> GC_X. "########ON
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E633(ZHRBPJP).
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

*
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.
*-----  ###########
  PERFORM UP_LOAD.                      " <#########>
*-----  #####################
  PERFORM CHECK_BATCH.
*
*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
* ##############END-OF-SELECTION###
  CHECK FLG_STOP IS INITIAL.               " ##########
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
                CNS_SK                     " ######(##)
                CNT_OK                     " ######
                P_TEST.                    " #######
*&---------------------------------------------------------------------*
*  #######
*----------------------------------------------------------------------*
TOP-OF-PAGE.
*----- #######
  PERFORM GD_WRITE_HEADER.                " ###########
  SKIP.
*----- ###########
  CHECK FLG_LIST = CNS_ON.                " #########
  PERFORM  WRITE_HEADER.                  " ###########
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

*****START(#001) DEL:2004/08/03 M.ONO
*  WK_U09 = CNS_U09.        " '########'
*  WK_U02 = CNS_U02.        " 'R/3####'
*  WK_U03 = CNS_U03.        " '######PC'
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
  WK_U09 = CNS_U09.        " '########'
  WK_U02 = CNS_U02.                                         " 'R/3####'
  WK_U03 = CNS_U03.        " '######PC'
*****END  (#001) ADD:2004/08/03 M.ONO

  WK_U04 = CNS_U04.        " '#######'
  WK_T02 = CNS_T02.        " '#####'
  WK_S01 = CNS_S01.        " '######'
  WK_S03 = CNS_S03.        " '#######'
  WK_S04 = CNS_S04.        " '######'
  WK_S02 = CNS_S02.        " '##########'
  WK_S05 = CNS_S05.        " '#####'
  WK_U10 = CNS_U10.        " '#######'
***** START(#101) ADD: 2005/10/01 H.Tokuyama
* ##########
  SELECT SINGLE CPCODEPAGE
  FROM ZHRBPJPT_CDPAGE INTO GV_CDPAGE
  WHERE ZZFLGCP = GC_X.

  IF SY-SUBRC = 0.
    P_ICDPG = GV_CDPAGE.
  ELSE.
    MESSAGE I607(ZHRBPJP) WITH TEXT-I99.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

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
  DATA: LWK_FILTER TYPE STRING,       "###########
        LWK_FILE   TYPE FILETABLE,    "#####
        LWK_RC     TYPE SY-SUBRC.     "#######
*----- #######
  LWK_FILTER = CNS_TXT.               "######## (*.TXT)|*.TXT
*----- #####ID##
  SET PARAMETER ID CNS_GR8 FIELD CNS_PATH. "C:\
  SET PARAMETER ID CNS_GR9 FIELD CNS_PATH. "C:\
*
*----- ########
*      ###   CL_GUI_FRONTEND_SERVICES
*      #### FILE_OPEN_DIALOG
  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = CNS_TTLIN       "#########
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
  IF SY-SUBRC <> 0.                            " #######
  ELSE.                                        " #######
    READ TABLE LWK_FILE INDEX 1 INTO P_FNAM_U. " #######
  ENDIF.
*----- #####ID##
  SET PARAMETER ID CNS_GR8 FIELD SPACE.
  SET PARAMETER ID CNS_GR9 FIELD SPACE.
*
ENDFORM.                    " GET_FILENAME
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM CHECK_PARAMETERS.


  IF P_SES = CNS_ON.                      "##########
    IF P_SNAME IS INITIAL.
      SET CURSOR FIELD CNS_P_SNAME.
      MESSAGE E610(ZHRBPJP) WITH TEXT-006.
      "###############
    ENDIF.
  ELSE.                                   "CALL TRANSACTION###
    IF P_MODE IS INITIAL.
      SET CURSOR FIELD CNS_P_MODE.
      MESSAGE E610(ZHRBPJP) WITH TEXT-011.
      "##############
    ENDIF.
  ENDIF.



ENDFORM.                    " CHECK_PARAMETERS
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

***** START(#101) ADD: 2005/10/01 H.Tokuyama
* ###########
  IF P_ICDPG IS NOT INITIAL.
    SELECT SINGLE CPCOMMENT FROM  ZHRBPJPT_CDPAGE
                  INTO (GV_ICPCOMMENT)
                  WHERE CPCODEPAGE = P_ICDPG.
    P_ICPTXT = GV_ICPCOMMENT.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

ENDFORM.                    " INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->$_IN_MODID   MODIFY ID
*      -->$_IN_STATUS  SCREEN-INPUT#####
*----------------------------------------------------------------------*
FORM CHANGE_INPUT_STAT USING VALUE($_IN_MODID)  TYPE C
                             VALUE($_IN_STATUS) TYPE C.
*----- #########
  FIELD-SYMBOLS: <FS_FIELD_VALUE> TYPE ANY.

  LOOP AT SCREEN.
    CHECK SCREEN-GROUP1 = $_IN_MODID.
    SCREEN-INPUT = $_IN_STATUS.
    IF $_IN_STATUS = CNS_PARA_0.          " #######
      ASSIGN (SCREEN-NAME) TO <FS_FIELD_VALUE>.
      CHECK <FS_FIELD_VALUE> IS ASSIGNED.
      CLEAR <FS_FIELD_VALUE>.             " #####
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
FORM UP_LOAD.
  CLEAR FLG_STOP.                          " ######'N'

*****START(#001) DEL:2004/08/03 M.ONO
**  CASE CNS_ON.
**----- ##############
**    WHEN P_PC_U.                           " #########
*   PERFORM PC_UPLOAD.                       " <PC#####UPLOAD>
****----- ###########
**    WHEN P_SERV_U.                         " ######
**      PERFORM SERV_UPLOAD.                 " <########UPLOAD>
**  ENDCASE.
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
  CASE CNS_ON.
*----- ##############
    WHEN P_PC_U.                           " #########
      PERFORM PC_UPLOAD.                       " <PC#####UPLOAD>
*----- ###########
    WHEN P_SERV_U.                         " ######
      PERFORM SERV_UPLOAD.                 " <########UPLOAD>
  ENDCASE.
*****END  (#001) ADD:2004/08/03 M.ONO

*----- ##########
  PERFORM COUNT_IN.
*
ENDFORM.                    " UP_LOAD
*&---------------------------------------------------------------------*
*&  Form  PC_UPLOAD  :  PC############
*&---------------------------------------------------------------------*
FORM PC_UPLOAD.
*---- #########
  DATA: LWK_FILE TYPE STRING.

***** START(#101) ADD: 2005/10/01 H.Tokuyama
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

* #######
  LWK_FILE =  P_FNAM_U.

***** START(#101) ADD: 2005/10/01 H.Tokuyama
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama
*----- #################

  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LWK_FILE         " #####
      FILETYPE                = CNS_TYPE         " #######
      HAS_FIELD_SEPARATOR     = CNS_ON           " SEPARATOR##
***** START(#101) ADD: 2005/10/01 H.Tokuyama
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM              = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

    TABLES
      DATA_TAB                = TAB_INFO         " ######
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
  IF SY-SUBRC <> 0.                              " #######
    FLG_STOP = CNS_ON.                           " #######
    CLEAR WK_MSG_CALL.
    MESSAGE E600(ZHRBPJP) INTO WK_MSG_CALL.      " #######
    WRITE /1 WK_MSG_CALL.                        " #######
    " ##################
    STOP.                                        " ####
  ENDIF.
ENDFORM.                                                "PC_UPLOAD
*&--------------------------------------------------------------------*
*&      Form  SERV_UPLOAD
*&--------------------------------------------------------------------*
*       ###############
*---------------------------------------------------------------------*
*****START(#001) DEL:2004/08/03 M.ONO
*FORM SERV_UPLOAD.
***----- ###############
*  OPEN DATASET P_FNAM_U IN LEGACY TEXT MODE FOR INPUT. "####OPEN
***----- ####
*  IF SY-SUBRC <> 0.                              " #######
*    FLG_STOP = CNS_ON.                           " #######
*    CLEAR WK_MSG_CALL.
*    MESSAGE E617(ZHRBPJP) INTO WK_MSG_CALL.      " #######
*    WRITE /1 WK_MSG_CALL.                        " #######
**    " ##################
*    STOP.                                        " ####
*  ENDIF.
***----- #############
*  DO.
***----- ########
*    READ DATASET P_FNAM_U INTO STR_UPLOAD.
***----- ####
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
**      " ##################
*      STOP.                                   " ####
*    ENDIF.
*  ENDDO.
***----- #############
*  PERFORM EDIT_TAB_INFO_0146.
***
*ENDFORM.                    "SERV_UPLOAD
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
FORM SERV_UPLOAD.

***** START(#101) ADD: 2005/10/01 H.Tokuyama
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
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama
*----- ###############
*  OPEN DATASET P_FNAM_U IN LEGACY TEXT MODE FOR INPUT. "####OPEN
*----- ####
*  IF SY-SUBRC <> 0.                              " #######
*    FLG_STOP = CNS_ON.                           " #######
*    CLEAR WK_MSG_CALL.
*    MESSAGE E617(ZHRBPJP) INTO WK_MSG_CALL.      " #######
*    WRITE /1 WK_MSG_CALL.                        " #######
*    " ##################
*    STOP.                                        " ####
*  ENDIF.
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

***** START(#101) ADD: 2005/10/01 H.Tokuyama
  ENDCATCH.
  IF SY-SUBRC <> 0.
    FLG_STOP = GC_FLG_Y.                 "#######
    " #####OPEN######
    CLEAR: WK_MSG_CALL.
    MESSAGE E634(ZHRBPJP) INTO WK_MSG_CALL.
    WRITE /001 WK_MSG_CALL.
    "#######################
    STOP.                                     " ####
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

*----- #############
  PERFORM EDIT_TAB_INFO_0146.
*
ENDFORM.                    "SERV_UPLOAD
*****END  (#001) ADD:2004/08/03 M.ONO




*&--------------------------------------------------------------------*
*&      FORM  EDIT_TAB_INFO_146 : TAB_INFO###
*&--------------------------------------------------------------------*
*       TAB_UPLOAD#####TAB#########TAB_INFO###       *
*---------------------------------------------------------------------*
*****START(#001) DEL:2004/08/03 M.ONO
*FORM EDIT_TAB_INFO_0146.
**----- #########
*  FIELD-SYMBOLS <FS>.
*  DATA: LWK_LEN        TYPE SY-FDPOS,               " #####
*        LWK_INDEX      TYPE SY-TABIX.
**----- ####
*  LOOP AT TAB_UPLOAD INTO STR_UPLOAD.
**----- ####
*    CLEAR: STR_INFO,
*           LWK_INDEX.
*    LWK_INDEX = SY-TABIX.                            " ######
**----- TAB#####SPLIT##
*    SPLIT STR_UPLOAD-DATA                           " #####
*          AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB " ######
*          INTO TABLE TAB_SPLIT.                     " SPLIT###
**----- #############
*    PERFORM ITEM_OVER_CHECK.
**----- ####################
*    PERFORM SPLIT_TO_INFO_TAB.
**
*  ENDLOOP.
***
*ENDFORM.                               "EDIT_TAB_INFO
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
FORM EDIT_TAB_INFO_0146.
*----- #########
  FIELD-SYMBOLS <FS>.
  DATA: LWK_LEN        TYPE SY-FDPOS,               " #####
        LWK_INDEX      TYPE SY-TABIX.
*----- ####
  LOOP AT TAB_UPLOAD INTO STR_UPLOAD.
*----- ####
    CLEAR: STR_INFO,
           LWK_INDEX.
    LWK_INDEX = SY-TABIX.                            " ######
*----- TAB#####SPLIT##
    SPLIT STR_UPLOAD-DATA                           " #####
          AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB " ######
          INTO TABLE TAB_SPLIT.                     " SPLIT###
*----- #############
    PERFORM ITEM_OVER_CHECK.
*----- ####################
    PERFORM SPLIT_TO_INFO_TAB.
*
  ENDLOOP.
**
ENDFORM.                               "EDIT_TAB_INFO
*****END  (#001) ADD:2004/08/03 M.ONO
**&--------------------------------------------------------------------*
**&      Form  ITEM_OVER_CHECK
**&--------------------------------------------------------------------*
**       ###########################
**---------------------------------------------------------------------*
**      --> $_IN_SPLIT   ##############
**---------------------------------------------------------------------*
FORM ITEM_OVER_CHECK.
*----- ##########
  DESCRIBE TABLE TAB_SPLIT LINES WK_LINES.        " ####
*----- #############
  IF WK_LINES > 215.                              " #####
    FLG_STOP = CNS_ON.                         " #######
    CLEAR WK_MSG_CALL.
    MESSAGE E616(ZHRBPJP_PA) WITH TEXT-024        " #########
                                  TEXT-023        " #####
                             INTO WK_MSG_CALL.    " #######
    WRITE /1 WK_MSG_CALL.                         " #######
    " ######################
    STOP.                                         " ####
  ENDIF.
ENDFORM.                    " ITEM_OVER_CHECK
**&--------------------------------------------------------------------*
**&      Form  SPLIT_TO_INFO_TAB
**&--------------------------------------------------------------------*
**       SPLIT####################
**---------------------------------------------------------------------*
FORM SPLIT_TO_INFO_TAB .
*----- ##########
  LOOP AT TAB_SPLIT INTO STR_SPLIT.
    PERFORM FIXED_ITEMS_CASE.
  ENDLOOP.
*----- #########
  APPEND STR_INFO TO TAB_INFO.
*----- ###
  CLEAR: STR_INFO,
         FLG_ERR.
*
ENDFORM.                    " SPLIT_TO_INFO_TAB
**&--------------------------------------------------------------------*
**&      Form  FIXED_ITEMS_CASE
**&--------------------------------------------------------------------*
**       ##########
**---------------------------------------------------------------------*
FORM FIXED_ITEMS_CASE .
*----- #########
  FIELD-SYMBOLS <FS>.
  DATA: LWK_LEN        TYPE SY-FDPOS.               " #####
*----- #######################
  ASSIGN COMPONENT SY-TABIX OF STRUCTURE STR_INFO TO <FS>.
*----- ######
  LWK_LEN = STRLEN( STR_SPLIT-DATA ).
*----- #####0#####
  IF LWK_LEN <> 0.
*----- #############
    MOVE STR_SPLIT-DATA(LWK_LEN) TO <FS>.
  ENDIF.
*
ENDFORM.                    " FIXED_ITEMS_CASE
*&--------------------------------------------------------------------*
*&      Form  COUNT_IN
*&--------------------------------------------------------------------*
*       ###########################
*---------------------------------------------------------------------*
FORM COUNT_IN.
*----- ##########
  DESCRIBE TABLE TAB_INFO LINES CNT_IN.
*----- 0##################
  IF CNT_IN = 0.
    FLG_STOP = CNS_ON.                         "#######
    CLEAR WK_MSG_CALL.
    MESSAGE E605(ZHRBPJP) INTO WK_MSG_CALL.    "#######
    WRITE /1 WK_MSG_CALL.                      "#######
    " ######0###
    STOP.                                      "####
  ENDIF.
*
ENDFORM.                    " COUNT_IN
*&--------------------------------------------------------------------*
*&      Form  CHECK_BATCH
*&--------------------------------------------------------------------*
*       ###################
*---------------------------------------------------------------------*
FORM CHECK_BATCH .
  CLEAR: FLG_OPEN.
*----- ############
  LOOP AT TAB_INFO INTO STR_INFO.
    CLEAR: WK_LINES,
           FLG_ERR.                      " #######
*-----  ####
    WK_LINES = SY-TABIX.
*-----  ##############
    PERFORM DATA_CHECK.                 " <#######>
*-----  #####
    PERFORM BATCH.                      " <#####>
  ENDLOOP.
*----- BDC######
  PERFORM INC_BDC_CLOSE.                " <BDC######>
*
ENDFORM.                    " CHECK_BATCH
*&--------------------------------------------------------------------*
*&      Form  DATA_CHECK
*&--------------------------------------------------------------------*
*       ###########
*---------------------------------------------------------------------*
FORM DATA_CHECK .
*----- #1########
  PERFORM FIRST_SCREEN_CHECK.
*----- #############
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
  CHECK FLG_ERR IS INITIAL.
  PERFORM MODIFICATION_TYPE_CHECK.
*
*----- #########
  CHECK FLG_ERR IS INITIAL.
  PERFORM PERNR_CHECK.
*
*----- #########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN <> CNS_BI_DELETE.       " #######
    PERFORM NEW_BEGDA_CHECK.
  ENDIF.
*
*----- #########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN <> CNS_BI_DELETE.       " #######
    PERFORM NEW_ENDDA_CHECK.
  ENDIF.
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
  CASE STR_INFO-KUBUN.
    WHEN CNS_BI_INSERT.                    " ###
      WK_DATE = STR_INFO-BEGDA.            " #####
    WHEN CNS_BI_COPY.                      " ######
      WK_DATE = STR_INFO-BEGDA.            " #####
    WHEN CNS_BI_MODIFY.                    " ###
      WK_DATE = STR_INFO-BEGDA.            " #####
    WHEN CNS_BI_DELETE.                    " ###
      WK_DATE = STR_INFO-BEGDA_OLD.        " ######
  ENDCASE.
*
*----- ######
  CHECK FLG_ERR IS INITIAL.
  PERFORM ZAISEKI_CHECK.
*
*----- ##########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN <> CNS_BI_INSERT.       " #######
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
  DATA: LSTR_PA0003 TYPE PA0003.             " #########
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
*&      FORM  EDIT_ERR : #########
*&--------------------------------------------------------------------*
*       #########################APPEND##
*---------------------------------------------------------------------*
FORM EDIT_ERR.
*----- ##########
  FLG_ERR = CNS_ON.                          " ##########
*----- #########################
  STR_ERR-LINES     = WK_LINES.              " LINES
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
*&--------------------------------------------------------------------*
*&      FORM  CHECK_NUMERIC_ONLY
*&--------------------------------------------------------------------*
*       ###########(0123456789)########
*       ######################
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM            ###
*       ->  $_IN_MSG             #####
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC_ONLY USING VALUE($_IN_ITEM) TYPE ANY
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
                   CHANGING VALUE($_OT_ERR)     TYPE C.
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
  CHECK   NOT $_IN_ITEM  IS INITIAL.
*----- '.'###(0)###
  REPLACE CNS_PRIOD WITH CNS_ZERO INTO $_IN_ITEM.
*----- 1###'-'#######(0)###
  IF $_IN_ITEM+0(1) = CNS_MINUS.
    REPLACE CNS_MINUS WITH CNS_ZERO INTO $_IN_ITEM.
  ENDIF.
*----- #########
  PERFORM CHECK_NUMERIC
                USING    $_IN_ITEM                 " ##
                CHANGING LFLG_ERR.                 " ######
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
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-BEGDA_OLD IS INITIAL OR
     STR_INFO-ENDDA_OLD IS INITIAL .
*   ######
    CASE STR_INFO-KUBUN.
      WHEN CNS_BI_COPY.
        LWK_TEXT = TEXT-026.                 " #####
      WHEN CNS_BI_MODIFY.
        LWK_TEXT = TEXT-027.                 " ##
      WHEN CNS_BI_DELETE.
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
*----- RP-READ-INFOTYPE#####
  DATA: LTAB_P0000 TYPE STANDARD TABLE OF P0000 INITIAL SIZE 100,
        LSTR_P0000 TYPE P0000.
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
  DATA:  LSTR_PA0146    TYPE PA0146.               " ###### JP
*----- ##############
  SELECT * FROM PA0146 INTO LSTR_PA0146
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
*&      FORM  TAB_INFO_CHECK : ###############
*&--------------------------------------------------------------------*
*       ###############
*---------------------------------------------------------------------*
FORM TAB_INFO_CHECK.
*----- ####
  CHECK FLG_ERR IS INITIAL.
  PERFORM SEIMEI_HOKEN_CHECK .           " ####
*----- ##
  CHECK FLG_ERR IS INITIAL.
  PERFORM PENSION_CHECK .                " ##
*----- ####
  CHECK FLG_ERR IS INITIAL.
  PERFORM SHORT_ACCIDENT_CHECK .         " ####
*----- ####
  CHECK FLG_ERR IS INITIAL.
  PERFORM LONG_ACCIDENT_CHECK .          " ####
*----- ######
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-SPIID <> CNS_ZERO.         " #####(0)#####
    PERFORM CHECK_NUMERIC_SYMBOL
              USING STR_INFO-SPINC
                    TEXT-007.            " ######
  ENDIF.
*----- ####(####)
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-AQUDT <> CNS_ZERO.         " #####(0)#####
    PERFORM CHECK_VALID_DATE
              USING STR_INFO-AQUDT
                    TEXT-008.            " ####
*----- #########
    CHECK FLG_ERR IS INITIAL.
    PERFORM CHECK_NUMERIC_SYMBOL
              USING STR_INFO-HSDED
                    TEXT-003.            " #########
  ENDIF.
*----- ##WT
  CHECK FLG_ERR IS INITIAL.
  PERFORM WT_CHECK .                     " ##WT
*
ENDFORM.                             " TAB_INFO_CHECK
*&--------------------------------------------------------------------*
*&      FORM  SEIMEI_HOKEN_CHECK
*&--------------------------------------------------------------------*
*       ##########
*---------------------------------------------------------------------*
FORM SEIMEI_HOKEN_CHECK.
*----- ###
  CLEAR: WK_ITMNR,                     " ####
         WK_INSPR,                     " ####
         WK_IFWOD.                     " ###
*----- #######
  DO 15 TIMES
    VARYING WK_INSPR                   " ####
              FROM STR_INFO-I01_INSPR
              NEXT STR_INFO-I02_INSPR
    VARYING WK_IFWOD                   " ###
              FROM STR_INFO-I01_IFWOD
              NEXT STR_INFO-I02_IFWOD.
*----- ######
    WK_ITMNR = WK_ITMNR + 1.
*----- ###########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-009               " #########
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_ONLY
               USING WK_INSPR
                     WK_INAME.
*----- ##########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-010               " ########
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM CHECK_NUMERIC_SYMBOL
              USING WK_IFWOD
                    WK_INAME.
  ENDDO.
*
ENDFORM.                    " SEIMEI_HOKEN_CHECK
*&--------------------------------------------------------------------*
*&      FORM  PENSION_CHECK
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
FORM PENSION_CHECK.
*----- ###
  CLEAR: WK_ITMNR,                     " ####
         WK_INSPR,                     " ####
         WK_IFWOD,                     " ###
         WK_SDPPP.                     " ####
*----- #######
  DO 5 TIMES
    VARYING WK_INSPR                   " ####
              FROM STR_INFO-PE1_INSPR
              NEXT STR_INFO-PE2_INSPR
    VARYING WK_IFWOD                   " ###
              FROM STR_INFO-PE1_IFWOD
              NEXT STR_INFO-PE2_IFWOD
    VARYING WK_SDPPP                   " ####
              FROM STR_INFO-PE1_SDPPP
              NEXT STR_INFO-PE2_SDPPP.
*----- ######
    WK_ITMNR = WK_ITMNR + 1.
*----- ###########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-017               " #######
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_ONLY
             USING    WK_INSPR
                      WK_INAME.        " #######xx
*----- ##########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-018               " ######
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_SYMBOL
             USING    WK_IFWOD
                      WK_INAME.        " ######xx
*----- ###########
    CHECK FLG_ERR IS INITIAL.
    IF WK_SDPPP <> CNS_ZERO.           " 0###########
      CONCATENATE TEXT-019             " #######
                  WK_ITMNR             " (##)
                  INTO WK_INAME.
      PERFORM CHECK_VALID_DATE
                USING    WK_SDPPP
                         WK_INAME.     " #######xx
    ENDIF.
  ENDDO.
*
ENDFORM.                    " PENSION_CHECK
*&---------------------------------------------------------------------*
*&      FORM  SHORT_ACCIDENT_CHECK
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM SHORT_ACCIDENT_CHECK.
*----- ###
  CLEAR: WK_ITMNR,                     " ####
         WK_INSPR,                     " ####
         WK_IFWOD.                     " ###
*----- #######
  DO 5 TIMES
    VARYING WK_INSPR                   " ####
              FROM STR_INFO-SA1_INSPR
              NEXT STR_INFO-SA2_INSPR
    VARYING WK_IFWOD                   " ###
              FROM STR_INFO-SA1_IFWOD
              NEXT STR_INFO-SA2_IFWOD.
*----- ######
    WK_ITMNR = WK_ITMNR + 1.
*----- ###########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-020               " ###########
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_ONLY
               USING WK_INSPR
                     WK_INAME.         " ###########xx
*----- ##########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-021               " ##########
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_SYMBOL
               USING WK_IFWOD
                     WK_INAME.         " ##########xx
  ENDDO.

ENDFORM.                    " SHORT_ACCIDENT_CHECK
*&--------------------------------------------------------------------*
*&      FORM  LONG_ACCIDENT_CHECK
*&--------------------------------------------------------------------*
*       ##########
*---------------------------------------------------------------------*
FORM LONG_ACCIDENT_CHECK.
*----- ###
  CLEAR: WK_ITMNR,                     " ####
         WK_INSPR,                     " ####
         WK_IFWOD.                     " ###
*----- #######
  DO 5 TIMES
    VARYING WK_INSPR                   " ####
              FROM STR_INFO-LA1_INSPR
              NEXT STR_INFO-LA2_INSPR
    VARYING WK_IFWOD                   " ###
              FROM STR_INFO-LA1_IFWOD
              NEXT STR_INFO-LA2_IFWOD.
*----- ######
    WK_ITMNR = WK_ITMNR + 1.
*----- ###########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-030               " ###########
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_ONLY
             USING    WK_INSPR
                      WK_INAME.        " ###########xx
*----- ##########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-031               " ##########
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_SYMBOL
             USING    WK_IFWOD
                      WK_INAME.        " ##########xx
  ENDDO.
*
ENDFORM.                    " LONG_ACCIDENT_CHECK
*&--------------------------------------------------------------------*
*&      FORM  WT_CHECK
*&--------------------------------------------------------------------*
*       ##WT######
*---------------------------------------------------------------------*
FORM WT_CHECK.
*----- ###
  CLEAR: WK_ITMNR,                     " ####
         WK_BETRG.                     " ####
*----- #######
  DO 20 TIMES
    VARYING WK_BETRG                   " ####
              FROM STR_INFO-BETRG_01
              NEXT STR_INFO-BETRG_02.
*----- ######
    WK_ITMNR = WK_ITMNR + 1.
*----- #########
    CHECK FLG_ERR IS INITIAL.
    CONCATENATE TEXT-016               " ##WT###
                WK_ITMNR               "
                INTO WK_INAME.
    PERFORM  CHECK_NUMERIC_SYMBOL
             USING    WK_BETRG
                      WK_INAME.        " ##WT###xx
  ENDDO.
*
ENDFORM.                    " WT_CHECK
*&--------------------------------------------------------------------*
*&      Form  BATCH
*&--------------------------------------------------------------------*
*       ###########
*&--------------------------------------------------------------------*
FORM BATCH .
*----- ##################
  CHECK     FLG_ERR IS INITIAL               "##########
        AND P_TEST  IS INITIAL.              "###########
*----- BDC######
  PERFORM MAKE_BDC_DATA.                     " <BDC#####>
*----- ##########
  CASE CNS_ON.                               "
*----- ########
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
ENDFORM.                    " BATCH
*&--------------------------------------------------------------------*
*&      FORM  MAKE_BDC_DATA
*&--------------------------------------------------------------------*
*       BDC#####
*&--------------------------------------------------------------------*
FORM MAKE_BDC_DATA.
*----- #########
  DATA: LWK_BEGDA(8)  TYPE C,
        LWK_ENDDA(8)  TYPE C,
        LWK_OKCODE(5) TYPE C.
*----- ########/####OKCODE##
  CASE    STR_INFO-KUBUN.
    WHEN  CNS_BI_INSERT.                                    " ##'1'###
      LWK_BEGDA = STR_INFO-BEGDA .              " ########
      LWK_ENDDA = STR_INFO-ENDDA .              " ########
      LWK_OKCODE = CNS_OK_INSERT.
    WHEN  CNS_BI_COPY.                          " #####'2'###
      LWK_BEGDA = STR_INFO-BEGDA_OLD.           " #########
      LWK_ENDDA = STR_INFO-ENDDA_OLD.           " #########
      LWK_OKCODE = CNS_OK_COPY.
    WHEN  CNS_BI_MODIFY.                                    " ##'3'###
      LWK_BEGDA  = STR_INFO-BEGDA_OLD.          " #########
      LWK_ENDDA  = STR_INFO-ENDDA_OLD.          " #########
      LWK_OKCODE = CNS_OK_MODIFY.
    WHEN  CNS_BI_DELETE.                                    " ##'5'###
      LWK_BEGDA = STR_INFO-BEGDA_OLD.           " #########
      LWK_ENDDA = STR_INFO-ENDDA_OLD.           " #########
      LWK_OKCODE = CNS_OK_DELETE.
    WHEN OTHERS.
  ENDCASE.
*----- BDC#####
* ########
  CLEAR   STR_BDCDATA.
  REFRESH TAB_BDCDATA.
*----- #1#####
  PERFORM BDC_DYNPRO                            " <########>
          USING  'SAPMP50A' '1000'.             " ######
  PERFORM BDC_FIELD:                            " <#########>
          USING  'RP50G-PERNR' STR_INFO-PERNR,  " #####
          USING  'RP50G-BEGDA' LWK_BEGDA,       " #####
          USING  'RP50G-ENDDA' LWK_ENDDA,       " #####
          USING  'RP50G-CHOIC' '0146',          " #########
          USING  'BDC_OKCODE'  LWK_OKCODE.      " OKCODE
*----- #2#####
  IF STR_INFO-KUBUN = CNS_BI_DELETE.            " #####
    PERFORM EDIT_DELETE.                                    " #2#######
  ELSE.                                         " ######
    PERFORM EDIT_BDC.                                       " #2#####
  ENDIF.
*
ENDFORM.                               " MAKE_BDC_DATA
*&--------------------------------------------------------------------*
*&      FORM  EDIT_DELETE : ###############
*&--------------------------------------------------------------------*
*       #### ='5'(##)#######################
*---------------------------------------------------------------------*
FORM EDIT_DELETE.
*----- BDC#####
  PERFORM BDC_DYNPRO                            " <########>
          USING  'MP014600'    '2000'.
  PERFORM BDC_FIELD                             " <OKCODE####>
          USING  'BDC_OKCODE'  CNS_OK_UPDL.   " #### '=UPDL'
*
ENDFORM.                                        " EDIT_DELETE
*&--------------------------------------------------------------------*
*&      FORM  BDC_DYNPRO  :  #####
*&--------------------------------------------------------------------*
*       ###########################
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
*       ############################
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
*&      FORM  INC_BDC_OPEN
*&--------------------------------------------------------------------*
*       BDC####
*---------------------------------------------------------------------*
FORM INC_BDC_OPEN.
*----- #######OK####1#####
  CHECK FLG_OPEN IS INITIAL.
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
*&--------------------------------------------------------------------*
*&      FORM  INC_BDC_INSERT
*&--------------------------------------------------------------------*
*       BDC#############
*---------------------------------------------------------------------*
FORM   INC_BDC_INSERT.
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
*&--------------------------------------------------------------------*
*&      FORM  INC_BDC_CLOSE
*&--------------------------------------------------------------------*
*       BDC####
*---------------------------------------------------------------------*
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
    FLG_STOP = CNS_ON.                            " #######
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
*&--------------------------------------------------------------------*
*&      FORM  CALL_TRAN  :  #############
*&--------------------------------------------------------------------*
*            #################
*---------------------------------------------------------------------*
FORM CALL_TRAN.
*----- #########
  DATA: LWK_CTU_PARAMS TYPE CTU_PARAMS.     " BI#####
  LWK_CTU_PARAMS-DEFSIZE = CNS_ON.          " ##DYNPRO###=ON
  LWK_CTU_PARAMS-DISMODE = P_MODE.          " #####
  LWK_CTU_PARAMS-UPDMODE = CNS_CT_SYNC.     " #####S:####
*-----
  CLEAR:   STR_BDCMSG ,
           STR_ERR-MESSAGE.
  REFRESH: TAB_BDCMSG.
*----- #############
  CALL TRANSACTION   CNS_TRC           " #################
       USING         TAB_BDCDATA       " #############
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
*       #################
*----------------------------------------------------------------------*
FORM EDIT_BDC .
*----- ####
  PERFORM BDC_DYNPRO                            " <########>
          USING  'MP014600'                     " #####ID
                 '2000'.                        " DYNPRO##
  PERFORM BDC_FIELD:                            " <#########>
*----- #####
          USING  'P0146-BEGDA' STR_INFO-BEGDA,  " #######
*----- #####
          USING  'P0146-ENDDA' STR_INFO-ENDDA.  " #######
*----- ######
  PERFORM SEIMEI_HOKEN_SET.                     " ####
*----- ####
  PERFORM PENSION_SET.                          " ##
*----- ######
  PERFORM SHORT_ACCIDENT_SET.                   " ####
*----- ######
  PERFORM LONG_ACCIDENT_SET.                    " ####
*----- ######
  PERFORM SPINCOM_SET.
*----- ####
  PERFORM RESIDENCE_SET.
*----- ##WT##
  PERFORM WT_SET.                               "   ##WT
*----- OKCODE##
  PERFORM BDC_FIELD                           " <OKCODE####>
          USING  'BDC_OKCODE'  CNS_OK_SAVE.   " '=UPD' ##( 2## )
*
ENDFORM.                               " EDIT_BDC
*&---------------------------------------------------------------------*
*&      FORM  SEIMEI_HOKEN_SET
*&---------------------------------------------------------------------*
*       *** SET#### ***
*----------------------------------------------------------------------*
FORM SEIMEI_HOKEN_SET.
*----- #########
  DATA: LWK_N(02)   TYPE N ,                    " ####
        LSTR_SET    TYPE TYP_SET ,             " #######
        LWK_ININSCC TYPE BDCDATA-FNAM
              VALUE 'Q0146INS-INSCC(  )',       " ########
        LWK_ININSCT TYPE BDCDATA-FNAM
              VALUE 'Q0146INS-INSCT(  )',       " ########
        LWK_ININSPR TYPE BDCDATA-FNAM
              VALUE 'Q0146INS-INSPR(  )',       " ####
        LWK_INICNAM TYPE BDCDATA-FNAM
              VALUE 'Q0146INS-ICNAM(  )',       " ######
        LWK_INIFWOD TYPE BDCDATA-FNAM
              VALUE 'Q0146INS-IFWOD(  )'.       " ###
*----- ###########
  DO 15 TIMES
    VARYING LSTR_SET-INSCC                      " ########
              FROM STR_INFO-I01_INSCC
              NEXT STR_INFO-I02_INSCC
    VARYING LSTR_SET-INSCT                      " ########
              FROM STR_INFO-I01_INSCT
              NEXT STR_INFO-I02_INSCT
    VARYING LSTR_SET-INSPR                      " ####
              FROM STR_INFO-I01_INSPR
              NEXT STR_INFO-I02_INSPR
    VARYING LSTR_SET-ICNAM                      " ######
              FROM STR_INFO-I01_ICNAM
              NEXT STR_INFO-I02_ICNAM
    VARYING LSTR_SET-IFWOD                      " ###
              FROM STR_INFO-I01_IFWOD
              NEXT STR_INFO-I02_IFWOD.
*----- ########
    LWK_N = LWK_N + 1.
*----- ###########
    IF LWK_N > 11.                      " 1###########
      LWK_N = 1.
      PERFORM BDC_FIELD
                USING 'BDC_OKCODE' 'P+INSCOM'.   " #######
      PERFORM BDC_DYNPRO
                USING 'MP014600'   '2000'.       " #######NO
    ENDIF.
*----- #############
    IF LSTR_SET-INSCC = CNS_ZERO.                           " 0###
      LWK_ININSCC+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_ININSCC  ' '.          " #########
*----- #############
    ELSEIF NOT LSTR_SET-INSCC IS INITIAL.
      LWK_ININSCC+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_ININSCC                " Q0146INS-INSCC(  )
                      LSTR_SET-INSCC.            " ###
    ENDIF.
*----- ############
    IF LSTR_SET-INSCT = CNS_ZERO.
      LWK_ININSCT+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_ININSCT  ' '.          " #########
*----- #############
    ELSEIF NOT LSTR_SET-INSCT IS INITIAL.
      LWK_ININSCT+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_ININSCT                " Q0146INS-INSCT(  )
                      LSTR_SET-INSCT.            " ###
    ENDIF.
*----- ####
    IF NOT LSTR_SET-INSPR IS INITIAL.
      LWK_ININSPR+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_ININSPR                " Q0146INS-INSPR(  )
                      LSTR_SET-INSPR.            " ###
    ENDIF.
*----- ###########
    IF LSTR_SET-ICNAM = CNS_ZERO.
      LWK_INICNAM+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_INICNAM ' '.           " ##
*----- ############
    ELSEIF NOT LSTR_SET-ICNAM IS INITIAL.
      LWK_INICNAM+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_INICNAM               " Q0146INS-ICNAM(  )
                      LSTR_SET-ICNAM.           " ###
    ENDIF.
*----- #####
    IF NOT LSTR_SET-IFWOD IS INITIAL.
      LWK_INIFWOD+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_INIFWOD              " Q0146INS-IFWOD(  )
                      LSTR_SET-IFWOD.          " ###
    ENDIF.
    CLEAR: LSTR_SET.
  ENDDO.
*
ENDFORM.                    " SEIMEI_HOKEN_SET
*&---------------------------------------------------------------------*
*&      FORM  PENSION_SET
*&---------------------------------------------------------------------*
*       *** SET## ***
*----------------------------------------------------------------------*
FORM PENSION_SET.
*----- #########
  DATA: LWK_N(02)   TYPE N ,
        LSTR_SET    TYPE TYP_SET ,
        LWK_PEINSCC TYPE BDCDATA-FNAM             " ########
                   VALUE 'Q0146PEN-INSCC(  )',
        LWK_PEINSCT TYPE BDCDATA-FNAM             " ########
                   VALUE 'Q0146PEN-INSCT(  )',
        LWK_PEINSPR TYPE BDCDATA-FNAM             " ####
                   VALUE 'Q0146PEN-INSPR(  )',
        LWK_PEICNAM TYPE BDCDATA-FNAM             " #####
                   VALUE 'Q0146PEN-ICNAM(  )',
        LWK_PEIFWOD TYPE BDCDATA-FNAM             " ###
                   VALUE 'Q0146PEN-IFWOD(  )',
        LWK_PESDPPP TYPE BDCDATA-FNAM             " ####
                   VALUE 'Q0146PEN-SDPPP(  )'.
*----- #########
  DO 5 TIMES
    VARYING LSTR_SET-INSCC                  " ########
              FROM STR_INFO-PE1_INSCC
              NEXT STR_INFO-PE2_INSCC
    VARYING LSTR_SET-INSCT                  " ########
              FROM STR_INFO-PE1_INSCT
              NEXT STR_INFO-PE2_INSCT
    VARYING LSTR_SET-INSPR                  " ####
              FROM STR_INFO-PE1_INSPR
              NEXT STR_INFO-PE2_INSPR
    VARYING LSTR_SET-ICNAM                  " #####
              FROM STR_INFO-PE1_ICNAM
              NEXT STR_INFO-PE2_ICNAM
    VARYING LSTR_SET-IFWOD                  " ###
              FROM STR_INFO-PE1_IFWOD
              NEXT STR_INFO-PE2_IFWOD
    VARYING LSTR_SET-SDPPP                  " ####
              FROM STR_INFO-PE1_SDPPP
              NEXT STR_INFO-PE2_SDPPP.
*----- ########
    LWK_N = LWK_N + 1.
*----- ############
    IF LSTR_SET-INSCC = CNS_ZERO.
      LWK_PEINSCC+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEINSCC ' '.      " ##
*----- #############
    ELSEIF NOT LSTR_SET-INSCC IS INITIAL.
      LWK_PEINSCC+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEINSCC           " Q0146PEN-INSCC(  )
                      LSTR_SET-INSCC.       " ###
    ENDIF.
*----- #########
    IF LSTR_SET-INSCT = CNS_ZERO.
      LWK_PEINSCT+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEINSCT ' '.      " ##
*----- #########
    ELSEIF NOT LSTR_SET-INSCT IS INITIAL.
      LWK_PEINSCT+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEINSCT           " Q0146PEN-INSCT(  )
                      LSTR_SET-INSCT.       " ###
    ENDIF.
*----- ######
    IF NOT LSTR_SET-INSPR IS INITIAL.
      LWK_PEINSPR+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEINSPR           " Q0146PEN-INSPR(  )
                      LSTR_SET-INSPR.       " ###
    ENDIF.
*----- ###########
    IF LSTR_SET-ICNAM = CNS_ZERO.
      LWK_PEICNAM+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEICNAM ' '.      " ##
*----- ############
    ELSEIF NOT LSTR_SET-ICNAM IS INITIAL.
      LWK_PEICNAM+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEICNAM
                      LSTR_SET-ICNAM.       " ###
    ENDIF.
*----- #####
    IF NOT LSTR_SET-IFWOD IS INITIAL.
      LWK_PEIFWOD+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PEIFWOD
                      LSTR_SET-IFWOD.
    ENDIF.
*----- ######
    IF LSTR_SET-SDPPP = CNS_ZERO.
      LWK_PESDPPP+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PESDPPP ' '.
*----- ######
    ELSEIF NOT LSTR_SET-SDPPP IS INITIAL.
      LWK_PESDPPP+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_PESDPPP
                      LSTR_SET-SDPPP.
    ENDIF.
*
    CLEAR: LSTR_SET.
  ENDDO.
*
ENDFORM.                    " PENSION_SET
*&--------------------------------------------------------------------*
*&      FORM  SHORT_ACCIDENT_SET
*&--------------------------------------------------------------------*
*       *** SET#### ***
*---------------------------------------------------------------------*
FORM SHORT_ACCIDENT_SET.
*----- #########
  DATA: LWK_N(02)    TYPE N ,                     " #######
        LSTR_SET     TYPE TYP_SET ,
        LWK_SAINSCC TYPE BDCDATA-FNAM             " ########
               VALUE 'Q0146SAC-INSCC(  )',
        LWK_SAINSCT TYPE BDCDATA-FNAM             " ########
               VALUE 'Q0146SAC-INSCT(  )',
        LWK_SAINSPR TYPE BDCDATA-FNAM             " ####
               VALUE 'Q0146SAC-INSPR(  )',
        LWK_SAICNAM TYPE BDCDATA-FNAM             " #####
               VALUE 'Q0146SAC-ICNAM(  )',
        LWK_SARMIND TYPE BDCDATA-FNAM             " #####
               VALUE 'Q0146SAC-RMIND(  )',
        LWK_SAIFWOD TYPE BDCDATA-FNAM             " ###
               VALUE 'Q0146SAC-IFWOD(  )'.
*----- ###########
  DO 5 TIMES                              " ############
    VARYING LSTR_SET-INSCC                " ########
              FROM STR_INFO-SA1_INSCC
              NEXT STR_INFO-SA2_INSCC
    VARYING LSTR_SET-INSCT                " ########
              FROM STR_INFO-SA1_INSCT
              NEXT STR_INFO-SA2_INSCT
    VARYING LSTR_SET-INSPR                " ####
              FROM STR_INFO-SA1_INSPR
              NEXT STR_INFO-SA2_INSPR
    VARYING LSTR_SET-ICNAM                " ######
              FROM STR_INFO-SA1_ICNAM
              NEXT STR_INFO-SA2_ICNAM
    VARYING LSTR_SET-RMIND                " #####
              FROM STR_INFO-SA1_RMIND
              NEXT STR_INFO-SA2_RMIND
    VARYING LSTR_SET-IFWOD                " ###
              FROM STR_INFO-SA1_IFWOD
              NEXT STR_INFO-SA2_IFWOD.
*----- ########
    LWK_N = LWK_N + 1.
*----- ###########
    IF LWK_N > 3.                      " 1###########
      LWK_N = 1.
      PERFORM BDC_FIELD
                USING 'BDC_OKCODE' 'P+INSSAC'. " #######
      PERFORM BDC_DYNPRO
                USING 'MP014600'
                       '2000'.                 " #######NO
    ENDIF.
*----- ############
    IF LSTR_SET-INSCC = CNS_ZERO.
      LWK_SAINSCC+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAINSCC ' '.      " ##
*----- #############
    ELSEIF NOT LSTR_SET-INSCC IS INITIAL.
      LWK_SAINSCC+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAINSCC
                      LSTR_SET-INSCC.       " ###
    ENDIF.
*----- ############
    IF LSTR_SET-INSCT = CNS_ZERO.
      LWK_SAINSCT+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAINSCT ' '.      " ##
*----- #############
    ELSEIF NOT LSTR_SET-INSCT IS INITIAL.
      LWK_SAINSCT+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAINSCT
                      LSTR_SET-INSCT.       " ###
    ENDIF.
*----- ######
    IF NOT LSTR_SET-INSPR IS INITIAL.
      LWK_SAINSPR+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAINSPR
                      LSTR_SET-INSPR.       " ###
    ENDIF.
*----- ###########
    IF LSTR_SET-ICNAM = CNS_ZERO.
      LWK_SAICNAM+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAICNAM ' '.      " ##
*----- ############
    ELSEIF NOT LSTR_SET-ICNAM IS INITIAL.
      LWK_SAICNAM+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAICNAM
                      LSTR_SET-ICNAM.       " ###
    ENDIF.
*----- ##########
    IF LSTR_SET-RMIND = CNS_MINUS.
      LWK_SARMIND+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SARMIND ' '.      " ##
*----- ###########
    ELSEIF NOT LSTR_SET-RMIND IS INITIAL.
      LWK_SARMIND+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SARMIND
                      LSTR_SET-RMIND.       " ###
    ENDIF.
*----- #####
    IF NOT LSTR_SET-IFWOD IS INITIAL.
      LWK_SAIFWOD+15(2) = LWK_N.
      PERFORM BDC_FIELD
                USING LWK_SAIFWOD
                      LSTR_SET-IFWOD.
    ENDIF.
    CLEAR: LSTR_SET.
  ENDDO.
*
ENDFORM.                    " SHORT_ACCIDENT_SET
*&--------------------------------------------------------------------*
*&      FORM  LONG_ACCIDENT_SET
*&--------------------------------------------------------------------*
*       *** SET#### ***
*---------------------------------------------------------------------*
FORM LONG_ACCIDENT_SET.
*----- #########
  DATA: LWK_N(02)   TYPE N ,
        LSTR_SET    TYPE TYP_SET ,
        LWK_LAINSCC TYPE BDCDATA-FNAM             " ########
               VALUE 'Q0146LAC-INSCC(  )',
        LWK_LAINSCT TYPE BDCDATA-FNAM             " ########
               VALUE 'Q0146LAC-INSCT(  )',
        LWK_LAINSPR TYPE BDCDATA-FNAM             " ####
               VALUE 'Q0146LAC-INSPR(  )',
        LWK_LAICNAM TYPE BDCDATA-FNAM             " #####
               VALUE 'Q0146LAC-ICNAM(  )',
        LWK_LARMIND TYPE BDCDATA-FNAM             " #####
               VALUE 'Q0146LAC-RMIND(  )',
        LWK_LAIFWOD TYPE BDCDATA-FNAM             " ###
               VALUE 'Q0146LAC-IFWOD(  )'.
*----- ###########
  DO 5 TIMES                              " ############
    VARYING LSTR_SET-INSCC                " ########
              FROM STR_INFO-LA1_INSCC
              NEXT STR_INFO-LA2_INSCC
    VARYING LSTR_SET-INSCT                " ########
              FROM STR_INFO-LA1_INSCT
              NEXT STR_INFO-LA2_INSCT
    VARYING LSTR_SET-INSPR                " ####
              FROM STR_INFO-LA1_INSPR
              NEXT STR_INFO-LA2_INSPR
    VARYING LSTR_SET-ICNAM                " ######
              FROM STR_INFO-LA1_ICNAM
              NEXT STR_INFO-LA2_ICNAM
    VARYING LSTR_SET-RMIND                " #####
              FROM STR_INFO-LA1_RMIND
              NEXT STR_INFO-LA2_RMIND
    VARYING LSTR_SET-IFWOD                " ###
              FROM STR_INFO-LA1_IFWOD
              NEXT STR_INFO-LA2_IFWOD.
*----- ########
    LWK_N = LWK_N + 1.
*----- ###########
    IF LWK_N > 3.                      " 1###########
      LWK_N = 1.
      PERFORM BDC_FIELD
                USING 'BDC_OKCODE' 'P+INSLAC'. " #######
      PERFORM BDC_DYNPRO
                USING 'MP014600'   '2000'.     " #######NO
    ENDIF.
*----- ############
    IF LSTR_SET-INSCC = CNS_ZERO.
      LWK_LAINSCC+15(2) = LWK_N.           " 'Q0146LAC-INSCC(  )'
      PERFORM BDC_FIELD
                USING LWK_LAINSCC ' '.     " ##
*----- #############
    ELSEIF NOT LSTR_SET-INSCC IS INITIAL.
      LWK_LAINSCC+15(2) = LWK_N.           " 'Q0146LAC-INSCC(  )'
      PERFORM BDC_FIELD
                USING LWK_LAINSCC          " Q0146LAC-INSCC(  )
                      LSTR_SET-INSCC.      " ###
    ENDIF.
*----- ############
    IF LSTR_SET-INSCT = CNS_ZERO.
      LWK_LAINSCT+15(2) = LWK_N.           " 'Q0146LAC-INSCT(  )'
      PERFORM BDC_FIELD
                USING LWK_LAINSCT ' '.     " ##
*----- #############
    ELSEIF NOT LSTR_SET-INSCT IS INITIAL.
      LWK_LAINSCT+15(2) = LWK_N.           " 'Q0146LAC-INSCT(  )'
      PERFORM BDC_FIELD
                USING LWK_LAINSCT
                      LSTR_SET-INSCT.      " ###
    ENDIF.
*----- ######
    IF NOT LSTR_SET-INSPR IS INITIAL.
      LWK_LAINSPR+15(2) = LWK_N.         " 'Q0146LAC-INSPR(  )'
      PERFORM BDC_FIELD
                USING LWK_LAINSPR
                      LSTR_SET-INSPR.    " ###
    ENDIF.
*----- ########
    IF LSTR_SET-ICNAM = CNS_ZERO.
      LWK_LAICNAM+15(2) = LWK_N.         " 'Q0146LAC-ICNAM(  )'
      PERFORM BDC_FIELD
                USING LWK_LAICNAM ' '.   " ##
*----- ########
    ELSEIF NOT LSTR_SET-ICNAM IS INITIAL.
      LWK_LAICNAM+15(2) = LWK_N.         " 'Q0146LAC-ICNAM(  )'
      PERFORM BDC_FIELD
                USING LWK_LAICNAM
                      LSTR_SET-ICNAM.    " ###
    ENDIF.
*----- ##########
    IF LSTR_SET-RMIND = CNS_MINUS.
      LWK_LARMIND+15(2) = LWK_N.         " 'Q0146LAC-RMIND(  )'
      PERFORM BDC_FIELD
                USING LWK_LARMIND ' '.   " ##
*----- ###########
    ELSEIF NOT LSTR_SET-RMIND IS INITIAL.
      LWK_LARMIND+15(2) = LWK_N.         " 'Q0146LAC-RMIND(  )'
      PERFORM BDC_FIELD
                USING LWK_LARMIND
                      LSTR_SET-RMIND.    " ###
    ENDIF.
*----- #####
    IF NOT LSTR_SET-IFWOD IS INITIAL.
      LWK_LAIFWOD+15(2) = LWK_N.         " 'Q0146LAC-IFWOD(  )'
      PERFORM BDC_FIELD
                USING LWK_LAIFWOD
                      LSTR_SET-IFWOD.    " ###
    ENDIF.
    CLEAR: LSTR_SET.
*
  ENDDO.
*
ENDFORM.                    " LONG_ACCIDENT_SET
*&---------------------------------------------------------------------*
*&      Form  SPINCOM_SET
*&---------------------------------------------------------------------*
*       #############################
*----------------------------------------------------------------------*
FORM SPINCOM_SET .
*----- ##########(########0##########)
  IF STR_INFO-SPIID = CNS_ZERO.
    PERFORM BDC_FIELD:                          " ######
              USING 'P0146-SPINC' '0'.
    PERFORM BDC_FIELD:
              USING 'P0146-SPIID' ' ',        " ########OFF
              USING 'BDC_OKCODE'  'CHECK'.      " OK#####
    PERFORM BDC_DYNPRO
              USING 'MP014600' '2000'.          " DYNPRO##
*----- ############(0##########)
  ELSEIF NOT STR_INFO-SPIID IS INITIAL.
    PERFORM BDC_FIELD:
              USING 'P0146-SPIID' 'X',
              USING 'BDC_OKCODE'  'CHECK'.      " OK#####
    PERFORM BDC_DYNPRO
              USING 'MP014600' '2000'.          " DYNPRO##
    CHECK NOT STR_INFO-SPINC IS INITIAL.
    PERFORM BDC_FIELD:                          " ######
              USING  'P0146-SPINC'
                     STR_INFO-SPINC.
  ENDIF.
*
ENDFORM.                    " SPINCOM_SET
*&---------------------------------------------------------------------*
*&      Form  RESIDENCE_SET
*&---------------------------------------------------------------------*
*       #######################
*----------------------------------------------------------------------*
FORM RESIDENCE_SET .
*----- #########(#####0##########)
  IF STR_INFO-AQUDT = CNS_ZERO.
    PERFORM BDC_FIELD:
              USING 'P0146-HSDED' '0',            " #########
              USING 'P0146-AQUDT' ' '.            " ####
*----- ###########(0##########)
  ELSEIF NOT STR_INFO-AQUDT IS INITIAL.
    PERFORM BDC_FIELD:
              USING 'P0146-AQUDT' STR_INFO-AQUDT, " ####
              USING 'P0146-HSDED' STR_INFO-HSDED. " #########
  ENDIF.
*
ENDFORM.                    " RESIDENCE_SET
*&---------------------------------------------------------------------*
*&      FORM  WT_SET
*&---------------------------------------------------------------------*
*       *** SET## ***
*----------------------------------------------------------------------*
FORM WT_SET.
*----- #########
  DATA: LWK_N(02)   TYPE N,
        LWK_LGA(04) TYPE C,                        " ##WT
        LWK_BET(09) TYPE C,                        " ####
        LWK_WTLGART TYPE BDCDATA-FNAM              " ##WT
               VALUE 'ADJUST_WAGETYPE-LGART(  )',
        LWK_WTBETRG TYPE BDCDATA-FNAM              " ####
               VALUE 'ADJUST_WAGETYPE-BETRG(  )'.
*----- ###########
  DO 20 TIMES                               " ######WT####
    VARYING LWK_LGA                         " #######
              FROM STR_INFO-LGART_01
              NEXT STR_INFO-LGART_02
    VARYING LWK_BET                        " ##
              FROM STR_INFO-BETRG_01
              NEXT STR_INFO-BETRG_02.
*----- ########
    LWK_N = LWK_N + 1.
*----- ###########
    IF LWK_N > 13.                       " 1###########
      LWK_N = 1.                         " ########1###
      PERFORM BDC_FIELD
                USING 'BDC_OKCODE' 'P+WAGETYPE'.   " #######
      PERFORM BDC_DYNPRO
                USING 'MP014600'    '2000'.        " #######NO
    ENDIF.
*----- ##WT#####
    IF LWK_LGA = CNS_ZERO.
      LWK_WTLGART+22(2) = LWK_N.         " ADJUST_WAGETYPE-LGART(  )
      LWK_WTBETRG+22(2) = LWK_N.         " ADJUST_WAGETYPE-BETRG(  )
      PERFORM BDC_FIELD:
                USING LWK_WTBETRG '0',   " ####
                USING LWK_WTLGART ' '.   " #########
*----- ##WT#######
    ELSEIF NOT LWK_LGA IS INITIAL.
      LWK_WTLGART+22(2) = LWK_N.         " ADJUST_WAGETYPE-LGART(  )
      LWK_WTBETRG+22(2) = LWK_N.         " ADJUST_WAGETYPE-BETRG(  )
      PERFORM BDC_FIELD:
                USING LWK_WTLGART        " #######
                      LWK_LGA,           " ###
                USING LWK_WTBETRG        " ##
                      LWK_BET.           " ###
    ENDIF.
  ENDDO.
*
ENDFORM.                    " WT_SET
*&---------------------------------------------------------------------*
*&      FORM  WRITE_ERR : ######(#######)##
*&---------------------------------------------------------------------*
*       ######(#######)#####
*----------------------------------------------------------------------*
FORM WRITE_ERR.
*----- #############
  CHECK CNT_NG > 0.
*----- ########
  FLG_LIST = CNS_ON.                             " #########
*----- ####
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
  LOOP AT TAB_ERR INTO STR_ERR.
*----- LINES##
    WRITE AT /CNS_POS_LINES(5) STR_ERR-LINES
          NO-SIGN
          RIGHT-JUSTIFIED.      " LINES
*----- ##########&##
    IF STR_ERR-KUBUN     = CNS_BI_INSERT .                  " 1:#####
      WRITE AT CNS_POS_KUBUN CNS_H_26.          " ##
    ELSEIF STR_ERR-KUBUN = CNS_BI_COPY   .      " 2:########
      WRITE AT CNS_POS_KUBUN CNS_H_27.          " #####
    ELSEIF STR_ERR-KUBUN = CNS_BI_MODIFY .                  " 3:#####
      WRITE AT CNS_POS_KUBUN CNS_H_28.          " ##
    ELSEIF STR_ERR-KUBUN = CNS_BI_DELETE.                   " 5:#####
      WRITE AT CNS_POS_KUBUN CNS_H_29.          " ##
    ELSE.                                       " #######
      WRITE AT CNS_POS_KUBUN STR_ERR-KUBUN.     " ####
    ENDIF.
*----- #########
    WRITE: AT CNS_POS_PERNR STR_ERR-PERNR,      " #####
           AT CNS_POS_BEGDA STR_ERR-BEGDA,      " ####
           AT CNS_POS_ENDDA STR_ERR-ENDDA,      " ####
           AT CNS_POS_BEGDO STR_ERR-BEGDA_OLD,  " #######
           AT CNS_POS_ENDDO STR_ERR-ENDDA_OLD,  " #######
           AT CNS_POS_ERMSG STR_ERR-MESSAGE,    " ########
           AT CNS_POS_ENDLI SPACE.              " ######
  ENDLOOP.
*----- ########
  FORMAT COLOR OFF.
*----- #######
  CLEAR FLG_LIST.
*----- ##############
  NEW-PAGE.                                  " ####
*
ENDFORM.                                         "WRITE_ERR
*&--------------------------------------------------------------------*
*&      FORM  WRITE_HEADER : ##############
*&--------------------------------------------------------------------*
*       ##############
*---------------------------------------------------------------------*
FORM WRITE_HEADER.
*----- #########
  FORMAT COLOR COL_HEADING.
*----- #########
  ULINE.                                         " ###
  WRITE: AT /CNS_POS_LINES CNS_H_LI,             " ##
         AT  CNS_POS_KUBUN CNS_H_17,             " ####
         AT  CNS_POS_PERNR CNS_H_18,             " #####
         AT  CNS_POS_BEGDA CNS_H_20,             " ####
         AT  CNS_POS_ENDDA CNS_H_21,             " ####
         AT  CNS_POS_BEGDO CNS_H_22,             " #######
         AT  CNS_POS_ENDDO CNS_H_23,             " #######
         AT  CNS_POS_ERMSG CNS_H_25,             " #####
         AT  CNS_POS_ENDLI SPACE.                " (######)
  ULINE.                                         " ###
*----- ########
  FORMAT COLOR OFF.
ENDFORM.                               "WRITE_HEADER
