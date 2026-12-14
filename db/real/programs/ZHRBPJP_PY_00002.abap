*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PY_00002
*&
*&---------------------------------------------------------------------*
*& ##############
*& ###    #YASUKO SATO
*& ####  #2003/12/10
*& ####  #XXX-XXXXX-XXXXXX
*& ####  #XXXXX
*&---------------------------------------------------------------------*
*& ####&
*&   PCL2/####RJ################
*&   ###############################
*&   ############
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2003/12/10              Y.SATO
*& #001  2004/08/30  VISK900098  Y.MACHIDA ######
*& #002  2004/08/30  VISK900157  S.HABU    #############
*                                          ############
*& #101  2005/10/01  VISK900691  D.Hayashi  Unicode##
*&---------------------------------------------------------------------*
REPORT ZHRBPJP_PY_00002 NO STANDARD PAGE HEADING
                        LINE-SIZE   170
                        LINE-COUNT  58(1)
                        USING DATABASE PNPCE.

*&---------------------------------------------------------------------*
*  ##NCLUDE##
*&---------------------------------------------------------------------*
* Cluster import internal table
INCLUDE RPCFTB00.                                "PCL#####
INCLUDE RPPPXD00.                                "PCL#####
INCLUDE RPPPXD10.                                "PCL#####
INCLUDE RPC2RJJ0.                                "####RJ#####
INCLUDE RPC2CD09.                                "####CU#####



*&---------------------------------------------------------------------*
*  ######
*&---------------------------------------------------------------------*
*---------------------------------------------*
*  ######
*---------------------------------------------*
TABLES: PERNR.
NODES:  PERAS.
* Infotypes

***** START(#001) DEL: 2004/08/30 Y.MACHIDA
*INFOTYPES: 0000                                  "#######
*           VALID FROM 19000101 TO 99991231,
*           0001                                  "####
*           VALID FROM 19000101 TO 99991231,
*           0002.                                 "####
***** E N D(#001) DEL: 2004/08/30 Y.MACHIDA

***** START(#001) ADD: 2004/08/30 Y.MACHIDA
INFOTYPES: 0000,                                 "#######
           0001,                                 "####
           0002.                                 "####
***** E N D(#001) ADD: 2004/08/30 Y.MACHIDA

*---------------------------------------------*
*  ####
*---------------------------------------------*
* ########
TYPES: BEGIN OF TYP_RT,
         PERNR  TYPE PERNR-PERNR,
         SEQNR  TYPE PC261-SEQNR,
         FPPER  TYPE PC261-FPPER,                "########
         LGART  TYPE PC207-LGART,
         BETRG  TYPE PC207-BETRG,
       END   OF TYP_RT.

* #####
TYPES: BEGIN OF TYPE_FG,
        WERKS      TYPE  P0001-WERKS,            "####
        BTRTL      TYPE  P0001-BTRTL,            "######
        BTEXT      TYPE  T001P-BTEXT,            "##########
        ORGEH      TYPE  P0001-ORGEH,            "######
        PERNR      TYPE  PERNR-PERNR,            "#####
        ENAME      TYPE  PERNR-ENAME,            "##
        FPPER      TYPE  PC261-FPPER,            "###
        LGART      TYPE  PC207-LGART,            "WageType
        BETRG_A    TYPE  PC207-BETRG,            "####
        BETRG_B    TYPE  PC207-BETRG,            "####
        BETRG_S    TYPE  PC207-BETRG,            "##
***** Start(#002) ADD: 2004/08/30 S.HABU
        BUKRS      TYPE  P0001-BUKRS,            "#####
***** E n d(#002) ADD: 2004/08/30 S.HABU
      END OF TYPE_FG.

*---------------------------------------------*
*  ########
*---------------------------------------------*
* ##########
DATA: TAB_EVP      TYPE STANDARD TABLE OF PC261 INITIAL SIZE 100.

* #############(AFTER)
DATA: TAB_IN_EVP_A TYPE STANDARD TABLE OF PC261 INITIAL SIZE 100.

* #############(BEFORE)
DATA: TAB_IN_EVP_B TYPE STANDARD TABLE OF PC261 INITIAL SIZE 100.

* #########(AFTER)
DATA: TAB_RT_A     TYPE STANDARD TABLE OF TYP_RT INITIAL SIZE 100.

* #########(BEFORE)
DATA: TAB_RT_B     TYPE STANDARD TABLE OF TYP_RT INITIAL SIZE 100.

* ##########(####### RP_HIRE_FIRE)
DATA: TAB_PHIFI    TYPE STANDARD TABLE OF PHIFI INITIAL SIZE 100.



*---------------------------------------------*
*  #########
*---------------------------------------------*
* ##########
DATA: STR_EVP      TYPE PC261.

* #############(AFTER)
DATA: STR_IN_EVP_A TYPE PC261.

* #############(BEFORE)
DATA: STR_IN_EVP_B TYPE PC261.

* #########(AFTER)
DATA: STR_RT_A     TYPE TYP_RT.

* #########(BEFORE)
DATA: STR_RT_B     TYPE TYP_RT.

* ######
DATA: STR_FG       TYPE TYPE_FG.

*---------------------------------------------*
*  ########
*---------------------------------------------*
FIELD-GROUPS: HEADER,
              DATA.
INSERT STR_FG-BTRTL STR_FG-ORGEH STR_FG-PERNR STR_FG-WERKS
       STR_FG-LGART STR_FG-FPPER              INTO   HEADER.
***** Start(#002) DEL: 2004/08/30 S.HABU
*INSERT STR_FG-BTEXT STR_FG-BETRG_A STR_FG-BETRG_B
*       STR_FG-BETRG_S STR_FG-ENAME            INTO   DATA.
***** E n d(#002) DEL: 2004/08/30 S.HABU
***** Start(#002) DEL: 2004/08/30 S.HABU
INSERT STR_FG-BTEXT STR_FG-BETRG_A STR_FG-BETRG_B
       STR_FG-BETRG_S STR_FG-ENAME STR_FG-BUKRS  INTO   DATA.
***** E n d(#002) DEL: 2004/08/30 S.HABU

*---------------------------------------------*
*  ######
*---------------------------------------------*
DATA: CNT_SEL(5)   TYPE P,                       "#########
      CNT_GYO(10)  TYPE P.                       "######

*---------------------------------------------*
*  ########
*---------------------------------------------*
RP-LOWDATE-HIGHDATE.
CONSTANTS:
      CNS_OK(01)          TYPE C
                          VALUE '1',
      CNS_S(01)           TYPE C
                          VALUE '/',
      CNS_CLASS(04)       TYPE N
                          VALUE '1234',
      CNS_P_CLASS(07)     TYPE C
                          VALUE 'P_CLASS',
      CNS_CURR_TYPE(03)   TYPE C
                          VALUE 'JPY',
      CNS_Y(02)           TYPE C
                          VALUE '#',
      CNS_M(04)           TYPE C
                          VALUE '##',
***** START(#001) ADD: 2004/08/30 Y.MACHIDA
      CNS_BEGDA           TYPE D
                          VALUE '18000101',
      CNS_ENDDA           TYPE D
                          VALUE '99991231',
***** E N D(#001) ADD: 2004/08/30 Y.MACHIDA
      CNS_01(12)          TYPE C
                          VALUE '####  #',
      CNS_02(12)          TYPE C
                          VALUE '####  #',
      CNS_03(16)          TYPE C
                          VALUE '#######',
      CNS_04(12)          TYPE C
                          VALUE '######',
*      CNS_05(12)          TYPE C
*                          VALUE '########',
      CNS_06(10)          TYPE C
                          VALUE '#####',
      CNS_07(04)          TYPE C
                          VALUE '##',
      CNS_08(04)          TYPE C
                          VALUE '##',
      CNS_09(08)          TYPE C
                          VALUE '####',
      CNS_10(08)          TYPE C
                          VALUE '####',
      CNS_11(06)          TYPE C
                          VALUE '###',
      CNS_12(06)          TYPE C
                          VALUE '###',
      CNS_13(08)          TYPE C
                          VALUE '####',
      CNS_14(06)          TYPE C
                          VALUE '###',
      CNS_15(08)          TYPE C
                          VALUE '####',
      CNS_SEL(13)         TYPE C
                          VALUE '######',
      CNS_KEN(02)         TYPE C
                          VALUE '#',
      CNS_LGART           TYPE DFIES-FIELDNAME
                          VALUE 'LGART',
      CNS_T512T(05)       TYPE C
                          VALUE 'T512T',
      CNS_LGTXT(05)       TYPE C
                          VALUE 'LGTXT',
      CNS_ABK(03)         TYPE C
                          VALUE 'ABK',           "####UNIT
      CNS_MOL(03)         TYPE C
                          VALUE 'MOL',           "###
      CNS_JPN(02)         TYPE C
                          VALUE '22',            "##
      CNS_FORMAT_NAME     TYPE T522F-FORMT
                          VALUE '01',            "########
      CNS_SRTZA_A(01)     TYPE C
                          VALUE 'A',             "####
      CNS_SRTZA_P(01)     TYPE C
                          VALUE 'P',
      CNS_SRTZA_O(01)     TYPE C
                          VALUE 'O',
      CNS_LT(02)          TYPE C
                          VALUE 'LT',
      CNS_GT(02)          TYPE C
                          VALUE 'GT',
      CNS_EQ(02)          TYPE C
                          VALUE 'EQ',
***** Start(#101) ADD: 2005/10/01 D.Hayashi
      CNS_LENGTH_24       TYPE  I
                          VALUE '24'.          "########
***** E n d(#101) ADD: 2005/10/01 D.Hayashi


*---------------------------------------------*
*  ####
*---------------------------------------------*
DATA: BEGIN OF WK,
  MOLGA           TYPE T001P-MOLGA,        "###
  BUKRS           TYPE P0001-BUKRS,        "#####
  BEGDA           TYPE SY-DATUM,           "#####
  ENDDA           TYPE SY-DATUM,           "#####
  ENAME           TYPE PERNR-ENAME,        "#####
  WERKS           TYPE P0001-WERKS,        "####
  NAME1           TYPE T500P-NAME1,        "########
  BTRTL           TYPE P0001-BTRTL,        "######
  BTEXT           TYPE T001P-BTEXT,        "########
  LGTXT           TYPE T512T-LGTXT,        "######
  STEXT(160)      TYPE C,                  "##########
  HIREDATE        TYPE D,                  "###
  FIREDATE        TYPE D,                  "###
  MESSAGE(100)    TYPE C,                  "#####
  YM(12)          TYPE C,                  "######
END OF WK.

*---------------------------------------------*
*  #####
*---------------------------------------------*
DATA: FLG_HEAD(01)  TYPE C,                      "##########
      FLG_WT(01)    TYPE C,                      "#######
      FLG_PERNR(01) TYPE C.                      "########


*&---------------------------------------------------------------------*
*  ######
*&---------------------------------------------------------------------*
* ####
SELECTION-SCREEN BEGIN OF BLOCK ADD_INFO
                 WITH FRAME TITLE TEXT-001.
* #######
SELECT-OPTIONS   P_WT FOR T512T-LGART OBLIGATORY NO INTERVALS.
* ########
***** Start(#002) DEL: 2004/08/30 S.HABU
*PARAMETERS : P_CLASS TYPE NUM1 DEFAULT 1.
***** E n d(#002) DEL: 2004/08/30 S.HABU
SELECTION-SCREEN END   OF BLOCK ADD_INFO.

*&---------------------------------------------------------------------*
*  ##INCLUDE####
*&---------------------------------------------------------------------*
INCLUDE RPPPXM00.

*&---------------------------------------------------------------------*
*  ## ##########
*&---------------------------------------------------------------------*
INCLUDE ZHRBPJPIN_00001.

*&---------------------------------------------------------------------*
*  #####
*&---------------------------------------------------------------------*
*---------------------------------------------*
*  INITIALIZATION
*---------------------------------------------*
INITIALIZATION.

* ########## #######
  GET PARAMETER ID CNS_ABK FIELD PNPXABKR.

* ###
  GET PARAMETER ID CNS_MOL FIELD WK-MOLGA.
  IF WK-MOLGA IS INITIAL.
    WK-MOLGA = CNS_JPN.
  ENDIF.

*---------------------------------------------*
*  AT SELECTION-SCREEN
*---------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_WT-LOW.
* #######
  PERFORM HELP_VIEW USING P_WT-LOW.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_WT-HIGH.
* #######
  PERFORM HELP_VIEW USING P_WT-HIGH.

AT SELECTION-SCREEN.
* ##############
***** Start(#002) DEL: 2004/08/30 S.HABU
*  IF P_CLASS NA CNS_CLASS.
*    SET CURSOR FIELD CNS_P_CLASS.
*    MESSAGE E600(ZHRBPJP_PD).
*    "######1#4#########
*  ENDIF.
***** E n d(#002) DEL: 2004/08/30 S.HABU

*---------------------------------------------*
*  START-OF-SELECTION
*---------------------------------------------*
START-OF-SELECTION.

* SAP#######
  SET PARAMETER ID CNS_ABK FIELD PNPXABKR.

***** START(#001) ADD: 2004/08/30 Y.MACHIDA
  PN-BEGDA = CNS_BEGDA.                        "#####
  PN-ENDDA = CNS_ENDDA.                        "#####
***** E N D(#001) ADD: 2004/08/30 Y.MACHIDA

GET PERAS.

* ###
  PERFORM INIT_INFOTYPES.
* ################
  PERFORM GET_HIRE_FIRE.
* ################
  PERFORM SET_DATE.
* ##########
  PERFORM READ_INFOTYPES.
* ####RJ######
  PERFORM IMP_RGDIR.
* ######
  PERFORM SELECT_EVP.
* ####RJ###
  PERFORM IMP_RJ.
* ########
  PERFORM EDIT_FG.

*---------------------------------------------*
*  END-OF-SELECTION
*---------------------------------------------*
END-OF-SELECTION.

* ##########0####
  IF CNT_SEL = 0.
    FLG_HEAD = CNS_OK.                           "##########
    MESSAGE E001(ZHRBPJP) INTO WK-MESSAGE.
    "##############
    SKIP 2.
    WRITE: /001 WK-MESSAGE.
    RETURN.
  ELSE.
* ######
    PERFORM WRITE_LISTING.
  ENDIF.

* ######
  PERFORM PRINT_CNT.

*---------------------------------------------*
*  TOP-OF-PAGE
*---------------------------------------------*
TOP-OF-PAGE.

* #######
  PERFORM WRITE_HEADER.

* #######
  IF FLG_HEAD IS INITIAL.
    PERFORM WRITE_LIST_HEADER.
  ENDIF.

*---------------------------------------------*
*  END-OF-PAGE
*---------------------------------------------*
END-OF-PAGE.

  IF FLG_PERNR <> CNS_OK.
    SKIP TO LINE 55.
    WRITE:SY-ULINE.
  ENDIF.

*&---------------------------------------------------------------------*
*&      Form  INIT_INFOTYPES
*&---------------------------------------------------------------------*
*       ###
*----------------------------------------------------------------------*
FORM INIT_INFOTYPES.

* #######
  CLEAR: P0000,                                  "#######
         P0001,                                  "####
         P0002.                                  "#######

* ######
  REFRESH: TAB_EVP,
           TAB_IN_EVP_A,

           TAB_IN_EVP_B,
           TAB_RT_A,
           TAB_RT_B,
           TAB_PHIFI.

* ###
  CLEAR: STR_EVP,
         STR_IN_EVP_A,
         STR_IN_EVP_B,
         STR_RT_A,
         STR_RT_B,
         STR_FG.

*########
  RP-INIT-BUFFER.

ENDFORM.                    " INIT_INFOTYPES
*&---------------------------------------------------------------------*
*&      Form  GET_HIRE_FIRE
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM GET_HIRE_FIRE.

  CLEAR: WK-HIREDATE, WK-FIREDATE.

* ############
  CALL FUNCTION 'RP_HIRE_FIRE'
    EXPORTING
      BEG       = LOW-DATE                                  "1800/01/01
      END       = HIGH-DATE                                 "9999/12/31
    IMPORTING
      FIRE_DATE = WK-FIREDATE                    "###
      HIRE_DATE = WK-HIREDATE                    "###
    TABLES
      PPHIFI    = TAB_PHIFI
      PP0000    = P0000
      PP0001    = P0001.

ENDFORM.                    "GET_HIRE_FIRE
*&---------------------------------------------------------------------*
*&      Form  READ_INFOTYPES
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM READ_INFOTYPES.

* ####
  RP_PROVIDE_FROM_LAST P0001 SPACE WK-BEGDA WK-ENDDA.
  IF PNP-SW-FOUND <> CNS_OK.
    REJECT.                                      "######
  ENDIF.

* ####
  RP_PROVIDE_FROM_LAST P0002 SPACE WK-BEGDA WK-ENDDA.
  IF PNP-SW-FOUND <> CNS_OK.
    REJECT.                                     "######
  ENDIF.

ENDFORM.                    "READ_INFOTYPES
*&---------------------------------------------------------------------*
*&      Form  IMP_RGDIR
*&---------------------------------------------------------------------*
*       RGDIR/EVP##
*----------------------------------------------------------------------*
FORM IMP_RGDIR.

  DATA: LC_PAPER(06) TYPE C.
  CLEAR: LC_PAPER.

  LC_PAPER = PN-PAPER.

* ####RJ#######
  CD-KEY-PERNR  =  PERNR-PERNR.                  "#####
  RP-IMP-C2-CU.                                  "RGDIR GET
  IF RP-IMP-CD-SUBRC <> 0.
    REJECT.                                      "######
  ENDIF.

* #####################
  CALL FUNCTION 'CD_SELECT_INPER'
    EXPORTING
      INPER_LOW  = LC_PAPER                      "######
      INPER_HIGH = LC_PAPER
    TABLES
      IN_RGDIR   = RGDIR                    "#############
      OUT_RGDIR  = TAB_EVP.                      "#########

ENDFORM.                           "IMP_RGDIR
*&---------------------------------------------------------------------*
*&      Form  SELECT_EVP
*&---------------------------------------------------------------------*
*       ###############(TAB_IN_EVP_A)
*----------------------------------------------------------------------*
FORM SELECT_EVP.

  DATA: L_P1(1) TYPE C,                          "#############
        L_P2(1) TYPE C.                          "#############
  CLEAR: L_P1, L_P2.

* ##############TAB_IN_EVP_A###
  LOOP AT TAB_EVP INTO STR_EVP
                  WHERE INPER =  PN-PAPER        "#######
                  AND   FPPER <> PN-PAPER        "#######
                  AND   PAYTY IS INITIAL         "##########
                  AND   PAYID IS INITIAL.        "##########
    MOVE-CORRESPONDING STR_EVP TO STR_IN_EVP_A.
    APPEND        STR_IN_EVP_A TO TAB_IN_EVP_A.
  ENDLOOP.

* #################################
  LOOP AT TAB_IN_EVP_A INTO STR_IN_EVP_A.
* ##############################
    CASE STR_IN_EVP_A-SRTZA.                     "#########
      WHEN CNS_SRTZA_A.
        L_P1 = CNS_SRTZA_P.
        L_P2 = CNS_SRTZA_A.
      WHEN CNS_SRTZA_P.
        L_P1 = CNS_SRTZA_O.
        L_P2 = CNS_SRTZA_P.
      WHEN CNS_SRTZA_O.
        L_P1 = CNS_SRTZA_O.
        L_P2 = CNS_SRTZA_O.
    ENDCASE.
* #################(TAB_IN_EVP_B)
    PERFORM SELECT_EVP_B USING L_P1
    "#################
                               L_P2.
    "#################
  ENDLOOP.

* ######
  SORT TAB_IN_EVP_B ASCENDING BY SEQNR.

ENDFORM.                                "SELECT_EVP
*&---------------------------------------------------------------------*
*&      Form  SELECT_EVP_B
*&---------------------------------------------------------------------*
*       ###############(TAB_IN_EVP_B)
*----------------------------------------------------------------------*
*      -->$_IN_P1  ##########1(#############)
*      -->$_IN_P2  ##########2(#############)
*----------------------------------------------------------------------*
FORM SELECT_EVP_B USING $_IN_P1
                        $_IN_P2.
  CLEAR:   STR_EVP.
  REFRESH: TAB_EVP.

* ######################
  CALL FUNCTION 'CD_SELECT_SRTZA'
    EXPORTING
      RECORD_TYPE = $_IN_P1                 "#########
    TABLES
      IN_RGDIR    = RGDIR                   "#############
      OUT_RGDIR   = TAB_EVP.                "#########

  CASE $_IN_P2.
* #################'A'(###)###
    WHEN CNS_SRTZA_A.
* TAB_EVP############'P'(###)####(1#)###
      LOOP AT TAB_EVP INTO STR_EVP
                      WHERE FPPER = STR_IN_EVP_A-FPPER
                                            "###########
                      AND   PAYTY IS INITIAL
                      AND   PAYID IS INITIAL.
        MOVE-CORRESPONDING STR_EVP TO STR_IN_EVP_B.
        APPEND STR_IN_EVP_B TO TAB_IN_EVP_B.
        EXIT.
      ENDLOOP.

* #################'P'(###)###
    WHEN CNS_SRTZA_P.
      SORT TAB_EVP DESCENDING BY FPPER SEQNR.    "##
* TAB_EVP############'O'(###)#######
      LOOP AT TAB_EVP INTO STR_EVP
                      WHERE FPPER = STR_IN_EVP_A-FPPER
                      AND   PAYTY IS INITIAL
                      AND   PAYID IS INITIAL.
        MOVE-CORRESPONDING STR_EVP TO STR_IN_EVP_B.
        APPEND STR_IN_EVP_B TO TAB_IN_EVP_B.
        EXIT.
      ENDLOOP.

* #################'0'(###)###
    WHEN CNS_SRTZA_O.
      SORT TAB_EVP DESCENDING BY FPPER SEQNR.    "##
* TAB_EVP############'O'(###)#######
* ##############################
* TAB_EVP####
      LOOP AT TAB_EVP INTO STR_EVP
                      WHERE INPER >= PN-PAPER.   "########
        DELETE TABLE TAB_EVP FROM STR_EVP.
      ENDLOOP.

* TAB_EVP######################
      LOOP AT TAB_EVP INTO STR_EVP
                      WHERE FPPER = STR_IN_EVP_A-FPPER
                                                 "########
                      AND   PAYTY IS INITIAL
                      AND   PAYID IS INITIAL.
        MOVE-CORRESPONDING STR_EVP TO STR_IN_EVP_B.
        APPEND STR_IN_EVP_B TO TAB_IN_EVP_B.
        EXIT.
      ENDLOOP.
  ENDCASE.

ENDFORM.                       "SELECT_EVP_B
*&---------------------------------------------------------------------*
*&      Form  IMP_RJ
*&---------------------------------------------------------------------*
*       ####RJ###&########
*----------------------------------------------------------------------*
FORM IMP_RJ.

  RX-KEY-PERNR = PERNR-PERNR.                    "#####

* ########LOOP#################
  LOOP AT TAB_IN_EVP_A INTO STR_IN_EVP_A.
    RX-KEY-SEQNO = STR_IN_EVP_A-SEQNR.           "##
    RP-IMP-C2-RJ.
    IF RP-IMP-RJ-SUBRC <> 0.
      REJECT.                                    "######
    ENDIF.

    CLEAR: STR_RT_A.
* ########################TAB_RT_A###
    LOOP AT RT WHERE LGART IN P_WT.
      STR_RT_A-PERNR = PERNR-PERNR.              "#####
      STR_RT_A-SEQNR = STR_IN_EVP_A-SEQNR.       "##
      STR_RT_A-FPPER = STR_IN_EVP_A-FPPER.       "########
      STR_RT_A-LGART = RT-LGART.                 "#######
      STR_RT_A-BETRG = RT-BETRG.                 "##
      COLLECT STR_RT_A INTO TAB_RT_A.
    ENDLOOP.
  ENDLOOP.

* ########LOOP#################
  LOOP AT TAB_IN_EVP_B INTO STR_IN_EVP_B.
    RX-KEY-SEQNO = STR_IN_EVP_B-SEQNR.
    RP-IMP-C2-RJ.
    IF RP-IMP-RJ-SUBRC <> 0.
      REJECT.                                    "######
    ENDIF.

    CLEAR: STR_RT_B.
* ########################TAB_RT_B###
    LOOP AT RT WHERE LGART IN P_WT.
      STR_RT_B-PERNR = PERNR-PERNR.              "#####
      STR_RT_B-SEQNR = STR_IN_EVP_B-SEQNR.       "##
      STR_RT_B-FPPER = STR_IN_EVP_B-FPPER.       "########
      STR_RT_B-LGART = RT-LGART.                 "#######
      STR_RT_B-BETRG = RT-BETRG.                 "##
      COLLECT STR_RT_B INTO TAB_RT_B.
    ENDLOOP.
  ENDLOOP.

ENDFORM.                            "IMP_RJ
*&---------------------------------------------------------------------*
*&      Form  EDIT_FG
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM EDIT_FG.

  DATA: L_IDX_A       TYPE P,                    "###(TAB_RT_A)
        L_IDX_B       TYPE P,                    "###(TAB_RT_B)
        L_P(02)       TYPE C,                    "#########
        L_END_A(01)   TYPE C,                    "##########
        L_END_B(01)   TYPE C,                    "##########
        L_KEY_A(10)   TYPE C,                    "KEY###
        L_KEY_B(10)   TYPE C.                    "KEY###

  CLEAR: CNT_GYO,                                "######
         L_IDX_A, L_IDX_B,
         L_P,
         L_END_A, L_END_B,
         L_KEY_A, L_KEY_B.

  L_IDX_A = 1.
  L_IDX_B = 1.

* ####################:###########
  SORT TAB_RT_A ASCENDING BY SEQNR LGART.        "###RT####
  SORT TAB_RT_B ASCENDING BY SEQNR LGART.        "###RT####

* #################
  READ TABLE TAB_RT_A INTO STR_RT_A INDEX L_IDX_A.
  READ TABLE TAB_RT_B INTO STR_RT_B INDEX L_IDX_B.

* #######
  PERFORM EDIT_NAME.

* ###&##### #######
  DO.
* #########
* #########
    L_KEY_A+0(6) = STR_RT_A-FPPER.               "########
    L_KEY_A+6(4) = STR_RT_A-LGART.               "#######
* #########
    L_KEY_B+0(6) = STR_RT_B-FPPER.               "########
    L_KEY_B+6(4) = STR_RT_B-LGART.               "#######

* ######### # #########
    IF L_KEY_A < L_KEY_B.
      L_P = CNS_LT.
* ##############
      PERFORM SET_FG USING L_P.
      L_IDX_A = L_IDX_A + 1.
      READ TABLE TAB_RT_A INTO STR_RT_A INDEX L_IDX_A.
      IF SY-SUBRC <> 0.
        L_END_A = CNS_OK.                        "###########
      ENDIF.
    ENDIF.
* ######### # #########
    IF L_KEY_A > L_KEY_B.
      L_P = CNS_GT.
* ##############
      PERFORM SET_FG USING L_P.
      L_IDX_B = L_IDX_B + 1.
      READ TABLE TAB_RT_B INTO STR_RT_B INDEX L_IDX_B.
      IF SY-SUBRC <> 0.
        L_END_B = CNS_OK.                        "###########
      ENDIF.
    ENDIF.
* ######### # #########
    IF L_KEY_A = L_KEY_B.
      L_P = CNS_EQ.
* ##############
      PERFORM SET_FG USING L_P.
      L_IDX_A = L_IDX_A + 1.
      L_IDX_B = L_IDX_B + 1.
      READ TABLE TAB_RT_A INTO STR_RT_A INDEX L_IDX_A.
      IF SY-SUBRC <> 0.
        L_END_A = CNS_OK.                        "###########
      ENDIF.
      READ TABLE TAB_RT_B INTO STR_RT_B INDEX L_IDX_B.
      IF SY-SUBRC <> 0.
        L_END_B = CNS_OK.                        "###########
      ENDIF.
    ENDIF.

* DO#####
    IF  L_END_A = CNS_OK
    AND L_END_B = CNS_OK.
      EXIT.                                      "##DO######
    ENDIF.

* ###########
    IF  L_END_A = CNS_OK
    AND L_END_B IS INITIAL.
      L_P = CNS_GT.
      DO.
* ##############
        PERFORM SET_FG USING L_P.
        L_IDX_B = L_IDX_B + 1.
        READ TABLE TAB_RT_B INTO STR_RT_B INDEX L_IDX_B.
        IF SY-SUBRC <> 0.
          L_END_B = CNS_OK.
          EXIT.                                  "##DO######
        ENDIF.
      ENDDO.
      EXIT.                                      "##DO######
    ENDIF.

* ###########
    IF  L_END_A IS INITIAL
    AND L_END_B = CNS_OK.
      L_P = CNS_LT.
      DO.
* ##############
        PERFORM SET_FG USING L_P.
        L_IDX_A = L_IDX_A + 1.
        READ TABLE TAB_RT_A INTO STR_RT_A INDEX L_IDX_A.
        IF SY-SUBRC <> 0.
          L_END_A = CNS_OK.
          EXIT.                                  "##DO######
        ENDIF.
      ENDDO.
      EXIT.                                      "##DO######
    ENDIF.
  ENDDO.

  IF CNT_GYO <> 0.                               "######
    CNT_SEL = CNT_SEL + 1.                       "#########
  ENDIF.

ENDFORM.                                         "EDIT_FG
*&---------------------------------------------------------------------*
*&      Form  SET_FG
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM SET_FG USING P1.

  DATA: LWK_BETRG TYPE PC207-BETRG.              "##

  CLEAR: STR_FG,
         LWK_BETRG.

  STR_FG-PERNR = PERNR-PERNR.                    "#####
  STR_FG-WERKS = P0001-WERKS.                    "####
  STR_FG-BTRTL = P0001-BTRTL.                    "######
  STR_FG-ORGEH = P0001-ORGEH.                    "######
***** Start(#101) ADD: 2005/10/01 D.Hayashi
  PERFORM TEXT-SPLIT USING    WK-ENAME           "##W######
                              CNS_LENGTH_24
                     CHANGING STR_FG-ENAME.
***** E n d(#101) ADD: 2005/10/01 D.Hayashi

*STR_FG-ENAME = WK-ENAME.                       "##
  STR_FG-BTEXT = T001P-BTEXT.                    "##########
***** Start(#002) ADD: 2004/08/30 S.HABU
  STR_FG-BUKRS = P0001-BUKRS.                    "#####
***** E n d(#002) ADD: 2004/08/30 S.HABU

  CASE P1.
* ###########(#########0###)
    WHEN CNS_LT.
      LWK_BETRG = STR_RT_A-BETRG.                "####
      IF LWK_BETRG <> 0.
        STR_FG-FPPER   = STR_RT_A-FPPER.         "########
        STR_FG-LGART   = STR_RT_A-LGART.         "#######
        STR_FG-BETRG_A = STR_RT_A-BETRG.         "#####
        STR_FG-BETRG_S = LWK_BETRG.              "##
        EXTRACT DATA.
      ENDIF.

* ###########(#########0###)
    WHEN CNS_GT.
      LWK_BETRG = 0 - STR_RT_B-BETRG.            "####
      IF LWK_BETRG <> 0.
        STR_FG-FPPER   = STR_RT_B-FPPER.         "########
        STR_FG-LGART   = STR_RT_B-LGART.         "#######
        STR_FG-BETRG_B = STR_RT_B-BETRG.         "#####
        STR_FG-BETRG_S = LWK_BETRG.              "##
        EXTRACT DATA.
      ENDIF.

* #######
    WHEN CNS_EQ.
      LWK_BETRG = STR_RT_A-BETRG - STR_RT_B-BETRG. "##
      IF LWK_BETRG <> 0.
        STR_FG-FPPER   = STR_RT_A-FPPER.         "########
        STR_FG-LGART   = STR_RT_A-LGART.         "##
        STR_FG-BETRG_A = STR_RT_A-BETRG.         "#####
        STR_FG-BETRG_B = STR_RT_B-BETRG.         "#####
        STR_FG-BETRG_S = LWK_BETRG.              "##
        EXTRACT DATA.
      ENDIF.
  ENDCASE.

* ################
  IF LWK_BETRG <> 0.
    CNT_GYO = CNT_GYO + 1.
  ENDIF.

ENDFORM.                                                    "SET_FG
*&---------------------------------------------------------------------*
*&      Form  READ_T500P
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM READ_T500P .

  CLEAR: WK-NAME1, T500P.
  SELECT NAME1 FROM  T500P INTO WK-NAME1
               WHERE PERSA = STR_FG-WERKS.       "####
    EXIT.
  ENDSELECT.

ENDFORM.                    " READ_T500P
*&---------------------------------------------------------------------*
*&      Form  READ_T001P
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM READ_T001P.

  CLEAR: WK-BTEXT, WK-BTRTL, T001P.
  SELECT BTEXT FROM  T001P INTO WK-BTEXT
               WHERE WERKS = STR_FG-WERKS        "####
               AND   BTRTL = STR_FG-BTRTL.       "######
    EXIT.
  ENDSELECT.

ENDFORM.                                                    "READ_T001P
*&---------------------------------------------------------------------*
*&      Form  EDIT_NAME
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
FORM EDIT_NAME.

  CLEAR WK-ENAME.

  CALL FUNCTION 'RP_EDIT_NAME_J'
    EXPORTING
      FORMAT    = CNS_FORMAT_NAME                "########
      MOLGA     = T001P-MOLGA                    "###
      PP0002    = P0002                          "#######
    IMPORTING
      EDIT_NAME = WK-ENAME.                      "#####

ENDFORM.             "EDIT_NAME
*&---------------------------------------------------------------------*
*&      Form  WRITE_LISTING
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM WRITE_LISTING.

  DATA: L_ORGEH       TYPE P0001-ORGEH,          "######
***** Start(#002) ADD: 2004/08/30 S.HABU
        L_BUKRS       TYPE P0001-BUKRS,          "#####
***** E n d(#002) ADD: 2004/08/30 S.HABU
        L_STEXT(160)  TYPE C,                    "##########
        L_PERNR(08)   TYPE C,                    "#####
        L_ENAME       TYPE PERNR-ENAME,          "#####
        L_LGART       TYPE T512T-LGART,          "#######
        L_LGTXT       TYPE T512T-LGTXT,          "WT####
        L_YM(07)      TYPE C,                    "####:YYYY.MM
        L_BETRG_A(12) TYPE C,                    "###
        L_BETRG_B(12) TYPE C,                    "###
        L_BETRG_S(12) TYPE C,                    "####
        L_SUM_LGART   TYPE PC207-BETRG,          "###
        L_SUM_PERNR   TYPE PC207-BETRG,          "####
        LC_SUM_L(12)  TYPE C,                    "#########
        LC_SUM_P(12)  TYPE C.                    "

  CLEAR: L_ORGEH, L_STEXT, L_PERNR, L_ENAME, L_LGART, L_LGTXT, L_YM,
         L_BETRG_A, L_BETRG_B, L_BETRG_S, L_SUM_LGART, L_SUM_PERNR,
         LC_SUM_L, LC_SUM_P.

  SORT.
  LOOP.

    CLEAR: L_ORGEH, L_STEXT, L_PERNR, L_ENAME, L_LGART, L_LGTXT, L_YM,
***** Start(#002) ADD: 2004/08/30 S.HABU
           L_BUKRS,
***** E n d(#002) ADD: 2004/08/30 S.HABU
           L_BETRG_A, L_BETRG_B, L_BETRG_S.
    CLEAR: FLG_PERNR, FLG_WT.

* ############
    AT NEW STR_FG-BTRTL.
      NEW-PAGE.
    ENDAT.

* #########
    L_ORGEH = STR_FG-ORGEH.                      "######
***** Start(#002) ADD: 2004/08/30 S.HABU
    L_BUKRS = STR_FG-BUKRS.                      "#####
***** E n d(#002) ADD: 2004/08/30 S.HABU
***** Start(#002) DEL: 2004/08/30 S.HABU
*    PERFORM GET_STEXT USING L_ORGEH
*                            L_STEXT.             "##########
***** E n d(#002) DEL: 2004/08/30 S.HABU
***** Start(#002) ADD: 2004/08/30 S.HABU
    PERFORM GET_STEXT USING L_BUKRS
                            L_ORGEH
                            L_STEXT.             "##########
***** E n d(#002) ADD: 2004/08/30 S.HABU
    L_PERNR = STR_FG-PERNR.                      "#####
    L_ENAME = STR_FG-ENAME.                      "#####
    PERFORM READ_T512T USING STR_FG-LGART
                             L_LGTXT.            "######
    L_LGART = STR_FG-LGART.                      "##
    L_YM+0(04) = STR_FG-FPPER+0(04).             "####
    L_YM+4(01) = CNS_S.
    L_YM+5(02) = STR_FG-FPPER+4(02).

* ############
    WRITE STR_FG-BETRG_A TO L_BETRG_A CURRENCY CNS_CURR_TYPE.
    PERFORM GD_RP_MINUS_EDIT_J USING L_BETRG_A L_BETRG_A. "###
    WRITE STR_FG-BETRG_B TO L_BETRG_B CURRENCY CNS_CURR_TYPE.
    PERFORM GD_RP_MINUS_EDIT_J USING L_BETRG_B L_BETRG_B. "###
    WRITE STR_FG-BETRG_S TO L_BETRG_S CURRENCY CNS_CURR_TYPE.
    PERFORM GD_RP_MINUS_EDIT_J USING L_BETRG_S L_BETRG_S. "####

    L_SUM_LGART = L_SUM_LGART + STR_FG-BETRG_S.  "###
    L_SUM_PERNR = L_SUM_PERNR + STR_FG-BETRG_S.  "####

* ###########
    AT NEW STR_FG-PERNR.
      FLG_PERNR = CNS_OK.                        "##########
    ENDAT.

* ########
    AT NEW STR_FG-LGART.
      FLG_WT = CNS_OK.                           "#######
    ENDAT.

    RESERVE 4 LINES.
    FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
* ###############
    IF SY-LINNO = 1.
      WRITE: /01 L_ORGEH,                        "######
              14 L_STEXT,                        "##########
             170 SPACE,                          "DUMMY
             /01 L_PERNR,                        "#####
              14 L_ENAME,                       "#####
              38 L_LGART,                        "#######
              46 L_LGTXT,                        "###########
              75 L_YM,                           "####
              89(12) L_BETRG_A,                  "###
             105(12) L_BETRG_B,                  "###
             121(12) L_BETRG_S.                  "####
      WRITE: 170 SPACE.                          "DUMMY
    ELSE.
* #####################
      IF NOT FLG_PERNR IS INITIAL.
        WRITE: /01 L_ORGEH,                      "######
                14 L_STEXT,                      "##########
               170 SPACE,                        "DUMMY
               /01 L_PERNR,                      "#####
                14 L_ENAME,                      "#####
                38 L_LGART,                      "#######
                46 L_LGTXT.                      "###########
      ENDIF.
* #################
      IF NOT FLG_WT IS INITIAL.
        WRITE: 38 L_LGART,                       "#######
               46 L_LGTXT.                       "###########
      ENDIF.
      WRITE: 75 L_YM,                            "####
             89(12) L_BETRG_A,                   "###
            105(12) L_BETRG_B,                   "###
            121(12) L_BETRG_S.                   "####
      WRITE:170 SPACE.                           "DUMMY
    ENDIF.

* ########
    AT END OF STR_FG-LGART.
* ############
      WRITE L_SUM_LGART TO LC_SUM_L CURRENCY CNS_CURR_TYPE.
      PERFORM GD_RP_MINUS_EDIT_J USING LC_SUM_L LC_SUM_L.
      WRITE: 138(12) LC_SUM_L.                   "###
      WRITE: 170 SPACE.                          "DUMMY
      CLEAR: L_SUM_LGART, LC_SUM_L.
    ENDAT.

* #########
    AT END OF STR_FG-PERNR.
* ############
      WRITE L_SUM_PERNR TO LC_SUM_P CURRENCY CNS_CURR_TYPE.
      PERFORM GD_RP_MINUS_EDIT_J USING LC_SUM_P LC_SUM_P.
      WRITE: /153(12) LC_SUM_P.                  "####
      WRITE: 170 SPACE. "DUMMY
      ULINE.
      CLEAR: L_SUM_PERNR, LC_SUM_P.
      CLEAR: L_SUM_LGART, LC_SUM_L.
    ENDAT.

  ENDLOOP.

ENDFORM.                                         "WRITE_LISTING
*&---------------------------------------------------------------------*
*&      Form  READ_T512T
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      -->$_IN_LGART  #######
*      -->$_0_LGTXT   ###########
*----------------------------------------------------------------------*
FORM READ_T512T USING $_IN_LGART
                      $_0_LGTXT.

  CLEAR: WK-LGTXT, T512T.

  SELECT LGTXT FROM  T512T INTO WK-LGTXT
               WHERE SPRSL = SY-LANGU            "####
               AND   MOLGA = WK-MOLGA            "###
               AND   LGART = $_IN_LGART.         "#######
    EXIT.
  ENDSELECT.
  IF NOT WK-LGTXT IS INITIAL.
    $_0_LGTXT = WK-LGTXT.
  ENDIF.

ENDFORM.                                                    "READ_T512T
*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM WRITE_HEADER .

* TOP-OF-PAGE################
  DATA: LWK_CPAGE(03) TYPE N,                    "#######
        LWK_REPNAME(100).                        "#########

* #######
  WRITE SY-TITLE TO LWK_REPNAME CENTERED.        "########

* ##############
  WRITE SY-PAGNO TO LWK_CPAGE NO-SIGN.
  OVERLAY LWK_CPAGE WITH '000'.                  "#####

* ######
  WRITE: / PGID,
        13 SY-REPID,
        34 LWK_REPNAME,
       142 PRSDY,
       150 SY-DATUM DD/MM/YYYY,
       162 PGNB,
       168 LWK_CPAGE.

ENDFORM.                    " WRITE_HEADER
*&---------------------------------------------------------------------*
*&      Form  WRITE_LIST_HEADER
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM WRITE_LIST_HEADER.

* #########
  SKIP.
  CONCATENATE PN-PAPER+0(04) CNS_Y
              PN-PAPER+4(02) CNS_M INTO WK-YM.   "YYYY#MM##

* ##########
  PERFORM READ_T500P.

* ############
  PERFORM READ_T001P.

  WRITE: /01 CNS_01,                             "####  #
          13 WK-YM,                              "YYYY#MM##
         /01 CNS_02,                             "####  #
          13 STR_FG-WERKS,                       "#######
          18 WK-NAME1,                           "########
          39 CNS_03,                             "#######
          53 STR_FG-BTRTL,                       "#########
          58 WK-BTEXT.                           "##########
  ULINE.
  FORMAT COLOR COL_HEADING INTENSIFIED ON.
  WRITE: /01 CNS_04,                             "######
          170 SPACE,                             "DUMMY
         /01 CNS_06,                             "#####
          14 CNS_07,                             "##
          38 CNS_08,                             "##
          46 CNS_09,                             "######
          75 CNS_10,                             "####
          95 CNS_11,                             "###
         111 CNS_12,                             "###
         125 CNS_13,                             "####
         144 CNS_14,                             "###
         157 CNS_15.                             "####
  WRITE: 170 SPACE.                              "DUMMY
  ULINE.

ENDFORM.                                         "WRITE_LIST_HEADER
*&---------------------------------------------------------------------*
*&      Form  GET_STEXT
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
*      -->$_IN_BUKRS  #####
*      -->$_IN_ORGEH  ######
*      <--$_O_STEXT   ##########
*----------------------------------------------------------------------*
***** Start(#002) DEL: 2004/08/30 S.HABU
*FORM GET_STEXT USING $_IN_ORGEH
*                     $_O_STEXT.
***** E n d(#002) DEL: 2004/08/30 S.HABU
***** Start(#002) DEL: 2004/08/30 S.HABU
FORM GET_STEXT USING $_IN_BUKRS
                     $_IN_ORGEH
                     $_O_STEXT.
***** E n d(#002) DEL: 2004/08/30 S.HABU

  CLEAR: WK-STEXT.

* ###################
  CALL FUNCTION 'ZHRBPJPFM_PD_00001'
    EXPORTING
***** Start(#002) ADD: 2004/08/30 S.HABU
      BUKRS                = $_IN_BUKRS          "#####
***** E n d(#002) ADD: 2004/08/30 S.HABU
      OBJID                = $_IN_ORGEH          "######
      DATUM                = WK-ENDDA
***** Start(#002) DEL: 2004/08/30 S.HABU
*      CLASS                = P_CLASS             "########
***** E n d(#002) DEL: 2004/08/30 S.HABU
    IMPORTING
      TEXT                 = WK-STEXT
    EXCEPTIONS
***** Start(#002) DEL: 2004/08/30 S.HABU
*      OUTSIDE_OF_THE_RANGE = 1
***** E n d(#002) DEL: 2004/08/30 S.HABU
***** Start(#002) ADD: 2004/08/30 S.HABU
      ACQUISITION_FAILURE_OF_CLASS = 1
***** E n d(#002) ADD: 2004/08/30 S.HABU
      OBJID_DOES_NOT_EXIST         = 2
      OTHERS                       = 3.
  IF SY-SUBRC = 0.
    $_O_STEXT = WK-STEXT.
  ENDIF.

ENDFORM.                    "GET_STEXT
*&---------------------------------------------------------------------*
*&      Form  PRINT_CNT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM PRINT_CNT.

  FLG_HEAD = CNS_OK.                             "##########
  FORMAT RESET.
  NEW-PAGE.
  SKIP 2.
*  ####
  WRITE: / DIVIDE,                  " **********************************
         / CNS_SEL,                 " ######
           CNT_SEL,
           CNS_KEN,                 " #
         / DIVIDE.                  " **********************************
  WRITE:35  SPACE.                  "DUMMY

ENDFORM.                    "PRINT_CNT
*&---------------------------------------------------------------------*
*&      Form  HELP_VIEW
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->$_IN_LGART  #######
*----------------------------------------------------------------------*
FORM HELP_VIEW USING $_IN_LGART.

* ########
  TYPES : BEGIN OF L_TYP_VALUETAB,
            VALUE(40) TYPE C,
          END   OF L_TYP_VALUETAB.
  TYPES : BEGIN OF L_TYP_T512W,
            MOLGA TYPE T512W-MOLGA,              "###
            LGART TYPE T512W-LGART,              "#######
          END   OF L_TYP_T512W.

  DATA : L_TAB_FIELDTAB  TYPE STANDARD TABLE OF DFIES
                         INITIAL SIZE 100,
         L_TAB_RETURNTAB TYPE STANDARD TABLE OF DDSHRETVAL
                         INITIAL SIZE 100,
         L_TAB_VALUETAB  TYPE STANDARD TABLE OF L_TYP_VALUETAB
                         INITIAL SIZE 100,
         L_TAB_T512W     TYPE STANDARD TABLE OF L_TYP_T512W
                         INITIAL SIZE 1000.

  DATA : L_STR_FIELDTAB  TYPE DFIES,
         L_STR_RETURNTAB TYPE DDSHRETVAL,
         L_STR_VALUETAB  TYPE L_TYP_VALUETAB,
         L_STR_T512W     TYPE L_TYP_T512W.

  REFRESH : L_TAB_FIELDTAB,
            L_TAB_RETURNTAB,
            L_TAB_VALUETAB.

  SELECT MOLGA LGART FROM T512W INTO TABLE L_TAB_T512W
         WHERE MOLGA = WK-MOLGA
           AND ENDDA = HIGH-DATE.

  LOOP AT L_TAB_T512W INTO L_STR_T512W.
    SELECT SINGLE * FROM T512T WHERE SPRSL = SY-LANGU
                               AND MOLGA   = L_STR_T512W-MOLGA
                               AND LGART   = L_STR_T512W-LGART.
    IF SY-SUBRC = 0.
      L_STR_VALUETAB-VALUE = T512T-LGART.
      APPEND L_STR_VALUETAB TO L_TAB_VALUETAB.
      L_STR_VALUETAB-VALUE = T512T-LGTXT.
      APPEND L_STR_VALUETAB TO L_TAB_VALUETAB.
    ENDIF.
  ENDLOOP.

  L_STR_FIELDTAB-TABNAME    = CNS_T512T.
  L_STR_FIELDTAB-FIELDNAME  = CNS_LGART.
  APPEND L_STR_FIELDTAB TO L_TAB_FIELDTAB.
  L_STR_FIELDTAB-TABNAME    = CNS_T512T.
  L_STR_FIELDTAB-FIELDNAME  = CNS_LGTXT.
  APPEND L_STR_FIELDTAB TO L_TAB_FIELDTAB.

* F4#############
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      RETFIELD        = CNS_LGART           "###
    TABLES
      VALUE_TAB       = L_TAB_VALUETAB
      FIELD_TAB       = L_TAB_FIELDTAB
      RETURN_TAB      = L_TAB_RETURNTAB
    EXCEPTIONS
      PARAMETER_ERROR = 1
      NO_VALUES_FOUND = 2
      OTHERS          = 3.

  IF SY-SUBRC = 0.
    LOOP AT L_TAB_RETURNTAB INTO L_STR_RETURNTAB.
      $_IN_LGART = L_STR_RETURNTAB-FIELDVAL.
      EXIT.
    ENDLOOP.
  ENDIF.

ENDFORM.                    " HELP_VIEW
*&---------------------------------------------------------------------*
*&      Form  SET_DATE
*&---------------------------------------------------------------------*
*       ################
*----------------------------------------------------------------------*
FORM SET_DATE .

***** START(#001) DEL: 2004/08/30 Y.MACHIDA
*  IF WK-FIREDATE < PN-ENDDA.
*    WK-BEGDA = WK-FIREDATE.                      "###
*    WK-ENDDA = WK-FIREDATE.
*  ELSE.
*    WK-BEGDA = PN-BEGDA.
*    WK-ENDDA = PN-ENDDA.
*  ENDIF.
***** E N D(#001) DEL: 2004/08/30 Y.MACHIDA

***** START(#001) ADD: 2004/08/30 Y.MACHIDA
  IF WK-FIREDATE < PN-ENDPS.
    WK-BEGDA = WK-FIREDATE.                      "###
    WK-ENDDA = WK-FIREDATE.
  ELSE.
    WK-BEGDA = PN-BEGPS.
    WK-ENDDA = PN-ENDPS.
  ENDIF.
***** E N D(#001) ADD: 2004/08/30 Y.MACHIDA

ENDFORM.                    " SET_DATE

***** Start(#101) ADD: 2005/10/01 D.Hayashi
*&---------------------------------------------------------------------*
*&      Form  TEXT-SPLIT
*&---------------------------------------------------------------------*
*                             W######
*----------------------------------------------------------------------*
*      --> IV_TEXT   #####
*      --> IV_LENGTH ####
*      <-- EV_TEXT   #####
*----------------------------------------------------------------------*
FORM TEXT-SPLIT  USING    IV_TEXT
                          IV_LENGTH
                 CHANGING EV_TEXT.

CALL FUNCTION 'TEXT_SPLIT'
  EXPORTING
    LENGTH             = IV_LENGTH
    TEXT               = IV_TEXT
*   AS_CHARACTER       =
  IMPORTING
    LINE               = EV_TEXT.
*   REST               =.

ENDFORM.                    " TEXT-SPLIT
***** E n d(#101) ADD: 2005/10/01 D.Hayashi
