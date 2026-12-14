*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_20001
*&
*&---------------------------------------------------------------------*
*& #######################
*& ###### M.Itagaki
*& ###### 2004/08/09
*& ######
*& ######
*&---------------------------------------------------------------------*
*& ####&
*&###################################
*&  ######
*&  ##################################
*&---------------------------------------------------------------------*
*& ####
*& NO.     ####     ####     ###     ####
*& ##    2004/08/23               M.Itagaki
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PA_20001 NO STANDARD PAGE HEADING
                         LINE-SIZE  170
                         LINE-COUNT  58.

***######***
TABLES: PERNR.
NODES: PERAS.

***#######***
INFOTYPES: 0001,    "####
           0028.    "######

***####***
TYPES: BEGIN OF TYP_OUT,
         HOKNO        TYPE T5JL1-LBINO,   "######
         JIGYONAME    TYPE T5JL1-JGSNM,   "######
         POSTNO       TYPE T5JL1-PSTLZ,   "####
         ADDRESS1     TYPE T5JL1-STRAS,   "#######
         ADDRESS2     TYPE T5JL1-ORT01,   "#######
         ADDRESS3     TYPE T5JL1-ORT02,   "#######
         TELNO        TYPE T5JL1-TELNR,   "####
       END OF TYP_OUT.

***############***
TYPES: BEGIN OF TYP_HELP,
          SUBTY     TYPE T578X-SUBTY,    "#####
          SBJKT     TYPE T578X-SBJKT,    "####
          WTFLD     TYPE T578X-WTFLD,    "###
          STEXT     TYPE T578W-STEXT,    "#######
      END OF TYP_HELP.

DATA: GT_HELP    TYPE STANDARD TABLE OF TYP_HELP INITIAL SIZE 10,
      GS_OUT     TYPE TYP_OUT,
      GS_HELP    TYPE TYP_HELP,
      GS_T5JL1   TYPE T5JL1,
      GS_T578X   TYPE T578X,
      GS_P0001   TYPE P0001,
      GS_P0028   TYPE P0028.

***##***
DATA: GV_WERKS(5)   TYPE C,  "####
      GV_SUB(5)     TYPE C,  "####
      GV_RODO(5)    TYPE C,  "######
      GV_BEGDA(8)   TYPE C,  "#####
      GV_WTFLD(5)   TYPE C,  "####
      GV_SYOSUM(5)  TYPE C VALUE '   0', "########
      GV_DR(5)      TYPE C VALUE '   0', "#######
      GV_DATUM(8)   TYPE C,  "#########
      GV_AD(100)    TYPE C.  "#####

***####***
DATA: GV_CNT_JUSHIN(5)  TYPE C VALUE '   0', "######
      GV_CNT_CHO1(5)    TYPE C VALUE '   0', "########
      GV_CNT_CHO2(5)    TYPE C VALUE '   0', "#########
      GV_CNT_CHO3(5)    TYPE C VALUE '   0', "########(4000Hz)
      GV_CNT_CHO4(5)    TYPE C VALUE '   0', "#########(4000Hz)
      GV_CNT_CHO5(5)    TYPE C VALUE '   0', "########(###)
      GV_CNT_CHO6(5)    TYPE C VALUE '   0', "#########(###)
      GV_CNT_X1(5)      TYPE C VALUE '   0', "##X#######
      GV_CNT_X2(5)      TYPE C VALUE '   0', "##X########
      GV_CNT_KAKU1(5)   TYPE C VALUE '   0', "########
      GV_CNT_KAKU2(5)   TYPE C VALUE '   0', "#########
      GV_CNT_PRE1(5)    TYPE C VALUE '   0', "########
      GV_CNT_PRE2(5)    TYPE C VALUE '   0', "#########
      GV_CNT_HIN1(5)    TYPE C VALUE '   0', "########
      GV_CNT_HIN2(5)    TYPE C VALUE '   0', "#########
      GV_CNT_KAN1(5)    TYPE C VALUE '   0', "#########
      GV_CNT_KAN2(5)    TYPE C VALUE '   0', "##########
      GV_CNT_CORE1(5)   TYPE C VALUE '   0', "##########
      GV_CNT_CORE2(5)   TYPE C VALUE '   0', "###########
      GV_CNT_KETTO1(5)  TYPE C VALUE '   0', "########
      GV_CNT_KETTO2(5)  TYPE C VALUE '   0', "#########
      GV_CNT_NYO1(5)    TYPE C VALUE '   0', "#######
      GV_CNT_NYO2(5)    TYPE C VALUE '   0', "########
      GV_CNT_NYO3(5)    TYPE C VALUE '   0', "###########
      GV_CNT_NYO4(5)    TYPE C VALUE '   0', "########
      GV_CNT_SHIN1(5)   TYPE C VALUE '   0', "#########
      GV_CNT_SHIN2(5)   TYPE C VALUE '   0', "##########
      GV_CNT_SYOSUM(5)  TYPE C,          "########(#####)
      GV_CNT_SHIKA1(5)  TYPE C VALUE '   0', "########
      GV_CNT_SHIKA2(5)  TYPE C VALUE '   0', "#########
      GV_CNT_DR(5)      TYPE C.              "#######(#####)

***##***
CONSTANTS: GC_LANG(2)      TYPE C   VALUE 'JA',  "####
           GC_TERM(1)      TYPE C   VALUE 'I',  "########
           GC_SUBTY(4)     TYPE C   VALUE '9999',
           GC_TEST_HEAD(2) TYPE C   VALUE '01'.

***########***
INCLUDE ZHRBPJPIN_00001.

************************************************************************
* #####
************************************************************************
SELECTION-SCREEN BEGIN OF BLOCK CHOICE1 WITH FRAME TITLE TEXT-T01.
PARAMETERS P_HOKEN  TYPE T5JL1-LBIMF OBLIGATORY.    "#######
SELECT-OPTIONS: SO_SHO FOR P0028-WTF06 OBLIGATORY NO INTERVALS.
                                                    "####
SELECT-OPTIONS: SO_DR FOR P0028-WTF06 OBLIGATORY NO INTERVALS.
                                                    "#####
SELECTION-SCREEN END OF BLOCK CHOICE1.

************************************************************************
* initialization
************************************************************************
INITIALIZATION.

  PNPTIMED = GC_TERM.  "########

  GV_DATUM+0(4) = SY-DATUM+0(4).
  GV_DATUM+4(2) = '04'.
  GV_DATUM+6(2) = '01'.
  PNPBEGDA = GV_DATUM.
                      "###############4#1#######

  GV_DATUM+0(4) = SY-DATUM+0(4) + 1.
  GV_DATUM+4(2) = '03'.
  GV_DATUM+6(2) = '31'.
  PNPENDDA = GV_DATUM.
                      "###############3#31#######

***#############################***

  SELECT * FROM T578X INTO GS_T578X
                      WHERE SUBTY = GC_SUBTY
                      AND   SBJKT = GC_TEST_HEAD.
    MOVE GS_T578X-SUBTY TO GS_HELP-SUBTY.  "#####
    MOVE GS_T578X-SBJKT TO GS_HELP-SBJKT.  "####
    MOVE GS_T578X-WTFLD TO GS_HELP-WTFLD.  "###

    SELECT SINGLE STEXT FROM T578W INTO GS_HELP-STEXT
    WHERE SPRSL = GC_LANG
    AND   SUBTY = GC_SUBTY
    AND   SBJKT = GC_TEST_HEAD
    AND   WTFLD = GS_HELP-WTFLD.  "#############

    APPEND GS_HELP TO GT_HELP.

    CLEAR GS_HELP.

  ENDSELECT.

************************************************************************
* at selection-screen
************************************************************************

***#########(####)***
AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_SHO-LOW.

  PERFORM HELP.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_SHO-HIGH.

  PERFORM HELP.
***#########(#####)***

AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_DR-LOW.

  PERFORM HELP2.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR SO_DR-HIGH.

  PERFORM HELP2.
***#########***

AT SELECTION-SCREEN.


  IF PNPTIMED <> GC_TERM.
    "######################
    MESSAGE E612(ZHRBPJP) WITH TEXT-TO2.
  ENDIF.

  IF PNPBEGDA IS INITIAL      "###########
  OR PNPENDDA IS INITIAL.
    SET CURSOR FIELD 'PNPBEGDA'.
    MESSAGE E610(ZHRBPJP) WITH TEXT-T03.
  ENDIF.
***######
  SELECT SINGLE * FROM T5JL1 INTO GS_T5JL1
                WHERE LBIMF = P_HOKEN.  "#############


  IF SY-SUBRC <> 0.              "###########
    SET CURSOR FIELD 'P_HOKEN'.
    MESSAGE E606(ZHRBPJP) WITH TEXT-W04.
  ENDIF.
************************************************************************
* start-of-selection
************************************************************************
START-OF-SELECTION.

***##########***
  SELECT SINGLE * FROM T5JL1 INTO GS_T5JL1
                      WHERE LBIMF = P_HOKEN.

  MOVE GS_T5JL1-LBINO TO GS_OUT-HOKNO.      "####
  MOVE GS_T5JL1-JGSNM TO GS_OUT-JIGYONAME.  "######
  MOVE GS_T5JL1-PSTLZ TO GS_OUT-POSTNO.     "####
  MOVE GS_T5JL1-STRAS TO GS_OUT-ADDRESS1.   "###
  MOVE GS_T5JL1-ORT01 TO GS_OUT-ADDRESS2.   "###
  MOVE GS_T5JL1-ORT02 TO GS_OUT-ADDRESS3.   "###
  MOVE GS_T5JL1-TELNR TO GS_OUT-TELNO.      "####

  IF SY-SUBRC <> 0.
    MESSAGE E606(ZHRBPJP) WITH TEXT-T07.
  ENDIF.

***######################***
  CONCATENATE GS_OUT-ADDRESS2 GS_OUT-ADDRESS3
                              GS_OUT-ADDRESS1
  INTO GV_AD.

***get peras##***
GET PERAS.  "#####################

***##########***
  PERFORM READ_P0028.

***##############***
  PERFORM COUNT.

***####***
  PERFORM SUM.

************************************************************************
* end-of-selection
************************************************************************
END-OF-SELECTION.

***####***
  PERFORM WRITE_KEKKA.  "#############
************************************************************************
* top-of-page
************************************************************************
TOP-OF-PAGE.
  PERFORM GD_WRITE_HEADER.
  SKIP.

*&---------------------------------------------------------------------*
*&      FORM  HELP
*&---------------------------------------------------------------------*
*            ##############
*----------------------------------------------------------------------*
FORM HELP.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*   DDIC_STRUCTURE         = ' '
      RETFIELD               = 'WTFLD'
*   PVALKEY                = ' '
      DYNPPROG               = SY-REPID
      DYNPNR                 = SY-DYNNR
      DYNPROFIELD            = 'SO_SHO'
*   STEPL                  = 0
*   WINDOW_TITLE           =
*   VALUE                  = ' '
      VALUE_ORG              = 'S'
*   MULTIPLE_CHOICE        = ' '
*   DISPLAY                = ' '
*   CALLBACK_PROGRAM       = ' '
*   CALLBACK_FORM          = ' '
*   MARK_TAB               =
* IMPORTING
*   USER_RESET             =
    TABLES
      VALUE_TAB              = GT_HELP
*    FIELD_TAB              = GS_field
*    RETURN_TAB             = GS_return
*   DYNPFLD_MAPPING        =
    EXCEPTIONS
      PARAMETER_ERROR        = 1
      NO_VALUES_FOUND        = 2
      OTHERS                 = 3.

  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    "help
*&---------------------------------------------------------------------*
*&      FORM  HELP2
*&---------------------------------------------------------------------*
*            ###############
*----------------------------------------------------------------------*
FORM HELP2.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*   DDIC_STRUCTURE         = ' '
      RETFIELD               = 'WTFLD'
*   PVALKEY                = ' '
      DYNPPROG               = SY-REPID
      DYNPNR                 = SY-DYNNR
      DYNPROFIELD            = 'SO_DR'
*   STEPL                  = 0
*   WINDOW_TITLE           =
*   VALUE                  = GS_fldvalue
      VALUE_ORG              = 'S'
*   MULTIPLE_CHOICE        = ' '
*   DISPLAY                = ' '
*   CALLBACK_PROGRAM       = ' '
*   CALLBACK_FORM          = ' '
*   MARK_TAB               =
*IMPORTING
*    USER_RESET            =
    TABLES
      VALUE_TAB              = GT_HELP
*    FIELD_TAB              = GS_field
*    RETURN_TAB             = GS_return
*   DYNPFLD_MAPPING        =
    EXCEPTIONS
      PARAMETER_ERROR        = 1
      NO_VALUES_FOUND        = 2
      OTHERS                 = 3.

  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                                                    "help2
*&---------------------------------------------------------------------*
*&      FORM  READ_P0028
*&---------------------------------------------------------------------*
*            ##########
*----------------------------------------------------------------------*
FORM READ_P0028.

  SORT P0028 BY SUBTY ENDDA DESCENDING.

***#####################***
  CLEAR: GV_BEGDA,
         GS_P0028.

  LOOP AT P0028 INTO GS_P0028
        WHERE SUBTY = GC_SUBTY
        AND   SBJ01 = GC_TEST_HEAD
        AND   BEGDA >= PN-BEGDA
        AND   ENDDA <= PN-ENDDA.

    GV_BEGDA = GS_P0028-BEGDA.
    EXIT.
  ENDLOOP.
***########***
  IF NOT GV_BEGDA IS INITIAL.         "########
    PERFORM READ_P0001.    "################
  ELSE.                    "############
    REJECT.
  ENDIF.

ENDFORM.                                                    "read_p0028
*&---------------------------------------------------------------------*
*&      FORM  READ_P0001
*&---------------------------------------------------------------------*
*            ########
*----------------------------------------------------------------------*
FORM READ_P0001.

  CLEAR: GV_WERKS,
         GV_SUB.

***####P0001################***
  LOOP AT P0001 INTO  GS_P0001
                WHERE BEGDA <= GV_BEGDA
                AND   ENDDA >= GV_BEGDA.

    MOVE GS_P0001-WERKS TO GV_WERKS.  "##########
    MOVE GS_P0001-BTRTL TO GV_SUB.    "##########

  ENDLOOP.
  IF SY-SUBRC <> 0.    "##############
    REJECT.
  ENDIF.

  CLEAR GV_RODO.

***#############T5J0P#############***
  SELECT SINGLE LBIMF FROM T5J0P INTO GV_RODO
  WHERE WERKS = GV_WERKS        "##########
  AND   BTRTL = GV_SUB.         "##########

  IF SY-SUBRC <> 0.
    REJECT.
  ENDIF.

***############################***
  IF NOT P_HOKEN IS INITIAL
  AND GV_RODO <> P_HOKEN.
    REJECT.
  ENDIF.

***#######################***
  GV_CNT_JUSHIN = GV_CNT_JUSHIN + 1.

ENDFORM.                                                    "read_p0001
*&---------------------------------------------------------------------*
*&      FORM  COUNT
*&---------------------------------------------------------------------*
*            ##############
*----------------------------------------------------------------------*
FORM COUNT.

***#####1000HZ####***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF01 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.   "#################
    GV_CNT_CHO1 = GV_CNT_CHO1 + 1. "##########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO .    "##################
    GV_CNT_CHO2 = GV_CNT_CHO2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1. "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1. "#############
  ENDIF.

***#####4000HZ####***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF02 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_CHO3 = GV_CNT_CHO3 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_CHO4 = GV_CNT_CHO4 + 1. "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.


***############***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF03 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_CHO5 = GV_CNT_CHO5 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_CHO6 = GV_CNT_CHO6 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.


***############***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF04 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.      "#################
    GV_CNT_X1 = GV_CNT_X1 + 1.     "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.           "##################
    GV_CNT_X2 = GV_CNT_X2 + 1.     "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL.    "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.     "#############
  ENDIF.

***#######***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF05 TO GV_WTFLD.   "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_KAKU1 = GV_CNT_KAKU1 + 1. "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_KAKU2 = GV_CNT_KAKU2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.


  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.

***#######***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF06 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.      "#################
    GV_CNT_PRE1 = GV_CNT_PRE1 + 1. "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.           "##################
    GV_CNT_PRE2 = GV_CNT_PRE2 + 1. "###########
  ENDIF.

  IF GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL.    "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.     "#############
  ENDIF.

***#######***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF07 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_HIN1 = GV_CNT_HIN1 + 1.   "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_HIN2 = GV_CNT_HIN2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.

***########***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF08 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_KAN1 = GV_CNT_KAN1 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_KAN2 = GV_CNT_KAN2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.

***#########***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF09 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_CORE1 = GV_CNT_CORE1 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_CORE2 = GV_CNT_CORE2 + 1. "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1. "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1. "#############
  ENDIF.

***#######***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF10 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_KETTO1 = GV_CNT_KETTO1 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_KETTO2 = GV_CNT_KETTO2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1. "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.

***#########***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF11 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_NYO1 = GV_CNT_NYO1 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_NYO2 = GV_CNT_NYO2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.

***##########***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF12 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_NYO3 = GV_CNT_NYO3 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_NYO4 = GV_CNT_NYO4 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1 .  "#####(##)######
  ENDIF.


  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1.  "#############
  ENDIF.

***########***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF13 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.    "#################
    GV_CNT_SHIN1 = GV_CNT_SHIN1 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_SHIN2 = GV_CNT_SHIN2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1. "#####(##)######
  ENDIF.

  IF   GV_WTFLD IN SO_DR  "#####################
  AND  GV_CNT_DR IS INITIAL.
    GV_CNT_DR = GV_CNT_DR + 1. "#############
  ENDIF.

***#######***
  CLEAR GV_WTFLD.

  MOVE GS_P0028-WTF14 TO GV_WTFLD. "####GV_wtfld######

  IF NOT GV_WTFLD IS INITIAL.        "#################
    GV_CNT_SHIKA1 = GV_CNT_SHIKA1 + 1.  "##########
  ENDIF.

  IF GV_WTFLD IN SO_SHO.    "##################
    GV_CNT_SHIKA2 = GV_CNT_SHIKA2 + 1.  "###########
  ENDIF.

  IF  GV_WTFLD IN SO_SHO
  AND GV_CNT_SYOSUM IS INITIAL. "#####(##)#######
    GV_CNT_SYOSUM = GV_CNT_SYOSUM + 1.  "#####(##)######
  ENDIF.

ENDFORM.                    "count
*&---------------------------------------------------------------------*
*&      FORM  SUM
*&---------------------------------------------------------------------*
*            ####
*----------------------------------------------------------------------*
FORM SUM.

***#####################***
  GV_SYOSUM = GV_SYOSUM + GV_CNT_SYOSUM.  "#########
  GV_DR     = GV_DR + GV_CNT_DR.          "############

  CLEAR: GV_CNT_SYOSUM,      "###################
         GV_CNT_DR.

ENDFORM.                    "sum
*&---------------------------------------------------------------------*
*&      FORM  WRITE_KEKKA
*&---------------------------------------------------------------------*
*            #############
*----------------------------------------------------------------------*
FORM WRITE_KEKKA.

***#########***
  WRITE: /01 TEXT-W03,                "####
          25 PNPBEGDA,
             TEXT-T09,
             PNPENDDA.

  WRITE: /01 TEXT-W04,                "######
          25 P_HOKEN,
         /01 TEXT-W05,                "######
          25 GS_OUT-HOKNO,
         /01 TEXT-W06,                "######
          25 GS_OUT-JIGYONAME,
         /01 TEXT-W07,                "####
          25 GS_OUT-POSTNO,
         /01 TEXT-W08,                "#######
          25 GV_AD,
         /01 TEXT-W09,                "####
          25 GS_OUT-TELNO.

  ULINE.

***##***

  WRITE: /01 TEXT-W10,
             GV_CNT_JUSHIN,
             TEXT-T08.  "######

  ULINE.

  WRITE: /10  TEXT-W11,          "######
          30  TEXT-W12,          "####
          42  TEXT-W13,          "#####
          70  TEXT-W11,          "######
          90  TEXT-W12,          "####
          110 TEXT-W13.          "#####

  SKIP.

  ULINE AT 08(112).    "###

  WRITE: /08  TEXT-W14,           "####(1000Hz)
          30  GV_CNT_CHO1,
              TEXT-T08,
          42  GV_CNT_CHO2,
              TEXT-T08,
          70  TEXT-W15,           "#####
          90  GV_CNT_KAN1,
              TEXT-T08,
          110 GV_CNT_KAN2,
              TEXT-T08,
         /08  TEXT-W16,           "####(4000Hz)
          30  GV_CNT_CHO3,
              TEXT-T08,
          42  GV_CNT_CHO4,
              TEXT-T08,
          70  TEXT-W17,           "######
          90  GV_CNT_CORE1,
              TEXT-T08,
          110 GV_CNT_CORE2,
              TEXT-T08,
         /08  TEXT-W18,           "####(###)
          30  GV_CNT_CHO5,
              TEXT-T08,
          42  GV_CNT_CHO6,
              TEXT-T08,
          70  TEXT-W19,           "####
          90  GV_CNT_KETTO1,
              TEXT-T08,
          110 GV_CNT_KETTO2,
              TEXT-T08,
         /08  TEXT-W20,           "#########
          30  GV_CNT_X1,
              TEXT-T08,
          42  GV_CNT_X2,
              TEXT-T08,
          70  TEXT-W21,           "###(#)
          90  GV_CNT_NYO1,
              TEXT-T08,
          110 GV_CNT_NYO2,
              TEXT-T08,
         /08  TEXT-W22,           "####
          30  GV_CNT_KAKU1,
              TEXT-T08,
          42  GV_CNT_KAKU2,
              TEXT-T08,
          70  TEXT-W23,           "###(##)
          90  GV_CNT_NYO3,
              TEXT-T08,
          110 GV_CNT_NYO4,
              TEXT-T08,
         /08  TEXT-W24,           "##
          30  GV_CNT_PRE1,
              TEXT-T08,
          42  GV_CNT_PRE2,
              TEXT-T08,
          70  TEXT-W25,           "#####
          90  GV_CNT_SHIN1,
              TEXT-T08,
          110 GV_CNT_SHIN2,
              TEXT-T08,
         /08  TEXT-W26,           "####
          30  GV_CNT_HIN1,
              TEXT-T08,
          42  GV_CNT_HIN2,
              TEXT-T08.

  SKIP.

  ULINE AT 08(112).    "###

  WRITE: /10  TEXT-W27,           "########
          30  GV_SYOSUM,
              TEXT-T08,
          70  TEXT-W28,           "####
          90  GV_CNT_SHIKA1,
              TEXT-T08,
          110 GV_CNT_SHIKA2,
              TEXT-T08,
         /10  TEXT-W29,           "#######
          30  GV_DR,
              TEXT-T08.

ENDFORM.                    "write_kekka
