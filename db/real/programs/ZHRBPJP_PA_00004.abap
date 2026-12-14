*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_00004
*&
*&---------------------------------------------------------------------*
*& ###############
*& ###    #CHIHIRO KAGUCHI
*& ####  #2003/12/24
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*& ##################################
*& ##################################
*& ####
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###     ####
*& ##  2003/12/24              C.KAGUCHI
*& #001  2004/08/30  VISK900157  S.HABU    #############
*                                          ############
*& #002  2005/04/20  VISK900623  K.IKUTAYA ######
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PA_00004  NO STANDARD PAGE HEADING
                          LINE-SIZE   120
                          LINE-COUNT  90.

************************************************************************
*  ######
************************************************************************
*&---------------------------------*
* ####### ##
*----------------------------------*
INFOTYPES: 0000,                     "#######
           0001,                     "####
           0002,                     "#######
           0008.                     "#####
*&---------------------------------*
* ######## ##
*----------------------------------*
TABLES:    PERNR.
NODES :    PERAS.
*&---------------------------------*
* ###### ###
*----------------------------------*
*----- #########
TYPES : BEGIN OF TYP_ORGA,
          OTYPE     TYPE P1001-OTYPE,      "#########
          OBJID     TYPE P1001-SOBID,      "######ID
          BEGDA     TYPE P1001-BEGDA,      "####
          ENDDA     TYPE P1001-ENDDA,      "####
        END   OF TYP_ORGA.
*----- ########
TYPES : BEGIN OF TYP_P0008,
          ENDDA     TYPE P0008-ENDDA,      "####
          TRFGR     TYPE P0008-TRFGR,      "###Gr1
          TRFST     TYPE P0008-TRFST,      "###Lv1
          VGLGR     TYPE P0008-VGLGR,      "###Gr2
          VGLST     TYPE P0008-VGLST,      "###Lv2
        END OF TYP_P0008.
*----- ########
TYPES : BEGIN OF TYP_WAGE,
          BEGDA     TYPE P0008-BEGDA,      "####
          ENDDA     TYPE P0008-ENDDA,      "####
          GROUP     TYPE P0008-TRFGR,      "###Gr
          LEVEL     TYPE P0008-TRFST,      "###Lv
        END   OF TYP_WAGE.
*----- ########
TYPES : BEGIN OF TYP_PERNR,
          ENAME      TYPE P0001-ENAME,     "#####
          GBDAT      TYPE P0002-GBDAT,     "####(##)
          JPDAT(16)  TYPE C,               "####(##)
          KINYR(02)  TYPE N,               "####(#)
          KINMT(02)  TYPE N,               "####(#)
          STEXT(90)  TYPE C,               "####
        END   OF TYP_PERNR.
*----- #######
TYPES : BEGIN OF TYP_LIST,
          STEXT       TYPE HRP1000-STEXT,  "########
          TAIYR(02)   TYPE N,              "#######
          TAIMT(02)   TYPE N,              "#######
          AGE(02)     TYPE N,              "##
        END   OF TYP_LIST.
*&---------------------------------*
* ###### ###
*----------------------------------*
*----- #########
DATA:  TAB_ORGA     TYPE STANDARD TABLE OF TYP_ORGA.
*----- ##########
DATA : TAB_EDIT     TYPE STANDARD TABLE OF TYP_ORGA.
*----- ###Gr1/Lv1#####
DATA : TAB_WAGE1    TYPE STANDARD TABLE OF TYP_WAGE.
*----- ###Gr2/Lv2#####
DATA : TAB_WAGE2    TYPE STANDARD TABLE OF TYP_WAGE.
*&---------------------------------*
* ### ###
*----------------------------------*
DATA : STR_ORGA      TYPE TYP_ORGA,        "#########
       STR_EDIT      TYPE TYP_ORGA,        "##########
       STR_EDIT_W    TYPE TYP_ORGA.        "######

DATA : STR_P0008     TYPE TYP_P0008,       "########
       STR_WAGE      TYPE TYP_WAGE.        "#######/###

DATA : STR_PERNR    TYPE TYP_PERNR,        "########
       STR_LIST     TYPE TYP_LIST.         "#######
*&---------------------------------*
* ## ###
*----------------------------------*
* ###
DATA: WK_KIJUN           TYPE SY-DATUM.    "###
* #####
DATA: WK_KIJUN_JP(110)   TYPE C,           "########
      WK_SAKUSEI_JP(110) TYPE C,           "########
      WK_MESSAGE(100)    TYPE C.           "########
* #######
DATA: WK_BEGDA           TYPE P1001-BEGDA, "#######
      WK_ENDDA           TYPE P1001-ENDDA. "#######
*&---------------------------------*
* ###### ###
*----------------------------------*
DATA: CNT_PERNR     TYPE I.                "#######

*&---------------------------------*
* ##### ###
*----------------------------------*
DATA:FLG_LOOP(01)  TYPE C,                 "########
     FLG_WAGE2(01) TYPE C,                 "###2#######
     FLG_END(01)   TYPE C.                 "#######
*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
* ########
   CNS_02(06)        TYPE C  VALUE '###',
   CNS_03(110)       TYPE C  VALUE '#########',
   CNS_04(06)        TYPE C  VALUE '###',
   CNS_05(04)        TYPE C  VALUE '##',
   CNS_06(10)        TYPE C  VALUE '#####',
   CNS_07(04)        TYPE C  VALUE '##',
   CNS_08(08)        TYPE C  VALUE '####',
   CNS_09(08)        TYPE C  VALUE '####',
   CNS_10(02)        TYPE C  VALUE '#',
   CNS_11(02)        TYPE C  VALUE '#',
   CNS_12(02)        TYPE C  VALUE '#',
   CNS_13(04)        TYPE C  VALUE '##',
   CNS_14(10)        TYPE C  VALUE '#####',
   CNS_15(10)        TYPE C  VALUE '#    #',
   CNS_16(10)        TYPE C  VALUE '# # #',
   CNS_17(02)        TYPE C  VALUE 'ID',
   CNS_18(04)        TYPE C  VALUE '##',
   CNS_19(10)        TYPE C  VALUE '#####',
   CNS_20(08)        TYPE C  VALUE '####',
   CNS_21(04)        TYPE C  VALUE '##',
   CNS_22(02)        TYPE C  VALUE '#',
   CNS_23(10)        TYPE C  VALUE '###1',
   CNS_24(10)        TYPE C  VALUE '###Gr1',
   CNS_25(10)        TYPE C  VALUE '###Lv1',
   CNS_26(10)        TYPE C  VALUE '###2',
   CNS_27(10)        TYPE C  VALUE '###Gr2',
   CNS_28(10)        TYPE C  VALUE '###Lv2',
   CNS_29(11)        TYPE C  VALUE 'PROGRAM-ID:',
   CNS_30(14)        TYPE C  VALUE '###:',
   CNS_31(12)        TYPE C  VALUE '######',
   CNS_32(02)        TYPE C  VALUE '#',
   CNS_33(50)        TYPE C
              VALUE '**********************************************'.
CONSTANTS:
* #######
  CNS_PARA_A(01) TYPE C VALUE 'A',
  CNS_PARA_K(01) TYPE C VALUE 'K',
  CNS_PARA_0(01) TYPE C VALUE '0',
* ############
  CNS_CLASS_CHK(04)  TYPE N  VALUE '1234',
* #########
  CNS_OTYPE_P(01)    TYPE C  VALUE 'P',    "P:###
  CNS_OTYPE_O(01)    TYPE C  VALUE 'O',    "O:######
  CNS_OTYPE_S(01)    TYPE C  VALUE 'S',    "S:#####
  CNS_OTYPE_C(01)    TYPE C  VALUE 'C',    "C:###
* #######(##)
  CNS_PLVAR          TYPE P1001-PLVAR  VALUE '01',
* #######(##)
  CNS_ISTAT          TYPE P1001-ISTAT  VALUE '1',
* ####
  CNS_RSIGN_A(01)    TYPE C  VALUE 'A',    "######
  CNS_RSIGN_B(01)    TYPE C  VALUE 'B',    "######
* #########
  CNS_RERAT_003(03)  TYPE C  VALUE '003',
  CNS_RERAT_007(03)  TYPE C  VALUE '007',
  CNS_RERAT_008(03)  TYPE C  VALUE '008',
* ##
  CNS_LOWDATE        TYPE SY-DATUM VALUE '18000101',
  CNS_HIGHDATE       TYPE SY-DATUM VALUE '99991231',
* #######
  CNS_STEXT_LEN(02)  TYPE C  VALUE '90',
* ###
  CNS_ON(01)         TYPE C  VALUE 'X'.  "###ON
*&---------------------------------*
* ##### ###
*----------------------------------*
***** Start(#001) DEL: 2004/08/30 S.HABU
*SELECTION-SCREEN BEGIN OF BLOCK A WITH FRAME TITLE CNS_01.
** ###
*PARAMETERS: P_CLASS  TYPE NUM1 DEFAULT 1.
*
*SELECTION-SCREEN END   OF BLOCK  A.
***** E n d(#001) DEL: 2004/08/30 S.HABU

************************************************************************
*  #####
************************************************************************
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
***** Start(#001) DEL: 2004/08/30 S.HABU
*  CNS_01 = '#####'.
***** E n d(#001) DEL: 2004/08/30 S.HABU

* ##########
  PERFORM INIT_PARAMETER.

*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
* ##########
  IF PNPBEGPS IS INITIAL.
    SET CURSOR FIELD 'PNPBEGPS'.
    MESSAGE E610(ZHRBPJP) WITH CNS_02. "############
  ENDIF.
* ###############
***** Start(#001) DEL: 2004/08/30 S.HABU
*  IF CNS_CLASS_CHK NA P_CLASS.
*    SET CURSOR FIELD 'P_CLASS'.
*    MESSAGE E600(ZHRBPJP_PD).   "######1#4#########
*  ENDIF.
***** E n d(#001) DEL: 2004/08/30 S.HABU
* ########
AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    CASE SCREEN-NAME.
      WHEN 'EPERTEXT'
        OR 'PNPTIMED'
        OR 'CHNG_PER'
        OR 'EPLABEL'
        OR 'PNPBEGDA'
        OR 'EPTUNTIL'
        OR 'PNPENDDA'.
        SCREEN-ACTIVE = CNS_PARA_0.      "######
        MODIFY SCREEN.
      WHEN 'PNPTIMES'.
        SCREEN-INPUT  = CNS_PARA_0.      "######
        MODIFY SCREEN.
    ENDCASE.
  ENDLOOP.
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.
* #####
  WK_KIJUN = PNPBEGPS.

*&---------------------------------------------------------------------*
*  #############
*----------------------------------------------------------------------*
* HR###### ##
GET PERAS.
* ####
  PERFORM INIT_INFOTYPES.

* #######
  PERFORM GET_KANKEI.

* ###########
  IF NOT TAB_ORGA[] IS INITIAL.  "############
    PERFORM GET_OBJECT.
  ENDIF.

* #######/#######
  PERFORM GET_WAGE.

* #####################
  IF  TAB_ORGA[]  IS INITIAL
  AND TAB_WAGE1[] IS INITIAL
  AND TAB_WAGE2[] IS INITIAL.
    REJECT.
  ENDIF.

* #######
  PERFORM GET_INFOTYPES.

* #####
  PERFORM WRITE_DATA.

* ###########
  CNT_PERNR = CNT_PERNR + 1.

*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
* ############
  IF CNT_PERNR = 0.
    MESSAGE E001(ZHRBPJP) INTO WK_MESSAGE.     "############
    FLG_END = CNS_ON.
    SKIP.
    WRITE: /001 WK_MESSAGE.
    RETURN.
  ENDIF.
* ####
  PERFORM WRITE_CNT.

*&---------------------------------------------------------------------*
*  #######
*----------------------------------------------------------------------*
TOP-OF-PAGE.
  IF FLG_END IS INITIAL.
* #####
    PERFORM WRITE_HEADER_PERNR.        "########
  ENDIF.
*&---------------------------------------------------------------------*
*&      Form  init_parameter
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM INIT_PARAMETER .
* #######
  PNPTIMED = CNS_PARA_A.           "A:##
* #######
  PNPTIMES = CNS_PARA_K.           "K:###
* ######
  PNPBEGPS = SY-DATUM.             "######
* #######
  RP-SEL-EIN-AUS-INIT.             "####

ENDFORM.                    " init_parameter
*&---------------------------------------------------------------------*
*&      Form  init_infotypes
*&---------------------------------------------------------------------*
*       ####
*----------------------------------------------------------------------*
FORM INIT_INFOTYPES .
  CLEAR  :P0000,       "#######
          P0001,       "####
          P0002,       "#######
          P0008.       "#####

  CLEAR  :STR_ORGA,    "#########
          STR_EDIT,    "##########
          STR_EDIT_W,  "######
          STR_P0008,   "########
          STR_WAGE,    "#######/###
          STR_PERNR,   "########
          STR_LIST.    "#######

  CLEAR  :WK_BEGDA,    "#######
          WK_ENDDA,    "#######
          FLG_LOOP,    "########
          FLG_WAGE2.   "###2#######

  REFRESH:TAB_ORGA,    "#########
          TAB_EDIT,    "##########
          TAB_WAGE1,   "###Gr1/Lv1#####
          TAB_WAGE2.   "###Gr2/Lv2#####

ENDFORM.                    " init_infotypes
*&---------------------------------------------------------------------*
*&      Form  get_kankei
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM GET_KANKEI .
* #####
  PERFORM GET_HRP1001_1.

* #####################
  IF NOT TAB_ORGA[] IS INITIAL.
*   ######
    PERFORM GET_HRP1001_2 USING  CNS_RSIGN_A          "A:######
                                 CNS_RERAT_003        "003: ####
                                 CNS_OTYPE_O.         "O:######
*   ###
    PERFORM GET_HRP1001_2 USING  CNS_RSIGN_B          "B:######
                                 CNS_RERAT_007        "007:#####
                                 CNS_OTYPE_C.         "C:###
  ENDIF.
ENDFORM.                    " get_kankei
*&---------------------------------------------------------------------*
*&      Form  get_hrp1001_1
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM GET_HRP1001_1.

  CLEAR  : WK_BEGDA,
           WK_ENDDA,
           STR_EDIT,
           STR_EDIT_W.
  REFRESH: TAB_EDIT.

* ##############
  SELECT SCLAS SOBID BEGDA ENDDA FROM  HRP1001
                     APPENDING TABLE TAB_EDIT
                     WHERE OTYPE  = CNS_OTYPE_P     "P:###
                     AND   OBJID  = PERNR-PERNR     "#####
                     AND   PLVAR  = CNS_PLVAR       "01:#######
                     AND   RSIGN  = CNS_RSIGN_B     "B:######
                     AND   RELAT  = CNS_RERAT_008   "008:####
                     AND   ISTAT  = CNS_ISTAT       "1:##
                     AND   SCLAS  = CNS_OTYPE_S     "S:#####
                     AND   BEGDA <= WK_KIJUN.       "###
* ####
* ########ID######################
* #############
  IF NOT TAB_EDIT[] IS INITIAL.
    SORT TAB_EDIT BY OTYPE OBJID BEGDA ENDDA.

    LOOP AT TAB_EDIT INTO STR_EDIT.
      MOVE-CORRESPONDING STR_EDIT TO STR_EDIT_W.    "######

*     ######ID#######
      AT NEW OBJID.
        APPEND STR_EDIT_W TO TAB_ORGA.
        WK_ENDDA = STR_EDIT_W-ENDDA.        "#########
        WK_BEGDA = STR_EDIT_W-ENDDA + 1.    "############
        CONTINUE.
      ENDAT.
*     ######ID#####
      IF STR_EDIT_W-BEGDA = WK_BEGDA.  "################
        MODIFY TAB_ORGA FROM  STR_EDIT_W TRANSPORTING ENDDA
                          WHERE OBJID = STR_EDIT_W-OBJID
                          AND   ENDDA = WK_ENDDA.
      ELSE.
        APPEND STR_EDIT_W TO TAB_ORGA.
      ENDIF.

      WK_ENDDA = STR_EDIT_W-ENDDA.          "#########
      WK_BEGDA = STR_EDIT_W-ENDDA + 1.      "############
    ENDLOOP.
  ENDIF.
ENDFORM.                    " get_hrp1001_1

*&---------------------------------------------------------------------*
*&      Form  get_hrp1001_2
*&---------------------------------------------------------------------*
*       ##################
*----------------------------------------------------------------------*
*      -->$_IN_RSIGN  ####
*      -->$_IN_RELAT  ##########
*      -->$_IN_SCLAS  ############
*----------------------------------------------------------------------*
FORM GET_HRP1001_2  USING   $_IN_RSIGN
                            $_IN_RELAT
                            $_IN_SCLAS.
* ##########
  DATA : LTAB_HRP1001      TYPE STANDARD TABLE OF TYP_ORGA.
* ##############
  DATA : LSTR_HRP1001     TYPE TYP_ORGA,
         LSTR_HRP1001_W   TYPE TYP_ORGA.

  CLEAR  : WK_BEGDA,
           WK_ENDDA,
           STR_EDIT,
           STR_ORGA.
  REFRESH: TAB_EDIT.

* ##############
  LOOP AT TAB_ORGA INTO  STR_ORGA
                   WHERE OTYPE = CNS_OTYPE_S.        "S:#####
    CLEAR   LSTR_HRP1001.
    REFRESH LTAB_HRP1001.

    SELECT SCLAS SOBID BEGDA ENDDA
                     FROM  HRP1001
                     APPENDING TABLE LTAB_HRP1001
                     WHERE  OTYPE  = CNS_OTYPE_S     "############
                       AND  OBJID  = STR_ORGA-OBJID  "########ID
                       AND  PLVAR  = CNS_PLVAR       "#########
                       AND  RSIGN  = $_IN_RSIGN      "####
                       AND  RELAT  = $_IN_RELAT      "############
                       AND  ISTAT  = CNS_ISTAT       "#######
                       AND  SCLAS  = $_IN_SCLAS      "###############
                       AND  BEGDA <= STR_ORGA-ENDDA  "#########
                       AND  ENDDA >= STR_ORGA-BEGDA. "#########
* #####
*   #############################
*   #########
    LOOP AT LTAB_HRP1001 INTO LSTR_HRP1001.
      MOVE-CORRESPONDING LSTR_HRP1001 TO LSTR_HRP1001_W. "#####
      AT FIRST.
        LSTR_HRP1001_W-BEGDA = STR_ORGA-BEGDA.    "#########
      ENDAT.
      AT LAST.
        LSTR_HRP1001_W-ENDDA = STR_ORGA-ENDDA.    "##########
      ENDAT.
      MODIFY LTAB_HRP1001 FROM LSTR_HRP1001_W.
    ENDLOOP.
*   #################
    INSERT LINES OF LTAB_HRP1001 INTO TABLE TAB_EDIT.
  ENDLOOP.

* #####
*   ########ID######################
*   #######################
  IF NOT TAB_EDIT[] IS INITIAL.
    SORT TAB_EDIT BY OBJID BEGDA ENDDA.
    LOOP AT TAB_EDIT INTO STR_EDIT.

      MOVE-CORRESPONDING STR_EDIT TO STR_EDIT_W. "#####
*     ######ID#######
      AT NEW OBJID.
        APPEND STR_EDIT_W TO TAB_ORGA.
        WK_ENDDA  = STR_EDIT_W-ENDDA.     "#########
        WK_BEGDA  = STR_EDIT_W-ENDDA + 1. "############
        CONTINUE.
      ENDAT.
*     ######ID#####
      IF  STR_EDIT_W-BEGDA =< WK_BEGDA    "#############
      AND STR_EDIT_W-ENDDA >  WK_ENDDA.   "###########
        MODIFY TAB_ORGA   FROM  STR_EDIT_W TRANSPORTING ENDDA
                          WHERE OBJID = STR_EDIT_W-OBJID
                          AND   ENDDA = WK_ENDDA.

      ELSEIF STR_EDIT_W-BEGDA  > WK_ENDDA "##############
      AND    STR_EDIT_W-BEGDA <> WK_BEGDA.
        APPEND STR_EDIT_W TO TAB_ORGA.

      ELSE.                              "###############

      ENDIF.
      WK_ENDDA  = STR_EDIT_W-ENDDA.      "#########
      WK_BEGDA  = STR_EDIT_W-ENDDA + 1.  "############
    ENDLOOP.
  ENDIF.
ENDFORM.                    " get_hrp1001_2

*&---------------------------------------------------------------------*
*&      Form  get_object
*&---------------------------------------------------------------------*
*       ##################
*----------------------------------------------------------------------*
FORM GET_OBJECT .
* #####
  PERFORM GET_HRP1000  USING CNS_OTYPE_S.           "S:#####
* ######
  PERFORM GET_HRP1000  USING CNS_OTYPE_O.           "O:######
* ###
  PERFORM GET_HRP1000  USING CNS_OTYPE_C .          "C:###

ENDFORM.                    " get_object
*&---------------------------------------------------------------------*
*&      Form  get_hrp1000
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->$_IN_OTYPE  #########
*----------------------------------------------------------------------*
FORM GET_HRP1000 USING  $_IN_OTYPE.

* ######################
  DATA : LTAB_ORGA      TYPE STANDARD TABLE OF TYP_ORGA.
* ######################
  DATA : LSTR_ORGA      TYPE TYP_ORGA.

  CLEAR  : WK_ENDDA,
           STR_ORGA,
           STR_EDIT.
  REFRESH: TAB_EDIT.

* ###################
  LOOP AT TAB_ORGA INTO  STR_ORGA
                   WHERE OTYPE = $_IN_OTYPE.
    APPEND STR_ORGA TO LTAB_ORGA.
  ENDLOOP.

* ###########
  LOOP AT LTAB_ORGA INTO  LSTR_ORGA.
    CLEAR   STR_EDIT.
    REFRESH TAB_EDIT.
    SELECT OTYPE OBJID BEGDA ENDDA FROM  HRP1000
                 APPENDING TABLE TAB_EDIT
                 WHERE PLVAR  = CNS_PLVAR       "#######
                 AND   OTYPE  = LSTR_ORGA-OTYPE "#########
                 AND   OBJID  = LSTR_ORGA-OBJID "######ID
                 AND   ISTAT  = CNS_ISTAT       "#######
                 AND   BEGDA >  LSTR_ORGA-BEGDA
                 AND   BEGDA <= LSTR_ORGA-ENDDA.

* ########################
    IF NOT TAB_EDIT[] IS INITIAL.
      SORT TAB_EDIT BY OBJID BEGDA ENDDA.
      LOOP AT TAB_EDIT INTO STR_EDIT.
        MOVE-CORRESPONDING STR_EDIT TO STR_EDIT_W.   "######
*       ##########
        AT FIRST.
          LOOP AT TAB_ORGA INTO  STR_ORGA
                           WHERE OTYPE  = STR_EDIT_W-OTYPE
                           AND   OBJID  = STR_EDIT_W-OBJID
                           AND   BEGDA <= STR_EDIT_W-BEGDA
                           AND   ENDDA >= STR_EDIT_W-BEGDA.
            WK_ENDDA = STR_ORGA-ENDDA.    "##############
            STR_ORGA-ENDDA = STR_EDIT_W-BEGDA - 1.     "#######
            MODIFY TAB_ORGA FROM STR_ORGA.
          ENDLOOP.
        ENDAT.
*       ##########
        AT LAST.
          STR_EDIT_W-ENDDA = WK_ENDDA.    "##############
        ENDAT.
*       ###########
        APPEND STR_EDIT_W TO TAB_ORGA.
      ENDLOOP.
    ENDIF.
  ENDLOOP.
  SORT TAB_ORGA BY OTYPE OBJID BEGDA ENDDA.

ENDFORM.                    " get_hrp1000
*&---------------------------------------------------------------------*
*&      Form  get_wage
*&---------------------------------------------------------------------*
*       #######/#######
*----------------------------------------------------------------------*
FORM GET_WAGE .
  LOOP AT P0008 WHERE BEGDA <= WK_KIJUN.
*   ####1/###1#########
    PERFORM EDIT_WAGE TABLES TAB_WAGE1
                      USING  STR_P0008-TRFGR   "####Gr1
                             STR_P0008-TRFST   "####Lv1
                             P0008-TRFGR       "####Gr1
                             P0008-TRFST.      "####Lv1
*   ####2/###2#########
    IF NOT P0008-VGLGR IS INITIAL
    OR NOT P0008-VGLST IS INITIAL.
      PERFORM EDIT_WAGE TABLES TAB_WAGE2
                        USING  STR_P0008-VGLGR  "####Gr2
                               STR_P0008-VGLST  "####Lv2
                               P0008-VGLGR      "####Gr2
                               P0008-VGLST.     "####Lv2
    ENDIF.
*   ###########
    MOVE :P0008-ENDDA TO STR_P0008-ENDDA,       "####
          P0008-TRFGR TO STR_P0008-TRFGR,       "###Gr1
          P0008-TRFST TO STR_P0008-TRFST,       "###Lv1
          P0008-VGLGR TO STR_P0008-VGLGR,       "###Gr2
          P0008-VGLST TO STR_P0008-VGLST.       "###Lv2
  ENDLOOP.

ENDFORM.                    " get_wage
*&---------------------------------------------------------------------*
*&      Form  edit_wage
*&---------------------------------------------------------------------*
*       #######/#######
*----------------------------------------------------------------------*
*      -->$_TAB_WAGE     #######/#########
*      -->$_IN_GROUP_W   ############
*      -->$_IN_LEVEL_W   ###########
*      -->$_IN_GROUP     ############
*      -->$_IN_LEVEL     ###########
*----------------------------------------------------------------------*
FORM EDIT_WAGE  TABLES   $_TAB_WAGE STRUCTURE STR_WAGE
                USING    $_IN_GROUP_W
                         $_IN_LEVEL_W
                         $_IN_GROUP
                         $_IN_LEVEL.
  CLEAR STR_WAGE.
* ###########
  MOVE: P0008-BEGDA     TO STR_WAGE-BEGDA,
        P0008-ENDDA     TO STR_WAGE-ENDDA,
        $_IN_GROUP      TO STR_WAGE-GROUP,
        $_IN_LEVEL      TO STR_WAGE-LEVEL.

* #######/############
  IF  $_IN_GROUP <> $_IN_GROUP_W  "Gr#Lv############
  OR  $_IN_LEVEL <> $_IN_LEVEL_W. "##########
    APPEND STR_WAGE TO $_TAB_WAGE.

  ELSE.           "Gr#Lv######################
    MODIFY $_TAB_WAGE FROM  STR_WAGE TRANSPORTING ENDDA
                      WHERE GROUP = $_IN_GROUP
                      AND   LEVEL = $_IN_LEVEL
                      AND   ENDDA = STR_P0008-ENDDA. "########
  ENDIF.
ENDFORM.                    " edit_wage
*&---------------------------------------------------------------------*
*&      Form  get_infotypes
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
FORM GET_INFOTYPES .

* ######
  RP_PROVIDE_FROM_LAST P0001 SPACE WK_KIJUN WK_KIJUN.
  IF PNP-SW-FOUND <> 1.
    REJECT.
  ENDIF.
* #######
  STR_PERNR-ENAME = P0001-ENAME.

* ##########
***** Start(#001) DEL: 2004/08/30 S.HABU
*  PERFORM GET_NAME_SOSIKI USING    P0001-ORGEH      "######ID
*                                   WK_KIJUN         "###
*                                   P_CLASS          "########
*                          CHANGING STR_PERNR-STEXT. "####
***** E n d(#001) DEL: 2004/08/30 S.HABU
***** Start(#001) ADD: 2004/08/30 S.HABU
  PERFORM GET_NAME_SOSIKI USING    P0001-BUKRS      "#####
                                   P0001-ORGEH      "######ID
                                   WK_KIJUN         "###
                          CHANGING STR_PERNR-STEXT. "####
***** E n d(#001) ADD: 2004/08/30 S.HABU

* #########
  RP_PROVIDE_FROM_LAST P0002 SPACE WK_KIJUN WK_KIJUN.
  IF PNP-SW-FOUND <> 1.
    REJECT.
  ENDIF.
* ########
  STR_PERNR-GBDAT = P0002-GBDAT.

* ########
  PERFORM GET_WAREKI USING     STR_PERNR-GBDAT       "######
                     CHANGING  STR_PERNR-JPDAT.      "######

* ######
  PERFORM GET_KINZK.

ENDFORM.                    " get_infotypes
*&---------------------------------------------------------------------*
*&      Form  get_name_sosiki
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->$_IN_BUKRS  #####
*      -->$_IN_OBJID  ############ID
*      -->$_IN_DATUM  ########
*      <--$_OT_NAME   ####
*----------------------------------------------------------------------*
***** Start(#001) DEL: 2004/08/30 S.HABU
*FORM GET_NAME_SOSIKI  USING    $_IN_OBJID
*                               $_IN_DATUM
*                               $_IN_CLASS
*                      CHANGING $_OT_NAME.
***** E n d(#001) DEL: 2004/08/30 S.HABU
***** Start(#001) ADD: 2004/08/30 S.HABU
FORM GET_NAME_SOSIKI  USING    $_IN_BUKRS
                               $_IN_OBJID
                               $_IN_DATUM
                      CHANGING $_OT_NAME.
***** E n d(#001) ADD: 2004/08/30 S.HABU
  DATA: LWK_STEXT(170) TYPE C.

  CALL FUNCTION 'ZHRBPJPFM_PD_00001'
    EXPORTING
***** Start(#001) ADD: 2004/08/30 S.HABU
      BUKRS                       = $_IN_BUKRS
***** E n d(#001) ADD: 2004/08/30 S.HABU
*   PLVAR                      = '01'
      OBJID                       = $_IN_OBJID
*   ISTAT                      = '1'
      DATUM                       = $_IN_DATUM
***** Start(#001) DEL: 2004/08/30 S.HABU
*      CLASS                     = $_IN_CLASS
***** E n d(#001) DEL: 2004/08/30 S.HABU
   IMPORTING
     TEXT                         = LWK_STEXT
   EXCEPTIONS
***** Start(#001) DEL: 2004/08/30 S.HABU
*     OUTSIDE_OF_THE_RANGE       = 1
***** E n d(#001) DEL: 2004/08/30 S.HABU
***** Start(#001) ADD: 2004/08/30 S.HABU
     ACQUISITION_FAILURE_OF_CLASS = 1
***** E n d(#001) ADD: 2004/08/30 S.HABU
     OBJID_DOES_NOT_EXIST         = 2
     OTHERS                       = 3 .

  IF SY-SUBRC = 0.
* ######
    CALL FUNCTION 'TEXT_SPLIT'
      EXPORTING
        LENGTH = CNS_STEXT_LEN
        TEXT   = LWK_STEXT
      IMPORTING
        LINE   = $_OT_NAME.
  ELSE.
    CLEAR $_OT_NAME.
  ENDIF.
ENDFORM.                    " get_name_sosiki
*&---------------------------------------------------------------------*
*&      Form  get_wareki
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->$_IN_SEIREKI  #####
*      <--$_OT_WAREKI   #####
*----------------------------------------------------------------------*
FORM GET_WAREKI      USING    $_IN_SEIREKI
                     CHANGING $_OT_WAREKI.

***** START(#002) ADD: 2005/04/20 K.IKUTAYA
  DATA  : LV_WAREKI(16) TYPE C.
  CLEAR : LV_WAREKI.

  DATA : W_NENGO(4),
         W_NEN(2),
         W_NEN-TEXT(2),
         W_TSUKI(2),
         W_TSUKI-TEXT(2),
         W_HI(2),
         W_HI-TEXT(2).
  CLEAR: W_NENGO,
         W_NEN,
         W_NEN-TEXT,
         W_TSUKI,
         W_TSUKI-TEXT,
         W_HI,
         W_HI-TEXT.

  CALL FUNCTION 'RP_CONVERT_JAPAN_DATE_OUT'
    EXPORTING
      SEIREKI = $_IN_SEIREKI
    IMPORTING
*   RYAKU            =
      NENGO            = W_NENGO
      NEN              = W_NEN
      NEN_TEXT         = W_NEN-TEXT
      TSUKI            = W_TSUKI
      TSUKI_TEXT       = W_TSUKI-TEXT
      HI               = W_HI
      HI_TEXT          = W_HI-TEXT.

  CONCATENATE W_NENGO
              W_NEN  W_NEN-TEXT  W_TSUKI  W_TSUKI-TEXT  W_HI  W_HI-TEXT
       INTO LV_WAREKI.

  CONDENSE LV_WAREKI NO-GAPS.
  MOVE LV_WAREKI TO $_OT_WAREKI.
***** E N D(#002) ADD: 2005/04/20 K.IKUTAYA

***** START(#002) DEL: 2005/04/20 K.IKUTAYA
*  CALL FUNCTION 'RP_CONVERT_JAPAN_DATE_OUT'
*    EXPORTING
*      SEIREKI          = $_IN_SEIREKI
*   IMPORTING
**   RYAKU            =
*      NENGO            = $_OT_WAREKI+0(04)
*      NEN              = $_OT_WAREKI+4(02)
*      NEN_TEXT         = $_OT_WAREKI+6(02)
*      TSUKI            = $_OT_WAREKI+8(02)
*      TSUKI_TEXT       = $_OT_WAREKI+10(02)
*      HI               = $_OT_WAREKI+12(02)
*      HI_TEXT          = $_OT_WAREKI+14(02).
***** E N D(#002) DEL: 2005/04/20 K.IKUTAYA


ENDFORM.                    " get_wareki
*&---------------------------------------------------------------------*
*&      Form  get_kinzk
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
FORM GET_KINZK.
  DATA: LWK_HDATE  TYPE PREL-ENDDA.   "#####
  DATA: LTAB_PHIFI TYPE STANDARD TABLE OF PHIFI.

* ########
  CALL FUNCTION 'RP_HIRE_FIRE'
   EXPORTING
     BEG             = CNS_LOWDATE
     END             = CNS_HIGHDATE
   IMPORTING
*    FIRE_DATE       =
     HIRE_DATE       = LWK_HDATE
    TABLES
      PPHIFI          = LTAB_PHIFI
      PP0000          = P0000
      PP0001          = P0001 .

* #####
  PERFORM CALC_KIKAN USING    LWK_HDATE         "#####
                              WK_KIJUN          "###
                     CHANGING STR_PERNR-KINYR   "####(#)
                              STR_PERNR-KINMT.  "####(#)

ENDFORM.                    " get_kinzk
*&---------------------------------------------------------------------*
*&      Form  calc_kikan
*&---------------------------------------------------------------------*
*        ####
*----------------------------------------------------------------------*
*      -->$_IN_BEGDA ###
*      -->$_IN_ENDDA ###
*      <--$_OT_NEN   ##(#)
*      <--$_OT_TSUKI ##(#)
*----------------------------------------------------------------------*
FORM CALC_KIKAN  USING    $_IN_BEGDA
                          VALUE($_IN_ENDDA)
                 CHANGING $_OT_NEN
                          $_OT_TSUKI.

* #####################
  $_IN_ENDDA = $_IN_ENDDA + 1 .

  CALL FUNCTION 'HRCM_TIME_PERIOD_CALCULATE'
    EXPORTING
      BEGDA               = $_IN_BEGDA
      ENDDA               = $_IN_ENDDA
   IMPORTING
     NOYRS                = $_OT_NEN
     NOMNS                = $_OT_TSUKI
*   NODYS               =
   EXCEPTIONS
     INVALID_DATES       = 1
     OVERFLOW            = 2
     OTHERS              = 3 .

  IF SY-SUBRC <> 0.
    CLEAR: $_OT_NEN,
           $_OT_TSUKI.
  ENDIF.

ENDFORM.                    " calc_kikan
*&---------------------------------------------------------------------*
*&      Form  write_header_pernr.
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM WRITE_HEADER_PERNR.

* ##########
  IF  WK_KIJUN_JP   IS INITIAL
  AND WK_SAKUSEI_JP IS INITIAL.
*   ###
    PERFORM GET_WAREKI USING       WK_KIJUN
                       CHANGING    WK_KIJUN_JP.
    CONCATENATE CNS_02 WK_KIJUN_JP INTO WK_KIJUN_JP
                                   SEPARATED BY SPACE.
*   ###
    PERFORM GET_WAREKI USING         SY-DATUM
                       CHANGING      WK_SAKUSEI_JP.
    CONCATENATE CNS_04 WK_SAKUSEI_JP INTO WK_SAKUSEI_JP
                                     SEPARATED BY SPACE.
  ENDIF.

* ######
  WRITE:/005 CNS_03 CENTERED,               "'#########'
        /005 WK_KIJUN_JP   RIGHT-JUSTIFIED, " #####
        /005 WK_SAKUSEI_JP RIGHT-JUSTIFIED. " #####
  SKIP.
* #####
  WRITE:/005(111) SY-ULINE,
        /005 SY-VLINE,
         006 CNS_05,           "'##'
         021 SY-VLINE,
         022 STR_PERNR-STEXT,
         115 SY-VLINE.
  WRITE:/005(111) SY-ULINE,
        /005 SY-VLINE,
         006 CNS_06,           "'#####'
         021 SY-VLINE,
         022 PERNR-PERNR,
         051 SY-VLINE,
         052 CNS_07,           "'##'
         066 SY-VLINE,
         067 STR_PERNR-ENAME,
         115 SY-VLINE.
  WRITE:/005(111) SY-ULINE,
        /005 SY-VLINE,
         006 CNS_08,           "'####'
         021 SY-VLINE,
         022 STR_PERNR-JPDAT,
         066 SY-VLINE,
         067 CNS_09,           "'####'
         080 SY-VLINE,
         081 STR_PERNR-KINYR,
         083 CNS_10,           "'#'
         085 STR_PERNR-KINMT,
         087 CNS_13,           "'##'
         115 SY-VLINE.
  WRITE:/005(111) SY-ULINE.
ENDFORM.                    " write_header_pernr
*&---------------------------------------------------------------------*
*&      Form  write_header_orga
*&---------------------------------------------------------------------*
*       ###############
*----------------------------------------------------------------------*
FORM WRITE_HEADER_ORGA.
  DATA LWK_TITLE(108) TYPE C.   "#######
* #########
  CASE STR_ORGA-OTYPE.
    WHEN CNS_OTYPE_O.
      LWK_TITLE = CNS_15.       "'#    #'
    WHEN CNS_OTYPE_S.
      LWK_TITLE = CNS_14.       "'#####'
    WHEN CNS_OTYPE_C.
      LWK_TITLE = CNS_16.       "'# # #'
  ENDCASE.
* #####
  SKIP.
  WRITE:/005(111) SY-ULINE,
        /005  SY-VLINE,
         006 LWK_TITLE CENTERED, "#######
         115 SY-VLINE.
  WRITE:/005(111) SY-ULINE,
        /005 SY-VLINE,
         006 CNS_17,             "'ID'
         016 SY-VLINE,
         017 CNS_18,             "'##'
         066 SY-VLINE,
         067 CNS_19,             "'#####'
         091 SY-VLINE,
         092 CNS_20,             "'####'
         107 SY-VLINE,
         108 CNS_21,             "'##'
         115 SY-VLINE.
  WRITE:/005(111) SY-ULINE.
ENDFORM.                    " write_header_orga
*&---------------------------------------------------------------------*
*&      Form  write_header_wage
*&---------------------------------------------------------------------*
*       ################
*----------------------------------------------------------------------*
FORM WRITE_HEADER_WAGE.
  DATA: LWK_TITLE(108) TYPE C,     "#######
        LWK_TEXT1(10)  TYPE C,     "######1
        LWK_TEXT2(10)  TYPE C.     "######2

  IF FLG_WAGE2 IS INITIAL.
    LWK_TITLE = CNS_23.            "'###1'
    LWK_TEXT1 = CNS_24.            "'###Lv1'
    LWK_TEXT2 = CNS_25.            "'###Gr1'
  ELSE.
    LWK_TITLE = CNS_26.            "'###2'
    LWK_TEXT1 = CNS_27.            "'###Lv2'
    LWK_TEXT2 = CNS_28.            "'###Gr2'
  ENDIF.
  SKIP.
  WRITE:/005(111) SY-ULINE,
        /005 SY-VLINE,
         006 LWK_TITLE CENTERED,   "#######
         0115 SY-VLINE.
  WRITE:/005(111) SY-ULINE,
        /005 SY-VLINE,
         006 LWK_TEXT1,            "######1
         036 SY-VLINE,
         037 LWK_TEXT2,            "######2
         066 SY-VLINE,
         067 CNS_19,               "'#####'
         091 SY-VLINE,
         092 CNS_20,               "'####'
         107 SY-VLINE,
         108 CNS_21,               "'##'
         115 SY-VLINE.
  WRITE:/005(111) SY-ULINE.
ENDFORM.                    " write_header_wage
*&---------------------------------------------------------------------*
*&      Form  WRITE_DATA
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM WRITE_DATA .
  NEW-PAGE.
* #######
  SORT  TAB_ORGA BY OTYPE BEGDA ENDDA OBJID.
  PERFORM WRITE_ORGA USING CNS_OTYPE_O.  "######
  PERFORM WRITE_ORGA USING CNS_OTYPE_S.  "#####
  PERFORM WRITE_ORGA USING CNS_OTYPE_C.  "###
* ###1
  PERFORM WRITE_WAGE TABLES TAB_WAGE1.
* ###2
  IF NOT TAB_WAGE2 IS INITIAL.
    FLG_WAGE2 = CNS_ON.                 "###2#######ON
    PERFORM WRITE_WAGE TABLES TAB_WAGE2.
  ENDIF.
ENDFORM.                    " write_data
*&---------------------------------------------------------------------*
*&      Form  write_orga
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->$_IN_OTYPE  #############
*----------------------------------------------------------------------*
FORM WRITE_ORGA  USING $_IN_OTYPE.
  CLEAR: STR_ORGA,
         FLG_LOOP.

  LOOP AT TAB_ORGA INTO  STR_ORGA
                   WHERE OTYPE = $_IN_OTYPE.
    CLEAR STR_LIST.
*   #####
    IF SY-LINNO <> 1.             "########
      IF FLG_LOOP IS INITIAL.     "######ID#######
        PERFORM WRITE_HEADER_ORGA.
      ENDIF.
    ELSE.                         "######
      PERFORM WRITE_HEADER_ORGA.
    ENDIF.
    FLG_LOOP = CNS_ON.            "########ON
*   ######
    SELECT STEXT FROM  HRP1000
                 INTO  STR_LIST-STEXT
                 UP TO 1 ROWS
                 WHERE PLVAR  = CNS_PLVAR         "#######
                 AND   OTYPE  = STR_ORGA-OTYPE    "#########
                 AND   OBJID  = STR_ORGA-OBJID    "######ID
                 AND   ISTAT  = CNS_ISTAT         "#######
                 AND   BEGDA <= STR_ORGA-BEGDA
                 AND   ENDDA >= STR_ORGA-BEGDA.
    ENDSELECT.

    IF SY-SUBRC <> 0.
      CLEAR STR_LIST-STEXT.
    ENDIF.

*   #########
    PERFORM GET_LIST_DATA USING STR_ORGA-BEGDA
                                STR_ORGA-ENDDA.

*   #####
    WRITE:/005 SY-VLINE,
           006 STR_ORGA-OBJID,        "######ID
           016 SY-VLINE,
           017 STR_LIST-STEXT,        "##########
           066 SY-VLINE,
           067 STR_ORGA-BEGDA+0(4),   "###(#)
           071 CNS_10,                "'#'
           073 STR_ORGA-BEGDA+4(2),   "###(#)
           075 CNS_11,                "'#'
           077 STR_ORGA-BEGDA+6(2),   "###(#)
           079 CNS_12,                "'#'
           091 SY-VLINE,
           092 STR_LIST-TAIYR,        "####(#)
           094 CNS_10,                "'#'
           096 STR_LIST-TAIMT,        "####(#)
           098 CNS_13,                "'##'
           107 SY-VLINE,
           108 STR_LIST-AGE,          "#####
           110 CNS_22,                "'#'
           115 SY-VLINE.
    WRITE:/005(111) SY-ULINE.
    RESERVE 3 LINES.
  ENDLOOP.
  RESERVE 8 LINES.
ENDFORM.                    " write_orga
*&---------------------------------------------------------------------*
*&      Form  get_age
*&---------------------------------------------------------------------*
*       ####
*----------------------------------------------------------------------*
*      -->$_IN_GBDAT  ####
*      -->$_IN_HANTEI ###
*      <--$_OT_AGE    ##
*----------------------------------------------------------------------*
FORM GET_AGE  USING    $_IN_GBDAT
                       $_IN_HANTEI
              CHANGING $_OT_AGE.

  CALL FUNCTION 'COMPUTE_YEARS_BETWEEN_DATES'
    EXPORTING
      FIRST_DATE                        = $_IN_GBDAT
*       MODIFY_INTERVAL                   = ' '
      SECOND_DATE                       = $_IN_HANTEI
    IMPORTING
      YEARS_BETWEEN_DATES               = $_OT_AGE
    EXCEPTIONS
      SEQUENCE_OF_DATES_NOT_VALID       = 1
      OTHERS                            = 2 .

  IF SY-SUBRC <> 0.
    CLEAR $_OT_AGE.
  ENDIF.
ENDFORM.                    " get_age
*&---------------------------------------------------------------------*
*&      Form  get_list_data
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*      -->$_IN_BEGDA ###
*      -->$_IN_ENDDA ###
*----------------------------------------------------------------------*
FORM GET_LIST_DATA USING  $_IN_BEGDA
                          $_IN_ENDDA.
  DATA  LWK_KIJUN TYPE SY-DATUM.      "##########
  CLEAR LWK_KIJUN.

* ############
  IF $_IN_ENDDA <= WK_KIJUN.          "############
    LWK_KIJUN = $_IN_ENDDA.
  ELSE.                               "###########
    LWK_KIJUN = WK_KIJUN.
  ENDIF.

* ######
  PERFORM CALC_KIKAN USING    $_IN_BEGDA      "###
                              LWK_KIJUN       "#########
                     CHANGING STR_LIST-TAIYR  "####(#)
                              STR_LIST-TAIMT. "####(#)

* #######
  PERFORM GET_AGE    USING    STR_PERNR-GBDAT "####
                              $_IN_BEGDA      "###
                     CHANGING STR_LIST-AGE.   "##

ENDFORM.                    " get_list_data
*&---------------------------------------------------------------------*
*&      Form  write_wage
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->$_TAB_WAGE  #########
*----------------------------------------------------------------------*
FORM WRITE_WAGE  TABLES   $_TAB_WAGE STRUCTURE STR_WAGE.

  LOOP AT $_TAB_WAGE INTO  STR_WAGE.
    CLEAR STR_LIST.
*   #####
    IF SY-LINNO <> 1.                 "########
      AT FIRST.
        PERFORM WRITE_HEADER_WAGE.
      ENDAT.
    ELSE.                             "######
      PERFORM WRITE_HEADER_WAGE.
    ENDIF.

*   #######
    PERFORM GET_LIST_DATA USING STR_WAGE-BEGDA  "#######
                                STR_WAGE-ENDDA. "#######

*   #####
    WRITE:/005 SY-VLINE,
           006 STR_WAGE-GROUP,        "###Gr
           036 SY-VLINE,
           037 STR_WAGE-LEVEL,        "###Lv
           066 SY-VLINE,
           067 STR_WAGE-BEGDA+0(4),   "###(#)
           071 CNS_10,                "'#'
           073 STR_WAGE-BEGDA+4(2),   "###(#)
           075 CNS_11,                "'#'
           077 STR_WAGE-BEGDA+6(2),   "###(#)
           079 CNS_12,                "'#'
           091 SY-VLINE,
           092 STR_LIST-TAIYR,        "####(#)
           094 CNS_10,                "'#'
           096 STR_LIST-TAIMT,        "####(#)
           098 CNS_13,                "'##'
           107 SY-VLINE,
           108 STR_LIST-AGE,          "#####
           110 CNS_22,                "'#'
           115 SY-VLINE.
    WRITE:/05(111) SY-ULINE.
    RESERVE 3 LINES.
  ENDLOOP.
  RESERVE 8 LINES.
ENDFORM.                    " write_wage
*&---------------------------------------------------------------------*
*&      Form  WRITE_CNT
*&---------------------------------------------------------------------*
*           ######
*----------------------------------------------------------------------*
FORM WRITE_CNT.
  FLG_END = CNS_ON.
  NEW-PAGE.
* #####
  WRITE: /001 CNS_29,              "'PROGRAM-ID:'
          013 SY-REPID,
          055 SY-TITLE,
          100 CNS_30,              "'###'
          108 SY-DATUM DD/MM/YYYY.
* ####
  SKIP 2.
  WRITE: / CNS_33,                "'**********************************'
         / CNS_31,                "'######'
           CNT_PERNR,
           CNS_32,                " #
         / CNS_33.                "'**********************************'

ENDFORM.                    " write_cnt
