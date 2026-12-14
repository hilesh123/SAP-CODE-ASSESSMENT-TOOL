*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PD_30001
*&
*&---------------------------------------------------------------------*
*& #####: #########
*& #####: ATSUSHI HANZAWA
*& #####: 2004/10/13
*& #####:
*& #####:
*&---------------------------------------------------------------------*
*& ####&
*&   #########################
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2004/10/13              A.HANZAWA
*& #101  2005/10/01  VI3K901740  K.Ikutaya  Unicode##
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PD_30001 NO STANDARD PAGE HEADING
                         LINE-SIZE 170
                         LINE-COUNT 58.

************************************************************************
*  ######
************************************************************************
*&----------------------------------*
*$ #### ##
*$----------------------------------*
TABLES: OBJEC.         " ###### PCH # ####

*&----------------------------------*
*$ ####### ##
*$----------------------------------*
INFOTYPES: 1000,        " ########
           1001.        " ####

*&----------------------------------*
*$ ###### ##
*$----------------------------------*
* ###
TYPES: BEGIN OF TYP_LIST,
         OBJID        TYPE HRP1001-OBJID,
                                " ######ID(######)
         STEXT(160)   TYPE C,               " ########
         PERNR        TYPE PA0001-PERNR,    " #####
         WERKS        TYPE PA0001-WERKS,    " ####
         NAME1        TYPE T500P-NAME1,     " ######
         BTRTL        TYPE PA0001-BTRTL,    " ######
         BTEXT        TYPE T001P-BTEXT,     " ########
         PERSG        TYPE PA0001-PERSG,    " #####
         PGTXT        TYPE T501T-PTEXT,     " #######
         PERSK        TYPE PA0001-PERSK,    " ####
         PTEXT        TYPE T503T-PTEXT,     " ######
         SEQNR        TYPE HRP1001-OBJID,   " ##########
       END   OF TYP_LIST,
         TYP_TBL_LIST TYPE STANDARD TABLE OF TYP_LIST.

* ALV###
TYPES: BEGIN OF TYP_ALV,
         TEXT(160)    TYPE C,               " ####
         STEXT        TYPE HRP1000-STEXT,   " #######
         KOSTL        TYPE CSKS-KOSTL,      " #####
         PERNR        TYPE PA0001-PERNR,    " #####
         CNAME        TYPE PA0002-CNAME,    " #########
         KNAME        TYPE PA0002-CNAME,    " #########
         BUTXT        TYPE T001-BUTXT,      " ####
         NAME1        TYPE T500P-NAME1,     " ######
         BTEXT        TYPE T001P-BTEXT,     " ########
         PGTXT        TYPE T501T-PTEXT,     " #######
         PTEXT        TYPE T503T-PTEXT,     " ######
       END   OF TYP_ALV,
         TYP_TBL_ALV  TYPE STANDARD TABLE OF TYP_ALV.

* ALV########
TYPES: BEGIN OF TYP_ALV_DATA,
         OBJID        TYPE HRP1001-OBJID,
                                " ######ID(######)
         TEXT(160)    TYPE C,               " ####
         STEXT        TYPE HRP1000-STEXT,   " #######
         KOSTL        TYPE CSKS-KOSTL,      " #####
         PERNR        TYPE PA0001-PERNR,    " #####
         CNAME        TYPE PA0002-CNAME,    " #########
         KNAME        TYPE PA0002-CNAME,    " #########
         BUTXT        TYPE T001-BUTXT,      " ####
         NAME1        TYPE T500P-NAME1,     " ######
         BTEXT        TYPE T001P-BTEXT,     " ########
         PGTXT        TYPE T501T-PTEXT,     " #######
         PTEXT        TYPE T503T-PTEXT,     " ######
         SEQNR        TYPE HRP1001-OBJID,   " ##########
       END   OF TYP_ALV_DATA,
         TYP_TBL_ALV_DATA  TYPE STANDARD TABLE OF TYP_ALV_DATA.

* ###########ID###
TYPES: BEGIN OF TYP_OBJID,
         OBJID         TYPE HRP1001-OBJID,
                                " ######ID(######)
       END   OF TYP_OBJID,
         TYP_TBL_OBJID TYPE STANDARD TABLE OF TYP_OBJID.

* ##############
TYPES: BEGIN OF TYP_OBJNO,
         OBJID         TYPE HRP1001-OBJID,
                                " ######ID(######)
         SEQNR         TYPE HRP1001-OBJID,  "##
       END   OF TYP_OBJNO,
         TYP_TBL_OBJNO TYPE STANDARD TABLE OF TYP_OBJNO.

* ##########
TYPES: BEGIN OF TYP_HRP1000,
         OBJID        TYPE HRP1000-OBJID,   " ######ID
         ISTAT        TYPE HRP1000-ISTAT,   " #######
         BEGDA        TYPE HRP1000-BEGDA,   " #####
         ENDDA        TYPE HRP1000-ENDDA,   " #####
         STEXT        TYPE HRP1000-STEXT,   " ####
       END   OF TYP_HRP1000.

TYPES:  TYP_HRP1000_REF TYPE SORTED TABLE OF TYP_HRP1000
                                     WITH NON-UNIQUE KEY OBJID
                                                         ISTAT
                                                         BEGDA
                                                         ENDDA
                                                         STEXT.

* #######HRP1001#
TYPES: BEGIN OF TYP_HRP1001,
         OBJID        TYPE HRP1001-OBJID,   " ######ID
         ISTAT        TYPE HRP1001-ISTAT,   " #######
         RSIGN        TYPE HRP1001-RSIGN,   " ####
         RELAT        TYPE HRP1001-RELAT,   " #########
         BEGDA        TYPE HRP1001-BEGDA,   " #####
         ENDDA        TYPE HRP1001-ENDDA,   " #####
         SOBID        TYPE HRP1001-SOBID,   " ######### ID
       END   OF TYP_HRP1001.

TYPES:  TYP_HRP1001_REF TYPE SORTED TABLE OF TYP_HRP1001
                                     WITH NON-UNIQUE KEY OBJID
                                                         ISTAT
                                                         RSIGN
                                                         RELAT
                                                         BEGDA
                                                         ENDDA
                                                         SOBID.


* #######
TYPES: BEGIN OF TYP_PA0000,
         PERNR        TYPE PA0000-PERNR,    " #####
         BEGDA        TYPE PA0000-BEGDA,    " #####
         ENDDA        TYPE PA0000-ENDDA,    " #####
         STAT2        TYPE PA0000-STAT2,    " #########
       END   OF TYP_PA0000.

TYPES:  TYP_PA0000_REF TYPE SORTED TABLE OF TYP_PA0000
                                     WITH NON-UNIQUE KEY PERNR
                                                         BEGDA
                                                         ENDDA
                                                         STAT2.

* ###############################
* ##### *
TYPES: BEGIN OF TYP_PA0001,
         PERNR        TYPE PA0001-PERNR,    " #####
         BEGDA        TYPE PA0001-BEGDA,    " #####
         ENDDA        TYPE PA0001-ENDDA,    " #####
         BUKRS        TYPE PA0001-BUKRS,    " #####
         WERKS        TYPE PA0001-WERKS,    " ####
         BTRTL        TYPE PA0001-BTRTL,    " ######
         PERSG        TYPE PA0001-PERSG,    " #####
         PERSK        TYPE PA0001-PERSK,    " ####
         KOSTL        TYPE PA0001-KOSTL,    " #####
       END   OF TYP_PA0001.

TYPES:  TYP_PA0001_REF TYPE SORTED TABLE OF TYP_PA0001
                                     WITH NON-UNIQUE KEY PERNR
                                     BEGDA
                                     ENDDA.

* ######
TYPES: BEGIN OF TYP_PA0002,
         PERNR        TYPE PA0002-PERNR,    " #####
         BEGDA        TYPE PA0002-BEGDA,    " #####
         ENDDA        TYPE PA0002-ENDDA,    " #####
         NACHN        TYPE PA0002-NACHN,    " ##########
         VORNA        TYPE PA0002-VORNA,    " ##########
         LNAMK        TYPE PA0002-LNAMK,    " ##########
         FNAMK        TYPE PA0002-FNAMK,    " ##########
       END   OF TYP_PA0002.

TYPES:  TYP_PA0002_REF TYPE SORTED TABLE OF TYP_PA0002
                                     WITH NON-UNIQUE KEY PERNR
                                                         BEGDA
                                                         ENDDA.

* #####
TYPES: BEGIN OF TYP_T001,
         BUKRS        TYPE T001-BUKRS,      " #####
         BUTXT        TYPE T001-BUTXT,      " ####
       END   OF TYP_T001.

TYPES:  TYP_T001_REF TYPE SORTED TABLE OF TYP_T001
                                     WITH NON-UNIQUE KEY BUKRS
                                                         BUTXT.

* #######
TYPES: BEGIN OF TYP_T500P,
         PERSA        TYPE T500P-PERSA,     " ####
         BUKRS        TYPE T500P-BUKRS,     " #####
         NAME1        TYPE T500P-NAME1,     " ########
       END   OF TYP_T500P.

TYPES:  TYP_T500P_REF TYPE SORTED TABLE OF TYP_T500P
                                     WITH NON-UNIQUE KEY PERSA
                                                         BUKRS
                                                         NAME1.

* #########
TYPES: BEGIN OF TYP_T001P,
         WERKS        TYPE T001P-WERKS,     " ####
         BTRTL        TYPE T001P-BTRTL,     " ######
         BTEXT        TYPE T001P-BTEXT,     " ##########
       END   OF TYP_T001P.

TYPES:  TYP_T001P_REF TYPE SORTED TABLE OF TYP_T001P
                                     WITH NON-UNIQUE KEY WERKS
                                                         BTRTL
                                                         BTEXT.

* ########
TYPES: BEGIN OF TYP_T501T,
         PERSG        TYPE T501T-PERSG,     " #####
         PTEXT        TYPE T501T-PTEXT,     " #########
       END   OF TYP_T501T.

TYPES:  TYP_T501T_REF TYPE SORTED TABLE OF TYP_T501T
                                     WITH NON-UNIQUE KEY PERSG
                                                         PTEXT.

* #######
TYPES: BEGIN OF TYP_T503T,
         PERSK        TYPE T503T-PERSK,     " ####
         PTEXT        TYPE T503T-PTEXT,     " ########
       END   OF TYP_T503T.

TYPES:  TYP_T503T_REF TYPE SORTED TABLE OF TYP_T503T
                                     WITH NON-UNIQUE KEY PERSK
                                                         PTEXT.

* ################
TYPES: BEGIN OF TYP_CHECK,
         CBNAME(7)     TYPE C,               " #########
         CBTEXT(14)    TYPE C,               " ############
         CBSORT(5)     TYPE C,               " ###########
       END   OF TYP_CHECK,
         TYP_TBL_CHECK TYPE STANDARD TABLE OF TYP_CHECK.

* #######
TYPES: BEGIN OF TYP_SORT,
         SITEM(5)      TYPE C,               " ###
         STEXT(14)     TYPE C,               " ######
       END   OF TYP_SORT,
         TYP_TBL_SORT  TYPE STANDARD TABLE OF TYP_SORT.


*&----------------------------------*
*$ ###### ##
*$----------------------------------*
* #######
DATA GT_LIST    TYPE STANDARD TABLE OF TYP_LIST.

* ALV###
DATA GT_ALV     TYPE STANDARD TABLE OF TYP_ALV.

* ALV########
DATA GT_ALV_DATA TYPE STANDARD TABLE OF TYP_ALV_DATA.

* ###########ID###
DATA GT_ROOT_OBJID TYPE STANDARD TABLE OF TYP_OBJID.

DATA GT_OBJID      TYPE STANDARD TABLE OF SWHACTOR.

* ##############
DATA GT_OBJNO TYPE STANDARD TABLE OF TYP_OBJNO.

* #######
DATA GT_HRP1000 TYPE TYP_HRP1000_REF.

* #######HRP1001)
DATA GT_HRP1001 TYPE TYP_HRP1001_REF.

* #######
DATA GT_PA0000  TYPE TYP_PA0000_REF.

* ###############################
DATA GT_PA0001    TYPE TYP_PA0001_REF.

* ######
DATA GT_PA0002    TYPE TYP_PA0002_REF.

* #####
DATA GT_T001      TYPE TYP_T001_REF.

* #######
DATA GT_T500P     TYPE TYP_T500P_REF.

* #########
DATA GT_T001P     TYPE TYP_T001P_REF.

* ########
DATA GT_T501T     TYPE TYP_T501T_REF.

* #######
DATA GT_T503T     TYPE TYP_T503T_REF.

* ################
DATA GT_CHECK     TYPE STANDARD TABLE OF TYP_CHECK.

* #######
DATA GT_SORT      TYPE STANDARD TABLE OF TYP_SORT.

* ALV###
TYPE-POOLS: SLIS.
DATA: GT_FIELDCAT    TYPE SLIS_T_FIELDCAT_ALV, " ALV######
      GT_EVENTS      TYPE SLIS_T_EVENT,        " ALV######
      GT_LISTHEADER  TYPE SLIS_T_LISTHEADER,   " ALV######
      GS_LAYOUT      TYPE SLIS_LAYOUT_ALV.     " ALV#######

*&----------------------------------*
*$ ### ##
*$----------------------------------*
DATA: GS_HRP1001 TYPE TYP_HRP1001,   " ######
      GS_P0000   TYPE TYP_PA0000,     " #######
      GS_P0001   TYPE TYP_PA0001,     " #######
      GS_SORT    TYPE TYP_SORT.      " #####

*&----------------------------------*
*$ ## ##
*$----------------------------------*
DATA: GV_KOSTL     TYPE CSKS-KOSTL,   " #####
      GV_DATE(14)  TYPE C,            " ##
      GV_UTEXT(80) TYPE C,            " #######
      GV_MASK(14)  TYPE C VALUE '____#__#__#', " ###
      GV_LINE_PA0000 TYPE I.           " PA0000########

*&----------------------------------*
*$ #### ##
*$----------------------------------*
DATA: GV_CTR_ALL   TYPE I.            " #######

*&----------------------------------*
*$ ### ##
*$----------------------------------*
DATA: GV_FLG_LIST2 TYPE C.            " ########/#####

*&----------------------------------*
*$ ## ##
*$----------------------------------*
CONSTANTS:
* #####
           GC_PLVAR(2)    TYPE C VALUE '01',    " #######
           GC_ON(1)       TYPE C VALUE 'X',
           GC_CHKNUM1(2)  TYPE C VALUE '01',
           GC_CHKNUM2(2)  TYPE C VALUE '05',
           GC_CHKNUM3(2)  TYPE C VALUE '09',
           GC_CHKNUM4(2)  TYPE C VALUE '13',
           GC_CHKNUM5(2)  TYPE C VALUE '17',
* ###########
*           GC_OBJID(5)    TYPE C VALUE 'OBJID', " ######ID
           GC_OBJID(5)    TYPE C VALUE 'SEQNR', " ######ID#####
           GC_WERKS(5)    TYPE C VALUE 'WERKS', " ####
           GC_BTRTL(5)    TYPE C VALUE 'BTRTL', " ######
           GC_PERSG(5)    TYPE C VALUE 'PERSG', " #####
           GC_PERSK(5)    TYPE C VALUE 'PERSK', " ####
           GC_DSPACE(2)   TYPE C VALUE '  ',
           GC_O(1)        TYPE C VALUE 'O',     " ######
           GC_S(1)        TYPE C VALUE 'S',     " #####
           GC_P(1)        TYPE C VALUE 'P',     " ###
           GC_K(1)        TYPE C VALUE 'K',     " #####
           GC_MOLGA(2)    TYPE C VALUE '22',    " ###
           GC_LAND1(2)    TYPE C VALUE 'JP',    " ####
           GC_LANG(1)     TYPE C VALUE 'J',     " ####
           GC_STAT(1)     TYPE C VALUE '3',     " #########
* ALV###
           GC_TOP_OF_PAGE(11) TYPE C VALUE 'TOP_OF_PAGE', "TOP_OF_PAGE
           GC_LINE_TYP_H      TYPE C VALUE 'H', "ALV#########H
* #####
           GC_A           TYPE C VALUE 'A',     " ##A
           GC_B           TYPE C VALUE 'B',     " ##B
           GC_002(3)      TYPE C VALUE '002',
           GC_003(3)      TYPE C VALUE '003',
           GC_ORGEH(8)    TYPE C VALUE 'ORGEH', " ####
* #######
           GC_TXTSPL(3)   TYPE C VALUE '160'.

*&----------------------------------*
*$ ##### ##
*$----------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK BLK1
                 WITH FRAME TITLE TEXT-006.    " ####
* 1#######
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS P_RADI01 RADIOBUTTON GROUP UNIT
                    DEFAULT 'X' USER-COMMAND UC1. " ###
SELECTION-SCREEN COMMENT (6)  TEXT-001 FOR FIELD P_RADI01.
SELECTION-SCREEN POSITION 20.
PARAMETERS P_CHK01  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-002 FOR FIELD P_CHK01.
SELECTION-SCREEN POSITION 40.
PARAMETERS P_CHK02  AS CHECKBOX.               " #######
SELECTION-SCREEN COMMENT (14) TEXT-003 FOR FIELD P_CHK02.
SELECTION-SCREEN POSITION 60.
PARAMETERS P_CHK03  AS CHECKBOX.               " ######
SELECTION-SCREEN COMMENT (12) TEXT-004 FOR FIELD P_CHK03.
SELECTION-SCREEN POSITION 79.
PARAMETERS P_CHK04  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-005 FOR FIELD P_CHK04.
SELECTION-SCREEN END   OF LINE.

* 2#########
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS P_RADI02 RADIOBUTTON GROUP UNIT.    " #####
SELECTION-SCREEN COMMENT (10) TEXT-002 FOR FIELD P_RADI02.
SELECTION-SCREEN POSITION 20.
PARAMETERS P_CHK05  AS CHECKBOX.               " ###
SELECTION-SCREEN COMMENT (6)  TEXT-001 FOR FIELD P_CHK05.
SELECTION-SCREEN POSITION 40.
PARAMETERS P_CHK06  AS CHECKBOX.               " #######
SELECTION-SCREEN COMMENT (14) TEXT-003 FOR FIELD P_CHK06.
SELECTION-SCREEN POSITION 60.
PARAMETERS P_CHK07  AS CHECKBOX.               " ######
SELECTION-SCREEN COMMENT (12) TEXT-004 FOR FIELD P_CHK07.
SELECTION-SCREEN POSITION 79.
PARAMETERS P_CHK08  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-005 FOR FIELD P_CHK08.
SELECTION-SCREEN END   OF LINE.

* 3###########
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS P_RADI03 RADIOBUTTON GROUP UNIT.    " #######
SELECTION-SCREEN COMMENT (14) TEXT-003 FOR FIELD P_RADI03.
SELECTION-SCREEN POSITION 20.
PARAMETERS P_CHK09  AS CHECKBOX.               " ###
SELECTION-SCREEN COMMENT (6)  TEXT-001 FOR FIELD P_CHK09.
SELECTION-SCREEN POSITION 40.
PARAMETERS P_CHK10  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-002 FOR FIELD P_CHK10.
SELECTION-SCREEN POSITION 60.
PARAMETERS P_CHK11  AS CHECKBOX.               " ######
SELECTION-SCREEN COMMENT (12) TEXT-004 FOR FIELD P_CHK11.
SELECTION-SCREEN POSITION 79.
PARAMETERS P_CHK12  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-005 FOR FIELD P_CHK12.
SELECTION-SCREEN END   OF LINE.

* 4##########
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS P_RADI04 RADIOBUTTON GROUP UNIT.    " ######
SELECTION-SCREEN COMMENT (12)  TEXT-004 FOR FIELD P_RADI04.
SELECTION-SCREEN POSITION 20.
PARAMETERS P_CHK13  AS CHECKBOX.               " ###
SELECTION-SCREEN COMMENT (6)  TEXT-001 FOR FIELD P_CHK13.
SELECTION-SCREEN POSITION 40.
PARAMETERS P_CHK14  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-002 FOR FIELD P_CHK14.
SELECTION-SCREEN POSITION 60.
PARAMETERS P_CHK15  AS CHECKBOX.               " #######
SELECTION-SCREEN COMMENT (14) TEXT-003 FOR FIELD P_CHK15.
SELECTION-SCREEN POSITION 79.
PARAMETERS P_CHK16  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-005 FOR FIELD P_CHK16.
SELECTION-SCREEN END   OF LINE.

* 5#########
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS P_RADI05 RADIOBUTTON GROUP UNIT.    " #####
SELECTION-SCREEN COMMENT (10) TEXT-005 FOR FIELD P_RADI05.
SELECTION-SCREEN POSITION 20.
PARAMETERS P_CHK17  AS CHECKBOX.               " ###
SELECTION-SCREEN COMMENT (6)  TEXT-001 FOR FIELD P_CHK17.
SELECTION-SCREEN POSITION 40.
PARAMETERS P_CHK18  AS CHECKBOX.               " #####
SELECTION-SCREEN COMMENT (10) TEXT-002 FOR FIELD P_CHK18.
SELECTION-SCREEN POSITION 60.
PARAMETERS P_CHK19  AS CHECKBOX.               " #######
SELECTION-SCREEN COMMENT (14) TEXT-003 FOR FIELD P_CHK19.
SELECTION-SCREEN POSITION 79.
PARAMETERS P_CHK20  AS CHECKBOX.               " ######
SELECTION-SCREEN COMMENT (12) TEXT-004 FOR FIELD P_CHK20.
SELECTION-SCREEN END   OF LINE.

SELECTION-SCREEN END   OF BLOCK BLK1.

***********************************************************************
* INCLUDE ##
***********************************************************************
***########***
INCLUDE ZHRBPJPIN_00001.

************************************************************************
*    ####
************************************************************************
INITIALIZATION.
* ###
  PERFORM INIT.

* ##PCH##############01####
  PCHPLVAR = GC_PLVAR.

************************************************************************
*    ######
************************************************************************
AT SELECTION-SCREEN OUTPUT.

* ##PCH################O]###
  PCHOTYPE = 'O '.

* #################
  CASE GC_ON.
*   ###
    WHEN P_RADI01.
      PERFORM CHANGE_SCREEN USING GC_CHKNUM1.
*   #####
    WHEN P_RADI02.
      PERFORM CHANGE_SCREEN USING GC_CHKNUM2.
*   #######
    WHEN P_RADI03.
      PERFORM CHANGE_SCREEN USING GC_CHKNUM3.
*   ######
    WHEN P_RADI04.
      PERFORM CHANGE_SCREEN USING GC_CHKNUM4.
*   #####
    WHEN P_RADI05.
      PERFORM CHANGE_SCREEN USING GC_CHKNUM5.
  ENDCASE.

************************************************************************
*    ###
************************************************************************
START-OF-SELECTION.

* ##############
  SET PF-STATUS 'ALVLIST'.

* DB##################
  PERFORM GET_DBDATA  CHANGING GT_HRP1000
                               GT_HRP1001
                               GT_PA0000
                               GT_PA0001
                               GT_PA0002
                               GT_T001
                               GT_T500P
                               GT_T001P
                               GT_T501T
                               GT_T503T.

* #################
  PERFORM GET_CHECKBOX_DATA TABLES GT_CHECK.

* ######
  PERFORM DIV_SORT_ORDER TABLES GT_SORT
                                GT_CHECK.


************************************************************************
*    GET OBJEC
************************************************************************
GET OBJEC.

* #######
  LOOP AT P1001 WHERE OTYPE = GC_O
                  AND BEGDA <= PCHOBEG
                  AND ENDDA >= PCHOBEG
                  AND RSIGN = GC_B
                  AND RELAT = GC_003
                  AND SCLAS = GC_S.

* #####
    LOOP AT GT_HRP1001 INTO GS_HRP1001
                       WHERE OBJID = P1001-SOBID
                         AND BEGDA <= PCHOBEG
                         AND ENDDA >= PCHOBEG.

* ######
      SELECT SINGLE PERNR BEGDA ENDDA STAT2
                          FROM PA0000
                          INTO CORRESPONDING FIELDS OF GS_P0000
                          WHERE PERNR = GS_HRP1001-SOBID
                          AND   BEGDA <= PCHOBEG
                          AND   ENDDA >= PCHOBEG
                          AND   STAT2 = GC_STAT.

* ###############
      IF SY-SUBRC <> 0.
        CONTINUE.
      ENDIF.

* ######
* ##############################
* ##### *
      SELECT SINGLE PERNR BEGDA ENDDA BUKRS WERKS BTRTL PERSG PERSK
                                   KOSTL
                          FROM PA0001
                          INTO CORRESPONDING FIELDS OF GS_P0001
                          WHERE PERNR = GS_HRP1001-SOBID
                          AND   PLANS = GS_HRP1001-OBJID
                          AND   BEGDA <= PCHOBEG
                          AND   ENDDA >= PCHOBEG.

* ############################
      IF SY-SUBRC <> 0.
        CONTINUE.
      ENDIF.

* #################
      PERFORM GET_PERSONAL_DATA TABLES GT_LIST
                                       GT_ALV_DATA
                                USING  GS_HRP1001-SOBID
                                       GS_HRP1001-OBJID
                                       P1001-OBJID
                                       GS_P0001
                                       GT_HRP1000
                                       GT_T001
                                       GT_T500P
                                       GT_T001P
                                       GT_T501T
                                       GT_T503T.
    ENDLOOP.
  ENDLOOP.

************************************************************************
*    ###
************************************************************************
END-OF-SELECTION.

* ###############
  IF GT_LIST IS INITIAL.
    EXIT.
  ENDIF.

* ###########
  PERFORM GET_ORGEH_NO TABLES   GT_OBJID
                                GT_OBJNO
                        USING   GT_ROOT_OBJID .

* ###############
  PERFORM MAT_ORGEH_NO TABLES  GT_OBJNO
                               GT_LIST.

* ###########
  PERFORM COUNT_PERNUM TABLES GT_LIST
                              GT_SORT
                       USING GV_CTR_ALL.

* ######
  NEW-PAGE.

  GV_FLG_LIST2 = GC_ON.

  WRITE: /   TEXT-014,      " *****************************
         /   TEXT-015,      " ########
          18 GV_CTR_ALL,
          30 TEXT-016,      " #
         /   TEXT-014.

* ############################
  IF SY-BATCH IS NOT INITIAL.
* ###########
    PERFORM OUT_PERNR_LIST TABLES GT_ALV
                                  GT_OBJID
                                  GT_ROOT_OBJID
                            USING GT_LISTHEADER
                                  GT_FIELDCAT
                                  GT_EVENTS
                                  GS_LAYOUT
                                  GT_ALV_DATA.
  ENDIF.

************************************************************************
*    #######
************************************************************************
TOP-OF-PAGE.

* #######
  PERFORM GD_WRITE_HEADER.

  SKIP 1.

* #######
  IF GV_FLG_LIST2 IS INITIAL.
    CLEAR GV_UTEXT.

* #####
    GV_DATE = PCHOBEG.

* ######
    LOOP AT GT_SORT INTO GS_SORT.

      CONCATENATE GV_UTEXT GS_SORT-STEXT INTO GV_UTEXT
                  SEPARATED BY GC_DSPACE.

    ENDLOOP.

    WRITE: /    TEXT-007,      " #######
            018 GV_DATE USING EDIT MASK GV_MASK, " ##
           /    TEXT-008,      " #######
            016 GV_UTEXT.      "

    ULINE /.

    FORMAT COLOR COL_HEADING.

    WRITE:  /    TEXT-012,     " ##
              15 TEXT-006,     " ####
             170 SPACE.
    FORMAT COLOR OFF.

    ULINE /.

  ENDIF.

************************************************************************
*    AT USER-COMMAND
************************************************************************
AT USER-COMMAND.

  IF SY-UCOMM = 'LIST'.

* ###########
    PERFORM OUT_PERNR_LIST TABLES GT_ALV
                                  GT_OBJID
                                  GT_ROOT_OBJID
                            USING GT_LISTHEADER
                                  GT_FIELDCAT
                                  GT_EVENTS
                                  GS_LAYOUT
                                  GT_ALV_DATA.

  ENDIF.
************************************************************************
*    ######
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  TOP_OF_PAGE
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
FORM TOP_OF_PAGE .
* ALV #####
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      IT_LIST_COMMENTARY = GT_LISTHEADER.

ENDFORM.                    " TOP_OF_PAGE
*&---------------------------------------------------------------------*
*&      Form  CHANGE_SCREEN
*&---------------------------------------------------------------------*
*       #################
*----------------------------------------------------------------------*
*      -->IC_CHKNUM  ##########
*----------------------------------------------------------------------*
FORM CHANGE_SCREEN  USING    VALUE(IC_CHKNUM).

  DATA: LV_CHKNAME(7) TYPE C VALUE 'P_CHK',  " #########
        LV_NUM(2)     TYPE N,                " ##########
        LV_CBCOL      TYPE I.                " ###########

  CLEAR: LV_CBCOL.

  LV_NUM = 1.

  LOOP AT SCREEN .

    LV_CHKNAME+5(2) = LV_NUM.

    IF SCREEN-NAME = LV_CHKNAME.
*     ################
      IF  LV_NUM >= IC_CHKNUM
      AND LV_CBCOL < 4 .
        SCREEN-INPUT = 1.
        LV_CBCOL = LV_CBCOL + 1.

*     ########
      ELSE.
        SCREEN-INPUT = 0.
      ENDIF.

      IF LV_NUM = 20.
        CLEAR LV_NUM.
      ENDIF.
      LV_NUM = LV_NUM + 1.

    ENDIF.

    IF SCREEN-NAME = 'PCHOTYPE'.
      SCREEN-INPUT = 0.
    ENDIF.

    MODIFY SCREEN.
  ENDLOOP.

ENDFORM.                    " CHANGE_SCREEN
*&---------------------------------------------------------------------*
*&      Form  INIT
*&---------------------------------------------------------------------*
*       ###
*----------------------------------------------------------------------*
FORM INIT .
* #########
  REFRESH: GT_LIST,
           GT_ALV,
           GT_ALV_DATA,
           GT_ROOT_OBJID,
           GT_OBJID,
           GT_HRP1001,
           GT_PA0000,
           GT_PA0001,
           GT_T001,
           GT_T500P,
           GT_T001P,
           GT_T501T,
           GT_T503T.

* ######
  CLEAR: GS_HRP1001,
         GS_SORT.

* #####
  CLEAR: GV_UTEXT,
         GV_CTR_ALL,
         GV_FLG_LIST2.

ENDFORM.                    " INIT
*&---------------------------------------------------------------------*
*&      Form  GET_PERSONAL_DATA
*&---------------------------------------------------------------------*
*       #################
*----------------------------------------------------------------------*
*      <--ET_LIST     ###########
*      <--ET_ALV_DATA ALV#######
*      -->IT_P0001      ###########
*      -->IT_HRP1000  ###########
*      -->IT_T001     #########
*      -->IT_T500P    ###########
*      -->IT_T001P    #############
*      -->IT_T501T    ############
*      -->IT_T503T    ###########
*      -->IV_PERNR    #####
*      -->IV_OBJID_S  ######ID(#####)
*      -->IV_OBJID_O  ######ID(######)
*      -->IV_KOSTL    #####
*----------------------------------------------------------------------*
FORM GET_PERSONAL_DATA  TABLES   ET_LIST
                                 ET_ALV_DATA
                        USING    VALUE(IV_PERNR)
                                 VALUE(IV_OBJID_S)
                                 VALUE(IV_OBJID_O)
                                 IT_P0001   TYPE TYP_PA0001
                                 IT_HRP1000 TYPE TYP_HRP1000_REF
                                 IT_T001    TYPE TYP_T001_REF
                                 IT_T500P   TYPE TYP_T500P_REF
                                 IT_T001P   TYPE TYP_T001P_REF
                                 IT_T501T   TYPE TYP_T501T_REF
                                 IT_T503T   TYPE TYP_T503T_REF.

  DATA: LS_LIST    TYPE TYP_LIST,
        LS_ALV_DATA TYPE TYP_ALV_DATA,
        LS_HRP1000 TYPE TYP_HRP1000,      " #########
        LS_P0002   TYPE TYP_PA0002,       " ########
        LS_T001    TYPE TYP_T001,         " ##########
        LS_T500P   TYPE TYP_T500P,        " #########
        LS_T001P   TYPE TYP_T001P,        " ###########
        LS_T501T   TYPE TYP_T501T,        " ##########
        LS_T503T   TYPE TYP_T503T.        " #########

  CLEAR: LS_LIST,
         LS_ALV_DATA,
         LS_HRP1000,
         LS_P0002,
         LS_T001,
         LS_T500P,
         LS_T001P,
         LS_T501T,
         LS_T503T.

* ##########
  LS_LIST-OBJID = IV_OBJID_O.         " ######ID(######)
  LS_LIST-PERNR = IV_PERNR.           " #####
  LS_LIST-WERKS = IT_P0001-WERKS.     " ####
  LS_LIST-BTRTL = IT_P0001-BTRTL.     " ######
  LS_LIST-PERSG = IT_P0001-PERSG.     " #####
  LS_LIST-PERSK = IT_P0001-PERSK.     " ####

* ALV##########
* ######
  PERFORM GET_ORG_NAME USING    IV_OBJID_O
                       CHANGING LS_ALV_DATA-TEXT.

  LS_LIST-STEXT = LS_ALV_DATA-TEXT.

* #########
  CLEAR LS_HRP1000.
  LOOP AT IT_HRP1000 INTO LS_HRP1000
                     WHERE OBJID = IV_OBJID_S
                       AND BEGDA <= PCHOBEG
                       AND ENDDA >= PCHOBEG.

    LS_ALV_DATA-STEXT = LS_HRP1000-STEXT.
    EXIT.
  ENDLOOP.

* ######ID
  LS_ALV_DATA-OBJID = IV_OBJID_O.

* #######
  PERFORM GET_KOSTL  USING IV_PERNR
                     CHANGING LS_ALV_DATA-KOSTL.
  IF LS_ALV_DATA-KOSTL IS INITIAL.
    LS_ALV_DATA-KOSTL = IT_P0001-KOSTL.
  ENDIF.

* #######
  LS_ALV_DATA-PERNR = IV_PERNR.

* ##############
  SELECT SINGLE PERNR BEGDA ENDDA NACHN VORNA LNAMK FNAMK
                      FROM PA0002
                      INTO CORRESPONDING FIELDS OF LS_P0002
                      WHERE PERNR = IV_PERNR
                        AND BEGDA <= PCHOBEG
                        AND ENDDA >= PCHOBEG.

  CONCATENATE LS_P0002-NACHN LS_P0002-VORNA INTO LS_ALV_DATA-CNAME
              SEPARATED BY GC_DSPACE.

  CONCATENATE LS_P0002-LNAMK LS_P0002-FNAMK INTO LS_ALV_DATA-KNAME
              SEPARATED BY GC_DSPACE.


* ######
  CLEAR LS_T001.
  LOOP AT IT_T001 INTO LS_T001
                  WHERE BUKRS = IT_P0001-BUKRS.
    LS_ALV_DATA-BUTXT = LS_T001-BUTXT.
    EXIT.
  ENDLOOP.

* ########
  CLEAR LS_T500P.
  LOOP AT IT_T500P INTO LS_T500P
                   WHERE PERSA = IT_P0001-WERKS.

    LS_LIST-NAME1 = LS_T500P-NAME1.
    LS_ALV_DATA-NAME1  = LS_T500P-NAME1.
    EXIT.
  ENDLOOP.

* ##########
  CLEAR LS_T001P.
  LOOP AT IT_T001P INTO LS_T001P
                   WHERE WERKS = IT_P0001-WERKS
                   AND   BTRTL = IT_P0001-BTRTL.
    LS_LIST-BTEXT = LS_T001P-BTEXT.
    LS_ALV_DATA-BTEXT  = LS_T001P-BTEXT.
    EXIT.
  ENDLOOP.

* #########
  CLEAR LS_T501T.
  LOOP AT IT_T501T INTO LS_T501T
                   WHERE PERSG = IT_P0001-PERSG.

    LS_LIST-PGTXT = LS_T501T-PTEXT.
    LS_ALV_DATA-PGTXT  = LS_T501T-PTEXT.
    EXIT.
  ENDLOOP.

* ########
  CLEAR LS_T503T.
  LOOP AT IT_T503T INTO LS_T503T
                   WHERE PERSK = IT_P0001-PERSK.
    LS_LIST-PTEXT = LS_T503T-PTEXT.
    LS_ALV_DATA-PTEXT  = LS_T503T-PTEXT.
    EXIT.
  ENDLOOP.

  APPEND LS_LIST TO ET_LIST.
  APPEND LS_ALV_DATA TO ET_ALV_DATA.

ENDFORM.                    " GET_PERSONAL_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_DBDATA
*&---------------------------------------------------------------------*
*       DB##################
*----------------------------------------------------------------------*
*      <--ET_HRP1000    ###########
*      <--ET_HRP1001    ##########
*      <--ET_PA0000     ###########
*      <--ET_PA0001     #######################
*      <--ET_PA0002     ##########
*      <--ET_T001       #########
*      <--ET_T500P      ###########
*      <--ET_T001P      #############
*      <--ET_T501T      ############
*      <--ET_T503T      ###########
*----------------------------------------------------------------------*
FORM GET_DBDATA  CHANGING ET_HRP1000 TYPE TYP_HRP1000_REF
                          ET_HRP1001 TYPE TYP_HRP1001_REF
                          ET_PA0000 TYPE TYP_PA0000_REF
                          ET_PA0001 TYPE TYP_PA0001_REF
                          ET_PA0002 TYPE TYP_PA0002_REF
                          ET_T001   TYPE TYP_T001_REF
                          ET_T500P  TYPE TYP_T500P_REF
                          ET_T001P  TYPE TYP_T001P_REF
                          ET_T501T  TYPE TYP_T501T_REF
                          ET_T503T  TYPE TYP_T503T_REF.

* ######
  SELECT OBJID ISTAT BEGDA ENDDA STEXT
         INTO CORRESPONDING FIELDS OF TABLE ET_HRP1000
         FROM HRP1000
         WHERE OTYPE = GC_S
           AND PLVAR = PCHPLVAR
           AND LANGU = GC_LANG.

* HRP1001############'S',#########ID#'P'
* ########
  SELECT OBJID ISTAT BEGDA ENDDA SOBID
         INTO CORRESPONDING FIELDS OF TABLE ET_HRP1001
         FROM HRP1001
         WHERE OTYPE = GC_S
           AND PLVAR = GC_PLVAR
           AND SCLAS = GC_P.

* ######
  SELECT BUKRS BUTXT
         INTO CORRESPONDING FIELDS OF TABLE ET_T001
         FROM T001
         WHERE LAND1 = GC_LAND1
           AND SPRAS = GC_LANG.

* ########
  SELECT PERSA BUKRS NAME1
         INTO CORRESPONDING FIELDS OF TABLE ET_T500P
         FROM T500P
         WHERE MOLGA = GC_MOLGA.

* ##########
  SELECT WERKS BTRTL BTEXT
         INTO CORRESPONDING FIELDS OF TABLE ET_T001P
         FROM T001P
         WHERE MOLGA = GC_MOLGA.

* #########
  SELECT PERSG PTEXT
         INTO CORRESPONDING FIELDS OF TABLE ET_T501T
         FROM T501T
         WHERE SPRSL = GC_LANG.

* ########
  SELECT PERSK PTEXT
         INTO CORRESPONDING FIELDS OF TABLE ET_T503T
         FROM T503T
         WHERE SPRSL = GC_LANG.

ENDFORM.                    " GET_DBDATA
*&---------------------------------------------------------------------*
*&      Form  GET_ORG_NAME
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->IV_OBJID_O  ######ID
*      <--EV_TEXT     ####
*----------------------------------------------------------------------*
FORM GET_ORG_NAME  USING    IV_OBJID_O
                   CHANGING EV_TEXT.

  CALL FUNCTION 'ZHRBPJPFM_PD_00001'
    EXPORTING
      PLVAR                        = PCHPLVAR
      OBJID                        = IV_OBJID_O
      DATUM                        = PCHOBEG
    IMPORTING
      TEXT                         = EV_TEXT
    EXCEPTIONS
      ACQUISITION_FAILURE_OF_CLASS = 1
      OBJID_DOES_NOT_EXIST         = 2
      OTHERS                       = 3.

  IF SY-SUBRC = 0.
*   ######
    PERFORM TEXT_SPLIT USING     GC_TXTSPL
                       CHANGING  EV_TEXT.
  ELSE.
    CLEAR EV_TEXT.
  ENDIF.

ENDFORM.                    " GET_ORG_NAME
*&---------------------------------------------------------------------*
*&      Form  TEXT_SPLIT
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->IV_LEN  ####
*      <--XV_TEXT  ######
*----------------------------------------------------------------------*
FORM TEXT_SPLIT  USING     VALUE(IV_LEN)
                 CHANGING  VALUE(XV_TEXT).

  CALL FUNCTION 'TEXT_SPLIT'
    EXPORTING
      LENGTH = IV_LEN
      TEXT   = XV_TEXT
    IMPORTING
      LINE   = XV_TEXT.

ENDFORM.                                     " TEXT_SPLIT
*&---------------------------------------------------------------------*
*&      Form  GET_KOSTL
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->IV_LEN  ####
*      <--XV_TEXT  ######

*      -->P_INFTY  text
*      -->P_PERNR_PERNR  text
*      <--P_P0027[]  text
*      <--P_P0266[]  text
*----------------------------------------------------------------------*
FORM GET_KOSTL       USING    IV_PERNR
                     CHANGING EV_KOSTL.

  DATA: LT_P0027  TYPE STANDARD TABLE OF P0027, " #########
        LT_P0266  TYPE STANDARD TABLE OF P0266, " ### 0027 (PSG)#
        LS_P0027  TYPE P0027,
        LV_PERNR TYPE PERNR-PERNR.

  CLEAR: LT_P0027,
         LT_P0266,
         LS_P0027,
         LV_PERNR.

  LV_PERNR = IV_PERNR.

* ##################
  CALL FUNCTION 'HR_READ_INFOTYPE_0027_0266_PNP'
       EXPORTING  pernr                = LV_PERNR
*                 SUBTY                = '01'
                  begda                = PCHOBEG
                  endda                = PCHOBEG
                  check_auth_1018      = GC_ON     "'X'
       TABLES     p0027                = LT_P0027
                  p0266                = LT_P0266
       EXCEPTIONS could_not_read_infty = 1
                  no_authorization     = 2
                  internal_error       = 3
                 no_authorization_1018 = 4
                  OTHERS               = 5.
  IF sy-subrc = 0.
    READ TABLE LT_P0027 INTO LS_P0027 INDEX 1.
    IF sy-subrc = 0.
      EV_KOSTL = LS_P0027-KST01.
    ENDIF.
  ELSE.
  ENDIF.

ENDFORM.                                     " GET_KOSTL
*&---------------------------------------------------------------------*
*&      Form  GET_CHECKBOX_DATA
*&---------------------------------------------------------------------*
*       ##################
*----------------------------------------------------------------------*
*      <--ET_CHECK  #############
*----------------------------------------------------------------------*
FORM GET_CHECKBOX_DATA  TABLES   ET_CHECK .

  DATA : LS_CHECK      TYPE TYP_CHECK,
         LV_CHKNAME(7) TYPE C VALUE 'P_CHK',  " #########
         LV_NUM(2)     TYPE N VALUE '01'.     " ##########

  DO 20 TIMES.
    LV_CHKNAME+5(2) = LV_NUM.

    LS_CHECK-CBNAME = LV_CHKNAME.

* #####
    IF SY-INDEX = 1
    OR SY-INDEX = 10
    OR SY-INDEX = 14
    OR SY-INDEX = 18.
      LS_CHECK-CBTEXT = TEXT-002.
      LS_CHECK-CBSORT = GC_WERKS.

* #######
    ELSEIF SY-INDEX = 2
    OR     SY-INDEX = 6
    OR     SY-INDEX = 15
    OR     SY-INDEX = 19.
      LS_CHECK-CBTEXT = TEXT-003.
      LS_CHECK-CBSORT = GC_BTRTL.

* ######
    ELSEIF SY-INDEX = 3
    OR     SY-INDEX = 7
    OR     SY-INDEX = 11
    OR     SY-INDEX = 20.
      LS_CHECK-CBTEXT = TEXT-004.
      LS_CHECK-CBSORT = GC_PERSG.

* #####
    ELSEIF SY-INDEX = 4
    OR     SY-INDEX = 8
    OR     SY-INDEX = 12
    OR     SY-INDEX = 16.
      LS_CHECK-CBTEXT = TEXT-005.
      LS_CHECK-CBSORT = GC_PERSK.

* ###
    ELSE.
      LS_CHECK-CBTEXT = TEXT-001.
      LS_CHECK-CBSORT = GC_OBJID.

    ENDIF.

    APPEND LS_CHECK TO ET_CHECK.

    LV_NUM = LV_NUM + 1.

  ENDDO.
ENDFORM.                    " GET_CHECKBOX_DATA
*&---------------------------------------------------------------------*
*&      Form  COUNT_PERNUM
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM COUNT_PERNUM TABLES IT_LIST TYPE TYP_TBL_LIST
                         IT_SORT TYPE TYP_TBL_SORT
                  USING  IV_CTR_ALL.

  DATA:
        LS_LIST       TYPE TYP_LIST,           " ###
        LS_SORT       TYPE TYP_SORT,           " #####
        LV_SRTNAME(8) TYPE C VALUE 'LV_SORT',  " ######
        LV_SORT1(5)   TYPE C,                  " #####
        LV_SORT2(5)   TYPE C,                  " #####
        LV_SORT3(5)   TYPE C,                  " #####
        LV_SORT4(5)   TYPE C,                  " #####
        LV_SORT5(5)   TYPE C,                  " #####
*        LV_OBJID      TYPE HRP1000-OBJID,      " ######ID
        LV_SEQNR      TYPE HRP1000-OBJID,      " ######ID#####
        LV_WERKS      TYPE T500P-PERSA,        " ####
        LV_BTRTL      TYPE T001P-BTRTL,        " ######
        LV_PERSG      TYPE T501T-PERSG,        " #####
        LV_PERSK      TYPE T503T-PERSK,        " ####
*        LV_TXT_OBJID(160) TYPE C,              " ####
        LV_TXT_SEQNR(160) TYPE C,              " ####
        LV_TXT_WERKS  TYPE T500P-NAME1,        " ######
        LV_TXT_BTRTL  TYPE T001P-BTEXT,        " ########
        LV_TXT_PERSG  TYPE T501T-PTEXT,        " #######
        LV_TXT_PERSK  TYPE T503T-PTEXT,        " ######
        LV_LIST(13)   TYPE C VALUE 'LS_LIST-', "
        LV_ITEM(8)    TYPE C VALUE 'LV_',      "
        LV_ITEXT(12)  TYPE C VALUE 'LV_TXT_',  "
        LV_CTR        TYPE I VALUE 1,
        LV_TEXT1(160) TYPE C,
        LV_TEXT2(160) TYPE C,
        LV_LEN        TYPE I,
        LV_FLG_CHANGE TYPE C,                  " #########
        LV_FLG_LEN    TYPE C,
        LV_CTR_UNIT   TYPE I.                  " #######
***** START(#101) ADD: 2005/10/01 K.Ikutaya
  DATA: LV_ERRFLG    TYPE C.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

  FIELD-SYMBOLS: <SORT>,
                 <LIST>,
                 <SAVE>,
                 <TEXT>.

  CLEAR: LS_LIST,
         LS_SORT,
         LV_SORT1,
         LV_SORT2,
         LV_SORT3,
         LV_SORT4,
         LV_SORT5,
*         LV_OBJID,
         LV_SEQNR,
         LV_WERKS,
         LV_BTRTL,
         LV_PERSG,
         LV_PERSK,
*         LV_TXT_OBJID,
         LV_TXT_SEQNR,
         LV_TXT_WERKS,
         LV_TXT_BTRTL,
         LV_TXT_PERSG,
         LV_TXT_PERSK,
         LV_FLG_CHANGE,
         LV_TEXT1,
         LV_TEXT2,
         LV_CTR_UNIT.

  LOOP AT IT_SORT INTO LS_SORT.
    LV_SRTNAME+7(1) = LV_CTR.

    ASSIGN (LV_SRTNAME) TO <SORT>.
    <SORT> = LS_SORT-SITEM.

    LV_CTR = LV_CTR + 1.
  ENDLOOP.

* ########
  SORT IT_LIST BY (LV_SORT1) (LV_SORT2) (LV_SORT3)
                  (LV_SORT4) (LV_SORT5).

  LOOP AT IT_LIST INTO LS_LIST.

    LOOP AT IT_SORT INTO LS_SORT.
      LV_LIST+8(5) = LS_SORT-SITEM.
      LV_ITEM+3(5) = LS_SORT-SITEM.

      ASSIGN (LV_LIST) TO <LIST>.
      ASSIGN (LV_ITEM) TO <SAVE>.

*     ###########
      IF <SAVE> <> <LIST>.
        <SAVE> = <LIST>.
        LV_FLG_CHANGE = GC_ON.

*       ######
        CASE LS_SORT-SITEM.
*         ##
          WHEN GC_OBJID.
*            LV_TXT_OBJID = LS_LIST-STEXT.
            LV_TXT_SEQNR = LS_LIST-STEXT.
*         ####
          WHEN GC_WERKS.
            LV_TXT_WERKS = LS_LIST-NAME1.
            LV_TXT_BTRTL = LS_LIST-BTEXT.
*         ######
          WHEN GC_BTRTL.
            LV_TXT_WERKS = LS_LIST-NAME1.
            LV_TXT_BTRTL = LS_LIST-BTEXT.
*         #####
          WHEN GC_PERSG.
            LV_TXT_PERSG = LS_LIST-PGTXT.
*         ####
          WHEN GC_PERSK.
            LV_TXT_PERSK = LS_LIST-PTEXT.
        ENDCASE.
      ENDIF.
    ENDLOOP.

    IF LV_FLG_CHANGE = GC_ON.
      IF LV_TEXT1 IS NOT INITIAL.
        WRITE: /    LV_CTR_UNIT,
                12  TEXT-013,    " #
                15  LV_TEXT1.
        IF LV_TEXT2 IS INITIAL.
          SKIP.
        ELSE.
          WRITE /15  LV_TEXT2.
        ENDIF.
        CLEAR: LV_TEXT1,
               LV_TEXT2,
               LS_SORT,
               LV_CTR_UNIT.
      ENDIF.

***** START(#101) ADD: 2005/10/01 K.Ikutaya
      CLEAR: LV_ERRFLG.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

*     ######
      LOOP AT IT_SORT INTO LS_SORT.
        LV_ITEXT+7(5) = LS_SORT-SITEM.
        ASSIGN (LV_ITEXT) TO <TEXT>.

*       ###########
***** START(#101) DEL: 2005/10/01 K.Ikutaya
*       LV_LEN = STRLEN( LV_TEXT1 ) + STRLEN( <TEXT> ).
***** E N D(#101) DEL: 2005/10/01 K.Ikutaya
***** START(#101) ADD: 2005/10/01 K.Ikutaya
        IF LV_ERRFLG IS INITIAL.
          PERFORM CHECK_LENGTH
                        USING    140
                                 LV_TEXT1
                        CHANGING LV_ERRFLG.
        ENDIF.
        IF   LV_ERRFLG IS NOT INITIAL.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
***** START(#101) DEL: 2005/10/01 K.Ikutaya
*        IF LV_LEN > 140
*        OR LV_FLG_LEN = GC_ON.
***** E N D(#101) DEL: 2005/10/01 K.Ikutaya
          CONCATENATE LV_TEXT2 <TEXT> INTO LV_TEXT2
                      SEPARATED BY GC_DSPACE.
          LV_FLG_LEN = GC_ON.

        ELSE.
          CONCATENATE LV_TEXT1 <TEXT> INTO LV_TEXT1
                      SEPARATED BY GC_DSPACE.
        ENDIF.
      ENDLOOP.

*     ####
      IF SY-LINNO > 56.
        NEW-PAGE.
      ENDIF.

    ENDIF.

*   ######
    LV_CTR_UNIT = LV_CTR_UNIT + 1.
    IV_CTR_ALL  = IV_CTR_ALL  + 1.

    CLEAR: LV_FLG_CHANGE,
           LV_FLG_LEN.

  ENDLOOP.

* ########
  WRITE: /    LV_CTR_UNIT,
          12  TEXT-013,    " #
          15  LV_TEXT1,
         /15  LV_TEXT2.


ENDFORM.                    " COUNT_PERNUM
***** START(#101) ADD: 2005/10/01 K.Ikutaya
*&---------------------------------------------------------------------*
*&      Form  CHECK_LENGTH
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      --> IV_LENGTH    ##
*      --> IV_TEXT  ######
*      <-- EV_ERRFLG    ###### ##
*----------------------------------------------------------------------*
FORM CHECK_LENGTH USING    VALUE(IV_LENGTH) TYPE I
                           VALUE(IV_TEXT)   TYPE C
                  CHANGING EV_ERRFLG        TYPE C.

  DATA: LV_REST TYPE STRING.

  CALL FUNCTION 'TEXT_SPLIT'
    EXPORTING
      LENGTH             = IV_LENGTH
      TEXT               = IV_TEXT
*       AS_CHARACTER       =
    IMPORTING
*       LINE               =
      REST               = LV_REST
            .
  IF LV_REST IS NOT INITIAL.
    EV_ERRFLG = GC_ON.
  ENDIF.

ENDFORM.                    " CHECK_LENGTH
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
*&---------------------------------------------------------------------*
*&      Form  GET_ORGEH_NO
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      -->IT_OBJID         #########ID###
*      <--ET_OBJNO         ###########ID###
*      -->IT_ROOT_OBJID    ###########ID###
*----------------------------------------------------------------------*
FORM GET_ORGEH_NO TABLES  IT_OBJID
                          ET_OBJNO      TYPE TYP_TBL_OBJNO
                   USING  IT_ROOT_OBJID TYPE TYP_TBL_OBJID.

  DATA: LV_OBJID TYPE HRP1001-OBJID,    " ######ID
        LV_SEQNR TYPE HRP1001-OBJID,
        LS_OBJID TYPE SWHACTOR.

  CLEAR: LV_OBJID,
         LV_SEQNR,
         LS_OBJID.

* ###########ID##
  PERFORM GET_ROOT_OBJID TABLES IT_ROOT_OBJID.

  LOOP AT IT_ROOT_OBJID INTO LV_OBJID.

    LV_SEQNR = LV_SEQNR + 1.
    ET_OBJNO-SEQNR = LV_SEQNR.
    ET_OBJNO-OBJID = LV_OBJID.
    APPEND ET_OBJNO.

*   ########
    PERFORM GET_OBJEC_DOWN TABLES  IT_OBJID
                           USING   LV_OBJID.

    LOOP AT IT_OBJID INTO LS_OBJID.

      LV_SEQNR = LV_SEQNR + 1.
      ET_OBJNO-SEQNR = LV_SEQNR.
      ET_OBJNO-OBJID = LS_OBJID.
      APPEND ET_OBJNO.

    ENDLOOP.

  ENDLOOP.

ENDFORM.                    " GET_ORGEH_NO
*&---------------------------------------------------------------------*
*&      Form  MAT_ORGEH_NO
*&---------------------------------------------------------------------*
*       ###############
*----------------------------------------------------------------------*
*      -->IT_OBJNO         ###########ID###
*      <--ET_LIST          #######
*----------------------------------------------------------------------*
FORM MAT_ORGEH_NO TABLES  IT_OBJNO  TYPE TYP_TBL_OBJNO
                          ET_LIST   TYPE TYP_TBL_LIST.

  DATA: LS_OBJNO      TYPE TYP_OBJNO,
        LS_LIST       TYPE TYP_LIST.           " ###

  CLEAR: LS_OBJNO,
         LS_LIST.

  LOOP AT ET_LIST INTO LS_LIST.
    LOOP AT IT_OBJNO INTO LS_OBJNO
                        WHERE OBJID = LS_LIST-OBJID.
      MOVE LS_OBJNO-SEQNR TO LS_LIST-SEQNR.
      MODIFY ET_LIST FROM LS_LIST.

    ENDLOOP.
  ENDLOOP.

ENDFORM.                    " MAT_ORGEH_NO
*&---------------------------------------------------------------------*
*&      Form  OUT_PERNR_LIST
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      <--ET_ALV           ALV###
*      -->IT_ROOT_OBJID    ###########ID###
*      -->IT_LISTHEADER    ALV######
*      -->IT_FIELDCAT      ALV######
*      -->IT_EVENTS        ALV######
*      -->IS_LAYOUT        ALV#######
*      -->IT_ALV_DATA      ALV########
*----------------------------------------------------------------------*
FORM OUT_PERNR_LIST TABLES  ET_ALV        TYPE TYP_TBL_ALV
                            IT_OBJID
                            IT_ROOT_OBJID TYPE TYP_TBL_OBJID
                     USING  IT_LISTHEADER TYPE SLIS_T_LISTHEADER
                            IT_FIELDCAT   TYPE SLIS_T_FIELDCAT_ALV
                            IT_EVENTS     TYPE SLIS_T_EVENT
                            IS_LAYOUT     TYPE SLIS_LAYOUT_ALV
                            IT_ALV_DATA   TYPE TYP_TBL_ALV_DATA.


  REFRESH: IT_LISTHEADER,
           IT_FIELDCAT,
           ET_ALV.

*   ALV######
  PERFORM GET_EVENTS USING  IT_EVENTS[]
                            GC_TOP_OF_PAGE.

*   ALV#######
  PERFORM GET_ALV_HEADER USING IT_LISTHEADER[]
                               GC_LINE_TYP_H.

*   ##############
  PERFORM GET_FIELDCAT USING IT_FIELDCAT[].

*   #######
  IS_LAYOUT-COLWIDTH_OPTIMIZE = GC_ON.

*   ALV############
  PERFORM SORT_ALV_DATA TABLES IT_OBJID
                               IT_ROOT_OBJID
                        USING  IT_ALV_DATA
                               ET_ALV[].

*   ALV####
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM = SY-REPID
      IS_LAYOUT          = IS_LAYOUT
      IT_FIELDCAT        = IT_FIELDCAT[]
      I_SAVE             = 'A'
      IT_EVENTS          = IT_EVENTS[]
    TABLES
      T_OUTTAB           = ET_ALV
    EXCEPTIONS
      PROGRAM_ERROR      = 1
      OTHERS             = 2.
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    " OUT_PERNR_LIST
*&---------------------------------------------------------------------*
*&      Form  GET_EVENTS
*&---------------------------------------------------------------------*
*       ALV######
*----------------------------------------------------------------------*
*      <--ET_EVENTS       ########
*      -->IC_TOP_OF_PAGE  #####
*----------------------------------------------------------------------*
FORM GET_EVENTS  USING     ET_EVENTS TYPE SLIS_T_EVENT
                           IC_TOP_OF_PAGE.

  DATA: LS_EVENTS        TYPE SLIS_ALV_EVENT.

  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      I_LIST_TYPE = 0
    IMPORTING
      ET_EVENTS   = ET_EVENTS.

  READ TABLE ET_EVENTS WITH KEY NAME = SLIS_EV_TOP_OF_PAGE
                            INTO LS_EVENTS.
  IF SY-SUBRC = 0.
    MOVE IC_TOP_OF_PAGE TO LS_EVENTS-FORM.
    APPEND LS_EVENTS TO ET_EVENTS.
  ENDIF.

ENDFORM.                    " GET_EVENTS
*&---------------------------------------------------------------------*
*&      Form  GET_ALV_HEADER
*&---------------------------------------------------------------------*
*       ALV#######
*----------------------------------------------------------------------*
*      <--ET_LISTHEADER    ALV###
*      -->IC_LINE_TYP_H    ALV#########H
*----------------------------------------------------------------------*
FORM GET_ALV_HEADER  USING    ET_LISTHEADER TYPE SLIS_T_LISTHEADER
                              IC_LINE_TYP_H.

  DATA: LS_LINE       TYPE SLIS_LISTHEADER.

* ###
  CLEAR LS_LINE.
  LS_LINE-TYP   = IC_LINE_TYP_H .
  LS_LINE-INFO  = SY-TITLE.
  APPEND LS_LINE TO ET_LISTHEADER.

ENDFORM.                    " GET_ALV_HEADER
*&---------------------------------------------------------------------*
*&      Form  GET_FIELDCAT
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      <--ET_FIELDCAT     ##############
*----------------------------------------------------------------------*
FORM GET_FIELDCAT  USING    ET_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV.

  DATA: LS_FIELDCAT TYPE SLIS_FIELDCAT_ALV.

* ####
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'TEXT'.
  LS_FIELDCAT-INTTYPE = 'C'.
  LS_FIELDCAT-INTLEN = '160'.
  LS_FIELDCAT-OUTPUTLEN = '160'.
  LS_FIELDCAT-SELTEXT_S = '####'.
  LS_FIELDCAT-SELTEXT_M = '####'.
  LS_FIELDCAT-SELTEXT_L = '####'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* #######
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'STEXT'.
  LS_FIELDCAT-REF_TABNAME = 'HRP1000'.
  LS_FIELDCAT-REF_FIELDNAME = 'STEXT'.
  LS_FIELDCAT-SELTEXT_S = '#######'.
  LS_FIELDCAT-SELTEXT_M = '#######'.
  LS_FIELDCAT-SELTEXT_L = '#######'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* #####
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'KOSTL'.
  LS_FIELDCAT-REF_TABNAME = 'P0001'.
  LS_FIELDCAT-REF_FIELDNAME = 'KOSTL'.
  LS_FIELDCAT-SELTEXT_S = '#####'.
  LS_FIELDCAT-SELTEXT_M = '#####'.
  LS_FIELDCAT-SELTEXT_L = '#####'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* #####
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'PERNR'.
  LS_FIELDCAT-REF_TABNAME = 'PERNR'.
  LS_FIELDCAT-REF_FIELDNAME = 'PERNR'.
  LS_FIELDCAT-SELTEXT_S = '#####'.
  LS_FIELDCAT-SELTEXT_M = '#####'.
  LS_FIELDCAT-SELTEXT_L = '#####'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* #####(##)
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'CNAME'.
  LS_FIELDCAT-REF_TABNAME = 'P0002'.
  LS_FIELDCAT-REF_FIELDNAME = 'CNAME'.
  LS_FIELDCAT-SELTEXT_S = '##'.
  LS_FIELDCAT-SELTEXT_M = '#####(##)'.
  LS_FIELDCAT-SELTEXT_L = '#####(##)'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* #####(##)
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'KNAME'.
  LS_FIELDCAT-REF_TABNAME = 'P0002'.
  LS_FIELDCAT-REF_FIELDNAME = 'CNAME'.
  LS_FIELDCAT-SELTEXT_S = '##'.
  LS_FIELDCAT-SELTEXT_M = '#####(##)'.
  LS_FIELDCAT-SELTEXT_L = '#####(##)'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* ####
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'BUTXT'.
  LS_FIELDCAT-REF_TABNAME = 'T001'.
  LS_FIELDCAT-REF_FIELDNAME = 'BUTXT'.
  LS_FIELDCAT-SELTEXT_S = '####'.
  LS_FIELDCAT-SELTEXT_M = '####'.
  LS_FIELDCAT-SELTEXT_L = '####'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* ######
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'NAME1'.
  LS_FIELDCAT-REF_TABNAME = 'T500P'.
  LS_FIELDCAT-REF_FIELDNAME = 'NAME1'.
  LS_FIELDCAT-SELTEXT_S = '######'.
  LS_FIELDCAT-SELTEXT_L = '######'.
  LS_FIELDCAT-SELTEXT_M = '######'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* ########
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'BTEXT'.
  LS_FIELDCAT-REF_TABNAME = 'T001P'.
  LS_FIELDCAT-REF_FIELDNAME = 'BTEXT'.
  LS_FIELDCAT-SELTEXT_S = '########'.
  LS_FIELDCAT-SELTEXT_M = '########'.
  LS_FIELDCAT-SELTEXT_L = '########'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* #######
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'PGTXT'.
  LS_FIELDCAT-REF_TABNAME = 'T501T'.
  LS_FIELDCAT-REF_FIELDNAME = 'PTEXT'.
  LS_FIELDCAT-SELTEXT_S = '#######'.
  LS_FIELDCAT-SELTEXT_M = '#######'.
  LS_FIELDCAT-SELTEXT_L = '#######'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.

* ######
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'PTEXT'.
  LS_FIELDCAT-REF_TABNAME = 'T503T'.
  LS_FIELDCAT-REF_FIELDNAME = 'PTEXT'.
  LS_FIELDCAT-SELTEXT_S = '######'.
  LS_FIELDCAT-SELTEXT_M = '######'.
  LS_FIELDCAT-SELTEXT_L = '######'.
  APPEND LS_FIELDCAT TO ET_FIELDCAT.


ENDFORM.                    " GET_FIELDCAT
*&---------------------------------------------------------------------*
*&      Form  DIV_SORT_ORDER
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      <--ET_SORT   ###########
*      -->IT_CHECK  ###################
*----------------------------------------------------------------------*
FORM DIV_SORT_ORDER TABLES   ET_SORT
                             IT_CHECK.

  CASE GC_ON.
* ###
    WHEN P_RADI01.
      PERFORM GET_SORT_ORDER TABLES   ET_SORT
                                      IT_CHECK
                             USING    GC_OBJID
                                      TEXT-001
                                      GC_CHKNUM1.
* #####
    WHEN P_RADI02.
      PERFORM GET_SORT_ORDER TABLES   ET_SORT
                                      IT_CHECK
                             USING    GC_WERKS
                                      TEXT-002
                                      GC_CHKNUM2.
* #######
    WHEN P_RADI03.
      PERFORM GET_SORT_ORDER TABLES   ET_SORT
                                      IT_CHECK
                             USING    GC_BTRTL
                                      TEXT-003
                                      GC_CHKNUM3.
* ######
    WHEN P_RADI04.
      PERFORM GET_SORT_ORDER TABLES   ET_SORT
                                      IT_CHECK
                             USING    GC_PERSG
                                      TEXT-004
                                      GC_CHKNUM4.
* #####
    WHEN P_RADI05.
      PERFORM GET_SORT_ORDER TABLES   ET_SORT
                                      IT_CHECK
                             USING    GC_PERSK
                                      TEXT-005
                                      GC_CHKNUM5.

  ENDCASE.

ENDFORM.                    " DIV_SORT_ORDER
*&---------------------------------------------------------------------*
*&      Form  GET_SORT_ORDER
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      <--ET_SORT     ###########
*      -->IC_RAD      ########
*      -->ITX_RADTX   ############
*      -->IC_CHKNUM   ##########
*----------------------------------------------------------------------*
FORM GET_SORT_ORDER  TABLES   ET_SORT
                              IT_CHECK TYPE TYP_TBL_CHECK
                     USING    IC_RAD
                              ITX_RADTX
                              IC_CHKNUM.

  DATA: LS_SORT       TYPE TYP_SORT,         " ########
        LS_CHECK      TYPE TYP_CHECK,        " ############
        LV_CHKNAME(7) TYPE C VALUE 'P_CHK',  " #########
        LV_NUM(2)     TYPE N.                " ##########

  CLEAR: LS_SORT,
         LS_CHECK,
         LV_NUM.

  FIELD-SYMBOLS: <CHECKBOX>.

* ##########
  LS_SORT-SITEM = IC_RAD.
  LS_SORT-STEXT = ITX_RADTX.
  APPEND LS_SORT TO ET_SORT.

* ##############
  LV_NUM = IC_CHKNUM.

  DO 4 TIMES.
    LV_CHKNAME+5(2) = LV_NUM.

    ASSIGN (LV_CHKNAME) TO <CHECKBOX>.

    IF <CHECKBOX> = GC_ON.
      READ TABLE IT_CHECK WITH KEY CBNAME = LV_CHKNAME
                          INTO LS_CHECK.

      LS_SORT-SITEM = LS_CHECK-CBSORT.
      LS_SORT-STEXT = LS_CHECK-CBTEXT.
      APPEND LS_SORT TO ET_SORT.

    ENDIF.

    LV_NUM = LV_NUM + 1.

  ENDDO.

ENDFORM.                    " GET_SORT_ORDER
*&---------------------------------------------------------------------*
*&      Form  GET_ROOT_OBJID
*&---------------------------------------------------------------------*
*       ###########ID##
*----------------------------------------------------------------------*
*      <--ET_ROOT_OBJID    ###########ID###
*----------------------------------------------------------------------*
FORM GET_ROOT_OBJID TABLES ET_ROOT_OBJID TYPE TYP_TBL_OBJID.

  DATA: LV_OBJID TYPE HRP1001-OBJID,    " ######ID
        LV_SAVE  TYPE HRP1001-OBJID,    " ######ID###
        LV_RSIGN TYPE HRP1001-RSIGN,    " ####
        LV_RELAT TYPE HRP1001-RELAT.    " #########

  CLEAR: LV_OBJID,
         LV_SAVE,
         LV_RSIGN,
         LV_RELAT.

* #########ID##
  SELECT OBJID RSIGN RELAT
         FROM HRP1001
         INTO (LV_OBJID, LV_RSIGN, LV_RELAT )
         WHERE OTYPE = GC_O
         AND   BEGDA <= PCHOBEG
         AND   ENDDA >= PCHOBEG
         AND   SCLAS = GC_O.

    IF LV_SAVE <> LV_OBJID.
      IF  LV_RSIGN <> GC_A.
        APPEND LV_OBJID TO ET_ROOT_OBJID.
      ENDIF.

      LV_SAVE = LV_OBJID.
    ENDIF.

  ENDSELECT.
  SORT ET_ROOT_OBJID BY OBJID DESCENDING.

ENDFORM.                    " GET_ROOT_OBJID
*&---------------------------------------------------------------------*
*&      Form  SORT_ALV_DATA
*&---------------------------------------------------------------------*
*       ALV############
*----------------------------------------------------------------------*
*      -->IT_OBJID       #######
*      -->IT_ROOT_OBJID  ###########ID###
*      -->IT_ALV_DATA    ALV########
*      <--ET_ALV         ALV###
*----------------------------------------------------------------------*
FORM SORT_ALV_DATA TABLES IT_OBJID
                          IT_ROOT_OBJID TYPE TYP_TBL_OBJID
                   USING  IT_ALV_DATA   TYPE TYP_TBL_ALV_DATA
                          ET_ALV TYPE   TYP_TBL_ALV.

  DATA: LV_OBJID TYPE HRP1001-OBJID.    " ######ID

  SORT IT_ALV_DATA BY OBJID.

  LOOP AT IT_ROOT_OBJID INTO LV_OBJID.

*   ########
    PERFORM GET_OBJEC_DOWN TABLES  IT_OBJID
                           USING   LV_OBJID.

*   #########
    PERFORM MOVE_ALV_DATA TABLES  IT_OBJID
                          USING   LV_OBJID
                                  IT_ALV_DATA
                                  ET_ALV.

  ENDLOOP.

ENDFORM.                    " SORT_ALV_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_OBJEC_DOWN
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->IT_OBJID     #######
*      -->IV_OBJID     ######ID
*----------------------------------------------------------------------*
FORM GET_OBJEC_DOWN TABLES   IT_OBJID
                    USING    IV_OBJID.

  CALL FUNCTION 'RH_DATA_COLLECTOR_ORGCHART'
    EXPORTING
      ROOT_OBJID     = IV_OBJID
      KEYDATE        = PCHOBEG
      WEGID          = GC_ORGEH
    TABLES
      ACTOR_TAB      = IT_OBJID
    EXCEPTIONS
      NO_PLVAR_FOUND = 1
      ROOT_NOT_FOUND = 2
      OTHERS         = 3.
  IF SY-SUBRC <> 0.
*MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*       WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    " GET_OBJEC_DOWN
*&---------------------------------------------------------------------*
*&      Form  MOVE_ALV_DATA
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*      -->IT_OBJID     #######
*      -->IV_OBJID     ######ID
*      -->IT_ALV_DATA  ALV########
*      <--ET_ALV       ALV###
*----------------------------------------------------------------------*
FORM MOVE_ALV_DATA TABLES   IT_OBJID
                   USING    IV_OBJID
                            IT_ALV_DATA  TYPE TYP_TBL_ALV_DATA
                            ET_ALV TYPE  TYP_TBL_ALV.

  DATA: LS_ALV_DATA TYPE TYP_ALV_DATA,
        LS_ALV      TYPE TYP_ALV,
        LS_OBJID    TYPE SWHACTOR.

  CLEAR: LS_ALV_DATA,
         LS_ALV,
         LS_OBJID.

* ##########
  READ TABLE IT_ALV_DATA WITH KEY OBJID = IV_OBJID
                         INTO LS_ALV_DATA.
  IF SY-SUBRC = 0.
    MOVE-CORRESPONDING LS_ALV_DATA TO LS_ALV.
    APPEND LS_ALV TO ET_ALV.
  ENDIF.

* ########
  LOOP AT IT_OBJID INTO LS_OBJID.
    LOOP AT IT_ALV_DATA INTO LS_ALV_DATA
                        WHERE OBJID = LS_OBJID-OBJID.
      CLEAR LS_ALV.
      MOVE-CORRESPONDING LS_ALV_DATA TO LS_ALV.
      APPEND LS_ALV TO ET_ALV.

    ENDLOOP.
  ENDLOOP.

ENDFORM.                    " MOVE_ALV_DATA
