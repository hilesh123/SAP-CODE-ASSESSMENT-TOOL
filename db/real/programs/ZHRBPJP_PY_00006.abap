*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PY_00006
*&
*&---------------------------------------------------------------------*
*& ##### : ##LINC##(##)
*& ###     : MASATO ISHII
*& ####   : 2003/12/04
*& ####   :
*& ####   :
*&---------------------------------------------------------------------*
*& ####&
*&   LINC########################
*&   ##/#######PA0143#######
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###     ####
*& ##  2003/12/04              M.ISHII
*& #001  2004/04/10  M47K901342  K.Hiramoto #####BEGDA/ENDDA###
*& #002  2004/08/04  VISK900098  M.ONO      ######
*& #101  2005/10/01  VISK900691  K.Ikutaya  Unicode##
*&---------------------------------------------------------------------*
REPORT ZHRBPJP_PY_00006
       NO STANDARD PAGE HEADING
       LINE-SIZE 170                        "######
       LINE-COUNT 58.                       "#######
************************************************************************
*                #######
************************************************************************
DATA:  P0000     TYPE TABLE OF P0000,       "#########
       P0001     TYPE TABLE OF P0001,       "######
       P0002     TYPE TABLE OF P0002,       "#########
       STR_P0000 LIKE LINE OF P0000,
       STR_P0001 LIKE LINE OF P0001,
       STR_P0002 LIKE LINE OF P0002.
************************************************************************
*                ######
************************************************************************
DATA:  T5J22  TYPE T5J22,                   "#########
       T001P  TYPE T001P,                   "#####/#####
       PA0143 TYPE PA0143.                  "###/#######
************************************************************************
*                #########
************************************************************************
INCLUDE ZHRBPJPIN_00001.                    "##INCLUDE
************************************************************************
* #############
************************************************************************
TYPES: BEGIN OF TYP_D_HDR,
        DATSY(2)   TYPE C,                  "#####
        CDKBN(1)   TYPE C,                  "#####
        SEHCD(10)  TYPE C,                  "#####
        DEDCD(10)  TYPE C,                  "########
        SNTJH(6)   TYPE C,                  "#######
        SOSHK(1)   TYPE C,                  "####
        GYOSY(2)   TYPE C,                  "####
        TESKB(1)   TYPE C,                  "#####
        DUMM1(67)  TYPE C,                  "####
END OF TYP_D_HDR.
************************************************************************
* ############
************************************************************************
TYPES: BEGIN OF TYP_HDR,
        FILKB(1)   TYPE C,                  "######
        RECKB(1)   TYPE C,                  "######
        DUMM1(1)   TYPE C,                  "####
        DNTCD(10)  TYPE C,                  "#####
        INSCC(2)   TYPE C,                  "#####
        ANNKG(4)   TYPE C,                  "####
        TAPBI(6)   TYPE C,                  "########
        DUMM2(21)  TYPE C,                  "####
        DATSH(2)   TYPE C,                  "#####
        DDNCD(10)  TYPE C,                  "#######
        SOSHK(1)   TYPE C,                  "####
        GYMSH(2)   TYPE C,                  "####
        TESKB(1)   TYPE C,                  "#####
        SHNNI(20)  TYPE C,                  "#######
        DUMM3(17)  TYPE C,                  "####
        BONKB(1)   TYPE C,                  "#######
END OF TYP_HDR.
************************************************************************
* ############
************************************************************************
TYPES: BEGIN OF TYP_DAT,
        FILKB(1)   TYPE C,                  "######
        RECKB(1)   TYPE C,                  "######
        DUMM1(1)   TYPE C,                  "####
        PERNR(10)  TYPE C,                  "#####
        INSCC(2)   TYPE C,                  "#####
        INSNR(13)  TYPE C,                  "######
        INKSK(4)   TYPE C,                  "######
        INSMP(7)   TYPE N,                  "####
        HCHKB(1)   TYPE C,                  "####
        SHKBN(1)   TYPE C,                  "######
        INKCD(1)   TYPE C,                  "#######
        MNYCD(1)   TYPE C,                  "########
        ORGMK(1)   TYPE C,                  "#######
        BONKB(1)   TYPE C,                  "#######
        DUMM2(12)  TYPE C,                  "####
        SEHNI(15)  TYPE C,                  "#######
        ORGEH(10)  TYPE C,                  "#####
        KYSBI(6)   TYPE C,                  "#######
        KYSNA(12)  TYPE C,                  "####
END OF TYP_DAT.
************************************************************************
* #############
************************************************************************
TYPES: BEGIN OF TYP_TRL,
        FILKB(1)   TYPE C,                  "######
        RECKB(1)   TYPE C,                  "######
        DUMM1(1)   TYPE C,                  "####
        DNTCD(10)  TYPE C,                  "#####
        INSCC(2)   TYPE C,                  "#####
        DUMM2(13)  TYPE C,                  "####
        SEKKN(7)   TYPE N,                  "####
        SEKKG(10)  TYPE N,                  "####
        INKKN(7)   TYPE N,                  "####
        INKKG(10)  TYPE N,                  "####
        DTJHI(10)  TYPE N,                  "#####
        SHNKG(10)  TYPE N,                  "#####
        TAXKG(8)   TYPE N,                  "####
        DUMM3(10)  TYPE C,                  "####
END OF TYP_TRL.
************************************************************************
*                ########################
************************************************************************
DATA:  TAB_BDCDATA TYPE STANDARD TABLE OF BDCDATA INITIAL SIZE 1000,
       STR_BDCDATA LIKE LINE OF TAB_BDCDATA. "###
* BDCMSG######
DATA:  TAB_MSG TYPE TABLE OF BDCMSGCOLL,
       STR_MSG TYPE BDCMSGCOLL.
************************************************************************
*                ###########
************************************************************************
TYPES: BEGIN OF TYP_ALL_UP,
        DATKN(1)   TYPE C,                   "###########
        DAT(100)   TYPE C,                   "############
       END OF TYP_ALL_UP.
DATA:  TAB_ALL_UP TYPE STANDARD TABLE OF TYP_ALL_UP INITIAL SIZE 1000,
       STR_ALL_UP TYPE TYP_ALL_UP.           "###
************************************************************************
*                ######
************************************************************************
DATA:  WK_MSG_CALL(200)  TYPE C,             "#####
       WK_SUBRC          TYPE SY-SUBRC.
************************************************************************
*                #############
************************************************************************
* ###########
DATA WK_D_HDR TYPE TYP_D_HDR.
* ###########
DATA WK_HDR TYPE TYP_HDR.
* ##########
DATA WK_DAT TYPE TYP_DAT.
* ############
DATA WK_TRL TYPE TYP_TRL.
************************************************************************
*                LINC#################
************************************************************************
TYPES: BEGIN  OF  TYP_LINC,
        PERNR    TYPE  P0143-PERNR,            "#####
        INSCC    TYPE  TYP_DAT-INSCC,          "#######
        INSNR    TYPE  TYP_DAT-INSNR,          "######
        INSMP    TYPE  TYP_DAT-INSMP,          "####
        SHKBN    TYPE  TYP_DAT-SHKBN,          "######
        KYSNA    TYPE  TYP_DAT-KYSNA,          "####
        KYSBI    TYPE  TYP_DAT-KYSBI,          "####
       END OF TYP_LINC.
DATA:  TAB_LINC TYPE STANDARD TABLE OF TYP_LINC INITIAL SIZE 1000,
       STR_LINC TYPE TYP_LINC.                 "###
************************************************************************
*                P0143#################
************************************************************************
TYPES: BEGIN  OF  TYP_P0143,
        PERNR    TYPE  P0143-PERNR,            "#####
        INSCC    TYPE  P0143-INSCC,            "#######
        INSNR    TYPE  P0143-INSNR,            "######
        OBJPS    TYPE  P0143-OBJPS,            "####
        ENDDA    TYPE  P0143-ENDDA,            "#####
        BEGDA    TYPE  P0143-BEGDA,            "#####
        INSMP    TYPE  P0143-INSMP,            "###########
        INSBP    TYPE  P0143-INSBP,            "######
       END  OF  TYP_P0143.
DATA:  TAB_P0143 TYPE STANDARD TABLE OF TYP_P0143
       WITH NON-UNIQUE
       KEY PERNR INSNR                         "###########
       INITIAL SIZE 1000,
       STR_P0143 TYPE TYP_P0143.               "###
************************************************************************
*                ###################
************************************************************************
TYPES: BEGIN  OF  TYP_BDC,
        INSCC         TYPE  P0143-INSCC,       "########
        PERNR         TYPE  PERNR-PERNR,       "###
        INSNR         TYPE  P0143-INSNR,       "######
        OBJPS         TYPE  P0143-OBJPS,       "####
        BEGDA         TYPE  P0143-BEGDA,       "###
        ENDDA         TYPE  P0143-ENDDA,       "###
        INSMP(7)      TYPE  N,                 "#####
        INSBP(7)      TYPE  N,                 "#####
        BDC(1)        TYPE  N,                 "#####
        RETDT         TYPE  SY-DATUM,          "###
       END  OF  TYP_BDC.
DATA:  TAB_BDC TYPE STANDARD TABLE OF TYP_BDC INITIAL SIZE 1000,
       STR_BDC TYPE TYP_BDC.                   "####
************************************************************************
*                ############ ######
*                ########TYP_BDC##########
************************************************************************
TYPES: BEGIN  OF  TYP_MAT,
        INSCC         TYPE  P0143-INSCC,       "########
        PERNR         TYPE  P0143-PERNR,       "###
        INSNR         TYPE  P0143-INSNR,       "######
        OBJPS         TYPE  P0143-OBJPS,       "####
        BEGDA         TYPE  P0143-BEGDA,       "###
        ENDDA         TYPE  P0143-ENDDA,       "###
        INSMP(7)      TYPE  N,                 "#####
        INSBP(7)      TYPE  N,                 "#####
        BDC(1)        TYPE  N,                 "BDC##
        RETDT         TYPE  SY-DATUM,          "###
        CNT(2)        TYPE  N,                 "######
        SYORI(10)     TYPE  C,                 "######
        BIKOU(36)     TYPE  C,                 "#####
        BINSMP        TYPE  P0143-INSMP,       "#####
        NAME(20)      TYPE  C,                 "##
        MSG_CALL(200) TYPE  C,                 "#####
       END    OF  TYP_MAT.
DATA   WK_MAT TYPE TYP_MAT.
************************************************************************
*                ###############
************************************************************************
DATA:  TAB_LS1
       TYPE STANDARD TABLE OF TYP_MAT INITIAL SIZE 1000,
       STR_LS1 TYPE TYP_MAT.                     "###
************************************************************************
*                CALLTRAN##########
************************************************************************
DATA:  TAB_CALL_ERR TYPE STANDARD TABLE OF TYP_MAT,
       STR_CALL_ERR LIKE LINE OF TAB_CALL_ERR.   "###
************************************************************************
*                ############
************************************************************************
TYPES: BEGIN OF TYP_PERNR,
        PERNR         TYPE  P0143-PERNR,         "#####
        EXIST(1)      TYPE  C,                   "####
        ENTDT         TYPE  SY-DATUM,            "###
        RETDT         TYPE  SY-DATUM,            "###
        BEGDA         TYPE  SY-DATUM,            "###
        ENDDA         TYPE  SY-DATUM,            "###
        NAME(40)      TYPE  C,                   "##
       END OF TYP_PERNR.
DATA:  WK_PERNR TYPE TYP_PERNR.
************************************************************************
*                #############
************************************************************************
DATA:  BEGIN OF WK_TABIX,
        LINC          TYPE  SY-TABIX,            "LINC#######
        P0143         TYPE  SY-TABIX,            "P0143#######
       END OF WK_TABIX.
************************************************************************
*                ##############
************************************************************************
TYPES: BEGIN OF TYP_KEY,     "####################
        LINC(23)      TYPE  C,                   "LINC############
        P0143(23)     TYPE  C,                   "P0143########
       END OF TYP_KEY.
DATA:  WK_KEY TYPE TYP_KEY.
************************************************************************
*                ########
************************************************************************
DATA:  BEGIN OF WK_DATE,
        BEGDA         TYPE SY-DATUM,             "#######
        ENDDA         TYPE SY-DATUM,             "#######
        ZENMATU       TYPE SY-DATUM,             "####
       END   OF WK_DATE.
************************************************************************
*                #### ######
************************************************************************
DATA:  BEGIN OF WK_GAKU,
        INSMP         TYPE P0143-INSMP,          "##########
        INSBP         TYPE P0143-INSMP,          "#########
       END   OF WK_GAKU.
************************************************************************
*                #############
************************************************************************
DATA:  BEGIN OF CNT1,
        REC(5)         TYPE P VALUE 0,           "############
        GDATA(5)       TYPE P VALUE 0,           "####-#######
        BDC(5)         TYPE P VALUE 0,           "##############
        LS2(5)         TYPE P VALUE 0,           "###########
       END   OF CNT1.
************************************************************************
*                ################(LINC##)
************************************************************************
TYPES: BEGIN OF TYP_CNT_LS1,
        ER0(5)         TYPE P,                   "#########
        ER1(5)         TYPE P,                   "#########
        ER2(5)         TYPE P,                   "#######
        ER3(5)         TYPE P,                   "###P0143###
        ER4(5)         TYPE P,                   "###P0143###
        ERR(5)         TYPE P,                   "######
        ADD(5)         TYPE P,                   "######
        MOD(5)         TYPE P,                   "######
        DLM(5)         TYPE P,                   "####(##)
        UPD(5)         TYPE P,                   "####
        NON(5)         TYPE P,                   "######
        ALL(5)         TYPE P,                   "#####
        ADD_KIN(7)     TYPE P,                   "######
        MOD_KIN(7)     TYPE P,                   "#######
        ERB(5)         TYPE P,                   "LINC##BI#####
        ERBI(5)        TYPE P,                   "BI#####
       END   OF TYP_CNT_LS1.
* #############
DATA CNT_LS1    TYPE TYP_CNT_LS1.
* #########
DATA CNT_LS1_G  TYPE TYP_CNT_LS1.
* #########
DATA CNT_LS1_P  TYPE TYP_CNT_LS1.
************************************************************************
*                ################(LINC##)
************************************************************************
TYPES: BEGIN OF TYP_CNT_LS2,
        DLM1(5)        TYPE P,                   "#####LINC######
        DLM2(5)        TYPE P,                   "########
        ZERO(5)        TYPE P,                   "#####
        NON1(5)        TYPE P,                   "##########
        NON2(5)        TYPE P,                   "##########
        NON3(5)        TYPE P,                   "########
        ERB2(5)        TYPE P,                   "LINC##BI#####
        GOUKEI(5)      TYPE P,                   "##
       END   OF TYP_CNT_LS2.
* #############
DATA CNT_LS2    TYPE TYP_CNT_LS2.
* #########
DATA CNT_LS2_G  TYPE TYP_CNT_LS2.
* #########
DATA CNT_LS2_P  TYPE TYP_CNT_LS2.
************************************************************************
*                ######
************************************************************************
DATA:  BEGIN OF FLG,
        STOP(1)        TYPE C,                   "#####
        LS1_END(1)     TYPE C,                   "###############
       END OF FLG.
************************************************************************
*                ########
************************************************************************
CONSTANTS: BEGIN OF CNS,
  DATSY_SEI    TYPE TYP_HDR-DATSH    VALUE '11',  "############
  DATSY_KIN    TYPE TYP_HDR-DATSH    VALUE '21',  "##############
                                                  "##########
  DATKN_HDR    TYPE TYP_ALL_UP-DATKN VALUE '1',   "###########
  DATKN_DAT    TYPE TYP_ALL_UP-DATKN VALUE '2',   "##########
  DATKN_TRL    TYPE TYP_ALL_UP-DATKN VALUE '8',   "############
  DATKN_END    TYPE TYP_ALL_UP-DATKN VALUE '9',   "##########
  RECKB_HDR    TYPE TYP_HDR-RECKB    VALUE '1',   "#############
  RECKB_DAT    TYPE TYP_HDR-RECKB    VALUE '2',   "############
  RECKB_TRL    TYPE TYP_HDR-RECKB    VALUE '3',   "#############
  TYPE(10)     TYPE C                VALUE 'ASC', "#######
  PATH(3)      TYPE C                VALUE 'C:\', "######
  TXT(30)      TYPE C           VALUE '######## (*.TXT)|*.TXT',
  GR8(3)       TYPE C                VALUE 'GR8',
  GR9(3)       TYPE C                VALUE 'GR9',
  NAME(1)      TYPE C                VALUE ' ',   "SEPARATOR
  SUBTY        TYPE P0143-SUBTY      VALUE '0001',"####
  TAISYOKU     TYPE P0000-STAT2      VALUE '0',   "##
  SINKI        TYPE TYP_DAT-SHKBN    VALUE '1',   "##
  LOWDATE      TYPE P0143-BEGDA VALUE '18000101', "###
  HIGHDATE     TYPE P0143-ENDDA VALUE '99991231', "###
  HIGH_VALUE   TYPE TYP_KEY-LINC                  "############
                    VALUE 'ZZZZZZZZZZZZZZZZZZZZZZZ',
  SIGN_I(1)    TYPE C VALUE 'I',                  "##########
  OPT_EQ(2)    TYPE C VALUE 'EQ',                 "##########
  OK_FNAM(10)  TYPE C VALUE 'BDC_OKCODE',         "OKCODE########
  T_CODE       TYPE TSTC-TCODE VALUE 'PA30',      "T-CODE
* KMODE_A(1)   TYPE C VALUE 'A',                  "#####
  KMODE_A(1)   TYPE C VALUE 'S',                  "#####
  CURSOR(8)    TYPE C VALUE 'P_YYYYMM',           "##########
  PC(4)        TYPE C VALUE 'P_PC',               "#####
  LOW_YEAR(4)  TYPE C VALUE '1800',               "###
  GESSYO(2)    TYPE C VALUE '01',                 "##
  FLG_Y(1)     TYPE C VALUE 'Y',                  "Yes
  FLG_N(1)     TYPE C VALUE 'N',                  "No
  CHECK_ON(1)  TYPE C VALUE 'X',                  "#########ON
  FLG_0(1)     TYPE C VALUE '0',                  "#####
  FLG_1(1)     TYPE C VALUE '1',                  "######
  FLG_2(1)     TYPE C VALUE '2',                  "######
  VAR_ON(1)    TYPE C VALUE '1',                  "INTENSIFIED ON
  VAR_OFF(1)   TYPE C VALUE '0',                  "INTENSIFIED OFF
  ENKA(3)      TYPE C VALUE 'JPY',                "#####
  COLON(1)     TYPE C VALUE ':',                  "###
  BYTE(3)      TYPE C VALUE '157',                "########
  LINC_Y(2)    TYPE C VALUE '#',                 "LINC##
  LINC_NAME(4) TYPE C VALUE 'LINC',               "###
  FORMAT_02    TYPE P0002-KNZNM     VALUE '02',   "###########02
  FORMAT_03    TYPE P0002-KNZNM     VALUE '03',   "###########03
  EXIST        TYPE TYP_PERNR-EXIST VALUE 'Y',  "##########
  NOT_EXIST    TYPE TYP_PERNR-EXIST VALUE 'N',  "###########
  BDC_ADD      TYPE TYP_MAT-BDC VALUE 1,  "BDC#######
  BDC_MOD      TYPE TYP_MAT-BDC VALUE 2,  "BDC#######
  BDC_DLM      TYPE TYP_MAT-BDC VALUE 3,  "BDC#######(LINC###)
  BDC_DLM1     TYPE TYP_MAT-BDC VALUE 4,  "BDC#######(LINC#)
  BDC_DLM2     TYPE TYP_MAT-BDC VALUE 5,  "BDC#######(0#:##)
  BDC_ZERO     TYPE TYP_MAT-BDC VALUE 6,  "BDC########
*LINC########
  CNT_ER0      TYPE TYP_MAT-CNT VALUE 10, "##############
  CNT_ER1      TYPE TYP_MAT-CNT VALUE 11, "##############
  CNT_ER2      TYPE TYP_MAT-CNT VALUE 12, "############
  CNT_ER3      TYPE TYP_MAT-CNT VALUE 13, "##########P0143#
  CNT_ER4      TYPE TYP_MAT-CNT VALUE 14, "##########P0143#
  CNT_ADD      TYPE TYP_MAT-CNT VALUE 15, "###########
  CNT_MOD      TYPE TYP_MAT-CNT VALUE 16, "###########
  CNT_DLM      TYPE TYP_MAT-CNT VALUE 17, "###########(###
  CNT_NON      TYPE TYP_MAT-CNT VALUE 18, "###########
  CNT_ER5      TYPE TYP_MAT-CNT VALUE 19, "#######LINC##BI##
*LINC########
  CNT_DLM1     TYPE TYP_MAT-CNT VALUE 21, "##########(LINC#####)
  CNT_DLM2     TYPE TYP_MAT-CNT VALUE 22, "###########(##)
  CNT_ZERO     TYPE TYP_MAT-CNT VALUE 23, "############
  CNT_NON1     TYPE TYP_MAT-CNT VALUE 24, "##########(#####)
  CNT_NON2     TYPE TYP_MAT-CNT VALUE 25, "##########(#####)
  CNT_NON3     TYPE TYP_MAT-CNT VALUE 26, "###############
  CNT_ER6      TYPE TYP_MAT-CNT VALUE 27, "#######LINC##BI##
*
  E001(8)      TYPE C VALUE '####',   "#########
  LST_C01(4)   TYPE C VALUE '##',                              "###
  LST_C02(4)   TYPE C VALUE '##',                              "###
  LST_C03(2)   TYPE C VALUE '#',                                "###
  LST_C04(2)   TYPE C VALUE '#',                                "###
  LST_H01(37)  TYPE C
               VALUE '##################(',  "LIST####
  LST_H02(2)   TYPE C VALUE '#',                        "#######
  LST_H03(5)   TYPE C VALUE '##)',                     "#######
  LST_C10(14)  TYPE C VALUE '#######',                    "###
  LST_C11(14)  TYPE C VALUE '#######',                    "###
  LST_C12(4)   TYPE C VALUE '##',                              "###
  LST_C13(18)  TYPE C VALUE '######&P0143##',                "###
  LST_C14(18)  TYPE C VALUE '######&P0143##',                "###
  LST_C15(10)  TYPE C VALUE '#####',                        "###
  LST_C16(8)   TYPE C VALUE '####',                          "###
  LST_C17(8)   TYPE C VALUE '####',                          "###
  LST_C18(8)   TYPE C VALUE '####',                          "###
  LST_C19(25)  TYPE C VALUE '#######:LINC###',         "###
  LST_C20(14)  TYPE C VALUE '#######',                    "###
  LST_C21(32)  TYPE C VALUE 'LINC########LINC####',  "###
  LST_C30(31)  TYPE C VALUE '#######0########',   "###
  LST_C31(33)  TYPE C VALUE '########&LINC######', "###
  LST_C32(28)  TYPE C VALUE '########&###0##',      "###
  LST_C33(25)  TYPE C VALUE '#######:LINC###',         "###
  LST_C34(26)  TYPE C VALUE '#####LINC###',              "###
  LST_C35(10)  TYPE C VALUE '#####',                        "###
  LST_C37(18)  TYPE C VALUE 'LINC#######',                "###
  LST_H04(5)   TYPE C VALUE 'PAGE:' ,                            "###
  LST_H05(11)  TYPE C VALUE 'PROGRAM-ID:' ,                      "###
  LST_H06(7)   TYPE C VALUE '###:' ,                          "###
  LST_H11(9)   TYPE C VALUE '####:' ,                        "###
  LST_H13(1)   TYPE C VALUE '-' ,                                "###
  LST_H15(6)   TYPE C VALUE '###' ,                           "###
  LST_H21(10)  TYPE C VALUE '#####' ,                       "###
  LST_H22(4)   TYPE C VALUE '##' ,                             "###
  LST_H23(10)  TYPE C VALUE '#####' ,                       "###
  LST_H24(10)  TYPE C VALUE '#####' ,                       "###
  LST_H25(8)   TYPE C VALUE '####' ,                         "###
  LST_H27(12)  TYPE C VALUE '######' ,                     "###
  LST_H28(16)  TYPE C VALUE '#####(LINC)' ,                 "###
  LST_H29(15)  TYPE C VALUE '####(P0143)' ,                  "###
  LST_H30(8)   TYPE C VALUE '####' ,                         "###
  LST_H31(4)   TYPE C VALUE '##' ,                             "###
  LST_H33(10)  TYPE C VALUE '#####' ,                       "###
  LST_H34(10)  TYPE C VALUE '#####' ,                       "###
  LST_H38(32)  TYPE C VALUE '###########(LINC##)',  "###
  LST_H39(32)  TYPE C VALUE '###########(LINC##)',  "###
  LST_M01(12)  TYPE C VALUE '######' ,                     "###
  R01(6)       TYPE C VALUE '###' ,                           "##
  R02(10)      TYPE C VALUE '#####' ,                       "##
  R03(8)       TYPE C VALUE '####' ,                         "##
  R10(14)      TYPE C VALUE '#######',                    "##
  R11(14)      TYPE C VALUE '#######' ,                   "##
  R12(4)       TYPE C VALUE '##' ,                             "##
  R13(15)      TYPE C VALUE '###P0143##' ,                  "##
  R14(18)      TYPE C VALUE '######&P0143##' ,               "##
  R21(8)       TYPE C VALUE '####' ,                         "##
  R22(8)       TYPE C VALUE '####' ,                         "##
  R23(16)      TYPE C VALUE '####(##)' ,                   "##
  R31(6)       TYPE C VALUE '###' ,                           "##
  R32(10)      TYPE C VALUE '#####' ,                       "##
  R33(8)       TYPE C VALUE '####' ,                         "##
  R35(10)      TYPE C VALUE '#####' ,                       "##
  R41(21)      TYPE C VALUE '####&LINC######' ,            "##
  R42(14)      TYPE C VALUE '##&###0#' ,                   "##
  R43(4)       TYPE C VALUE '##' ,                             "##
  R44(12)      TYPE C VALUE 'LINC######' ,                     "##
  R45(17)      TYPE C VALUE '####0####' ,                "##
  R46(8)       TYPE C VALUE 'BI###' ,                         "##
  T01     TYPE STRING VALUE '########' ,   "FILENAMEGET####
  P01(14)      TYPE C VALUE '#######',         "########
  P02(6)       TYPE C VALUE '###',                 "########
  P03(6)       TYPE C VALUE '###',                 "########

*****START(#002) DEL:2004/08/04 M.ONO
*  P04(16)      TYPE C VALUE '#######',        "########
*  P05(14)      TYPE C VALUE '######PC',        "########
*  P06(12)      TYPE C VALUE 'R/3####',           "########
*****END  (#002) DEL:2004/08/04 M.ONO

*****START(#002) ADD:2004/08/04 M.ONO
  P04(16)      TYPE C VALUE '########',       "########
  P05(14)      TYPE C VALUE '######PC',         "########
  P06(12)      TYPE C VALUE 'R/3####',            "########
*****END  (#002) ADD:2004/08/04 M.ONO

  P10(14)      TYPE C VALUE '#######',         "########
  P11(12)      TYPE C VALUE '######',           "########
  P12(10)      TYPE C VALUE '#####',             "########
  P13(8)       TYPE C VALUE '####',               "########
  P14(10)      TYPE C VALUE '#####',             "########
  P15(14)      TYPE C VALUE '#######',         "########
  P16(20)      TYPE C VALUE '##########',   "########
  P17(12)      TYPE C VALUE '######',           "########
  P18(10)      TYPE C VALUE '#####',             "########
  P19(12)      TYPE C VALUE '######',           "########
  MCLASS_PY(10) TYPE C VALUE 'ZHRBPJP_PY',            "########
  MCLASS(7)    TYPE C VALUE 'ZHRBPJP',                "########
  STYPE(1)     TYPE C VALUE 'S',                      "########
  ETYPE(1)     TYPE C VALUE 'E',                      "########
  NUMERIC(4)   TYPE C VALUE 'NUMC',                   "NUMERIC CHECK#
       END OF CNS.

***** START(#101) ADD: 2005/10/01 K.Ikutaya
DATA: GV_CDPAGE         TYPE CPCODEPAGE,             " ######
      GV_ZZFLGUC        TYPE ZHRBPJPT_CDPAGE-ZZFLGUC," UC##
      GV_ZZFLGSV        TYPE ZHRBPJPT_CDPAGE-ZZFLGSV," #######
      GV_ICPCOMMENT     TYPE ZHRBPJPT_CDPAGE-CPCOMMENT." ######
CONSTANTS:GC_X          TYPE C VALUE 'X',            " ###ON
          GC_FLG_Y(1)   TYPE C VALUE 'Y'.            " Yes
* ##########
CONSTANTS:GC_STARTPOS   TYPE I VALUE 36,               " ## ####
          GC_MAXLEN     TYPE I VALUE 100.              " ## #####
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

************************************************************************
*                ######
************************************************************************
*            ########LINC############
SELECTION-SCREEN BEGIN OF BLOCK B_PARA WITH FRAME TITLE WK_001.
* ####                 ##              "##
PARAMETERS: P_YYYYMM(6) TYPE N OBLIGATORY
            DEFAULT SY-DATUM+0(6).
* ########### OR ####
*            ##############
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)  WK_P01.           "#######
SELECTION-SCREEN POSITION 33.
PARAMETER P_BAITAI RADIOBUTTON GROUP RA1 DEFAULT 'X'.
SELECTION-SCREEN COMMENT 36(8) WK_P02            "###
                 FOR FIELD P_BAITAI.
SELECTION-SCREEN POSITION 51.
PARAMETER P_DENSOU RADIOBUTTON GROUP RA1.
SELECTION-SCREEN COMMENT 54(8) WK_P03            "###
                 FOR FIELD P_DENSOU.
SELECTION-SCREEN END   OF LINE.
*            ##############

*****START(#002) DEL:2004/08/04 M.ONO
** #########PC OR UNIX#
**            ##############
*SELECTION-SCREEN BEGIN OF LINE.
*SELECTION-SCREEN COMMENT (29)  WK_P04.           "########
*SELECTION-SCREEN POSITION 33.
*PARAMETER P_PC   RADIOBUTTON GROUP RA2 DEFAULT 'X'.
*SELECTION-SCREEN COMMENT 36(14) WK_P05            "PC
*                 FOR FIELD P_PC.
*SELECTION-SCREEN POSITION 51.
*PARAMETER P_UNIX RADIOBUTTON GROUP RA2.
*SELECTION-SCREEN COMMENT 54(12) WK_P06            "UNIX
*                 FOR FIELD P_UNIX.
*SELECTION-SCREEN END   OF LINE.
**            ##############
*****END  (#002) DEL:2004/08/04 M.ONO

*****START(#002) ADD:2004/08/04 M.ONO
* #########PC OR R/3#####
*            ##############
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)  WK_P04.           "########
SELECTION-SCREEN POSITION 33.
PARAMETER P_PC   RADIOBUTTON GROUP RA2 DEFAULT 'X'.
SELECTION-SCREEN COMMENT 36(14) WK_P05            "PC
                 FOR FIELD P_PC.
SELECTION-SCREEN POSITION 51.
PARAMETER P_SERV RADIOBUTTON GROUP RA2.
SELECTION-SCREEN COMMENT 54(12) WK_P06            "####
                 FOR FIELD P_SERV.
SELECTION-SCREEN END   OF LINE.
*            ##############
*****END  (#002) ADD:2004/08/04 M.ONO

* #######
PARAMETERS: P_FILE TYPE RLGRAP-FILENAME OBLIGATORY.

***** START(#101) ADD: 2005/10/01 K.Ikutaya
* #####
PARAMETERS: P_ICDPG TYPE CPCODEPAGE OBLIGATORY
                    MATCHCODE OBJECT ZHRBPJPH_CDPAGE.
SELECTION-SCREEN COMMENT 40(40) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

* #########
*            ##############
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29)   WK_P10.        "#######
SELECTION-SCREEN POSITION 33.
PARAMETER P_NOMAL RADIOBUTTON GROUP RA3 DEFAULT 'X'.
SELECTION-SCREEN COMMENT 36(12) WK_P11         "######
                 FOR FIELD P_NOMAL.
SELECTION-SCREEN POSITION 51.
PARAMETER P_ERROR RADIOBUTTON GROUP RA3.
SELECTION-SCREEN COMMENT 54(10) WK_P12         "#####
                 FOR FIELD P_ERROR.
SELECTION-SCREEN POSITION 67.
PARAMETER P_ALL   RADIOBUTTON GROUP RA3.
SELECTION-SCREEN COMMENT 70(8)  WK_P13         "####
                 FOR FIELD P_ALL.
SELECTION-SCREEN END   OF LINE.
*            ##############
* #####
*            ##############
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(20) WK_P14.         "#####
SELECTION-SCREEN POSITION 33.
PARAMETER C_TEST AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END   OF LINE.
*            ##############
SELECTION-SCREEN END OF BLOCK B_PARA.
*            ########LINC############
*            ##############
SELECTION-SCREEN BEGIN OF BLOCK B_PARA1 WITH FRAME TITLE WK_P19.
SELECTION-SCREEN BEGIN OF LINE.
* #######
PARAMETERS: P_BI RADIOBUTTON GROUP RA4.
SELECTION-SCREEN COMMENT 4(14) WK_P15          "#######
                 FOR FIELD P_BI.
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) WK_P17.        "######
SELECTION-SCREEN POSITION 23.
* #######
PARAMETERS: P_SNAME  TYPE APQI-GROUPID DEFAULT SY-REPID+8(8).
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
* ##########
PARAMETERS: P_CALL RADIOBUTTON GROUP RA4.
SELECTION-SCREEN COMMENT 4(20) WK_P16          "##########
                 FOR FIELD P_CALL.
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) WK_P18.        "#####
SELECTION-SCREEN POSITION 23.
* #####
PARAMETERS: P_MODE LIKE BDC_STRUC-BDCMODE VALUE CHECK DEFAULT 'N' .
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA1.
*            ##############
*
* P0143###########################
* ##### SELECT-OPTIONS ####
SELECT-OPTIONS: S_INSCC FOR PA0143-INSCC NO-DISPLAY. "#######
************************************************************************
*           #######
************************************************************************
*             <<< INITIALIZATION >>>
INITIALIZATION.
  PERFORM INITIAL_SET.                         "<#####>
*             <<< AT SELECTION-SCREEN ON VALUE-REQUEST >>>
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FILE.
  PERFORM GET_DYNPRO.                          "######
*             <<< AT SELECTION-SCREEN >>>
AT SELECTION-SCREEN.
  PERFORM CHK_PARA.                            "<############>
***** START(#101) ADD: 2005/10/01 K.Ikutaya
*             <<< AT SELECTION-SCREEN OUTPUT >>>
AT SELECTION-SCREEN OUTPUT.
  PERFORM OUT_PARA.                            "<##########>
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
*             <<< START-OF-SELECTION >>>
START-OF-SELECTION.
  PERFORM UP_LOAD.                             "<UPLOAD##>
  PERFORM DATA_CHECK.                          "<###########>
  PERFORM STOP_CHECK.                          "<######>
  PERFORM READ_P0143.                          "<P0143####>
  PERFORM MATCHING_RTN.                        "<#######>
  PERFORM BATCH_INPUT.                         "<##########>
*             <<< END-OF-SELECTION >>>
END-OF-SELECTION.
  IF FLG-STOP = CNS-FLG_N.            "################
    PERFORM WRITE_LISTING_1.                   "<###########>
  ENDIF.
*             <<< TOP-OF-PAGE >>>
TOP-OF-PAGE.
  PERFORM WRITE_HEADER_1.                      "<##############>
************************************************************************
*  ######
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  GET_DYNPRO
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM GET_DYNPRO.
*  DATA:    $_TAB_DYNPFIELDS TYPE STANDARD TABLE OF DYNPREAD.
*  DATA:    LWK_DYNPFIELDS TYPE DYNPREAD.
*  CLEAR:   LWK_DYNPFIELDS, $_TAB_DYNPFIELDS.
*  REFRESH: $_TAB_DYNPFIELDS.
*
*  LWK_DYNPFIELDS-FIELDNAME = CNS-PC.
*  APPEND LWK_DYNPFIELDS TO $_TAB_DYNPFIELDS.
*
*  CALL FUNCTION 'DYNP_VALUES_READ'
*    EXPORTING
*      DYNAME               = SY-REPID
*      DYNUMB               = SY-DYNNR
*    TABLES
*      DYNPFIELDS           = $_TAB_DYNPFIELDS
*    EXCEPTIONS
*      INVALID_ABAPWORKAREA = 1
*      INVALID_DYNPROFIELD  = 2
*      INVALID_DYNPRONAME   = 3
*      INVALID_DYNPRONUMMER = 4
*      INVALID_REQUEST      = 5
*      NO_FIELDDESCRIPTION  = 6
*      INVALID_PARAMETER    = 7
*      UNDEFIND_ERROR       = 8
*      DOUBLE_CONVERSION    = 9
*      STEPL_NOT_FOUND      = 10
*      OTHERS               = 11.
**PC##
*  IF SY-SUBRC = 0.
*    LOOP AT $_TAB_DYNPFIELDS INTO LWK_DYNPFIELDS
*      WHERE FIELDVALUE = CNS-CHECK_ON.
  PERFORM GET_FILENAME.                   "<#########>
*    ENDLOOP.
**UNIX##
*  ELSEIF SY-SUBRC = 4.
*  ENDIF.
ENDFORM.                    " GET_DYNPRO
*&---------------------------------------------------------------------*
*&  Form  GET_FILENAME  :  #########
*&        #########F4########'CL_GUI_FRONTEND_SERVICES'
*&        ####'FILE_OPEN_DIALOG'#####
*&---------------------------------------------------------------------*
FORM GET_FILENAME.
  DATA: LWK_FILE TYPE FILETABLE,      "file selector##########
        LWK_FILTER TYPE STRING,       "Text Files (*.TXT)|*.TXT
        LWK_RC TYPE SY-SUBRC.         "#######

* #######
  LWK_FILTER = CNS-TXT.
* #####ID#C:\####
  SET PARAMETER ID CNS-GR8 FIELD CNS-PATH.
  SET PARAMETER ID CNS-GR9 FIELD CNS-PATH.
*###'CL_GUI_FRONTEND_SERVICES' ####'FILE_OPEN_DIALOG'
  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = CNS-T01          "#########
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
  ELSE.
    READ TABLE LWK_FILE INDEX 1 INTO P_FILE.     "#######
  ENDIF.
* #####ID#########
  SET PARAMETER ID CNS-GR8 FIELD SPACE.
  SET PARAMETER ID CNS-GR9 FIELD SPACE.
ENDFORM.                                         "GET_FILENAME
*&---------------------------------------------------------------------*
*&  Form  CHK_PARA  :  ###########
*&        ##############################
*&---------------------------------------------------------------------*
FORM CHK_PARA.
* #########
  PERFORM GD_CHECK_YYYYMM USING P_YYYYMM.        "###########

  WK_DATE-BEGDA+0(6)  =  P_YYYYMM.               "#
  WK_DATE-BEGDA+6(2)  =  CNS-GESSYO.             "######
  WK_DATE-ENDDA       =  WK_DATE-BEGDA + 31.
  WK_DATE-ENDDA+6(2)  =  CNS-GESSYO.
  WK_DATE-ENDDA       =  WK_DATE-ENDDA - 1.      "##
  WK_DATE-ZENMATU     =  WK_DATE-BEGDA - 1.      "####

* #################
  IF P_BI = CNS-CHECK_ON.                        "#########
    IF P_SNAME IS INITIAL.
      MESSAGE E610(ZHRBPJP) WITH WK_P17.
      "###############
    ENDIF.
  ELSE.                                          "CALL TRANSACTION##
    IF P_MODE IS INITIAL.
      MESSAGE E610(ZHRBPJP) WITH WK_P18.
      "##############
    ENDIF.
  ENDIF.

***** START(#101) ADD: 2005/10/01 K.Ikutaya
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
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

ENDFORM.                                         "CHK_PARA
***** START(#101) ADD: 2005/10/01 K.Ikutaya
*&---------------------------------------------------------------------*
*&  Form  OUT_PARA  :  #########
*&        ############
*&---------------------------------------------------------------------*
FORM OUT_PARA.
* ################
  IF P_ICDPG IS NOT INITIAL.
    SELECT SINGLE CPCOMMENT FROM ZHRBPJPT_CDPAGE
                  INTO (GV_ICPCOMMENT)
                  WHERE CPCODEPAGE = P_ICDPG.
    P_ICPTXT = GV_ICPCOMMENT.
  ENDIF.

ENDFORM.                                         "OUT_PARA
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
*&---------------------------------------------------------------------*
*&  Form  UP_LOAD  :  ####### UPLOAD ##
*&        ####################UPLOAD###
*&---------------------------------------------------------------------*
*****START(#002) DEL:2004/08/04 M.ONO
*FORM UP_LOAD.
*  FLG-STOP = CNS-FLG_N.                          "######'N'
**  IF P_PC = CNS-CHECK_ON.                       "PC########
*    PERFORM UP_LOAD_PC.                          "<PC#####UPLOAD>
**  ELSEIF P_UNIX = CNS-CHECK_ON.                 "UNIX########
**    PERFORM UP_LOAD_UNIX.
*"<UNIX#####UPLOAD>
**  ENDIF.
*ENDFORM.                                         "UP_LOAD
*****END  (#002) DEL:2004/08/04 M.ONO

*****START(#002) ADD:2004/08/04 M.ONO
FORM UP_LOAD.
  FLG-STOP = CNS-FLG_N.                          "######'N'
  IF P_PC = CNS-CHECK_ON.                        "PC########
    PERFORM UP_LOAD_PC.                          "<PC#####UPLOAD>
  ELSEIF P_SERV = CNS-CHECK_ON.                  "R/3########
    PERFORM UP_LOAD_SERV.                        "<R/3#####UPLOAD>
  ENDIF.
ENDFORM.                                         "UP_LOAD
*****END  (#002) ADD:2004/08/04 M.ONO
*&---------------------------------------------------------------------*
*&  Form  UP_LOAD_PC  :  #######UPLOAD
*&        #######UPLOAD##################
*&---------------------------------------------------------------------*
FORM UP_LOAD_PC.
  DATA: LWK_FILE TYPE STRING.
***** START(#101) ADD: 2005/10/01 K.Ikutaya
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
  LWK_FILE = P_FILE.
***** START(#101) ADD: 2005/10/01 K.Ikutaya
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LWK_FILE         "#####
      FILETYPE                = CNS-TYPE         "#######
      HAS_FIELD_SEPARATOR     = CNS-NAME         "SEPARATOR
***** START(#101) ADD: 2005/10/01 K.Ikutaya
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM               = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
    TABLES
      DATA_TAB                = TAB_ALL_UP       "######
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

  IF SY-SUBRC <> 0.                              "#######
    FLG-STOP = CNS-FLG_Y.                        "#######
    PERFORM GET_MSG USING CNS-MCLASS             "ZHRBPJP
                          '600'                  "#######
                          '' '' '' ''
                    CHANGING WK_MSG_CALL.        "#####
    WRITE /1 WK_MSG_CALL.
*##################
    STOP.                                        "####
  ENDIF.
ENDFORM.                                         "UP_LOAD_PC
*&---------------------------------------------------------------------*
*&  Form  UP_LOAD_SERV  :  R/3#########UPLOAD
*&      R/3##############################
*&---------------------------------------------------------------------*
*****START(#002) DEL:2004/08/04 M.ONO
*FORM UP_LOAD_UNIX.
**UNIX############
*  OPEN DATASET P_FILE IN LEGACY TEXT MODE FOR INPUT. "########
*  IF SY-SUBRC <> 0.                       "##############
*    FLG-STOP = CNS-FLG_Y.
*    PERFORM GET_MSG USING CNS-MCLASS            "ZHRBPJP
*                          '604'                 "#######
*                          '' '' '' ''
*                    CHANGING WK_MSG_CALL.       "#####
*    WRITE /1 WK_MSG_CALL.
**UNIX#####OPEN########
*    STOP.                                     "####
*  ENDIF.
**##########
*  DO.
*    READ DATASET P_FILE INTO STR_ALL_UP.      "####
*    IF  SY-SUBRC = 0.                         "#######
*      APPEND STR_ALL_UP TO TAB_ALL_UP.        "#########
*    ELSE.                                     "#########
*      IF  SY-SUBRC = 4.                       "#### AT END
*        CLOSE DATASET P_FILE.                 "##########
*        EXIT.
*      ELSE.                                   "AT END#####
*        FLG-STOP = CNS-FLG_Y.                 "#######
*        PERFORM GET_MSG USING CNS-MCLASS        "ZHRBPJP
*                              '600'             "#######
*                              '' '' '' ''
*                        CHANGING WK_MSG_CALL.   "#####
*        WRITE /1 WK_MSG_CALL.
**##################
*        STOP.                                 "####
*      ENDIF.
*    ENDIF.
*  ENDDO.
**
*ENDFORM.                                      "UP_LOAD_UNIX
*****END  (#002) DEL:2004/08/04 M.ONO

*****START(#002) ADD:2004/08/04 M.ONO
FORM UP_LOAD_SERV.
*R/3################
***** START(#101) ADD: 2005/10/01 K.Ikutaya
  CATCH SYSTEM-EXCEPTIONS CONVT_CODEPAGE      = 1
                          CONVT_CODEPAGE_INIT = 2
                          OTHERS              = 3.

    IF GV_ZZFLGUC = GC_X. "##########ON
     OPEN DATASET P_FILE IN TEXT MODE ENCODING UTF-8 FOR INPUT.
    ELSE.
      OPEN DATASET P_FILE IN LEGACY TEXT MODE CODE PAGE P_ICDPG
      FOR INPUT.
    ENDIF.
    "########
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
***** START(#101) DEL: 2005/10/01 K.Ikutaya
* OPEN DATASET P_FILE IN LEGACY TEXT MODE FOR INPUT. "########
***** E N D(#101) DEL: 2005/10/01 K.Ikutaya
    IF SY-SUBRC <> 0.                     "##############
      FLG-STOP = CNS-FLG_Y.
      PERFORM GET_MSG USING CNS-MCLASS            "ZHRBPJP
                            '604'                 "#######
                            '' '' '' ''
                      CHANGING WK_MSG_CALL.       "#####
      WRITE /1 WK_MSG_CALL.
*  # #####OPEN########
      STOP.                                     "####
    ENDIF.
*##########
    DO.
      READ DATASET P_FILE INTO STR_ALL_UP.      "####
      IF  SY-SUBRC = 0.                         "#######
        APPEND STR_ALL_UP TO TAB_ALL_UP.        "#########
      ELSE.                                     "#########
        IF  SY-SUBRC = 4.                       "#### AT END
          CLOSE DATASET P_FILE.                 "##########
          EXIT.
        ELSE.                                   "AT END#####
          FLG-STOP = CNS-FLG_Y.                 "#######
          PERFORM GET_MSG USING CNS-MCLASS        "ZHRBPJP
                                '600'             "#######
                                '' '' '' ''
                          CHANGING WK_MSG_CALL.   "#####
          WRITE /1 WK_MSG_CALL.
*  ### ##################
          STOP.                                 "####
        ENDIF.
      ENDIF.
    ENDDO.
***** START(#101) ADD: 2005/10/01 K.Ikutaya
  ENDCATCH.
  IF SY-SUBRC <> 0.
            FLG-STOP = CNS-FLG_Y.                 "#######
      PERFORM GET_MSG USING CNS-MCLASS        "ZHRBPJP
                            '634'             "#######
                            '' '' '' ''
                      CHANGING WK_MSG_CALL.   "#####
      WRITE /1 WK_MSG_CALL.
*# #######################
      STOP.                                 "####
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
*
ENDFORM.                                      "UP_LOAD_SERV
*****END  (#002) ADD:2004/08/04 M.ONO
*&---------------------------------------------------------------------*
*&  Form  DATA_CHECK  :  ###########
*&        ##############################
*&---------------------------------------------------------------------*
FORM DATA_CHECK.
  IF P_DENSOU = CNS-CHECK_ON.
    PERFORM DENSOU_DATA_CHECK.                "<##########>
  ELSEIF P_BAITAI = CNS-CHECK_ON.
    PERFORM BAITAI_DATA_CHECK.                "<##########>
  ENDIF.
ENDFORM.                                      "DATA_CHECK
*&---------------------------------------------------------------------*
*&  Form  DENSOU_DATA_CHECK  :  ##########
*&        ######################
*&---------------------------------------------------------------------*
FORM DENSOU_DATA_CHECK.
  LOOP AT TAB_ALL_UP INTO STR_ALL_UP.
    CNT1-REC = CNT1-REC + 1.                     "##########
*  #################
    CASE STR_ALL_UP-DATKN.
      WHEN  CNS-DATKN_HDR                                   "1:####
        OR  CNS-DATKN_DAT                                   "2:###
        OR  CNS-DATKN_TRL                        "8:#####
        OR  CNS-DATKN_END.                                  "9:###
      WHEN  OTHERS.                              "###
        FLG-STOP = CNS-FLG_Y.                    "#######
        PERFORM GET_MSG USING CNS-MCLASS_PY         "ZHRBPJP
                              '603'                 "#######
                              '' '' '' ''
                        CHANGING WK_MSG_CALL.       "#####
        WRITE /1 WK_MSG_CALL.
*  #######################
        STOP.                                    "####
    ENDCASE.
*  ####################
    IF STR_ALL_UP-DATKN = CNS-DATKN_HDR.         "1:#######
      WK_D_HDR = STR_ALL_UP-DAT.                 "###########
      CASE  WK_D_HDR-DATSY.                      "#####
        WHEN  CNS-DATSY_SEI                      "11:#####
          OR  CNS-DATSY_KIN.                     "21:#########
          "   #####
        WHEN  OTHERS.
          FLG-STOP = CNS-FLG_Y.                  "#######
          PERFORM GET_MSG USING CNS-MCLASS_PY       "ZHRBPJP_PY
                                '609'               "#######
                                '' '' '' ''
                          CHANGING WK_MSG_CALL.     "#####
          WRITE /1 WK_MSG_CALL.
*  #######################
          STOP.                                  "####
      ENDCASE.
    ENDIF.
*  ############################
    IF STR_ALL_UP-DATKN = CNS-DATKN_DAT.         "########
      WK_DAT = STR_ALL_UP-DAT.                   "##########
      PERFORM GYOMU_CHECK.                       "<############>
    ENDIF.
  ENDLOOP.
ENDFORM.                                         "DENSOU_DATA_CHECK
*&---------------------------------------------------------------------*
*&  Form  BAITAI_DATA_CHECK  :  ##########
*&        ######################
*&---------------------------------------------------------------------*
FORM BAITAI_DATA_CHECK.
  LOOP AT TAB_ALL_UP INTO STR_ALL_UP.
    CNT1-REC = CNT1-REC + 1.                     "##########
    WK_DAT = STR_ALL_UP.                         "##########
    PERFORM GYOMU_CHECK.                         "<############>
  ENDLOOP.
ENDFORM.                                         "BAITAI_DATA_CHECK
*&---------------------------------------------------------------------*
*&  Form  GYOMU_CHECK  :  ###########
*&        ###################
*&---------------------------------------------------------------------*
FORM GYOMU_CHECK.
  CASE WK_DAT-RECKB.                           "#########
* ###########
    WHEN  CNS-RECKB_HDR.                                    "1:####
* #####################
      WK_HDR = WK_DAT.                           "###########
      CASE  WK_HDR-DATSH.                        "#####
        WHEN  CNS-DATSY_SEI                      "11:#####
          OR  CNS-DATSY_KIN.                     "21:#########
          "   #####
        WHEN  OTHERS.
          FLG-STOP  =  CNS-FLG_Y.                "#######
          PERFORM GET_MSG USING CNS-MCLASS_PY           "ZHRBPJP_PY
                                '609'                   "#######
                                '' '' '' ''
                          CHANGING WK_MSG_CALL.         "#####
          WRITE /1 WK_MSG_CALL.
*  #######################
          STOP.                                  "####
      ENDCASE.
      PERFORM  HEADER_CHECK.                     "<############>
* ##########
    WHEN  CNS-RECKB_DAT.                                    "2:###
*########
      PERFORM NUMERIC_CHECK USING WK_DAT-INSMP.
      CNT1-GDATA = CNT1-GDATA + 1.
      MOVE-CORRESPONDING WK_DAT TO STR_LINC.     "LINC#######
      STR_LINC-PERNR = WK_DAT-PERNR+2(8).        "#####
      APPEND STR_LINC TO TAB_LINC.               "LINC#########
* ###########
    WHEN  CNS-RECKB_TRL.                                    "3:####
      WK_TRL = WK_DAT.                           "#############
* ########
      PERFORM NUMERIC_CHECK USING WK_TRL-SEKKN.
* #########
      IF  WK_TRL-SEKKN  =  CNT1-GDATA.           "##-###=########
        CLEAR CNT1-GDATA.                        "#########
      ELSE.
        FLG-STOP = CNS-FLG_Y.                    "#######
        PERFORM GET_MSG USING CNS-MCLASS_PY         "ZHRBPJP_PY
                             '607'                   "#######
                             '' '' '' ''
                       CHANGING WK_MSG_CALL.         "#####
        WRITE /1 WK_MSG_CALL.
* ####################
        STOP.                                    "####
      ENDIF.
* ###
    WHEN  OTHERS.                              "OTHERS
      FLG-STOP = CNS-FLG_Y.                      "#######
      PERFORM GET_MSG USING CNS-MCLASS_PY           "ZHRBPJP_PY
                            '603'                   "#######
                            '' '' '' ''
                      CHANGING WK_MSG_CALL.         "#####
      WRITE /1 WK_MSG_CALL.
* ########################
      STOP.                                      "####
  ENDCASE.
ENDFORM.                                         "GYOMU_CHECK
*&---------------------------------------------------------------------*
*&  Form  HEADER_CHECK  :  ###########
*&        ##############################
*&---------------------------------------------------------------------*
FORM HEADER_CHECK.
  DATA: LWK_MSG1(255) TYPE C,                    "########
        LWK_MSG2(255) TYPE C.                    "########2
* ########
  PERFORM NUMERIC_CHECK USING WK_HDR-ANNKG.
* ##########
  IF  WK_HDR-ANNKG <> P_YYYYMM+2(4).             "###########
    FLG-STOP  =  CNS-FLG_Y.                      "#######
    PERFORM GET_MSG USING CNS-MCLASS_PY             "ZHRBPJP_PY
                          '611'                     "#######
                          '' '' '' ''
                    CHANGING WK_MSG_CALL.           "#####
    WRITE /1 WK_MSG_CALL.
* ######################
    STOP.
  ENDIF.
* ###########
  PERFORM READ_T5J22                             "<#########>
          USING WK_HDR-INSCC.                    "#######
  IF  SY-SUBRC <> 0.                             "########
    FLG-STOP  =  CNS-FLG_Y.                      "#######
    PERFORM GET_MSG USING CNS-MCLASS_PY             "ZHRBPJP_PY
                          '605'                     "#######
                          '' '' '' ''
                    CHANGING WK_MSG_CALL.           "#####
    LWK_MSG1 = WK_MSG_CALL.
* HR #######JP(T5J22)##################
    PERFORM GET_MSG USING CNS-MCLASS_PY             "ZHRBPJP_PY
                          '606'                     "#######
                          WK_HDR-INSCC '' '' ''
                    CHANGING WK_MSG_CALL.           "#####
    LWK_MSG2 = WK_MSG_CALL.
* #######= &
    CLEAR WK_MSG_CALL.
    CONCATENATE LWK_MSG1 LWK_MSG2 INTO WK_MSG_CALL.
    WRITE:/1 WK_MSG_CALL.
    STOP.                                        "####
  ELSE.                                          "#####
    S_INSCC-LOW    = WK_HDR-INSCC.               "#######
    S_INSCC-SIGN   = CNS-SIGN_I.                 "####
    S_INSCC-OPTION = CNS-OPT_EQ.                 "####
    APPEND S_INSCC.                              "SELECT-OPTIONS ###
  ENDIF.
ENDFORM.                                         "HEADER_CHECK
*&---------------------------------------------------------------------*
*&  Form  STOP_CHECK : ######
*&        ###############################
*&---------------------------------------------------------------------*
FORM STOP_CHECK.
  IF CNT1-REC = 0.                               "######
    FLG-STOP = CNS-FLG_Y.                        "#######
    PERFORM GET_MSG USING CNS-MCLASS                "ZHRBPJP
                          '605'                     "#######
                          '' '' '' ''
                    CHANGING WK_MSG_CALL.           "#####
    WRITE /1 WK_MSG_CALL.
* ######0###
    STOP.                                        "####
  ENDIF.
ENDFORM.                                         "STOP_CHECK
*&---------------------------------------------------------------------*
*&  Form  READ_P0143  :  P0143###/#########
*&        ##########P0143##################
*&---------------------------------------------------------------------*
FORM READ_P0143.
  CLEAR TAB_P0143.
  SELECT PERNR INSCC INSNR OBJPS ENDDA BEGDA INSMP INSBP
         FROM  PA0143                       "< ##/###### > ##
         INTO  TABLE TAB_P0143
         WHERE SUBTY =  CNS-SUBTY           "#######0001(#######)
           AND BEGDA =< WK_DATE-ENDDA       "#####
           AND ENDDA => WK_DATE-BEGDA       "#####
           AND INSCC IN S_INSCC.            "#######
  IF SY-SUBRC = 0.
  ELSE.
  ENDIF.
ENDFORM.                                                    "READ_P0143
*&---------------------------------------------------------------------*
*&  Form  MATCHING_RTN  :  #######
*&        LINC####P0143####################
*&        ##########
*&---------------------------------------------------------------------*
FORM MATCHING_RTN.
*** ####LINC####
  SORT  TAB_LINC  BY PERNR                         "#####
                     INSCC                         "#######
                     INSNR.                        "######
*** ####P0143#####
  SORT  TAB_P0143 BY PERNR                         "#####
                     INSCC                         "#######
                     INSNR                         "######
                     ENDDA  DESCENDING.            "#########
*
  CLEAR: WK_TABIX-LINC,                            "LINC######## ###
         WK_TABIX-P0143.                           "P0143######## ###
* LINC####P0143######
  PERFORM GET_LINC.                                "<LINC#######>
  PERFORM GET_P0143.                               "<P0143#######>
* #####
  DO.
    IF  WK_KEY-LINC  = CNS-HIGH_VALUE              "LINC#####END##
    AND WK_KEY-P0143 = CNS-HIGH_VALUE.             "P0143#####END##
      EXIT.                                        "#######
    ENDIF.
    IF     WK_KEY-LINC < WK_KEY-P0143.             "LINC########
      PERFORM GET_KIHON_IT                         "<#####I/T##>
              USING STR_LINC-PERNR.                "#####
      PERFORM ONLY_LINC_RTN.                       "<LINC#########>
      PERFORM GET_LINC.                            "<LINC#######>
    ELSEIF WK_KEY-LINC = WK_KEY-P0143.             "#######
      PERFORM GET_KIHON_IT                         "<#####I/T##>
              USING STR_LINC-PERNR.                "#####
      PERFORM MATCH_RTN.                           "<#####>
      PERFORM GET_LINC.                            "<LINC#######>
      PERFORM GET_P0143.                           "<P0143#######>
    ELSE.                                          "P0143#####
      PERFORM GET_KIHON_IT                         "<#####I/T##>
              USING STR_P0143-PERNR.               "#####
      PERFORM ONLY_P0143_RTN.                      "<P0143#####>
      PERFORM GET_P0143.                           "<P0143#######>
    ENDIF.
  ENDDO.
ENDFORM.                                           "MATCHING_RTN
*&---------------------------------------------------------------------*
*&  Form  GET_LINC  :  LINC######
*&        LINC#############################
*&---------------------------------------------------------------------*
FORM GET_LINC.
  WK_TABIX-LINC = WK_TABIX-LINC + 1.             "LINC##########
* ###LINC#######
  READ TABLE TAB_LINC INTO STR_LINC INDEX WK_TABIX-LINC.
  "###LINC########
  IF SY-SUBRC <> 0.                              "########
    WK_KEY-LINC = CNS-HIGH_VALUE.                "##########
  ELSE.
    WK_KEY-LINC+0(8)   = STR_LINC-PERNR.         "#####
    WK_KEY-LINC+8(2)   = STR_LINC-INSCC.         "#######
    WK_KEY-LINC+10(13) = STR_LINC-INSNR.         "######
  ENDIF.
ENDFORM.                                                    "GET_LINC
*&---------------------------------------------------------------------*
*&  Form  GET_P0143  :  P0143######
*&        P0143###########################
*&        ###
*&---------------------------------------------------------------------*
FORM GET_P0143.
  DATA: LWK_KEY_P0143 TYPE TYP_KEY-P0143.        "#######

  LWK_KEY_P0143 = WK_KEY-P0143.                  "#######
  DO.
    WK_TABIX-P0143 = WK_TABIX-P0143 + 1.         "P0143##########
    READ TABLE TAB_P0143 INTO STR_P0143          "###P0143####
         INDEX WK_TABIX-P0143.
    IF SY-SUBRC <> 0.                            "########
      WK_KEY-P0143 = CNS-HIGH_VALUE.             "##########
    ELSE.
      WK_KEY-P0143+0(8)   = STR_P0143-PERNR.     "#####
      WK_KEY-P0143+8(2)   = STR_P0143-INSCC.     "#######
      WK_KEY-P0143+10(13) = STR_P0143-INSNR.     "######
    ENDIF.
    IF WK_KEY-P0143 <> LWK_KEY_P0143.            "##########
      EXIT.
    ENDIF.
  ENDDO.
ENDFORM.                                                    "GET_P0143
*&---------------------------------------------------------------------*
*&  Form  GET_KIHON_IT : #####I/T##
*&        #######P0000,P0001,P0002#############
*&        #####
*&---------------------------------------------------------------------*
*&        -->  $_IN_PERNR  #####
*&---------------------------------------------------------------------*
FORM GET_KIHON_IT
     USING VALUE($_IN_PERNR) TYPE TYP_PERNR-PERNR. "#####

  CHECK $_IN_PERNR <> WK_PERNR-PERNR.            "#############
  CLEAR WK_PERNR.                                "########### ###
  WK_PERNR-PERNR = $_IN_PERNR.                   "#######
* ############
  CLEAR P0000.
  REFRESH P0000.
  RP-READ-INFOTYPE $_IN_PERNR                    "#######READ
                   0000                          "IT0000(#######)
                   P0000                         "####P0000
                   CNS-LOWDATE                   "#####
                   WK_DATE-ENDDA.                "#######
  IF SY-SUBRC = 0.                               "#######
    WK_PERNR-EXIST = CNS-EXIST.                  "##########
  ELSE.                                          "##########
    WK_PERNR-EXIST = CNS-NOT_EXIST.              "###########
    EXIT.                                        "
  ENDIF.
* #########
  WK_PERNR-RETDT = CNS-HIGHDATE.                 "#########
  SORT P0000 BY BEGDA.                           "#######SORT
  LOOP AT P0000 INTO STR_P0000.                  "#######
    IF SY-TABIX = 1.                             "#####
      WK_PERNR-ENTDT = STR_P0000-BEGDA.          "#####
    ENDIF.
    IF STR_P0000-STAT2 = CNS-TAISYOKU.           "#####2########
      WK_PERNR-RETDT = STR_P0000-BEGDA - 1.      "#####
    ENDIF.
  ENDLOOP.
* #########
  IF WK_PERNR-ENTDT > WK_DATE-BEGDA.             "##########
    WK_PERNR-BEGDA = WK_PERNR-ENTDT.             "#######
  ELSE.                                          "##########
    WK_PERNR-BEGDA = WK_DATE-BEGDA.              "##########
  ENDIF.
  IF WK_PERNR-RETDT < WK_DATE-ENDDA.             "##########
    WK_PERNR-ENDDA = WK_PERNR-RETDT.             "#######
  ELSE.                                          "##########
    WK_PERNR-ENDDA = CNS-HIGHDATE.               "####'99991231'
  ENDIF.
* ####
  PERFORM GET_NAME.                              "<####>
ENDFORM.                                         "GET_KIHON_IT
*&---------------------------------------------------------------------*
*&  Form  GET_NAME  :  ####
*&        P0001#P0002###########'RP_EDIT_NAME'####
*&        #####
*&---------------------------------------------------------------------*
FORM GET_NAME.
  DATA: LWK_ENDDA   TYPE SY-DATUM,               "#######
        LWK_FORMAT  TYPE P0002-KNZNM,            "############
        LWK_RETCODE TYPE SY-SUBRC.               "#######

  IF WK_PERNR-RETDT < WK_DATE-ENDDA.             "#########
    LWK_ENDDA = WK_PERNR-RETDT.                  "#########
  ELSE.
    LWK_ENDDA = WK_DATE-ENDDA.                   "###########
  ENDIF.
  CLEAR STR_P0001.
  REFRESH P0001.
  RP-READ-INFOTYPE WK_PERNR-PERNR                "#######READ
                   0001                          "IT0001(####)
                   P0001                         "####P0001
                   LWK_ENDDA                     "#######
                   LWK_ENDDA.
  IF SY-SUBRC <> 0.                              "##########
    EXIT.
  ELSE.
* ###############
    LOOP AT P0001 INTO STR_P0001.
      EXIT.
    ENDLOOP.
  ENDIF.
  CLEAR STR_P0002.
  REFRESH P0002.
  RP-READ-INFOTYPE WK_PERNR-PERNR                "#######READ
                   0002                          "IT0002(#######)
                   P0002                         "####P0002
                   LWK_ENDDA                     "#######
                   LWK_ENDDA.
  IF SY-SUBRC <> 0.                              "##########
    EXIT.
  ENDIF.
  PERFORM READ_T001P.                      "<####/###########>
* ################
  LOOP AT P0002 INTO STR_P0002.
    EXIT.
  ENDLOOP.
  IF STR_P0002-RUFNM IS INITIAL.                 "########
    LWK_FORMAT = CNS-FORMAT_02.                  "#########
  ELSE.                                          "########
    LWK_FORMAT = CNS-FORMAT_03.                  "##########
  ENDIF.
  CALL FUNCTION 'RP_EDIT_NAME'                   "< #### >
       EXPORTING                                 "<-- ####
           FORMAT    = LWK_FORMAT                "######
           LANGU     = SY-LANGU                  "##
           MOLGA     = T001P-MOLGA               "###
           PP0002    = STR_P0002                 "#######
       IMPORTING                                 "--> ####
           EDIT_NAME = WK_PERNR-NAME             "##
           RETCODE   = LWK_RETCODE.              "#######
  IF LWK_RETCODE <> 0.                           "########
    CLEAR WK_PERNR-NAME.                         "#####
  ENDIF.
ENDFORM.                                         "GET_NAME
*&---------------------------------------------------------------------*
*&  Form  READ_T001P  :  ####/##########
*&        ####/#######################
*&---------------------------------------------------------------------*
FORM READ_T001P.
  CHECK T001P-WERKS <> STR_P0001-WERKS           "#######
     OR T001P-BTRTL <> STR_P0001-BTRTL.          "###########
*
  SELECT SINGLE * FROM T001P            "<####/########>##
         WHERE WERKS = STR_P0001-WERKS           "####
         AND   BTRTL = STR_P0001-BTRTL.          "######
  IF SY-SUBRC <> 0.                              "#####
    CLEAR T001P.                                 "###
  ENDIF.
ENDFORM.                                                    "READ_T001P
*&---------------------------------------------------------------------*
*&  Form  ONLY_LINC_RTN  :  LINC########
*&        ########LINC##################
*&        #############################
*&        ##########
*&---------------------------------------------------------------------*
FORM ONLY_LINC_RTN.
  CLEAR WK_MAT.                                  "############# ###
  WK_MAT-PERNR = STR_LINC-PERNR.                 "#####
  WK_MAT-INSCC = STR_LINC-INSCC.                 "########
  WK_MAT-INSNR = STR_LINC-INSNR.                 "######
  WK_MAT-INSMP = STR_LINC-INSMP.                 "#####
  WK_MAT-NAME  = WK_PERNR-NAME.                  "##
* ###########
  IF WK_PERNR-EXIST = CNS-NOT_EXIST.             "###########
    WK_MAT-NAME     = STR_LINC-KYSNA.            "####
    WK_MAT-CNT      = CNS-CNT_ER1.               "#######
    WK_MAT-SYORI    = CNS-R01.                   "###
    WK_MAT-BIKOU    = CNS-R11.                   "#######
    APPEND WK_MAT TO TAB_LS1.                    "##############
    EXIT.
  ENDIF.
* ##########
  IF WK_PERNR-RETDT < WK_DATE-BEGDA.             "#########
    WK_MAT-CNT   = CNS-CNT_ER2.                  "#####
    WK_MAT-SYORI = CNS-R01.                      "###
    WK_MAT-BIKOU = CNS-R12.                      "##
    APPEND WK_MAT TO TAB_LS1.                    "##############
    EXIT.
  ENDIF.
* ###########
  IF STR_LINC-SHKBN <> CNS-SINKI.                "#########
    WK_MAT-CNT   = CNS-CNT_ER3.                  "######&P0143##
    WK_MAT-SYORI = CNS-R01.                      "###
    WK_MAT-BIKOU = CNS-R13.                      "###P0143#
    APPEND WK_MAT TO TAB_LS1.                    "##############
    EXIT.
  ENDIF.
* ###########
* #######P0002################
  IF STR_P0002-GBDAT IS NOT INITIAL
    AND STR_LINC-KYSBI IS NOT INITIAL.
* ###########
    IF STR_LINC-KYSBI <> STR_P0002-GBDAT+2(6).
      WK_MAT-NAME  = STR_LINC-KYSNA.             "####
      WK_MAT-CNT   = CNS-CNT_ER0.                "#######
      WK_MAT-SYORI = CNS-R01.                    "###
      WK_MAT-BIKOU = CNS-R10.                    "#######
      APPEND WK_MAT TO TAB_LS1.                  "##############
      EXIT.
    ENDIF.
  ENDIF.
* ####
  WK_MAT-BEGDA = WK_PERNR-BEGDA.                 "###
  WK_MAT-ENDDA = WK_PERNR-ENDDA.                 "###
  WK_MAT-RETDT = WK_PERNR-RETDT.                 "###
  WK_MAT-BDC   = CNS-BDC_ADD.                    "####
  WK_MAT-CNT   = CNS-CNT_ADD.                    "####
  WK_MAT-SYORI = CNS-R02.                        "#####
  WK_MAT-BIKOU = CNS-R21.                        "####
  IF WK_PERNR-RETDT < WK_DATE-ENDDA.             "##########
    CONCATENATE CNS-R21                          "####
                CNS-R23                          "####(###)
                INTO WK_MAT-BIKOU
                SEPARATED BY CNS-COLON.          "######
  ELSE.                                          "##########
    WK_MAT-BIKOU = CNS-R21.                      "####
  ENDIF.
  APPEND WK_MAT TO TAB_LS1.                      "##############
  APPEND WK_MAT TO TAB_BDC.                      "###############
ENDFORM.                                         "ONLY_LINC_RTN
*&---------------------------------------------------------------------*
*&  Form  MATCH_RTN  :  #####
*&        ##########################
*&        #############################
*&        ##########
*&---------------------------------------------------------------------*
FORM MATCH_RTN.
  DATA: LWK_INSMP TYPE P0143-INSMP.              "#####

  CLEAR WK_MAT.                                  "############# ###
  WK_MAT-PERNR  = STR_LINC-PERNR.                "#####
  WK_MAT-INSCC  = STR_LINC-INSCC.                "########
  WK_MAT-INSNR  = STR_LINC-INSNR.                "######
  WK_MAT-OBJPS  = STR_P0143-OBJPS.               "####
  WK_MAT-INSMP  = STR_LINC-INSMP.                "##### OK
  WK_MAT-INSBP  = STR_P0143-INSBP * 100.         "##### OK
  WK_MAT-BINSMP = STR_P0143-INSMP.               "##### OK
  WK_MAT-NAME   = WK_PERNR-NAME.                 "##
* P0143############
  IF WK_PERNR-RETDT < STR_P0143-BEGDA.           "####P0143###
    WK_MAT-CNT      = CNS-CNT_ER2.               "#####
    WK_MAT-SYORI    = CNS-R01.                   "###
    WK_MAT-BIKOU    = CNS-R12.                   "##
    APPEND WK_MAT TO TAB_LS1.                    "##############
    EXIT.
  ENDIF.
* ##########
  IF WK_PERNR-RETDT < WK_DATE-BEGDA.             "######
    WK_MAT-BEGDA = STR_P0143-BEGDA.              "###
    WK_MAT-ENDDA = WK_PERNR-ENDDA.               "###
    WK_MAT-RETDT = WK_PERNR-RETDT.               "###
    WK_MAT-BDC   = CNS-BDC_DLM.                  "####(###)LINC#
    WK_MAT-CNT   = CNS-CNT_DLM.                  "####(##)
    WK_MAT-SYORI = CNS-R02.                      "#####
    WK_MAT-BIKOU = CNS-R23.                      "####(##)
    APPEND WK_MAT TO TAB_LS1.                    "##############
    APPEND WK_MAT TO TAB_BDC.                    "###############
    EXIT.
  ENDIF.
* ###########
  IF STR_LINC-SHKBN = CNS-SINKI.                 "#########
    WK_MAT-CNT   = CNS-CNT_ER4.                  "###P0143#
    WK_MAT-SYORI = CNS-R01.                      "###
    WK_MAT-BIKOU = CNS-R14.                      "######&P0143##
    APPEND WK_MAT TO TAB_LS1.                    "##############
    EXIT.
  ENDIF.
* ###########
  PACK STR_LINC-INSMP TO LWK_INSMP.              "#######
  IF LWK_INSMP <> STR_P0143-INSMP.               "###########
    WK_MAT-BEGDA   = WK_PERNR-BEGDA.             "###
    IF WK_PERNR-RETDT < STR_P0143-ENDDA.         "####P0143###
      WK_MAT-ENDDA = WK_PERNR-ENDDA.             "###
    ELSE.                                        "####P0143###
      WK_MAT-ENDDA = STR_P0143-ENDDA.            "P0143###
    ENDIF.
    WK_MAT-RETDT   = WK_PERNR-RETDT.             "###
    WK_MAT-BDC     = CNS-BDC_MOD.                "####
    WK_MAT-CNT     = CNS-CNT_MOD.                "####
    WK_MAT-SYORI   = CNS-R02.                    "#####
    IF WK_PERNR-RETDT < STR_P0143-ENDDA.         "####P0143###
      CONCATENATE CNS-R22                        "####
                  CNS-R23                        "####(###)
                  INTO WK_MAT-BIKOU
                  SEPARATED BY CNS-COLON.        "######
    ELSE.                                        "####P0143###
      WK_MAT-BIKOU = CNS-R22.                    "####
    ENDIF.
    APPEND WK_MAT TO TAB_LS1.                    "##############
    APPEND WK_MAT TO TAB_BDC.                    "###############
    EXIT.
  ENDIF.
* ##########
  IF  WK_PERNR-RETDT < WK_DATE-ENDDA             "#########
  AND WK_PERNR-RETDT < STR_P0143-ENDDA.          "####P0143###
    WK_MAT-BEGDA  =  STR_P0143-BEGDA.            "###
    WK_MAT-ENDDA  =  WK_PERNR-ENDDA.             "###
    WK_MAT-RETDT  =  WK_PERNR-RETDT.             "###
    WK_MAT-BDC    =  CNS-BDC_DLM.                "####(LINC###)
    WK_MAT-CNT    =  CNS-CNT_DLM.                "####(##)
    WK_MAT-SYORI  =  CNS-R02.                    "#####
    WK_MAT-BIKOU  =  CNS-R23.                    "####(##)
    APPEND WK_MAT TO TAB_LS1.                    "##############
    APPEND WK_MAT TO TAB_BDC.                    "###############
    EXIT.
  ENDIF.
* ####
  WK_MAT-BEGDA = STR_P0143-BEGDA.                "###
  WK_MAT-ENDDA = STR_P0143-ENDDA.                "###
  WK_MAT-RETDT = WK_PERNR-RETDT.                 "###
  WK_MAT-CNT   = CNS-CNT_NON.                    "####
  WK_MAT-SYORI = CNS-R03.                        "####
  APPEND WK_MAT TO TAB_LS1.                      "##############
ENDFORM.                                         "MATCH_RTN
*&---------------------------------------------------------------------*
*&  Form  ONLY_P0143_RTN  :  P0143#####
*&        ########P0143###################
*&        ###############################
*&        ####
*&---------------------------------------------------------------------*
FORM ONLY_P0143_RTN.
  CLEAR WK_MAT.                                  "############# ###
  WK_MAT-PERNR = STR_P0143-PERNR.                "#####
  WK_MAT-INSCC = STR_P0143-INSCC.                "########
  WK_MAT-INSNR = STR_P0143-INSNR.                "######
  WK_MAT-OBJPS = STR_P0143-OBJPS.                "####
* #####/######P0143#########
  WK_MAT-INSMP = STR_P0143-INSMP * 100.          "#####
  WK_MAT-INSBP = STR_P0143-INSMP * 100.          "####
  WK_MAT-NAME  = WK_PERNR-NAME.                  "##
  WK_MAT-RETDT = WK_PERNR-RETDT.                 "###
* #########
  IF STR_P0143-BEGDA > WK_DATE-BEGDA             "###########
  OR STR_P0143-BEGDA > WK_PERNR-RETDT            "#########
  OR ( STR_P0143-BEGDA = WK_DATE-BEGDA           "###########
  AND  STR_P0143-INSMP <> 0                      "########0#
  AND  STR_P0143-INSBP =  0 ).                   "########0#
    WK_MAT-BEGDA = STR_P0143-BEGDA.              "###
    WK_MAT-ENDDA = STR_P0143-ENDDA.              "###
    WK_MAT-CNT   = CNS-CNT_NON3.                 "########
    WK_MAT-SYORI = CNS-R31.                      "###
    WK_MAT-BIKOU = CNS-R41.                      "####&LINC######
    WK_MAT-INSMP = 0.                            "#####
    WK_MAT-INSBP = 0.                            "####
    "###########
    APPEND WK_MAT TO TAB_LS1.                    "##############
    EXIT.
  ENDIF.
* #########
  IF  WK_PERNR-RETDT < WK_DATE-BEGDA.            "#########
    WK_MAT-BEGDA     = STR_P0143-BEGDA.          "###
    WK_MAT-ENDDA     = WK_PERNR-ENDDA.           "###
    WK_MAT-BDC       = CNS-BDC_DLM2.             "####(##)
    WK_MAT-CNT       = CNS-CNT_DLM2.             "####(##)
    WK_MAT-SYORI     = CNS-R33.                  "####
    WK_MAT-BIKOU     = CNS-R43.                  "##
    WK_MAT-INSMP     = 0.                        "#####
    "###############
    APPEND WK_MAT TO TAB_LS1.                    "##############
    APPEND WK_MAT TO TAB_BDC.                    "###############
    EXIT.
  ENDIF.
* ######0##########0####
  IF  STR_P0143-INSMP <> 0                       "######0###
  AND STR_P0143-INSBP =  0.                      "######0####
    WK_MAT-BEGDA     = STR_P0143-BEGDA.          "###
    IF WK_DATE-ZENMATU > WK_PERNR-RETDT.         "#######
      WK_MAT-ENDDA   = WK_PERNR-RETDT.           "#######
    ELSE.                                        "#######
      WK_MAT-ENDDA   = WK_DATE-ZENMATU.          "########
    ENDIF.
    WK_MAT-BDC       = CNS-BDC_DLM1.             "#####LINC##
    WK_MAT-CNT       = CNS-CNT_DLM1.             "#####LINC######
    WK_MAT-SYORI     = CNS-R33.                  "####
    WK_MAT-BIKOU     = CNS-R44.                  "LINC######
    WK_MAT-INSMP  = 0.         "#####
    "###############
    APPEND WK_MAT TO TAB_LS1.                    "##############
    APPEND WK_MAT TO TAB_BDC.                    "###############
    EXIT.
  ENDIF.
* ######0##########0####
  IF  STR_P0143-INSMP <> 0                       "######0###
  AND STR_P0143-INSBP <> 0.                      "######0####
    WK_MAT-BEGDA     = WK_PERNR-BEGDA.           "###
    IF WK_PERNR-RETDT < STR_P0143-ENDDA.         "####P0143###
      WK_MAT-ENDDA   = WK_PERNR-ENDDA.           "###
    ELSE.                                        "####P0143###
      WK_MAT-ENDDA   = STR_P0143-ENDDA.          "P0143###
    ENDIF.
    WK_MAT-BDC       = CNS-BDC_ZERO.             "#####
    WK_MAT-CNT       = CNS-CNT_ZERO.             "#####
    WK_MAT-SYORI     = CNS-R35.                  "#####
    IF WK_PERNR-RETDT < STR_P0143-ENDDA.         "####P0143###
      CONCATENATE CNS-R45                        "####0####
                  CNS-R23                        "####(###)
                  INTO WK_MAT-BIKOU
                  SEPARATED BY CNS-COLON.        "######
    ELSE.                                        "####P0143###
      WK_MAT-BIKOU = CNS-R45.                    "####0####
    ENDIF.

    WK_MAT-INSMP     = 0.                        "####0#####
    "################
    APPEND WK_MAT TO TAB_LS1.                    "##############
    APPEND WK_MAT TO TAB_BDC.                    "###############
    EXIT.
  ENDIF.
* ######0#############
  IF  WK_PERNR-RETDT < WK_DATE-ENDDA             "#########
  AND WK_PERNR-RETDT < STR_P0143-ENDDA.          "####P0143###
    WK_MAT-BEGDA     = STR_P0143-BEGDA.          "###
    WK_MAT-ENDDA     = WK_PERNR-ENDDA.           "###
    WK_MAT-BDC       = CNS-BDC_DLM2.             "####(##)
    WK_MAT-CNT       = CNS-CNT_DLM2.             "####(##)
    WK_MAT-SYORI     = CNS-R33.                  "####
    WK_MAT-BIKOU     = CNS-R43.                  "##
    WK_MAT-INSMP     = 0.                        "###
    "###############
    APPEND WK_MAT TO TAB_LS1.                    "##############
    APPEND WK_MAT TO TAB_BDC.                    "###############
    EXIT.
  ENDIF.
* ######0###################0####
  IF STR_P0143-INSBP = 0.
    WK_MAT-BEGDA     = STR_P0143-BEGDA.          "###
    WK_MAT-ENDDA     = STR_P0143-ENDDA.          "###
    WK_MAT-CNT       = CNS-CNT_NON2.             "##########
    WK_MAT-SYORI     = CNS-R32.                  "#####
    WK_MAT-BIKOU     = CNS-R42.                  "##&###0#
    APPEND WK_MAT TO TAB_LS1.                    "##############
    EXIT.
  ENDIF.
* ######0###################0####
  WK_MAT-BEGDA = STR_P0143-BEGDA.                "###
  WK_MAT-ENDDA = STR_P0143-ENDDA.                "###
  WK_MAT-CNT   = CNS-CNT_NON1.                   "##########
  APPEND WK_MAT TO TAB_LS1.                      "##############
ENDFORM.                                         "ONLY_P0143_RTN
*&---------------------------------------------------------------------*
*&  Form  WRITE_LISTING_1  :  ###########
*&        ##############################
*&---------------------------------------------------------------------*
FORM WRITE_LISTING_1.
  SET BLANK LINES ON.                    "#######
*** ##################
  SORT  TAB_LS1 BY INSCC                 "#######
                   PERNR                 "#####
                   INSNR.                "######
*
  CLEAR: CNT_LS1,                        "######### ###
         CNT_LS1_G.                      "####### ###
  FLG-LS1_END = CNS-FLG_0.               "######0##
*
  CLEAR: CNT_LS2,                        "######### ###
         CNT_LS2_G.                      "####### ###

  LOOP AT TAB_LS1 INTO STR_LS1.        "################
    AT  NEW INSCC.                       "##########
      NEW-PAGE.                          "####
    ENDAT.
    PERFORM LIST1_DETAIL.                "<#######>
    AT  END OF INSCC.                    "##########
      FLG-LS1_END = CNS-FLG_1.           "######1###
      PERFORM LIST1_BREAK.               "<###########>
      FLG-LS1_END = CNS-FLG_0.           "######0##
    ENDAT.
    AT  LAST.                            "######
      FLG-LS1_END = CNS-FLG_2.           "######2###
      NEW-PAGE.                          "####
      PERFORM LIST1_TOTAL.               "<###>
    ENDAT.
  ENDLOOP.
ENDFORM.                                 "WRITE_LISTING_1
*&---------------------------------------------------------------------*
*&  Form  LIST1_DETAIL  :  ###########
*&        #############################
*&        ########################
*&---------------------------------------------------------------------*
FORM LIST1_DETAIL.
  DATA LWK_MESSG(157) TYPE C.
* LINC##############
  CNT_LS2-GOUKEI = CNT_LS2-GOUKEI + 1.            "#########

* #########
  CASE  STR_LS1-CNT.                              "######
    WHEN CNS-CNT_ER0.                             "#######
      CNT_LS1-ER0 = CNT_LS1-ER0 + 1.              "##
    WHEN  CNS-CNT_ER1.                            "#######
      CNT_LS1-ER1 = CNT_LS1-ER1 + 1.              "##
    WHEN  CNS-CNT_ER2.                            "#####
      CNT_LS1-ER2 = CNT_LS1-ER2 + 1.              "##
    WHEN  CNS-CNT_ER3.                            "###P0143##
      CNT_LS1-ER3 = CNT_LS1-ER3 + 1.              "##
    WHEN  CNS-CNT_ER4.                            "###P0143##
      CNT_LS1-ER4 = CNT_LS1-ER4 + 1.              "##
    WHEN  CNS-CNT_ADD.                            "####
      CNT_LS1-ADD = CNT_LS1-ADD + 1.              "##
      CNT_LS1-ADD_KIN = CNT_LS1-ADD_KIN + STR_LS1-INSMP.  "##
    WHEN  CNS-CNT_MOD.                            "####
      CNT_LS1-MOD = CNT_LS1-MOD + 1.              "##
      CNT_LS1-MOD_KIN = CNT_LS1-MOD_KIN + STR_LS1-INSMP.  "#####
    WHEN  CNS-CNT_DLM.                            "####(##)
      CNT_LS1-DLM = CNT_LS1-DLM + 1.              "##
    WHEN  CNS-CNT_NON.                            "###
      CNT_LS1-NON = CNT_LS1-NON + 1.              "##
    WHEN  CNS-CNT_DLM1.                           "####
      CNT_LS2-DLM1 = CNT_LS2-DLM1 + 1.            "##
    WHEN  CNS-CNT_DLM2.                           "####(##)
      CNT_LS2-DLM2 = CNT_LS2-DLM2 + 1.            "##
    WHEN  CNS-CNT_ZERO.                           "#####
      CNT_LS2-ZERO = CNT_LS2-ZERO + 1.            "##
    WHEN  CNS-CNT_NON1.                           "##########
      CNT_LS2-NON1 = CNT_LS2-NON1 + 1.            "##
    WHEN  CNS-CNT_NON2.                           "##########
      CNT_LS2-NON2 = CNT_LS2-NON2 + 1.            "##
    WHEN  CNS-CNT_NON3.                           "########
      CNT_LS2-NON3 = CNT_LS2-NON3 + 1.            "##
    WHEN  CNS-CNT_ER5.                            "BI###/LINC##
      CNT_LS1-ERB  = CNT_LS1-ERB + 1.
    WHEN CNS-CNT_ER6.                             "BI###/LINC##
      CNT_LS2-ERB2 = CNT_LS2-ERB2 + 1.
  ENDCASE.
* BI#####
  CNT_LS1-ERBI = CNT_LS1-ERB  + CNT_LS2-ERB2.
* ######
  IF P_ERROR = CNS-CHECK_ON.                      "########
    CHECK     ( STR_LS1-BDC IS INITIAL )          "##############
      AND NOT ( STR_LS1-CNT = CNS-CNT_NON ).      "#########
  ELSEIF P_NOMAL = CNS-CHECK_ON.                  "#########
* #########
    CHECK NOT ( STR_LS1-CNT = CNS-CNT_NON ).      "#####
  ENDIF.

* ############
  CHECK  STR_LS1-CNT <> CNS-CNT_NON1."###########

  IF STR_LS1-CNT >= CNS-CNT_DLM1.                 "LINC########
    PACK  STR_LS1-INSBP  TO  WK_GAKU-INSBP.       "##########
  ENDIF.
  PACK  STR_LS1-INSMP  TO  WK_GAKU-INSMP.         "##########
* ####
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
  WRITE:/1(170) SPACE,
        1(10)   STR_LS1-SYORI,                    "####
        13(8)   STR_LS1-PERNR,                    "#####
        25(20)  STR_LS1-NAME,                     "##
        47(12)  CNS-LST_M01,                      "####
        61(13)  STR_LS1-INSNR.                    "######

  IF STR_LS1-CNT < CNS-CNT_DLM1.                  "LINC########
    WRITE 80(11)  WK_GAKU-INSMP    CURRENCY CNS-ENKA. "#####
    IF STR_LS1-BDC = CNS-BDC_MOD.                     "#######
      WRITE 97(11)  STR_LS1-BINSMP CURRENCY CNS-ENKA. "#####
    ENDIF.
    IF NOT ( STR_LS1-BDC IS INITIAL ).
      WRITE:110(10) STR_LS1-BEGDA USING EDIT MASK '____/__/__',
* #####
            122(10) STR_LS1-ENDDA USING EDIT MASK '____/__/__'.
* #####
    ENDIF.
  ELSE.                                           "LINC########
    WRITE:80(11)  WK_GAKU-INSMP    CURRENCY CNS-ENKA, "#####
          97(11)  WK_GAKU-INSBP CURRENCY CNS-ENKA,    "#####
          110(10) STR_LS1-BEGDA USING EDIT MASK '____/__/__',
* #####
          122(10) STR_LS1-ENDDA USING EDIT MASK '____/__/__'.
* #####
  ENDIF.

  WRITE 138(32)   STR_LS1-BIKOU.                  "##
* LINC##
  PERFORM LINC_EXIST.
  IF STR_LS1-SYORI = CNS-R46.                     "BI#####
* ######
    CALL FUNCTION 'TEXT_SPLIT'
      EXPORTING
        LENGTH = CNS-BYTE
        TEXT   = STR_LS1-MSG_CALL
      IMPORTING
        LINE   = LWK_MESSG.
    WRITE:/13(157) LWK_MESSG.
  ENDIF.
  FORMAT COLOR OFF.
ENDFORM.                    " LIST1_DETAIL
*&---------------------------------------------------------------------*
*&      Form  LINC_EXIST
*&---------------------------------------------------------------------*
*       LINC####
*----------------------------------------------------------------------*
FORM LINC_EXIST .
  IF STR_LS1-CNT < CNS-CNT_DLM1.                  "LINC########
    WRITE 134(2)  CNS-LINC_Y.
  ELSE.                                           "LINC########
  ENDIF.
ENDFORM.                    " LINC_EXIST
*&---------------------------------------------------------------------*
*&  Form  LIST1_BREAK  :  #################
*&        ######################
*&---------------------------------------------------------------------*
FORM LIST1_BREAK.
* #######
  CNT_LS1-ERR = CNT_LS1-ER1  + CNT_LS1-ER2 + CNT_LS1-ER3 + CNT_LS1-ER4
              + CNT_LS2-NON3 + CNT_LS2-NON2
              + CNT_LS1-ERB  + CNT_LS2-ERB2 + CNT_LS1-ER0.
* #######
  CNT_LS1-UPD = CNT_LS1-ADD  + CNT_LS1-MOD  + CNT_LS1-DLM
              + CNT_LS2-DLM2 + CNT_LS2-DLM1 + CNT_LS2-ZERO.
* LINC#########
  CNT_LS1-ALL = CNT_LS1-ER1 + CNT_LS1-ER2 + CNT_LS1-ER3 + CNT_LS1-ER4
              + CNT_LS1-ADD + CNT_LS1-MOD + CNT_LS1-DLM + CNT_LS1-NON
              + CNT_LS1-ERB + CNT_LS1-ER0.
* LINC#########
  CNT_LS2-GOUKEI = CNT_LS2-DLM1 + CNT_LS2-DLM2 + CNT_LS2-ZERO
                 + CNT_LS2-NON1 + CNT_LS2-NON2 + CNT_LS2-NON3
                 + CNT_LS2-ERB2.
* #######
  IF C_TEST IS INITIAL
    AND P_CALL IS NOT INITIAL.                 "CALL TRANSACTION###
    RESERVE 27 LINES.
  ELSE.                                        "#######
    RESERVE 25 LINES.
  ENDIF.
* #####
  CNT_LS1_P = CNT_LS1.                         "##########
  CNT_LS2_P = CNT_LS2.                         "##########

  PERFORM LIST1_KENSUU.                        "<###########>

* ######
  CNT_LS1_G-ER0      =  CNT_LS1_G-ER0     +  CNT_LS1-ER0.
  CNT_LS1_G-ER1      =  CNT_LS1_G-ER1     +  CNT_LS1-ER1.
  CNT_LS1_G-ER2      =  CNT_LS1_G-ER2     +  CNT_LS1-ER2.
  CNT_LS1_G-ER3      =  CNT_LS1_G-ER3     +  CNT_LS1-ER3.
  CNT_LS1_G-ER4      =  CNT_LS1_G-ER4     +  CNT_LS1-ER4.
  CNT_LS1_G-ERB      =  CNT_LS1_G-ERB     +  CNT_LS1-ERB.
  CNT_LS2_G-ERB2     =  CNT_LS2_G-ERB2    +  CNT_LS2-ERB2.
  CNT_LS1_G-ERR      =  CNT_LS1_G-ERR     +  CNT_LS1-ERR.
  CNT_LS1_G-ADD      =  CNT_LS1_G-ADD     +  CNT_LS1-ADD.
  CNT_LS1_G-MOD      =  CNT_LS1_G-MOD     +  CNT_LS1-MOD.
  CNT_LS1_G-DLM      =  CNT_LS1_G-DLM     +  CNT_LS1-DLM.
  CNT_LS1_G-UPD      =  CNT_LS1_G-UPD     +  CNT_LS1-UPD.
  CNT_LS1_G-NON      =  CNT_LS1_G-NON     +  CNT_LS1-NON.
  CNT_LS1_G-ADD_KIN  =  CNT_LS1_G-ADD_KIN +  CNT_LS1-ADD_KIN.
  CNT_LS1_G-MOD_KIN  =  CNT_LS1_G-MOD_KIN +  CNT_LS1-MOD_KIN.
  CNT_LS1_G-ALL      =  CNT_LS1_G-ALL     +  CNT_LS1-ALL.
* ######
  CNT_LS2_G-DLM1     =  CNT_LS2_G-DLM1    + CNT_LS2-DLM1.
  CNT_LS2_G-DLM2     =  CNT_LS2_G-DLM2    + CNT_LS2-DLM2.
  CNT_LS2_G-ZERO     =  CNT_LS2_G-ZERO    + CNT_LS2-ZERO.
  CNT_LS2_G-NON1     =  CNT_LS2_G-NON1    + CNT_LS2-NON1.
  CNT_LS2_G-NON2     =  CNT_LS2_G-NON2    + CNT_LS2-NON2.
  CNT_LS2_G-NON3     =  CNT_LS2_G-NON3    + CNT_LS2-NON3.
  CNT_LS2_G-GOUKEI   =  CNT_LS2_G-GOUKEI  + CNT_LS2-GOUKEI.

* #############
  CLEAR : CNT_LS1, CNT_LS2.
ENDFORM.                                       "LIST1_BREAK
*&---------------------------------------------------------------------*
*&  Form  LIST1_TOTAL  :  ##########
*&        ####################
*&---------------------------------------------------------------------*
FORM LIST1_TOTAL.
  CNT_LS1_P = CNT_LS1_G.                       "###########
  CNT_LS2_P = CNT_LS2_G.                       "########

  PERFORM LIST1_KENSUU.                        "<###########>
ENDFORM.                                       "LIST1_TOTAL.
*&---------------------------------------------------------------------*
*&  Form  LIST1_KENSUU  :  ###########
*&        ################
*&---------------------------------------------------------------------*
FORM LIST1_KENSUU.
  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
  ULINE AT /1(170).
*
  WRITE: /44     CNS-LST_C01,                  "##
          59     CNS-LST_C02,                  "##
          72     CNS-LINC_NAME.                "LINC
*
  ULINE AT /1(75).
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C11,                  "#######
         37(10)  CNT_LS1_P-ER1,                "##
         46      CNS-LST_C03,                  "#
         73      CNS-LINC_Y.                   "LINC##
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C10,                  "#######
         37(10)  CNT_LS1_P-ER0,                "##
         46      CNS-LST_C03,                  "#
         73      CNS-LINC_Y.                   "LINC##
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C12,                  "####
         37(10)  CNT_LS1_P-ER2,                "##
         46      CNS-LST_C03,                  "#
         73      CNS-LINC_Y.                   "LINC##
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C13,                  "######&P0143##
         37(10)  CNT_LS1_P-ER3,                "##
         46      CNS-LST_C03,                  "#
         73      CNS-LINC_Y.                   "LINC##
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C14,                  "######&P0143##
         37(10)  CNT_LS1_P-ER4,                "##
         46      CNS-LST_C03,                  "#
         73      CNS-LINC_Y.                   "LINC##
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C31,         "########&LINC######
         37(10)  CNT_LS2_P-NON3,               "##
         46      CNS-LST_C03.                  "#
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C32,            "########&###0##
         37(10)  CNT_LS2_P-NON2,               "##
         46      CNS-LST_C03.                  "#

  IF P_CALL = CNS-CHECK_ON
     AND C_TEST IS INITIAL.              "CALL TRANSACTION#####
    WRITE: /1(75) SPACE,
            3     CNS-LST_H38,           "###########LINC##
           37(10) CNT_LS1_P-ERB,               "##
           46     CNS-LST_C03,                 "#
           73     CNS-LINC_Y.                  "LINC##

    WRITE: /1(75) SPACE,
            3     CNS-LST_H39,           "###########LINC##
           37(10) CNT_LS2_P-ERB2,              "##
           46     CNS-LST_C03.                 "#

  ENDIF.
*
  WRITE: /1(75)  SPACE,
          1      CNS-LST_C15,                  "#####
         37(10)  CNT_LS1_P-ERR,                "##
         46      CNS-LST_C03.                  "#

*
  ULINE AT /1(75).
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C16,                  "####
         37(10)  CNT_LS1_P-NON,                "##
         46      CNS-LST_C03,                  "#
         73      CNS-LINC_Y.                   "LINC##

  WRITE: /1(75)  SPACE,
          3      CNS-LST_C30,          "#######0########
         37(10)  CNT_LS2_P-NON1,               "##
         46      CNS-LST_C03.                  "#
*
  ULINE AT /1(75).
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C17,                  "####
         37(10)  CNT_LS1_P-ADD,                "##
         46      CNS-LST_C03,                  "#
         55(12)  CNT_LS1_P-ADD_KIN,            "##
         66      CNS-LST_C04,                  "#
         73      CNS-LINC_Y.                   "LINC##
*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C18,                  "####
         37(10)  CNT_LS1_P-MOD,                "##
         46      CNS-LST_C03,                  "#
         55(12)  CNT_LS1_P-MOD_KIN,            "##
         66      CNS-LST_C04,                  "#
         73      CNS-LINC_Y.                   "LINC##

  WRITE: /1(75)  SPACE,
          3      CNS-LST_C19,                  "########
         37(10)  CNT_LS1_P-DLM,                "##
         46      CNS-LST_C03,                  "#
         73      CNS-LINC_Y.                   "LINC##

  WRITE: /1(75)  SPACE,
          3      CNS-LST_C33,                "#######LINC###
         37(10)  CNT_LS2_P-DLM2,               "##
         46      CNS-LST_C03.                  "#

*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C34,                "#####LINC######
         37(10)  CNT_LS2_P-DLM1,               "##
         46      CNS-LST_C03.                  "#

*
  WRITE: /1(75)  SPACE,
          3      CNS-LST_C35,                  "#####
         37(10)  CNT_LS2_P-ZERO,               "##
         46      CNS-LST_C03.                  "#

  WRITE: /1(75)  SPACE,
          1      CNS-LST_C20,                  "#######
         37(10)  CNT_LS1_P-UPD,                "##
         46      CNS-LST_C03.                  "#

*
  ULINE AT /1(75).
*
  WRITE: /1(75)  SPACE,
          1      CNS-LST_C21,                  "LINC#######
         37(10)  CNT_LS1_P-ALL,                "##
         46      CNS-LST_C03.                  "#

  WRITE: /1(75)  SPACE,
          1      CNS-LST_C37,                  "LINC#######
         37(10)  CNT_LS2_P-GOUKEI,             "##
         46(2)   CNS-LST_C03.                  "#

  FORMAT COLOR OFF.
ENDFORM.                                       "LIST1_KENSUU
*&---------------------------------------------------------------------*
*&  Form  WRITE_HEADER_1  :  #############
*&        ##################
*&---------------------------------------------------------------------*
FORM WRITE_HEADER_1.
  IF FLG-STOP = CNS-FLG_Y.
  ELSE.
* ################
    PERFORM WRITE_TITLE USING CNS-LST_H01.
****** ####
*****    FORMAT COLOR COL_HEADING.
    CASE FLG-LS1_END.                          "########
      WHEN CNS-FLG_0.                          "#####
        PERFORM  READ_T5J22                      "<#########>
                 USING  STR_LS1-INSCC.           "#######

        WRITE:/1(170) SPACE,
             1 CNS-LST_H11,                      "####:
            11 STR_LS1-INSCC,                    "######
            14 CNS-LST_H13,                      "-
            16 T5J22-INSCN.                      "#####
        ULINE AT /1(170).

* ####
        FORMAT COLOR COL_HEADING.
        WRITE:/1(170) SPACE,
               1 CNS-LST_H30,                    "####
              13 CNS-LST_H21,                    "#####
              25 CNS-LST_H22,                    "##
              47 CNS-LST_H25,                    "####
              61 CNS-LST_H27,                    "######
              75 CNS-LST_H28,                    "###
              93 CNS-LST_H29,                    "###
             110 CNS-LST_H23,                    "#####
             122 CNS-LST_H24,                    "#####
             133 CNS-LINC_NAME,                  "LINC
             138 CNS-LST_H31.                    "##
        ULINE AT /1(170).
        FORMAT COLOR OFF.
      WHEN CNS-FLG_1.                          "########
        PERFORM  READ_T5J22                      "<#########>
                 USING  STR_LS1-INSCC.           "#######
        WRITE:/1(170) SPACE,
              1  CNS-LST_H11,                    "#####
              12 STR_LS1-INSCC,                  "######
              15 CNS-LST_H13,                    "-
              18 T5J22-INSCN.                    "#####
      WHEN CNS-FLG_2.                          "######
        WRITE:/1(170) SPACE,
               1 CNS-LST_H15.                    "###
    ENDCASE.
*****    FORMAT COLOR OFF.
  ENDIF.
ENDFORM.                                         "WRITE_HEADER_1
*&---------------------------------------------------------------------*
*&  Form  BATCH_INPUT  :  ##########
*&        ##############################
*&        ###########
*&---------------------------------------------------------------------*
FORM BATCH_INPUT.
  DATA: LWK_CNT_LINE TYPE P.                     "BDC########
  CHECK C_TEST IS INITIAL.                       "########BI##
  DESCRIBE TABLE TAB_BDC LINES LWK_CNT_LINE.
  CHECK LWK_CNT_LINE <> 0.                       "###########
* BI#########
  IF P_BI = CNS-CHECK_ON.
    PERFORM BI_SESSION.
  ENDIF.
* CALL TRANSACTION##
  IF P_CALL = CNS-CHECK_ON.
    PERFORM CALL_TRANSACTION.
  ENDIF.
ENDFORM.                                         "BATCH_INPUT
*&---------------------------------------------------------------------*
*&      Form  BI_SESSION
*&---------------------------------------------------------------------*
*       ###############
*----------------------------------------------------------------------*
FORM BI_SESSION.
  LOOP AT TAB_BDC INTO STR_BDC.                  "################
    AT FIRST.                                    "######
      PERFORM BDC_OPEN.                          "<###############OPEN>
    ENDAT.
    IF  STR_BDC-BDC  =  CNS-BDC_ADD.             "#######
      PERFORM BDC-INS_SET.                       "<######>
    ELSEIF  STR_BDC-BDC  =  CNS-BDC_MOD          "#######
        OR  STR_BDC-BDC  =  CNS-BDC_ZERO.        "########
      IF  STR_BDC-RETDT <>  CNS-HIGHDATE         "####HIGH_DATE##
      AND STR_BDC-RETDT  =  STR_BDC-ENDDA.       "##########
        STR_BDC-ENDDA = CNS-HIGHDATE.            "####HIGH_DATE##
        PERFORM BDC-COP_SET.                     "<#######>
        PERFORM BDC_INSERT.                      "<#################>
        STR_BDC-ENDDA = STR_BDC-RETDT.           "##########
        PERFORM BDC-MOD_SET.                     "<####>
      ELSE.                                      "###########
        PERFORM BDC-COP_SET.                     "<#######>
      ENDIF.
    ELSE.                                        "#######
      PERFORM BDC-MOD_SET.                       "<####>
    ENDIF.
    PERFORM  BDC_INSERT.                         "<#################>
    AT LAST.                                     "######
      PERFORM BDC_CLOSE.                         "<###############CLOSE>
      MESSAGE S002(ZHRBPJP).                     "#######
* #####################
    ENDAT.
  ENDLOOP.
ENDFORM.                    " BI_SESSION
*&---------------------------------------------------------------------*
*&      Form  CALL_TRANSACTION
*&---------------------------------------------------------------------*
*       CALL TRANSACTION####
*----------------------------------------------------------------------*
FORM CALL_TRANSACTION.
  LOOP AT TAB_BDC INTO STR_BDC.                  "################
    IF  STR_BDC-BDC  =  CNS-BDC_ADD.             "#######
      PERFORM BDC-INS_SET.                       "<######>
    ELSEIF  STR_BDC-BDC  =  CNS-BDC_MOD          "#######
        OR  STR_BDC-BDC  =  CNS-BDC_ZERO.        "########
      IF  STR_BDC-RETDT <>  CNS-HIGHDATE         "####HIGH_DATE##
      AND STR_BDC-RETDT  =  STR_BDC-ENDDA.       "##########
        STR_BDC-ENDDA = CNS-HIGHDATE.            "####HIGH_DATE##
        PERFORM BDC-COP_SET.                     "<#######>
        PERFORM CALL_TRAN_MSG.             "<call tran ########>
        STR_BDC-ENDDA = STR_BDC-RETDT.           "##########
        PERFORM BDC-MOD_SET.                     "<####>
      ELSE.                                      "###########
        PERFORM BDC-COP_SET.                     "<#######>
      ENDIF.
    ELSE.                                        "#######
      PERFORM BDC-MOD_SET.                       "<####>
    ENDIF.
    PERFORM CALL_TRAN_MSG.                 "<call tran ########>

  ENDLOOP.
ENDFORM.                    " CALL_TRANSACTION
*&---------------------------------------------------------------------*
*&      Form  CALL_TRAN_MSG
*&---------------------------------------------------------------------*
*       CALL TRANSACTION##########
*----------------------------------------------------------------------*
FORM CALL_TRAN_MSG.
  PERFORM CALL_TRAN                        "<#############>
          TABLES    TAB_BDCDATA            "###########
                    TAB_MSG                "#########
          USING     CNS-T_CODE             "###########
                    P_MODE                 "#####
                    CNS-KMODE_A            "#####
          CHANGING  WK_SUBRC               "###
                    WK_MSG_CALL.           "#######

* CALL TRANSACTION#########
  IF WK_SUBRC <> 0.
    STR_CALL_ERR-INSCC = STR_BDC-INSCC.
    STR_CALL_ERR-PERNR = STR_BDC-PERNR.
    STR_CALL_ERR-INSNR = STR_BDC-INSNR.
    READ TABLE TAB_LS1 INTO STR_CALL_ERR
                       WITH KEY INSCC = STR_BDC-INSCC
                                PERNR = STR_BDC-PERNR
                                INSNR = STR_BDC-INSNR.
    STR_CALL_ERR-MSG_CALL = WK_MSG_CALL.
    IF STR_CALL_ERR-CNT < CNS-CNT_DLM1.    "LINC##BI###
      STR_CALL_ERR-CNT = CNS-CNT_ER5.
    ELSE.                                  "LINC##BI###
      STR_CALL_ERR-CNT = CNS-CNT_ER6.
    ENDIF.
    CLEAR STR_CALL_ERR-BDC.                "BI####
    STR_CALL_ERR-SYORI = CNS-R46.          "#####BI###
* ####################
    MODIFY TAB_LS1 FROM STR_CALL_ERR INDEX SY-TABIX.
  ENDIF.
ENDFORM.                    " CALL_TRAN_MSG
*&---------------------------------------------------------------------*
*&      Form  CALL_TRAN
*&---------------------------------------------------------------------*
*       CALL TRANSACTION
*----------------------------------------------------------------------*
* --> $_IN_BDCTAB  :##BDC###
* <-- $_OT_MSGTAB  :#########
* --> $_IN_TCODE   :#############
* --> $_IN_MODE    :#####
* --> $_IN_UPDATE  :######
* <-- $_OT_SUBRC   :####
* <-- $_OT_MSG_CALL:########
*----------------------------------------------------------------------*
FORM CALL_TRAN TABLES $_TAB_BDCTAB
                      $_TAB_MSGTAB
                USING $_IN_TCODE
                      $_IN_MODE
                      $_IN_UPDATE
             CHANGING $_OT_SUBRC
                      $_OT_MSG_CALL.
*
  CLEAR:$_OT_SUBRC,                       "########
        $_OT_MSG_CALL,
        $_TAB_MSGTAB .
  REFRESH:$_TAB_MSGTAB .
*
* ########
  CALL TRANSACTION      $_IN_TCODE        "###########
         USING          $_TAB_BDCTAB      "BDC####
         MODE           $_IN_MODE         "#####(###)
         UPDATE         $_IN_UPDATE       "#####(####)
         MESSAGES INTO  $_TAB_MSGTAB.     "#########
*
  IF SY-SUBRC <> 0.                       "###########
    $_OT_SUBRC = SY-SUBRC.                "#########
    PERFORM GET_ERR_MSG                   "<##########>
            CHANGING $_OT_MSG_CALL.
  ENDIF.
*
ENDFORM.                    "CALL_TRAN
*&---------------------------------------------------------------------*
*&      Form  GET_ERR_MSG
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      <--$_OT_MSG  #####
*----------------------------------------------------------------------*
FORM GET_ERR_MSG CHANGING $_OT_MSG.
*
  READ TABLE TAB_MSG INTO STR_MSG
        WITH KEY MSGTYP = CNS-ETYPE.
  IF SY-SUBRC = 0.
* ########
    PERFORM GET_MSG                       "<########>
            USING    STR_MSG-MSGID        "#####ID
                     STR_MSG-MSGNR        "#####NO
                     STR_MSG-MSGV1        "&1
                     STR_MSG-MSGV2        "&2
                     STR_MSG-MSGV3        "&3
                     STR_MSG-MSGV4        "&4
            CHANGING $_OT_MSG.            "#####
  ELSE.
    READ TABLE TAB_MSG INTO STR_MSG
         WITH KEY MSGTYP = CNS-STYPE.
    IF SY-SUBRC = 0.
      PERFORM GET_MSG                     "<########>
              USING    STR_MSG-MSGID      "#####ID
                       STR_MSG-MSGNR      "#####NO
                       STR_MSG-MSGV1      "&1
                       STR_MSG-MSGV2      "&2
                       STR_MSG-MSGV3      "&3
                       STR_MSG-MSGV4      "&4
              CHANGING $_OT_MSG.          "#####
    ELSE.
    ENDIF.
  ENDIF.
*
ENDFORM.                                  " GET_ERR_MSG
*&---------------------------------------------------------------------*
*&  Form  BDC_OPEN  :  #################
*&        #######'BDC_OPEN_GROUP'######
*&---------------------------------------------------------------------*
FORM BDC_OPEN.
  CALL FUNCTION 'BDC_OPEN_GROUP'                "< ###############OPEN >
       EXPORTING                                "<--####
            CLIENT = SY-MANDT                   "######
            GROUP  = P_SNAME                    "######
            KEEP   = CNS-CHECK_ON               "##############
            USER   = SY-UNAME                   "###ID
       EXCEPTIONS                               ">>##<<
            CLIENT_INVALID       = 1
            DESTINATION_INVALID  = 2
            GROUP_INVALID        = 3
            GROUP_IS_LOCKED      = 4
            HOLDDATE_INVALID     = 5
            INTERNAL_ERROR       = 6
            QUEUE_ERROR          = 7
            RUNNING              = 8
            SYSTEM_LOCK_ERROR    = 9
            USER_INVALID         = 10
            OTHERS               = 11.

  IF SY-SUBRC <> 0.                             "#############
    FLG-STOP = CNS-FLG_Y.                       "#######
    PERFORM GET_MSG USING CNS-MCLASS              "ZHRBPJP
                          '601'                   "#######
                          '' '' '' ''
                    CHANGING WK_MSG_CALL.         "#####
    WRITE /1 WK_MSG_CALL.                         "BDC_OPEN###
    STOP.
  ENDIF.
ENDFORM.                                        "BDC_OPEN
*&---------------------------------------------------------------------*
*&  Form  BDC-INS_SET  :  ######
*&        ##############################
*&        ######
*&---------------------------------------------------------------------*
FORM BDC-INS_SET.
  REFRESH: TAB_BDCDATA.
* ########
  PERFORM BDC_DYNPRO USING 'SAPMP50A'    '1000'.
  PERFORM BDC_FIELD: USING 'RP50G-PERNR' STR_BDC-PERNR,    "#####
***** Start(#001) ADD: 2004/04/10 K.Hiramoto
                     USING 'RP50G-BEGDA' STR_BDC-BEGDA,    "#####
                     USING 'RP50G-ENDDA' STR_BDC-ENDDA,    "#####
***** E n d(#001) ADD: 2004/04/10 K.Hiramoto
                     USING 'RP50G-CHOIC' '0143',           "IT
                     USING 'RP50G-SUBTY' '0001'.           "#####
  PERFORM BDC_OKCODE USING '=INS'.                         "##
  PERFORM BDC_DYNPRO USING 'MP014300'    '2000'.
  PERFORM BDC_FIELD: USING 'P0143-INSCC' STR_BDC-INSCC,    "########
                     USING 'P0143-BEGDA' STR_BDC-BEGDA,    "#####
                     USING 'P0143-ENDDA' STR_BDC-ENDDA,    "#####
                     USING 'P0143-INSNR' STR_BDC-INSNR,    "######
                     USING 'P0143-INSMP' STR_BDC-INSMP.    "#####
  PERFORM BDC_OKCODE USING '=UPD'.
ENDFORM.                                                   "BDC-INS_SET
*&---------------------------------------------------------------------*
*&  Form  BDC-COP_SET : #######
*&        ###############################
*&        ######
*&---------------------------------------------------------------------*
FORM BDC-COP_SET.
  REFRESH: TAB_BDCDATA.
* ########
  PERFORM BDC_DYNPRO USING 'SAPMP50A'    '1000'.
  PERFORM BDC_FIELD: USING 'RP50G-PERNR' STR_BDC-PERNR,    "#####
                     USING 'RP50G-CHOIC' '0143',           "IT
                     USING 'RP50G-SUBTY' '0001',           "#####
                     USING 'RP50G-OBJPS' STR_BDC-OBJPS.    "####
  PERFORM BDC_OKCODE USING '=COP'.                         "###
  PERFORM BDC_DYNPRO USING 'MP014300'    '2000'.
  PERFORM BDC_FIELD: USING 'P0143-INSCC' STR_BDC-INSCC,    "########
                     USING 'P0143-BEGDA' STR_BDC-BEGDA,    "#####
                     USING 'P0143-ENDDA' STR_BDC-ENDDA,    "#####
                     USING 'P0143-INSNR' STR_BDC-INSNR,    "######
                     USING 'P0143-INSMP' STR_BDC-INSMP.    "#####
  PERFORM BDC_OKCODE USING '=UPD'.
ENDFORM.                                                   "BDC-COP_SET
*&---------------------------------------------------------------------*
*&  Form  BDC-MOD_SET : ####
*&        ###################(####)####
*&        ##########
*&---------------------------------------------------------------------*
FORM BDC-MOD_SET.
  REFRESH: TAB_BDCDATA.
* ########
  PERFORM BDC_DYNPRO USING 'SAPMP50A'    '1000'.
  PERFORM BDC_FIELD: USING 'RP50G-PERNR' STR_BDC-PERNR,    "#####
                     USING 'RP50G-CHOIC' '0143',           "IT
                     USING 'RP50G-SUBTY' '0001',           "#####
                     USING 'RP50G-OBJPS' STR_BDC-OBJPS.    "####
  PERFORM BDC_OKCODE USING '=MOD'.                         "##
  PERFORM BDC_DYNPRO USING 'MP014300'    '2000'.
  PERFORM BDC_FIELD: USING 'P0143-BEGDA' STR_BDC-BEGDA,    "#####
                     USING 'P0143-ENDDA' STR_BDC-ENDDA.    "#####
  PERFORM BDC_OKCODE USING '=UPD'.
ENDFORM.                                                   "BDC-MOD_SET
*&---------------------------------------------------------------------*
*&  Form  BDC_DYNPRO  :  ##############
*&        #####################
*&---------------------------------------------------------------------*
*&        -->  $_IN_PROGRAM  ######
*&        -->  $_IN_DYNPRO   DYNPRO##
*&---------------------------------------------------------------------*
FORM BDC_DYNPRO
  USING VALUE($_IN_PROGRAM) TYPE BDCDATA-PROGRAM     "#####
        VALUE($_IN_DYNPRO)  TYPE BDCDATA-DYNPRO.     "####

  CLEAR STR_BDCDATA.
  STR_BDCDATA-PROGRAM   =  $_IN_PROGRAM.
  STR_BDCDATA-DYNPRO    =  $_IN_DYNPRO.
  STR_BDCDATA-DYNBEGIN  =  CNS-CHECK_ON.
  APPEND STR_BDCDATA TO TAB_BDCDATA.
ENDFORM.                                             "BDC_DYNPRO
*&---------------------------------------------------------------------*
*&  Form  BDC_FIELD  :  ############
*&        ##########################
*&---------------------------------------------------------------------*
*&        -->  $_IN_FNAM  ###
*&        -->  $_IN_FVAL  ####
*&---------------------------------------------------------------------*
FORM BDC_FIELD
  USING VALUE($_IN_FNAM) TYPE BDCDATA-FNAM           "##
        VALUE($_IN_FVAL) TYPE ANY.                   "####

  CLEAR STR_BDCDATA.
  STR_BDCDATA-FNAM  =  $_IN_FNAM.
  STR_BDCDATA-FVAL  =  $_IN_FVAL.
  APPEND STR_BDCDATA TO TAB_BDCDATA.
ENDFORM.                                             "BDC_FIELD
*&---------------------------------------------------------------------*
*&  Form  BDC_OKCODE  :  OK_CODE##
*&        OK_CODE###################
*&---------------------------------------------------------------------*
*&        -->  $_IN_OKCODE  OKCODE
*&---------------------------------------------------------------------*
FORM BDC_OKCODE
  USING VALUE($_IN_OKCODE) TYPE BDCDATA-FVAL.        "OK CODE

  CLEAR STR_BDCDATA.
  STR_BDCDATA-FNAM  =  CNS-OK_FNAM.
  STR_BDCDATA-FVAL  =  $_IN_OKCODE.
  APPEND STR_BDCDATA TO TAB_BDCDATA.
ENDFORM.                                             "BDC_OKCODE
*&---------------------------------------------------------------------*
*&  Form  BDC_INSERT  :  ###############
*&        #######'BDC_INSERT'######
*&---------------------------------------------------------------------*
FORM BDC_INSERT.
  CALL FUNCTION 'BDC_INSERT'                      "< #######INSERT >
       EXPORTING                                  "<--####
            TCODE             = CNS-T_CODE        "#############
       TABLES                                     "<<####>>
            DYNPROTAB         = TAB_BDCDATA       "###############
       EXCEPTIONS                                 ">>##<<
            INTERNAL_ERROR    = 1
            NOT_OPEN          = 2
            QUEUE_ERROR       = 3
            TCODE_INVALID     = 4
            PRINTING_INVALID  = 5
            POSTING_INVALID   = 6
            OTHERS            = 7.

  IF SY-SUBRC <> 0.                               "#######
    FLG-STOP = CNS-FLG_Y.                         "#######
    PERFORM GET_MSG USING CNS-MCLASS                "ZHRBPJP
                          '602'                     "#######
                          '' '' '' ''
                    CHANGING WK_MSG_CALL.           "#####
    WRITE /1 WK_MSG_CALL.                           "BDC_INSERT###
    STOP.
  ENDIF.
ENDFORM.                                          "BDC_INSERT
*&---------------------------------------------------------------------*
*&  Form  BDC_CLOSE  :  ##################
*&        #######'BDC_CLOSE_GROUP'######
*&---------------------------------------------------------------------*
FORM BDC_CLOSE.
  CALL FUNCTION 'BDC_CLOSE_GROUP'              "< ###############CLOSE >
    EXCEPTIONS                                 ">>##<<
      NOT_OPEN     = 1
      QUEUE_ERROR  = 2
      OTHERS       = 3.

  IF SY-SUBRC <> 0.                            "#############
    FLG-STOP = CNS-FLG_Y.                      "#######
    PERFORM GET_MSG USING CNS-MCLASS             "ZHRBPJP
                          '603'                  "#######
                          '' '' '' ''
                    CHANGING WK_MSG_CALL.        "#####
    WRITE /1 WK_MSG_CALL.                        "BDC_CLOSE###
    STOP.
  ENDIF.
ENDFORM.                                       "BDC_CLOSE
*&---------------------------------------------------------------------*
*&  Form  READ_T5J22 : #########
*&        ##########################
*&---------------------------------------------------------------------*
*&        -->$_IN_INSCC  #######
*&---------------------------------------------------------------------*
FORM READ_T5J22
     USING  VALUE($_IN_INSCC).                   "#######
  SELECT SINGLE * FROM T5J22                     "< ####### >##
         WHERE LANGU = SY-LANGU                  "#####
         AND   INSCC = $_IN_INSCC.               "#######
  IF SY-SUBRC <> 0.                              "########
    CLEAR T5J22.                                 "######
  ENDIF .
ENDFORM.                                                    "READ_T5J22
*&---------------------------------------------------------------------*
*&      Form  WRITE_TITLE
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->$_IN_TITLE  #####
*----------------------------------------------------------------------*
FORM WRITE_TITLE  USING    $_IN_TITLE.
  DATA: LWK_TITLE(100) TYPE C,
        LWK_YEAR(4)    TYPE C,                   "#
        LWK_MONTH(2)   TYPE C.                   "#

***** START(#101) ADD: 2005/10/01 K.Ikutaya
  DATA: LV_LEN      TYPE I,                        "#####
        LV_POS      TYPE I.                        "####
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

* #########
  MOVE: P_YYYYMM+0(4) TO LWK_YEAR,
        P_YYYYMM+4(2) TO LWK_MONTH.
* ###########
  CONCATENATE $_IN_TITLE LWK_YEAR CNS-LST_H02 LWK_MONTH CNS-LST_H03
              INTO LWK_TITLE.
***** START(#101) DEL: 2005/10/01 K.Ikutaya
* WRITE LWK_TITLE TO LWK_TITLE CENTERED.
***** E N D(#101) DEL: 2005/10/01 K.Ikutaya

***** START(#101) ADD: 2005/10/01 K.Ikutaya
* ########
  LV_LEN = CL_ABAP_LIST_UTILITIES=>DYNAMIC_OUTPUT_LENGTH( LWK_TITLE ).
  LV_POS = GC_STARTPOS  + ( GC_MAXLEN - LV_LEN ) / 2.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

* ####
**********  FORMAT COLOR COL_HEADING.
  WRITE:/1(170) SPACE,
         01  CNS-LST_H05,                        "PROGRAM-ID#
         13  SY-REPID,
***** START(#101) DEL: 2005/10/01 K.Ikutaya
*        36  LWK_TITLE,
***** E N D(#101) DEL: 2005/10/01 K.Ikutaya
***** START(#101) ADD: 2005/10/01 K.Ikutaya
         AT LV_POS LWK_TITLE,
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
         141 CNS-LST_H06,                        "####
         149 SY-DATUM USING EDIT MASK '____/__/__',
         161 CNS-LST_H04,                        "PAGE:
         167 SY-PAGNO NO-SIGN.
**********  FORMAT COLOR OFF.

  SKIP.
ENDFORM.                    " WRITE_TITLE
*&---------------------------------------------------------------------*
*&      Form  INITIAL_SET
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM INITIAL_SET .
  MOVE: CNS-E001 TO  WK_001,                "###########
        CNS-P01  TO  WK_P01,                "#######
        CNS-P02  TO  WK_P02,                "###
        CNS-P03  TO  WK_P03,                "###

*****START(#002) DEL:2004/08/04 M.ONO
*        CNS-P04  TO  WK_P04,                "########
*        CNS-P05  TO  WK_P05,                "PC
*        CNS-P06  TO  WK_P06,                "UNIX
*****END  (#002) DEL:2004/08/04 M.ONO

*****START(#002) ADD:2004/08/04 M.ONO
        CNS-P04  TO  WK_P04,                "########
        CNS-P05  TO  WK_P05,                "PC
        CNS-P06  TO  WK_P06,                "R/3####
*****END  (#002) ADD:2004/08/04 M.ONO

        CNS-P10  TO  WK_P10,                "#######
        CNS-P11  TO  WK_P11,                "######
        CNS-P12  TO  WK_P12,                "#####
        CNS-P13  TO  WK_P13,                "####
        CNS-P14  TO  WK_P14,                "#####
        CNS-P15  TO  WK_P15,                "#######
        CNS-P16  TO  WK_P16,                "##########
        CNS-P17  TO  WK_P17,                "######
        CNS-P18  TO  WK_P18,                "#####
        CNS-P19  TO  WK_P19.                "######

***** START(#101) ADD: 2005/10/01 K.Ikutaya
* ##########
  SELECT SINGLE CPCODEPAGE
  FROM ZHRBPJPT_CDPAGE INTO GV_CDPAGE
  WHERE ZZFLGCP = GC_X.

  IF SY-SUBRC = 0.
    P_ICDPG = GV_CDPAGE.
  ELSE.
    MESSAGE I607(ZHRBPJP) WITH TEXT-I99.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

ENDFORM.                    " INITIAL_SET
*&---------------------------------------------------------------------*
*&       FORM GET_MSG                                                  *
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*  --> $_in_msgid   #####ID
*  --> $_in_msgno   #####NO
*  --> $_in_msgv1   #######1
*  --> $_in_msgv2   #######2
*  --> $_in_msgv3   #######3
*  --> $_in_msgv4   #######4
* <--  $_ot_text    ##########
*----------------------------------------------------------------------*
FORM GET_MSG USING      $_IN_MSGID          "#####ID
                        $_IN_MSGNO          "#####NO
                        $_IN_MSGV1          "&1
                        $_IN_MSGV2          "&2
                        $_IN_MSGV3          "&3
                        $_IN_MSGV4          "&4
             CHANGING   $_OT_TEXT.          "#######
*
  DATA LWK_TEXT(255) TYPE C.
*
  CALL FUNCTION 'MESSAGE_TEXT_BUILD'
    EXPORTING
      MSGID               = $_IN_MSGID      "#####ID
      MSGNR               = $_IN_MSGNO      "#####NO
      MSGV1               = $_IN_MSGV1      "&1
      MSGV2               = $_IN_MSGV2      "&2
      MSGV3               = $_IN_MSGV3      "&3
      MSGV4               = $_IN_MSGV4      "&4
    IMPORTING
      MESSAGE_TEXT_OUTPUT = LWK_TEXT.

  $_OT_TEXT = LWK_TEXT.
*
ENDFORM.                    " GET_MSG
*&---------------------------------------------------------------------*
*&      Form  NUMERIC_CHECK
*&---------------------------------------------------------------------*
*       NUMERIC CHECK
*----------------------------------------------------------------------*
*      -->$_IN_INSMP  ########
*----------------------------------------------------------------------*
FORM NUMERIC_CHECK  USING  $_IN_INSMP.
  DATA: LWK_HTYPE  TYPE DD01V-DATATYPE.
* ########
  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      STRING_IN = $_IN_INSMP
    IMPORTING
      HTYPE     = LWK_HTYPE.
  IF LWK_HTYPE <> CNS-NUMERIC.              "#######
    FLG-STOP = CNS-FLG_Y.
    PERFORM GET_MSG
            USING    CNS-MCLASS_PY
                     '618'
                     '' '' '' ''
            CHANGING WK_MSG_CALL.
    WRITE /1 WK_MSG_CALL.
* #########(#########)
    STOP.
  ENDIF.
ENDFORM.                    " NUMERIC_CHECK
