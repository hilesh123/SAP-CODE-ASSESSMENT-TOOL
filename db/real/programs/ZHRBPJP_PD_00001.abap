*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PD_00001
*&
*&---------------------------------------------------------------------*
*& ###############
*& ###    #YUTAKA TAKAJITSUKO
*& ####  #2003/12/08
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*& ##########################
*& #  PD######################
*& #######TAB ###############
*& #  ######B/I##(###########/#####)
*& #            #######
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2003/12/08              Y.TAKAJITSUKO
*& #101  2005/10/01  VISK900691  Y.ISHII   Unicode##
*&
*&---------------------------------------------------------------------*
REPORT ZHRBPJP_PD_00001  NO STANDARD PAGE HEADING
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
* ######## ##
*----------------------------------*
TABLES: SSCRFIELDS.                      "#######(######)

*&---------------------------------*
* ###### ###
*----------------------------------*
*------  #### ###TBL ##
TYPES: BEGIN OF TYP_RESULT,
  OTYPE       TYPE HRP1000-OTYPE,  " #########
  OBJID       TYPE HRP1000-OBJID,  " ###### ID
  LS_OBJID(8) TYPE C,              " ###### ID
  STEXT       TYPE HRP1000-STEXT,  " #######
  NO(8)       TYPE N,              " ######
  VALUE(90)   TYPE C,              " #####
  PSTEXT      TYPE HRP1000-STEXT,  " #######
  PSHORT      TYPE HRP1000-SHORT,  " #######
  BEGDA       TYPE HRP1000-BEGDA,  " ####
  ERR         TYPE C,              " ######
  F_P1001     TYPE C,              " ###########
  PRIOX(2)    TYPE C,              " ####
END OF TYP_RESULT.

*-----  ######FILE ##TBL      ##(#######)
TYPES: BEGIN OF TYP_UPFILE_R01,
  OBJID(8)   TYPE C,              " ###### ID
  STEXT(40)  TYPE C,              " #######(##)
  PSTEXT(42) TYPE C,              " #######
  PSHORT(14) TYPE C,              " #######
  BEGDA(8)   TYPE C,              " ####
  PRIOX(2)   TYPE C,              " ####
END OF TYP_UPFILE_R01.

*------  ######FILE #####WORK ##(#######)
TYPES: BEGIN OF TYP_INFILE_R01,
  OBJID      TYPE HRP1000-OBJID,  " ###### ID
  STEXT      TYPE HRP1000-STEXT,  " #######(##)
  PSTEXT(42) TYPE C,              " #######
  PSHORT(14) TYPE C,              " #######
  BEGDA      TYPE HRP1000-BEGDA,  " ####
  PRIOX      TYPE P1001-PRIOX,    " ####
END OF TYP_INFILE_R01.

*-----  ######FILE ##TBL      ##(######)
TYPES: BEGIN OF TYP_UPFILE_R02,
  OTYPE(2)   TYPE C,              " #########
  OBJID(8)   TYPE C,              " ###### ID
  STEXT(40)  TYPE C,              " #######
  BEGDA(8)   TYPE C,              " #####
END OF TYP_UPFILE_R02.

*-----  ######FILE #####WORK ##(######)
TYPES: BEGIN OF TYP_INFILE_R02,
  OTYPE      TYPE HRP1000-OTYPE,  " #########
  OBJID      TYPE HRP1000-OBJID,  " ###### ID
  STEXT      TYPE HRP1000-STEXT,  " #######
  BEGDA      TYPE HRP1000-BEGDA,  " #####
END OF TYP_INFILE_R02.

*-----  ###### ###### TBL ##
TYPES: BEGIN OF TYP_INFILE_RESULT,
  MSGID     TYPE BDCMSGCOLL-MSGID,  " #####ID
  MSGNR     TYPE BDCMSGCOLL-MSGNR,  " #######
  MSGV1     TYPE BDCMSGCOLL-MSGV1,  " ###
  MSGV2     TYPE BDCMSGCOLL-MSGV2,  " ###
  MSGV3     TYPE BDCMSGCOLL-MSGV3,  " ###
  MSGV4     TYPE BDCMSGCOLL-MSGV4,  " ###
END OF TYP_INFILE_RESULT.

*-----  #######1 TBL ##(######)
TYPES: BEGIN OF TYP_DUPCHK_R02,
  OTYPE      TYPE HRP1000-OTYPE,  " #########
  OBJID      TYPE HRP1001-OBJID,  " ###### ID
END OF TYP_DUPCHK_R02.

*-----  #######2 TBL ##(######)
TYPES: BEGIN OF TYP_DUPCHK2_R02,
  OTYPE      TYPE HRP1000-OTYPE,  " #########
  OBJID      TYPE HRP1001-SOBID,  " ######### ID
  OBJID2     TYPE HRP1001-OBJID,  " ###### ID
END OF TYP_DUPCHK2_R02.

*&---------------------------------*
* ##### ###
*----------------------------------*
*--- ####1 ---*
SELECTION-SCREEN BEGIN OF BLOCK P_BLK1 WITH FRAME TITLE WK_TXT03.

*--- ############ ---*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (21) FOR FIELD P_FLID.
PARAMETERS:  P_FLID TYPE RLGRAP-FILENAME OBLIGATORY.
SELECTION-SCREEN END   OF LINE.
***** START(#101) ADD: 2005/10/01 Y.ISHII
*--- ##### ---*
PARAMETERS:  P_ICDPG TYPE CPCODEPAGE OBLIGATORY
                     MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(40) P_ICPTXT
                     FOR FIELD P_ICDPG MODIF ID CDP.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
*--- ##### ---*
SELECTION-SCREEN SKIP 1.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (10)  P_COM01.
PARAMETERS:  P_R01 RADIOBUTTON GROUP RA DEFAULT 'X'.
SELECTION-SCREEN COMMENT (14) FOR FIELD P_R01.
SELECTION-SCREEN END   OF LINE.
SELECTION-SCREEN BEGIN OF LINE.

SELECTION-SCREEN POSITION 12.
PARAMETERS:  P_R02 RADIOBUTTON GROUP RA.
SELECTION-SCREEN COMMENT (32) WK_TXT01 FOR FIELD P_R02.
SELECTION-SCREEN END   OF LINE.
*--- ############# ---*
SELECTION-SCREEN SKIP 1.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (01) WK_TXT02  FOR FIELD P_TEST.
SELECTION-SCREEN POSITION 12.
PARAMETERS:  P_TEST AS CHECKBOX DEFAULT 'X'.
*SELECTION-SCREEN COMMENT (12) FOR FIELD P_TEST.
SELECTION-SCREEN END   OF LINE.

SELECTION-SCREEN END   OF BLOCK P_BLK1.

*--- ####2 ---*
*----- ##############
SELECTION-SCREEN BEGIN OF BLOCK B_PARA1 WITH FRAME TITLE WK_TXT04.

SELECTION-SCREEN BEGIN OF LINE.
* ----- #######
PARAMETERS: P_SEL01 RADIOBUTTON GROUP RA3.
SELECTION-SCREEN COMMENT 4(14) FOR FIELD P_SEL01.   " #######
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) FOR FIELD P_SNAME.  " ######
SELECTION-SCREEN POSITION 23.
*----- #######
PARAMETERS: P_SNAME  TYPE APQI-GROUPID
                     DEFAULT SY-REPID+8(8). " #####ID
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
*----- ##########
PARAMETERS: P_SEL02 RADIOBUTTON GROUP RA3.
SELECTION-SCREEN COMMENT 4(20) FOR FIELD P_SEL02.
" ##########
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) FOR FIELD P_MODE.   " #####
SELECTION-SCREEN POSITION 23.
*----- #####
PARAMETERS:P_MODE TYPE BDC_STRUC-BDCMODE VALUE CHECK DEFAULT 'N' .
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK B_PARA1.

*&---------------------------------*
* ###### ###
*----------------------------------*
*-----  #### ###TBL ##
DATA: TAB_RESULT TYPE STANDARD TABLE OF TYP_RESULT
      INITIAL SIZE 1000.

*-----  ######FILE ##TBL ##(#######)
DATA: TAB_UPFILE_R01 TYPE STANDARD TABLE OF TYP_UPFILE_R01
      INITIAL SIZE 1000.

*-----  ######FILE ##TBL ##(######)
DATA: TAB_UPFILE_R02 TYPE STANDARD TABLE OF TYP_UPFILE_R02
      INITIAL SIZE 1000.

*-----  ###### ###### TBL ##
DATA: TAB_INFILE_RESULT TYPE STANDARD TABLE OF TYP_INFILE_RESULT
      INITIAL SIZE 10.

*-----  #######TBL ##(######)
DATA: TAB_DUPCHK_R02 TYPE STANDARD TABLE OF TYP_DUPCHK_R02
      INITIAL SIZE 1000.

*----- ##############BDC#########
DATA: TAB_BDCDATA TYPE    STANDARD TABLE OF BDCDATA
      INITIAL SIZE  10000.

*&---------------------------------*
* ### ###
*----------------------------------*
*-----  #### ###TBL ##
DATA: STR_RESULT TYPE TYP_RESULT.

*-----  ######FILE ##TBL      ##(#######)
DATA: STR_UPFILE_R01 TYPE TYP_UPFILE_R01.

*-----  ######FILE #####WORK ##(#######)
DATA: STR_INFILE_R01 TYPE TYP_INFILE_R01.

*-----  ######FILE ##TBL      ##(######)
DATA: STR_UPFILE_R02 TYPE TYP_UPFILE_R02.

*-----  ######FILE #####WORK ##(######)
DATA: STR_INFILE_R02 TYPE TYP_INFILE_R02.

*-----  ###### ###### TBL ##
DATA: STR_INFILE_RESULT TYPE TYP_INFILE_RESULT.

*-----  #######TBL ##(######)
DATA: STR_DUPCHK_R02 TYPE TYP_DUPCHK_R02.

*----- #########TBL##
DATA: STR_BDCDATA    TYPE BDCDATA.
*&---------------------------------*
* ## ###
*----------------------------------*
DATA:
  WK_SUBRC        TYPE SY-SUBRC,     " ####CD###
  WK_TEXT(80)     TYPE C,            " #########
  WK_LS_OBJID(8)  TYPE C,            " ###### ID(###)
  WK_FILE         TYPE FILETABLE,    "#####
  WK_RC           TYPE SY-SUBRC.     "#######

*&---------------------------------*
* ###### ###
*----------------------------------*
*-----  ##### ##
DATA:
  CNT_NUM  TYPE I,   " ########
  CNT_INS  TYPE I,   " ######
  CNT_ERR  TYPE I,   " #######
  CNT_SKIP TYPE I.   " ######

*&---------------------------------*
* ##### ###
*----------------------------------*
*-----  ### ##
DATA:
  FLG_ERR            TYPE C,  "#####
  FLG_BDC_OUT        TYPE C,  "BDC####
  FLG_CALL_TRN       TYPE C,  "############
  FLG_P1001          TYPE C,  "##########
  FLG_BDC_ERR        TYPE C,  "############
  FLG_SKIP           TYPE C.  "#######

*&---------------------------------*
* ## ##
*----------------------------------*
*/ #####   ## /*
CONSTANTS:
  CNS_TIT01(8)     TYPE C
                 VALUE '####',
  CNS_SEL01(10)    TYPE C
                 VALUE '#####',
  CNS_R02(32)      TYPE C
                 VALUE '################',
  CNS_TEST(10)     TYPE C
                 VALUE '#####',
  CNS_TIT02(12)    TYPE C
                 VALUE '######',
  CNS_TXT(30)      TYPE C
                 VALUE '######## (*.TXT)|*.TXT',
  CNS_INFILE(16)   TYPE C
                 VALUE '########'.

*/ #####   ## /*
CONSTANTS:
  CNS_REP02(24)    TYPE C
                 VALUE '############',
  CNS_REP03(24)    TYPE C
                 VALUE '############',
  CNS_REP04(24)    TYPE C
                 VALUE '############',
  CNS_REP05(24)    TYPE C
                 VALUE '############',
  CNS_REP06(14)    TYPE C
                 VALUE '#######',
  CNS_REP07(32)    TYPE C
                 VALUE '################',
  CNS_REP08(10)    TYPE C
                 VALUE '#####',
  CNS_REP09(04)    TYPE C
                 VALUE '##',
  CNS_REP10(22)    TYPE C
         VALUE '###########',
  CNS_REP11(10)    TYPE C
                 VALUE '#####',
  CNS_REP12(10)    TYPE C
                 VALUE '#####',
  CNS_REP13(08)    TYPE C
                 VALUE '####',
  CNS_REP14(06)    TYPE C
                 VALUE '###',
  CNS_REP16(04)    TYPE C
                 VALUE '####',
  CNS_REP17(10)    TYPE C
                 VALUE '########ID',
  CNS_REP18(16)    TYPE C
                 VALUE '########',
  CNS_REP23(26)    TYPE C
                 VALUE '#############',
  CNS_REP24(24)    TYPE C
                 VALUE '####  #######',
  CNS_REP25(14)    TYPE C
                 VALUE '#######',
  CNS_REP26(20)      TYPE C
                 VALUE '##########'.

*/ #####   ## /*
CONSTANTS:
  CNS_GR8(3)        TYPE C   VALUE 'GR8',
  CNS_GR9(3)        TYPE C   VALUE 'GR9',
  CNS_DIRECTORY(3)  TYPE C   VALUE 'C:\',
* CNS_UPDATE        TYPE C   VALUE 'A',    " C/T#####[###]
  CNS_UPDATE        TYPE C   VALUE 'S',    " C/T#####[##]
  CNS_OTYPE_O       TYPE P1001-OTYPE
                         VALUE 'O ',  " #########(##)
  CNS_OTYPE_S       TYPE P1001-OTYPE
                         VALUE 'S ',  " #########(#####)
  CNS_OTYPE_P       TYPE P1001-OTYPE
                         VALUE 'P ',  " #########(###)
  CNS_OTYPE_K       TYPE P1001-OTYPE
                         VALUE 'K ',  " #########(#####)
  CNS_PLVAR         TYPE P1001-PLVAR
                         VALUE '01',  " #######(##)
  CNS_ISTAT         TYPE P1001-ISTAT
                         VALUE '1',   " #######(##)
  CNS_TYPE(10)      TYPE C   VALUE 'ASC',          " #### ###
  CNS_X             TYPE C   VALUE 'X',
  CNS_STEXT_LENG    TYPE I   VALUE '40',
  CNS_SHORT_LENG    TYPE I   VALUE '12',
  CNS_INFOTYPE1(4)  TYPE C   VALUE '1000',
                                    " #######(########)
  CNS_INFOTYPE2(4)  TYPE C   VALUE '1001',
                                    " #######(####)
  CNS_TRCODE        TYPE TSTC-TCODE
                         VALUE 'PP02',   " ###########
  CNS_DYNPRO_FLG    TYPE C   VALUE 'X',            " #####
  CNS_OK_INS(5)     TYPE C   VALUE '=INSE',        " OK###(##)
  CNS_OK_CUT(4)     TYPE C   VALUE '=CUT',         " OK###(####)
  CNS_OK_YES(4)     TYPE C   VALUE '=YES',         " OK###(##)
  CNS_NUMCHECK(11)  TYPE C   VALUE '0123456789 ',
  CNS_ZERO          TYPE C   VALUE '0'.
*----- #####
CONSTANTS: BEGIN OF CNS_SUBTY1,    "#####(#####)
  CNS_RSIGN         TYPE P1001-RSIGN VALUE 'A',
                                   " ####(######)
  CNS_RELAT         TYPE P1001-RELAT VALUE '003',
                                   " ########(####)
           END    OF CNS_SUBTY1.

*------##############
CONSTANTS:
  CNS_HIGHDATE  TYPE SY-DATUM  VALUE '99991231',   " ####
  CNS_OK_SAVE   TYPE SY-UCOMM  VALUE '=UPD',       " ##
  CNS_OK_EXIT   TYPE SY-UCOMM  VALUE '/EEND',      " ##
  CNS_O         TYPE C         VALUE 'O',
  CNS_C         TYPE C         VALUE 'C',
  CNS_MSGCLPD   TYPE SY-MSGID  VALUE 'ZHRBPJP_PD', " ####
  CNS_MSGCL     TYPE SY-MSGID  VALUE 'ZHRBPJP',    " ##
  CNS_MSG600    TYPE SY-MSGNO  VALUE '600',
  CNS_MSG601    TYPE SY-MSGNO  VALUE '601',
  CNS_MSG602    TYPE SY-MSGNO  VALUE '602',
  CNS_MSG603    TYPE SY-MSGNO  VALUE '603',
  CNS_MSG604    TYPE SY-MSGNO  VALUE '604',
  CNS_MSG605    TYPE SY-MSGNO  VALUE '605',
  CNS_MSG606    TYPE SY-MSGNO  VALUE '606',
  CNS_MSG607    TYPE SY-MSGNO  VALUE '607',
  CNS_MSG608    TYPE SY-MSGNO  VALUE '608',
  CNS_MSG609    TYPE SY-MSGNO  VALUE '609',
  CNS_MSG610    TYPE SY-MSGNO  VALUE '610',
  CNS_MSG611    TYPE SY-MSGNO  VALUE '611',
  CNS_MSG612    TYPE SY-MSGNO  VALUE '612',
  CNS_MSG613    TYPE SY-MSGNO  VALUE '613'.

************************************************************************
*  #####
************************************************************************

*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
* #### ######
  P_COM01   = CNS_SEL01.              " #####
  WK_TXT01  = CNS_R02.                " ################
  WK_TXT02  = CNS_TEST.               " #####
  WK_TXT03  = CNS_TIT01.              " ####
  WK_TXT04  = CNS_TIT02.              " ######

***** START(#101) ADD: 2005/10/01 Y.ISHII
* ##########
  PERFORM SET_ENCODE.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
* ### ##
AT SELECTION-SCREEN.
*----- ###########################
  IF P_SEL01 = CNS_X AND
     P_SNAME IS INITIAL.
    SET CURSOR FIELD 'P_SNAME'.
    MESSAGE E610(ZHRBPJP)          " &#########
       WITH TEXT-001.              " ######
  ENDIF.

***** START(#101) ADD: 2005/10/01 Y.ISHII
* #########
  PERFORM CHECK_ENCODE USING   P_ICDPG           "#######
                               'P_ICDPG'
                               TEXT-E02.

AT SELECTION-SCREEN OUTPUT.
* ############
  IF P_ICDPG IS NOT INITIAL.
    PERFORM GET_CPTEXT USING    P_ICDPG           "#######
                       CHANGING P_ICPTXT.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII

*/ ############ F4### /*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FLID.
  PERFORM FILENAME_GET_RTN.

*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.

*----- ##############
  IF NOT ( P_R01 IS INITIAL ). "########
    PERFORM UPLOAD_RTN
                   TABLES TAB_UPFILE_R01.
  ELSE.                        "#######
    PERFORM UPLOAD_RTN
                   TABLES TAB_UPFILE_R02.
  ENDIF.

*----- 0#####
  CHECK: ( WK_SUBRC IS INITIAL ).
  CLEAR: FLG_SKIP.
*----- ################
  IF NOT ( P_R01 IS INITIAL ).  "#######
*     */ ############## /*
    PERFORM POSI_EDIT_RTN.
  ELSE.                         "######
*     */ ############# /*
    PERFORM KIGEN_EDIT_RTN.
  ENDIF.
* ##############
  CHECK: ( P_TEST    IS INITIAL ).
  CHECK: ( FLG_BDC_OUT IS INITIAL ).

* #########
  IF NOT ( P_R02 IS INITIAL ).  "######
    SORT TAB_RESULT BY OTYPE DESCENDING .
  ENDIF.
* ##########
  FLG_CALL_TRN  = CNS_X.

  CHECK:( CNT_NUM <> CNT_SKIP ).

*----- #############
  IF P_SEL01 = CNS_X.
    PERFORM BDC_OPEN.
  ENDIF.

  CHECK: ( FLG_BDC_ERR IS INITIAL ).

  LOOP AT TAB_RESULT  INTO STR_RESULT.
*     ###
    REFRESH: TAB_BDCDATA.

    IF NOT ( P_R01 IS INITIAL ).  " #######
*        */ BDC#####(#######) /*
      PERFORM R01_EDIT_BDC_RTN.

    ELSE.                         " ######
*        */ BDC#####(####) /*
      PERFORM R02_EDIT_BDC_RTN.
    ENDIF.

    IF P_SEL01 = CNS_X.         " #######
*----- ##########
      PERFORM BDC_INSERT.
    ELSE.                       " ##########
*----- #############
      PERFORM CALL_TRAN_RTN.
    ENDIF.

    CHECK: NOT ( WK_SUBRC IS INITIAL ).
    FLG_BDC_OUT     = CNS_X.
    STR_RESULT-ERR  = CNS_X.          "######ON
    MODIFY TAB_RESULT  FROM STR_RESULT.

  ENDLOOP.

*----- ##########
  IF P_SEL01 = CNS_X .
    PERFORM BDC_CLOSE.
  ENDIF.
* #########
  IF NOT ( P_R02 IS INITIAL ).  "######
    SORT TAB_RESULT BY NO.
  ENDIF.

*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
*/ ####    ## /*
  PERFORM RESULT_WRITE_RTN.

*&---------------------------------------------------------------------*
*  #######
*----------------------------------------------------------------------*
TOP-OF-PAGE.
*----- #######
  PERFORM GD_WRITE_HEADER.
  SKIP 1.
*----- ##############2#######
  IF SY-PAGNO <> 1.
    PERFORM WRITE_HEADER_DETAIL.
  ENDIF.

************************************************************************
*  ######
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  FILENAME_GET_RTN
*&---------------------------------------------------------------------*
*       ############ F4###
*----------------------------------------------------------------------*
FORM FILENAME_GET_RTN.
*
  DATA: LWK_TITLE    TYPE STRING,   "######
        LWK_FILTER   TYPE STRING.   "######## (*.TXT)|*.TXT
*
* #######
  LWK_TITLE  = CNS_INFILE.
  LWK_FILTER = CNS_TXT.
* #####ID#C:\####
  SET PARAMETER ID CNS_GR8 FIELD CNS_DIRECTORY.
  SET PARAMETER ID CNS_GR9 FIELD CNS_DIRECTORY.
* #####
  CLEAR WK_FILE.
*
* F4##########
  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = LWK_TITLE
      FILE_FILTER             = LWK_FILTER
    CHANGING
      FILE_TABLE              = WK_FILE
      RC                      = WK_RC
    EXCEPTIONS
      FILE_OPEN_DIALOG_FAILED = 1
      CNTL_ERROR              = 2
      ERROR_NO_GUI            = 3
      NOT_SUPPORTED_BY_GUI    = 4
      OTHERS                  = 5.
  IF SY-SUBRC <> 0.
  ELSE.
* ################################
* #####
    READ TABLE WK_FILE INDEX 1 INTO P_FLID.
  ENDIF.
*
* #####ID#########
  SET PARAMETER ID CNS_GR8 FIELD SPACE.
  SET PARAMETER ID CNS_GR9 FIELD SPACE.
*

ENDFORM.                    " FILENAME_GET_RTN
*&---------------------------------------------------------------------*
*&      Form  UPLOAD_RTN
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*   $_TAB_P02TABLE : #######TBL
*----------------------------------------------------------------------*
FORM UPLOAD_RTN   TABLES $_TAB_P02TABLE.
*  #### #####
  DATA:
    LWK_02LENGTH    TYPE  I,
    LWK_FILENAME    TYPE STRING.
***** START(#101) ADD: 2005/10/01 Y.ISHII
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 Y.ISHII

*  ####
  CLEAR: WK_SUBRC,                 " #######
         LWK_02LENGTH,             " #####
         LWK_FILENAME.             " ######

*----- STRING#####
  LWK_FILENAME = P_FLID.
***** START(#101) ADD: 2005/10/01 Y.ISHII
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII

  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LWK_FILENAME    " ######
      FILETYPE                = CNS_TYPE        " ASC
      HAS_FIELD_SEPARATOR     = CNS_X           " 'X'
***** START(#101) ADD: 2005/10/01 Y.ISHII
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM               = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
    IMPORTING
      FILELENGTH              = LWK_02LENGTH    " #####
    TABLES
      DATA_TAB                = $_TAB_P02TABLE  " ######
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

  CASE SY-SUBRC.
    WHEN CNS_ZERO.                  " ####
      IF LWK_02LENGTH IS INITIAL.  " ###ZERO#
        WK_SUBRC  = 1.
      ENDIF.
    WHEN OTHERS.                    " ####
      WK_SUBRC  = 99.
  ENDCASE.
ENDFORM.                    " UPLOAD_RTN
*&---------------------------------------------------------------------*
*&      Form  R01_EDIT_BDC_RTN
*&---------------------------------------------------------------------*
*       BDC ### ####(#######)
*----------------------------------------------------------------------*
FORM R01_EDIT_BDC_RTN.
*  #### #####
  DATA:  LWK_OBJID(8)   TYPE C.   "######ID

  LWK_OBJID = SPACE.

** ########### **
*/ #### ## /*
  PERFORM  BDC_DYNPRO USING
               'SAPMH5A0'    '1000'.             "######DYNPRO
  PERFORM  BDC_FIELD  USING:
               'PPHDR-PLVAR' CNS_PLVAR,         " #######
               'PPHDR-OTYPE' CNS_OTYPE_S,       " ###### ###
               'PM0D1-SEARK' LWK_OBJID,         " ######ID
               'PPHDR-INFTY' CNS_INFOTYPE1,
                                     " #######(########)
               'PPHDR-ISTAT' CNS_ISTAT,         " #######
               'PPHDR-BEGDA' STR_RESULT-BEGDA,  " ###
               'PPHDR-ENDDA' CNS_HIGHDATE,      " ###
               'BDC_OKCODE'  CNS_OK_INS.        " ####
*/ #### ## /*
  PERFORM  BDC_DYNPRO USING
               'MP100000'    '2000'.              " ######DYNPRO
  PERFORM  BDC_FIELD  USING:
               'P1000-SHORT' STR_RESULT-PSHORT,   " ##
               'P1000-STEXT' STR_RESULT-PSTEXT,   " ##
               'BDC_OKCODE'  CNS_OK_SAVE.         " ####
** ####### **
*/ #### ## /*
  PERFORM  BDC_DYNPRO USING
               'SAPMH5A0'    '1000'.              " ######DYNPRO
  PERFORM  BDC_FIELD  USING:
               'PPHDR-PLVAR' CNS_PLVAR,           " #######
               'PPHDR-OTYPE' CNS_OTYPE_S,         " ###### ###
               'PPHDR-ISTAT' CNS_ISTAT,           " #######
               'PPHDR-BEGDA' STR_RESULT-BEGDA,    " ###
               'PPHDR-ENDDA' CNS_HIGHDATE,        " ###
               'PPHDR-INFTY' CNS_INFOTYPE2,       " #######
               'PPHDR-SUBTY' CNS_SUBTY1,          " #####
               'BDC_OKCODE'  CNS_OK_INS.          " #####
*/ ## ## /*
  PERFORM  BDC_DYNPRO USING
               'MP100100'    '2000'.              " ######DYNPRO
  PERFORM  BDC_FIELD  USING:
               'P1001-SCLAS' CNS_OTYPE_O,
                                             " ############
               'P1001-SOBID' STR_RESULT-OBJID,
                                             " #########ID
               'P1001-PRIOX' STR_RESULT-PRIOX,    " ####
               'BDC_OKCODE'  CNS_OK_SAVE.         " ####
*/ #### ## /*
  PERFORM  BDC_DYNPRO USING
               'SAPMH5A0'    '1000'.              " ######DYNPRO
  PERFORM  BDC_FIELD  USING:
               'BDC_OKCODE'  CNS_OK_EXIT.         " ####
ENDFORM.                    " R01_EDIT_BDC_RTN
*&---------------------------------------------------------------------*
*&      Form  R02_EDIT_BDC_RTN
*&---------------------------------------------------------------------*
*       BDC#####(####)
*----------------------------------------------------------------------*
FORM R02_EDIT_BDC_RTN.
*  BDC### ### ##
** ########### **
*/ #### ## /*
  PERFORM  BDC_DYNPRO USING
               'SAPMH5A0'    '1000'.               " ######DYNPRO
  PERFORM  BDC_FIELD  USING:
               'PPHDR-PLVAR' CNS_PLVAR,            " #######
               'PPHDR-OTYPE' STR_RESULT-OTYPE,     " ###### ###
               'PM0D1-SEARK' STR_RESULT-OBJID,     " ######ID
               'PPHDR-ISTAT' CNS_ISTAT,            " #######
               'PPHDR-BEGDA' STR_RESULT-BEGDA,     " ###
               'PPHDR-ENDDA' STR_RESULT-BEGDA,     " ###
               'BDC_OKCODE'  CNS_OK_CUT.           " ####
*/ #### ## /*
  PERFORM  BDC_DYNPRO USING
               'SAPMH5A0'     '3200'.              " ######DYNPRO
  PERFORM  BDC_FIELD  USING:
               'PM0D1-GREDT1' STR_RESULT-BEGDA,    " #####
               'BDC_OKCODE'   CNS_OK_CUT.          " ####
*/ #### /*
  IF ( STR_RESULT-F_P1001 IS INITIAL ).            " #######
    PERFORM  BDC_DYNPRO USING
              'SAPLSPO1'    '0300'.               " ######DYNPRO
  ELSE.                                            " #######
    PERFORM  BDC_DYNPRO USING
              'SAPLSPO1'    '0100'.               " ######DYNPRO
  ENDIF.
  PERFORM  BDC_FIELD  USING:
               'BDC_OKCODE'  CNS_OK_YES.           " YES

ENDFORM.                    " R02_EDIT_BDC_RTN
*&---------------------------------------------------------------------*
*&      Form  CALL_TRAN_RTN
*&---------------------------------------------------------------------*
*       ###############
*----------------------------------------------------------------------*
FORM CALL_TRAN_RTN.
*----- ####
  CLEAR: WK_SUBRC.
*----- ##
  CALL TRANSACTION         CNS_TRCODE                       " PP02
                   USING   TAB_BDCDATA
                   MODE    P_MODE        " #####
                   UPDATE  CNS_UPDATE.     " #####
  WK_SUBRC  = SY-SUBRC.

*----- #########
  CLEAR   TAB_BDCDATA.
  REFRESH TAB_BDCDATA.

  IF  ( WK_SUBRC IS INITIAL ).
  ELSE.
*----- ####MSG###
    PERFORM  ERRMSG_EDIT  USING  SY-MSGID
                                 SY-MSGNO
                                 SY-MSGV1
                                 SY-MSGV2
                                 SY-MSGV3
                                 SY-MSGV4
                                 STR_RESULT-VALUE.
*----- #####
    CNT_INS        = CNT_INS - 1.  "##### ######
    CNT_ERR        = CNT_ERR + 1.  "##### ######
  ENDIF.
ENDFORM.                    " CALL_TRAN_RTN
*&---------------------------------------------------------------------*
*&      Form  RESULT_WRITE_RTN
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM RESULT_WRITE_RTN.
  IF CNT_NUM      = ' '     OR
    FLG_BDC_ERR  <> ' '.
*----- ###########
    PERFORM ERROR_RESULT.

    EXIT.
  ENDIF.
*----- ########
  PERFORM GD_WRITE_RESULT USING CNT_NUM    " #######
                                CNT_ERR    " #####
                                CNT_SKIP   " ######
                                CNT_INS    " ####
                                P_TEST.    " #####
  NEW-PAGE.
*----- ####
  FORMAT INTENSIFIED OFF
         COLOR COL_NORMAL.              " #####
*----- ############
  IF P_R01 = CNS_X.
*    */ ########### /*
    PERFORM R01_RESULT_WRITE_RTN.
  ELSE.                        "######
*    */ ########## /*
    PERFORM R02_RESULT_WRITE_RTN.
  ENDIF.

ENDFORM.                    " RESULT_WRITE_RTN
*&---------------------------------------------------------------------*
*&      Form  R01_RESULT_WRITE_RTN
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM R01_RESULT_WRITE_RTN.
*----- #########
  DATA: LWK_NO TYPE I,
        LWK_PAGNO TYPE SY-PAGNO.
*----- ########
  CHECK: NOT ( FLG_BDC_OUT IS  INITIAL ) .
*----- ###### ########
  LOOP AT TAB_RESULT INTO STR_RESULT
                          WHERE ERR = CNS_X.

    NEW-LINE.
    WRITE:     STR_RESULT-VALUE UNDER CNS_REP11,
           170 SPACE.

    IF LWK_NO <> STR_RESULT-NO OR
       LWK_PAGNO <> SY-PAGNO.
      LWK_NO = STR_RESULT-NO.
      WRITE:    STR_RESULT-LS_OBJID UNDER CNS_REP12,  " ######ID
                STR_RESULT-STEXT    UNDER CNS_REP13,  " ########
                STR_RESULT-NO       UNDER CNS_REP14.  " ####No
    ENDIF.
    LWK_PAGNO = SY-PAGNO.
  ENDLOOP.
ENDFORM.                    " R01_RESULT_WRITE_RTN
*&---------------------------------------------------------------------:
*&      Form  R02_RESULT_WRITE_RTN
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM R02_RESULT_WRITE_RTN.
*----- #########
  DATA: LWK_NO TYPE I,                               " ###
        LWK_PAGNO.                                   " ###
*----- ########
  CHECK: NOT ( FLG_BDC_OUT IS  INITIAL ) .
*----- ######
  LOOP AT TAB_RESULT INTO STR_RESULT
                          WHERE ERR = CNS_X.
    NEW-LINE.
    WRITE:     STR_RESULT-VALUE UNDER CNS_REP11,   " ########
           170 SPACE.
    IF LWK_NO <> STR_RESULT-NO OR
       LWK_PAGNO <> SY-PAGNO.
      LWK_NO = STR_RESULT-NO.
     WRITE:    STR_RESULT-OTYPE    UNDER CNS_REP16, " #########
               STR_RESULT-LS_OBJID UNDER CNS_REP17, " ######ID
               STR_RESULT-STEXT    UNDER CNS_REP18, " ########
               STR_RESULT-NO       UNDER CNS_REP14. " ####No
    ENDIF.
    LWK_PAGNO = SY-PAGNO.
  ENDLOOP.
ENDFORM.                    " R02_RESULT_WRITE_RTN
*&---------------------------------------------------------------------*
*&      Form  POSI_EDIT_RTN
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM POSI_EDIT_RTN.
*----- ###### LOOP ##
  LOOP AT TAB_UPFILE_R01  INTO STR_UPFILE_R01.
    CNT_NUM  = CNT_NUM + 1.
    CLEAR: FLG_ERR,
           STR_INFILE_RESULT.
    REFRESH: TAB_INFILE_RESULT.
*----- ################
    WK_LS_OBJID   = STR_INFILE_R01-OBJID   = STR_UPFILE_R01-OBJID.
    STR_INFILE_R01-STEXT   = STR_UPFILE_R01-STEXT.
    STR_INFILE_R01-PSTEXT  = STR_UPFILE_R01-PSTEXT.
    STR_INFILE_R01-PSHORT  = STR_UPFILE_R01-PSHORT.
    STR_INFILE_R01-BEGDA   = STR_UPFILE_R01-BEGDA.
    STR_INFILE_R01-PRIOX   = STR_UPFILE_R01-PRIOX.
*     */ ########## ####### ##(#######) /*
    PERFORM R01_UPFILE_CHK_EDIT_RTN.
*     */ ############ /*
    PERFORM RESULTTBL_EDIT_RTN.
  ENDLOOP.
ENDFORM.                    " POSI_EDIT_RTN
*&---------------------------------------------------------------------*
*&      Form  R01_UPFILE_CHK_RTN
*&---------------------------------------------------------------------*
*       ########## ####### ##(#######)
*----------------------------------------------------------------------*
FORM R01_UPFILE_CHK_EDIT_RTN.
* #### #####
  DATA:
    LWK_11LENG   TYPE I,                         " ####
    LWK_ENNDA    TYPE P1000-ENDDA.               " ###
***** START(#101) ADD: 2005/10/01 Y.ISHII
  DATA: LV_ERRFLG    TYPE C.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII

* ###########*
  PERFORM DATE_CHECK_RTN
                   USING   STR_INFILE_R01-BEGDA. " ###
  IF WK_SUBRC <> 0.
    FLG_ERR  = CNS_X.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN USING   CNS_MSGCLPD
                              CNS_MSG606
                              SPACE
                              SPACE
                              SPACE
                              SPACE .
  ENDIF.
* #################
  IF ( STR_UPFILE_R01-OBJID CO CNS_NUMCHECK ).
  ELSE.
    FLG_ERR  = CNS_X.
    WK_LS_OBJID  = STR_UPFILE_R01-OBJID.         " ######ID
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCL
                                       CNS_MSG609
                                       TEXT-003  " ######ID
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.

* ###############
  IF NOT ( STR_UPFILE_R01-OBJID IS INITIAL ).
  ELSE.
    FLG_ERR  = CNS_X.
    WK_LS_OBJID  = STR_UPFILE_R01-OBJID.         " ######ID
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG612
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.

* ###############(HRP1000)
  IF ( FLG_ERR IS INITIAL ).
*    */ P1000(############ /*
    PERFORM HRP1000_READ_RTN
                       USING   CNS_OTYPE_O        " #########
                               STR_INFILE_R01-OBJID  " ######ID
                               STR_INFILE_R01-BEGDA  " ###
                       CHANGING LWK_ENNDA.

    CLEAR: FLG_SKIP.

    IF NOT ( WK_SUBRC IS INITIAL ).
      FLG_ERR  = CNS_X.
*       */ ###### #### ## /*
      PERFORM INFILE_RESULT_RTN USING   CNS_MSGCLPD
                                        CNS_MSG601
                                        SPACE
                                        SPACE
                                        SPACE
                                        SPACE.
    ELSE.
      IF LWK_ENNDA <> CNS_HIGHDATE.
        FLG_ERR  = CNS_X.
*       */ ###### #### ## /*
        PERFORM INFILE_RESULT_RTN USING   CNS_MSGCLPD
                                          CNS_MSG613
                                          SPACE
                                          SPACE
                                          SPACE
                                          SPACE.
      ENDIF.
    ENDIF.
  ENDIF.

*----- ###########
  IF NOT  ( STR_INFILE_R01-PRIOX IS INITIAL ).
    PERFORM PRIOX_CHECK.
  ENDIF.

* ###############
  IF ( STR_INFILE_R01-PSTEXT IS INITIAL ).
    FLG_ERR  = CNS_X.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG602
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.
* ##############
***** START(#101) DEL: 2005/10/01 Y.ISHII
*  LWK_11LENG  = STRLEN( STR_INFILE_R01-PSTEXT ).
*  IF ( LWK_11LENG > CNS_STEXT_LENG ).
*    FLG_ERR  = CNS_X.
***** E N D(#101) DEL: 2005/10/01 Y.ISHII
***** START(#101) ADD: 2005/10/01 Y.ISHII
  PERFORM CHECK_LENGTH
                USING    CNS_STEXT_LENG
                         STR_INFILE_R01-PSTEXT
                CHANGING LV_ERRFLG.
  IF   LV_ERRFLG IS NOT INITIAL.
    CLEAR  LV_ERRFLG.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
*    */ ###### #### ## /*
    FLG_ERR  = CNS_X.
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG609
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.
* ###############
  IF ( STR_INFILE_R01-PSHORT IS INITIAL ).
    FLG_ERR  = CNS_X.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG603
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.
* ##############
***** START(#101) DEL: 2005/10/01 Y.ISHII
*  LWK_11LENG  = STRLEN( STR_INFILE_R01-PSHORT ).
*  IF ( LWK_11LENG > CNS_SHORT_LENG ).
*    FLG_ERR  = CNS_X.
***** E N D(#101) DEL: 2005/10/01 Y.ISHII
***** START(#101) ADD: 2005/10/01 Y.ISHII
  PERFORM CHECK_LENGTH
                USING    CNS_SHORT_LENG
                         STR_INFILE_R01-PSHORT
                CHANGING LV_ERRFLG.
  IF   LV_ERRFLG IS NOT INITIAL.
    CLEAR  LV_ERRFLG.
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
*    */ ###### #### ## /*
    FLG_ERR  = CNS_X.
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG610
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.
ENDFORM.                    " R01_UPFILE_CHK_EDIT_RTN
*&---------------------------------------------------------------------*
*&      Form  KIGEN_EDIT_RTN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM KIGEN_EDIT_RTN.
*/ ######### TBL ### /*
  PERFORM DUP_CHK_TBL_EDIT_RTN.
* ###### LOOP ##
  LOOP AT TAB_UPFILE_R02  INTO STR_UPFILE_R02.
    CNT_NUM  = CNT_NUM + 1.
    CLEAR: FLG_ERR,
           FLG_P1001,
           STR_INFILE_RESULT.
    REFRESH: TAB_INFILE_RESULT.
*     ################
    STR_INFILE_R02-OTYPE   = STR_UPFILE_R02-OTYPE.
    WK_LS_OBJID   = STR_INFILE_R02-OBJID   = STR_UPFILE_R02-OBJID.
    STR_INFILE_R02-STEXT   = STR_UPFILE_R02-STEXT.
    STR_INFILE_R02-BEGDA   = STR_UPFILE_R02-BEGDA.
*     */ ########## ####### ##(######) /*
    PERFORM R02_UPFILE_CHK_EDIT_RTN.

    IF NOT ( FLG_SKIP IS INITIAL ).
      CLEAR: FLG_SKIP.
      CONTINUE.
    ENDIF.

*     */ ############ /*
    PERFORM RESULTTBL_EDIT_RTN.
  ENDLOOP.

ENDFORM.                    " KIGEN_EDIT_RTN
*&---------------------------------------------------------------------*
*&      Form  DUP_CHK_TBL_EDIT_RTN
*&---------------------------------------------------------------------*
*       ######### TBL ###
*----------------------------------------------------------------------*
FORM DUP_CHK_TBL_EDIT_RTN.
* ####
  REFRESH: TAB_DUPCHK_R02.
* ####
  LOOP AT TAB_UPFILE_R02 INTO STR_UPFILE_R02.
    STR_DUPCHK_R02-OTYPE  = STR_UPFILE_R02-OTYPE.
    STR_DUPCHK_R02-OBJID  = STR_UPFILE_R02-OBJID.
    APPEND STR_DUPCHK_R02 TO TAB_DUPCHK_R02.
  ENDLOOP.
* ###(#########,######ID####)
  SORT TAB_DUPCHK_R02 BY OTYPE OBJID.
ENDFORM.                    " DUP_CHK_TBL_EDIT_RTN
*&---------------------------------------------------------------------*
*&      Form  R02_UPFILE_CHK_RTN
*&---------------------------------------------------------------------*
*       ########## ####### ##(######)
*----------------------------------------------------------------------*
FORM R02_UPFILE_CHK_EDIT_RTN.
* #### #####
  DATA:
    LWK_22CHK   TYPE C,
    LWK_22DUP   TYPE C,
    LWK_22BEGDA TYPE P1000-BEGDA,
    LWK_ENDDA   TYPE P1000-ENDDA.
* #############
  PERFORM DATE_CHECK_RTN  USING   STR_INFILE_R02-BEGDA. "###
  IF WK_SUBRC <> 0.
    FLG_ERR  = CNS_X.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG607
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.
* ##############
  IF ( STR_INFILE_R02-OTYPE = CNS_OTYPE_O ) OR
     ( STR_INFILE_R02-OTYPE = CNS_OTYPE_S ).
  ELSE.
    FLG_ERR  = CNS_X.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCL
                                       CNS_MSG609
                                       TEXT-004  " #########
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.
* #################
  IF ( STR_UPFILE_R02-OBJID CO '0123456789 ' ).
  ELSE.
    FLG_ERR  = CNS_X.
    WK_LS_OBJID  = STR_UPFILE_R02-OBJID.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN USING   CNS_MSGCL
                                      CNS_MSG609
                                      TEXT-005   " ######ID
                                      SPACE
                                      SPACE
                                      SPACE.
  ENDIF.

* ###############
  IF NOT ( STR_UPFILE_R02-OBJID IS INITIAL ).
  ELSE.
    FLG_ERR  = CNS_X.
    WK_LS_OBJID  = STR_UPFILE_R02-OBJID.         " ######ID
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG611
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.

* ###############(HRP1000)
  IF ( FLG_ERR IS INITIAL ).
*    */ P1000(############ /*
    LWK_22BEGDA  = STR_INFILE_R02-BEGDA.
    PERFORM HRP1000_READ_RTN
                       USING  STR_INFILE_R02-OTYPE  " #########
                              STR_INFILE_R02-OBJID  " ######ID
                              LWK_22BEGDA          " #####
                       CHANGING LWK_ENDDA.

*----- ################
    IF  ( WK_SUBRC IS INITIAL ).
      IF NOT ( FLG_SKIP IS INITIAL ).
        CNT_SKIP = CNT_SKIP + 1.     " ######
        EXIT.
      ENDIF.
    ELSE.

      FLG_ERR  = CNS_X.
*       */ ###### #### ## /*
      PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                         CNS_MSG604
                                         SPACE
                                         SPACE
                                         SPACE
                                         SPACE.
    ENDIF.
  ENDIF.
* ########
  LOOP AT TAB_DUPCHK_R02 INTO  STR_DUPCHK_R02
                        WHERE OTYPE = STR_INFILE_R02-OTYPE.
    IF ( STR_DUPCHK_R02-OBJID > STR_INFILE_R02-OBJID ).
      EXIT.
    ENDIF.
    CHECK: ( STR_DUPCHK_R02-OBJID = STR_INFILE_R02-OBJID ).
    IF ( LWK_22CHK IS INITIAL ).
      LWK_22CHK  = CNS_X.
      CONTINUE.
    ELSE.
      LWK_22DUP  = CNS_X.
      EXIT.
    ENDIF.
  ENDLOOP.
  IF NOT ( LWK_22DUP IS INITIAL ).
    FLG_ERR  = CNS_X.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                       CNS_MSG605
                                       SPACE
                                       SPACE
                                       SPACE
                                       SPACE.
  ENDIF.

*----- ###### ####1
  CHECK: ( FLG_ERR IS INITIAL ).

*/ ############# /*
  PERFORM HRP1001_CHK6_RTN.
  CHECK: ( WK_SUBRC = 0 ).
*----- ##############
  CASE STR_INFILE_R02-OTYPE.
    WHEN CNS_OTYPE_S.  "######
*    */ ########### /*
      PERFORM R02_UPFILE_CHK_TYPE_S_RTN.
    WHEN CNS_OTYPE_O.  "###
*    */ ######## /*
      PERFORM R02_UPFILE_CHK_TYPE_O_RTN.
  ENDCASE.
ENDFORM.                    " R02_UPFILE_CHK_EDIT_RTN
*&---------------------------------------------------------------------*
*&      Form  R02_UPFILE_CHK_TYPE_S_RTN
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM R02_UPFILE_CHK_TYPE_S_RTN.
*/ ##### #########(#####) /*
  PERFORM HRP1001_CHK1_RTN.
ENDFORM.                    " R02_UPFILE_CHK_TYPE_S_RTN
*&---------------------------------------------------------------------*
*&      Form  R02_UPFILE_CHK_TYPE_O_RTN
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM R02_UPFILE_CHK_TYPE_O_RTN.
*/ #################(##) /*
  PERFORM HRP1001_CHK4_RTN.
*/ ############(##) /*
  PERFORM HRP1001_CHK5_RTN.
ENDFORM.                    " R02_UPFILE_CHK_TYPE_O_RTN
*&---------------------------------------------------------------------*
*&      Form  HRP1001_CHK6_RTN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM HRP1001_CHK6_RTN.
* #### #####
  DATA:
    LWK_25OBJID   TYPE HRP1001-OBJID,     " ######ID
    LWK_25CHKDATE TYPE HRP1001-BEGDA.     " #####
* ######
  LWK_25CHKDATE  = STR_INFILE_R02-BEGDA + 1.

  CLEAR: WK_SUBRC.
* ###########
  SELECT SINGLE  OBJID
            INTO (LWK_25OBJID)
            FROM  HRP1001
            WHERE OTYPE =    STR_INFILE_R02-OTYPE   AND "############
                  OBJID =    STR_INFILE_R02-OBJID   AND "########ID
                  PLVAR =    CNS_PLVAR              AND "#########
                  RSIGN LIKE '%'                    AND "
                  RELAT LIKE '%'                    AND
                  ISTAT =    CNS_ISTAT              AND "#######
                  PRIOX LIKE '%'                    AND "
                  BEGDA =<   LWK_25CHKDATE          AND "###
                  ENDDA >=   LWK_25CHKDATE          AND "###
                  VARYF LIKE '%'                    AND
                  SEQNR LIKE '%'.

  WK_SUBRC  = SY-SUBRC.
  IF ( SY-SUBRC <> 0 ).
    FLG_P1001  = CNS_X.     "######
  ENDIF.
ENDFORM.                    " HRP1001_CHK6_RTN
*&---------------------------------------------------------------------*
*&      Form  RESULTTBL_EDIT_RTN
*&---------------------------------------------------------------------*
*       #### TBL ####
*----------------------------------------------------------------------*
FORM RESULTTBL_EDIT_RTN.
*----- ########
  IF FLG_ERR = CNS_X .
    LOOP AT TAB_INFILE_RESULT INTO STR_INFILE_RESULT.
      CLEAR: STR_RESULT.

      STR_RESULT-NO        = CNT_NUM.                  " ######
      STR_RESULT-ERR       = CNS_X.                    " ######
      IF NOT ( P_R01 IS INITIAL ). "#######
        STR_RESULT-OBJID     = WK_LS_OBJID.           " ######ID
        STR_RESULT-LS_OBJID  = WK_LS_OBJID.           " ######ID
        STR_RESULT-STEXT     = STR_INFILE_R01-STEXT.  " #######
        STR_RESULT-BEGDA     = STR_INFILE_R01-BEGDA.  " ##
        STR_RESULT-PRIOX     = STR_INFILE_R01-PRIOX.  " ####
      ELSE.                        "######
        STR_RESULT-OTYPE     = STR_INFILE_R02-OTYPE."#########
        STR_RESULT-OBJID     = WK_LS_OBJID.           " ######ID
        STR_RESULT-LS_OBJID  = WK_LS_OBJID.           " ######ID
        STR_RESULT-STEXT     = STR_INFILE_R02-STEXT.  " #######
        STR_RESULT-BEGDA     = STR_INFILE_R02-BEGDA.  " ##
      ENDIF.
*     */ ########## /*
      PERFORM ERRMSG_EDIT USING  STR_INFILE_RESULT-MSGID
                                     STR_INFILE_RESULT-MSGNR
                                     STR_INFILE_RESULT-MSGV1
                                     STR_INFILE_RESULT-MSGV2
                                     STR_INFILE_RESULT-MSGV3
                                     STR_INFILE_RESULT-MSGV4
                                     STR_RESULT-VALUE.
*-----  ##
      APPEND STR_RESULT TO  TAB_RESULT.
    ENDLOOP.

    FLG_BDC_OUT  = CNS_X.     "BDC ####
    CNT_ERR    = CNT_ERR + 1.
*----- ########
  ELSE.
    CLEAR: STR_RESULT.
    STR_RESULT-NO        = CNT_NUM.                 "######

    IF NOT ( P_R01 IS INITIAL ). " #######
      STR_RESULT-OBJID     = STR_INFILE_R01-OBJID.  " ######ID
      STR_RESULT-LS_OBJID  = WK_LS_OBJID.           " ######ID
      STR_RESULT-STEXT     = STR_INFILE_R01-STEXT.  " #######
      STR_RESULT-BEGDA     = STR_INFILE_R01-BEGDA.  " ##
      STR_RESULT-PSHORT    = STR_INFILE_R01-PSHORT. " ##
      STR_RESULT-PSTEXT    = STR_INFILE_R01-PSTEXT. " ##
      STR_RESULT-PRIOX     = STR_INFILE_R01-PRIOX.  " ####

    ELSE.                        " ######
      STR_RESULT-OTYPE     = STR_INFILE_R02-OTYPE.  " #########
      STR_RESULT-OBJID     = STR_INFILE_R02-OBJID.  " ######ID
      STR_RESULT-LS_OBJID  = WK_LS_OBJID.           " ######ID
      STR_RESULT-STEXT     = STR_INFILE_R02-STEXT.  " #######
      STR_RESULT-BEGDA     = STR_INFILE_R02-BEGDA.  " ##
      STR_RESULT-F_P1001   = FLG_P1001.             " ########
    ENDIF.
*----- ##
    APPEND STR_RESULT TO  TAB_RESULT.
    CNT_INS  = CNT_INS + 1.
  ENDIF.
ENDFORM.                    " ERRTBL_EDIT_RTN
*&---------------------------------------------------------------------*
*&      Form  INFILE_RESULT_RTN
*&---------------------------------------------------------------------*
*       ###### #### ##
*----------------------------------------------------------------------*
*   $_IN_P23MSGID : #####ID
*   $_IN_P23MSGNR : #######
*   $_IN_P23MSGV1 : #######1
*   $_IN_P23MSGV2 : #######2
*   $_IN_P23MSGV3 : #######3
*   $_IN_P23MSGV4 : #######4
*----------------------------------------------------------------------*
FORM INFILE_RESULT_RTN USING VALUE($_IN_P32MSGID) "TYPE BDCMSGCOLL-MSGID
                             VALUE($_IN_P32MSGNR) "TYPE BDCMSGCOLL-MSGNR
                             VALUE($_IN_P32MSGV1)
                             VALUE($_IN_P32MSGV2)
                             VALUE($_IN_P32MSGV3)
                             VALUE($_IN_P32MSGV4) .
* ####
  CLEAR: STR_INFILE_RESULT.
* ####
  STR_INFILE_RESULT-MSGID  = $_IN_P32MSGID. " ########
  STR_INFILE_RESULT-MSGNR  = $_IN_P32MSGNR. " #######
  STR_INFILE_RESULT-MSGV1  = $_IN_P32MSGV1. " #######1
  STR_INFILE_RESULT-MSGV2  = $_IN_P32MSGV2. " #######2
  STR_INFILE_RESULT-MSGV3  = $_IN_P32MSGV3. " #######3
  STR_INFILE_RESULT-MSGV4  = $_IN_P32MSGV4. " #######4
* ####
  APPEND STR_INFILE_RESULT  TO TAB_INFILE_RESULT.
ENDFORM.                    " INFILE_RESULT_RTN
*&---------------------------------------------------------------------*
*&      Form  DATE_CHECK_RTN
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*   $_IN_P22DATE : ####
*----------------------------------------------------------------------*
FORM DATE_CHECK_RTN USING    VALUE($_IN_P33DATE) TYPE SY-DATUM.

* ###########ML
  CALL FUNCTION 'RP_CHECK_DATE'
    EXPORTING
      DATE         = $_IN_P33DATE   " ###############
    EXCEPTIONS
      DATE_INVALID = 1
      OTHERS       = 2.
  WK_SUBRC  = SY-SUBRC.
ENDFORM.                    " DATE_CHECK_RTN
*&---------------------------------------------------------------------*
*&      Form  HRP1000_READ_RTN
*&---------------------------------------------------------------------*
*       P1000(############
*----------------------------------------------------------------------*
*   $_IN_P21OBJID : ######ID
*   $_IN_P21BEGDA : ###
*----------------------------------------------------------------------*
FORM HRP1000_READ_RTN USING    VALUE($_IN_P34OTYPE) TYPE P1000-OTYPE
                               VALUE($_IN_P34OBJID) TYPE P1000-OBJID
                               VALUE($_IN_P34BEGDA) TYPE P1000-BEGDA
                      CHANGING VALUE($_OT_P34ENNDA) TYPE P1000-ENDDA.
* #### #####
  DATA:
    LWK_34OBJID   TYPE HRP1000-OBJID,   " ######ID
    LWK_34ENDDA   TYPE HRP1000-ENDDA.   " ###
* #####
  SELECT SINGLE OBJID
                ENDDA
               FROM  HRP1000            " ########
               INTO  (LWK_34OBJID,LWK_34ENDDA)
               WHERE PLVAR =  CNS_PLVAR        AND   " #######
                     OTYPE =  $_IN_P34OTYPE    AND   " ############
                     OBJID =  $_IN_P34OBJID    AND   " ########ID
                     ISTAT =  CNS_ISTAT        AND   " #######
                     BEGDA =< $_IN_P34BEGDA    AND   " ###
                     ENDDA >= $_IN_P34BEGDA    AND   " ###
                     LANGU =  SY-LANGU.              " #####
  WK_SUBRC  = SY-SUBRC.
  IF ( WK_SUBRC    IS INITIAL   )  AND
     ( $_IN_P34BEGDA =  LWK_34ENDDA ).
    FLG_SKIP  = CNS_X.
  ENDIF.

  $_OT_P34ENNDA = LWK_34ENDDA.

ENDFORM.                    " HRP1000_READ_RTN
*&---------------------------------------------------------------------*
*&      Form  HRP1001_CHK1_RTN
*&---------------------------------------------------------------------*
*       ##### ############(#####)
*----------------------------------------------------------------------*
FORM HRP1001_CHK1_RTN.
* #### #####
  DATA:
    LWK_35OBJID   TYPE HRP1001-OBJID, " ######ID
    LWK_35CHKDATE TYPE HRP1001-BEGDA. " #####
* ######
  LWK_35CHKDATE  = STR_INFILE_R02-BEGDA + 1.
* ####
  SELECT SINGLE  OBJID                   " ######ID
            INTO (LWK_35OBJID)
            FROM  HRP1001                " ####
            WHERE OTYPE =    STR_INFILE_R02-OTYPE   AND  "############
                  OBJID =    STR_INFILE_R02-OBJID   AND  "########ID
                  PLVAR =    CNS_PLVAR              AND  "#########
                  RSIGN LIKE '%'                    AND
                  RELAT LIKE '%'                    AND
                  ISTAT =    CNS_ISTAT              AND  "#######
                  PRIOX LIKE '%'                    AND
                  BEGDA =<   LWK_35CHKDATE          AND  "###
                  ENDDA >=   LWK_35CHKDATE          AND  "###
                  VARYF LIKE '%'                    AND
                  SEQNR LIKE '%'                    AND
                  SCLAS <>   CNS_OTYPE_O   .          "##############

  CHECK: ( SY-SUBRC = 0 ).

* #####
  FLG_ERR  = CNS_X.
*/ ###### #### ## /*
  PERFORM INFILE_RESULT_RTN
                        USING   CNS_MSGCLPD
                                CNS_MSG608
                                SPACE
                                SPACE
                                SPACE
                                SPACE.
ENDFORM.                    " HRP1001_CHK1_RTN
*&---------------------------------------------------------------------*
*&      Form  HRP1001_READ4_RTN
*&---------------------------------------------------------------------*
*       #################(##)
*----------------------------------------------------------------------*
FORM HRP1001_CHK4_RTN.
*----- #### #####
  DATA:
    LWK_38OBJID   TYPE HRP1001-OBJID,   " ######ID
    LWK_38CHKDATE TYPE HRP1001-BEGDA.   " #####

  DATA: LTAB_38IT_PCHK TYPE STANDARD TABLE OF TYP_DUPCHK2_R02
        INITIAL SIZE 100.
  DATA: LSTR_38STR_PCHK TYPE TYP_DUPCHK2_R02.
*----- ###############
  LWK_38CHKDATE  = STR_INFILE_R02-BEGDA + 1.

*----- ####(########
  SELECT DISTINCT SCLAS      " ###########
                  SOBID      " #########ID
            INTO TABLE LTAB_38IT_PCHK
            FROM  HRP1001                                " ####
            WHERE OTYPE =    STR_INFILE_R02-OTYPE   AND  " ############
                  OBJID =    STR_INFILE_R02-OBJID   AND  " ########ID
                  PLVAR =    CNS_PLVAR              AND  " #########
                  RSIGN LIKE '%'                    AND
                  RELAT LIKE '%'                    AND
                  ISTAT =    CNS_ISTAT              AND  " #######
                  PRIOX LIKE '%'                    AND  "
                  BEGDA =<   LWK_38CHKDATE          AND  " ###
                  ENDDA >=   LWK_38CHKDATE          AND  " ###
                  VARYF LIKE '%'                    AND
                  SEQNR LIKE '%'                    AND
                  SCLAS =    CNS_OTYPE_S.       "###########

  CHECK: ( SY-SUBRC = 0 ).

*----- ####ID#SOBID##OBJID####
  LOOP AT LTAB_38IT_PCHK INTO LSTR_38STR_PCHK.
    LSTR_38STR_PCHK-OBJID2  = LSTR_38STR_PCHK-OBJID.
    MODIFY LTAB_38IT_PCHK FROM LSTR_38STR_PCHK.
  ENDLOOP.

*-----  ####(###############
  SELECT    OBJID                   " ######ID
            INTO (LWK_38OBJID)
            FROM  HRP1001           " ####
            FOR ALL ENTRIES IN LTAB_38IT_PCHK
            WHERE OTYPE =    CNS_OTYPE_S            AND  " ############
                  OBJID =    LTAB_38IT_PCHK-OBJID2  AND  " ########ID
                  PLVAR =    CNS_PLVAR              AND  " #########
                  RSIGN LIKE '%'                    AND  "
                  RELAT LIKE '%'                    AND
                  ISTAT =    CNS_ISTAT              AND  " #######
                  PRIOX LIKE '%'                    AND  "
                  BEGDA =<   LWK_38CHKDATE          AND  " ###
                  ENDDA >=   LWK_38CHKDATE          AND  " ###
                  VARYF LIKE '%'                    AND
                  SEQNR LIKE '%'                    AND
                  SCLAS =    CNS_OTYPE_P.       " ###########
    EXIT.
  ENDSELECT.
*
  CHECK: ( SY-SUBRC = 0 ).
*
* #####
  FLG_ERR  = CNS_X.
*/ ###### #### ## /*
  PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCLPD
                                     CNS_MSG608
                                     SPACE
                                     SPACE
                                     SPACE
                                     SPACE.
ENDFORM.                    " HRP1001_CHK4_RTN
*&---------------------------------------------------------------------*
*&      Form  HRP1001_READ5_RTN
*&---------------------------------------------------------------------*
*       ############(##)
*----------------------------------------------------------------------*
FORM HRP1001_CHK5_RTN.
* #### #####
  DATA:
    LWK_39OBJID   TYPE HRP1001-OBJID,    " ######ID
    LWK_39CHKDATE TYPE HRP1001-BEGDA.    " #####
*----- ######(########)
  LWK_39CHKDATE  = STR_INFILE_R02-BEGDA + 1.

* ####
  SELECT SINGLE  OBJID                   " ######ID
            INTO (LWK_39OBJID)
            FROM  HRP1001                " ####
            WHERE OTYPE =    STR_INFILE_R02-OTYPE  AND   " ############
                  OBJID =    STR_INFILE_R02-OBJID  AND   " ########ID
                  PLVAR =    CNS_PLVAR             AND   " #########
                  RSIGN LIKE '%'                   AND
                  RELAT LIKE '%'                   AND
                  ISTAT =    CNS_ISTAT             AND   " #######
                  PRIOX LIKE '%'                   AND
                  BEGDA =<   LWK_39CHKDATE         AND   " ###
                  ENDDA >=   LWK_39CHKDATE         AND   " ###
                  VARYF LIKE '%'                   AND
                  SEQNR LIKE '%'                   AND
                  SCLAS <>   CNS_OTYPE_S           AND   " #####
                  SCLAS <>   CNS_OTYPE_O           AND   " ######
                  SCLAS <>   CNS_OTYPE_K                 " #####
                  .
*
  CHECK: ( SY-SUBRC = 0 ).
*
* #####
  FLG_ERR  = CNS_X.
*/ ###### #### ## /*
  PERFORM INFILE_RESULT_RTN
                        USING   CNS_MSGCLPD
                                CNS_MSG608
                                SPACE
                                SPACE
                                SPACE
                                SPACE.
ENDFORM.                    " HRP1001_CHK5_RTN
*&---------------------------------------------------------------------*
*&      FORM  BDC_DYNPRO
*&---------------------------------------------------------------------*
*       Program##Dynpro####
*----------------------------------------------------------------------*
*      -->$_IN_PROGRAM  ######
*      -->$_IN_DYNPRO   #######
*----------------------------------------------------------------------*
FORM BDC_DYNPRO USING $_IN_PROGRAM
                      $_IN_DYNPRO.

* #####
  CLEAR  STR_BDCDATA.
* BDC#########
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
FORM BDC_FIELD USING $_IN_FNAM $_IN_FVAL.

* #####
  CLEAR  STR_BDCDATA.

  STR_BDCDATA-FNAM = $_IN_FNAM.             " ###
  STR_BDCDATA-FVAL = $_IN_FVAL.             " ###

  APPEND STR_BDCDATA TO TAB_BDCDATA.
ENDFORM.                    " BDC_FIELD
*&---------------------------------------------------------------------*
*&      Form  ERRMSG_EDIT
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->$_IN_MSGID    ##############
*      -->$_IN_MSGNO    #############
*      -->$_IN_MESV1    #############1
*      -->$_IN_MESV2    #############2
*      -->$_IN_MESV3    #############3
*      -->$_IN_MESV4    #############4
*      <--$_IN_V_MSG    #######
*----------------------------------------------------------------------*
FORM ERRMSG_EDIT USING     VALUE($_IN_MSGID)
                               VALUE($_IN_MSGNO)
                               VALUE($_IN_MSGV1)
                               VALUE($_IN_MSGV2)
                               VALUE($_IN_MSGV3)
                               VALUE($_IN_MSGV4)
                               $_IN_V_MSG.
*----- #######
  CLEAR $_IN_V_MSG.               " #######

*----- ########
  CALL FUNCTION 'MESSAGE_TEXT_BUILD'
    EXPORTING
      MSGID               = $_IN_MSGID   " ########
      MSGNR               = $_IN_MSGNO   " #######
      MSGV1               = $_IN_MSGV1   " #######1
      MSGV2               = $_IN_MSGV2   " #######2
      MSGV3               = $_IN_MSGV3   " #######3
      MSGV4               = $_IN_MSGV4   " #######4
    IMPORTING
      MESSAGE_TEXT_OUTPUT = $_IN_V_MSG.

ENDFORM.                    "ERRMSG_EDIT
*&---------------------------------------------------------------------*
*&      Form  BDC_INSERT
*&---------------------------------------------------------------------*
*       BDC#######
*----------------------------------------------------------------------*
FORM BDC_INSERT.

*----- BDC#######
  CALL FUNCTION 'BDC_INSERT'
    EXPORTING
      TCODE            = CNS_TRCODE                         " PP02
    TABLES
      DYNPROTAB        = TAB_BDCDATA                " BDCDATA
    EXCEPTIONS
      INTERNAL_ERROR   = 1
      NOT_OPEN         = 2
      QUEUE_ERROR      = 3
      TCODE_INVALID    = 4
      PRINTING_INVALID = 5
      POSTING_INVALID  = 6
      OTHERS           = 7.

  WK_SUBRC = SY-SUBRC.                              " ###
  IF WK_SUBRC <> 0.
*----- #######
    PERFORM ERRMSG_EDIT USING CNS_MSGCL   "########
                              CNS_MSG602  "602
                              SPACE
                              SPACE
                              SPACE
                              SPACE
                              STR_RESULT-VALUE.
*----- #####
    CNT_INS        = CNT_INS - 1.  "##### ######
    CNT_ERR        = CNT_ERR + 1.  "##### ######
  ENDIF.
*----- #########
  CLEAR   TAB_BDCDATA.
  REFRESH TAB_BDCDATA.

ENDFORM.               " BDC_INSERT
*&---------------------------------------------------------------------*
*&      Form  BDC_OPEN
*&---------------------------------------------------------------------*
*       BDC#######
*----------------------------------------------------------------------*
FORM BDC_OPEN.
*----- #############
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
    FLG_BDC_ERR = CNS_O.         " ######
  ENDIF.

ENDFORM.        " BDC_OPEN
*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER_DETAIL
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM WRITE_HEADER_DETAIL .
*  ########
  WRITE:/01 CNS_REP02,           " #######
            P_FLID.
  IF NOT ( P_R01 IS INITIAL ).   " ###
    WRITE:/01 CNS_REP03,
              CNS_REP06.
  ELSE.
    WRITE:/01 CNS_REP03,
              CNS_REP07.
  ENDIF.
  IF ( P_TEST IS INITIAL ).      " #####
    WRITE:/01 CNS_REP04,
              CNS_REP09.
  ELSE.
    WRITE:/01 CNS_REP04,
              CNS_REP08.
  ENDIF.

  IF P_SEL01 = CNS_X.
    WRITE:/01 CNS_REP24,
              CNS_REP25.
  ELSE.
    WRITE:/01 CNS_REP24,
              CNS_REP26.
  ENDIF.

  IF NOT ( FLG_CALL_TRN IS INITIAL ). " ####
    WRITE:/01 CNS_REP05,
              CNS_REP10.
  ELSE.
    WRITE:/01 CNS_REP05,
              CNS_REP23.
  ENDIF.
*----- 0#######
  CHECK: NOT ( CNT_NUM IS INITIAL ).
*-----  ############
  CHECK: NOT ( FLG_BDC_OUT IS INITIAL ).
*-----  ########
  WRITE:/   SY-ULINE.
  FORMAT INTENSIFIED ON
         COLOR COL_HEADING.     " #######

  IF NOT ( P_R01 IS INITIAL ).
    WRITE:/001 CNS_REP12,      " #####
           013 CNS_REP13,      " ####
           055 CNS_REP14,      " ###
           065 CNS_REP11,      " #####
           170 SPACE.
  ELSE.
    WRITE:/001 CNS_REP16,      " ###
           007 CNS_REP17,      " ######ID
           019 CNS_REP18,      " ########
           061 CNS_REP14,      " ###
           071 CNS_REP11,      " #####
           170 SPACE.
  ENDIF.
  WRITE:/ SY-ULINE.
ENDFORM.                    " WRITE_HEADER_DETAIL
*&---------------------------------------------------------------------*
*&      Form  BDC_CLOSE
*&---------------------------------------------------------------------*
*       BDC####
*----------------------------------------------------------------------*
FORM BDC_CLOSE .
*----- ############
  CALL FUNCTION 'BDC_CLOSE_GROUP'
    EXCEPTIONS
      NOT_OPEN    = 1
      QUEUE_ERROR = 2
      OTHERS      = 3.
  IF SY-SUBRC <> 0.
    FLG_BDC_ERR = CNS_C.
  ENDIF.
ENDFORM.                    " BDC_CLOSE
*&---------------------------------------------------------------------*
*&      Form  ERROR_RESULT
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM ERROR_RESULT .
*----- 0######
  IF ( WK_SUBRC = 1 ).
*    */ ########## /*
    PERFORM ERRMSG_EDIT USING  CNS_MSGCL
                               CNS_MSG605
                               SPACE
                               SPACE
                               SPACE
                               SPACE
                               WK_TEXT.
    SKIP 1.
    WRITE:/002 WK_TEXT,
           170 SPACE.
    EXIT.
  ENDIF.

*----- ################
  IF ( WK_SUBRC = 99 ).
*    */ ########## /*
    PERFORM ERRMSG_EDIT USING  CNS_MSGCL
                               CNS_MSG600
                               SPACE
                               SPACE
                               SPACE
                               SPACE
                               WK_TEXT.
    SKIP 1.
    WRITE:/002 WK_TEXT,
           170 SPACE.
    EXIT.
  ENDIF.

*----- BDC##########
  IF FLG_BDC_ERR = CNS_O.
*  */ ########## /*
    PERFORM ERRMSG_EDIT USING  CNS_MSGCL
                               CNS_MSG601
                               SPACE
                               SPACE
                               SPACE
                               SPACE
                               WK_TEXT.
    SKIP 1.
    WRITE:/002 WK_TEXT,  " BDC_OPEN###
           170 SPACE.
    EXIT.
*----- BDC##########
  ELSEIF FLG_BDC_ERR = CNS_C.
*  */ ########## /*
    PERFORM ERRMSG_EDIT USING  CNS_MSGCL
                               CNS_MSG603
                               SPACE
                               SPACE
                               SPACE
                               SPACE
                               WK_TEXT.
    SKIP 1.
    WRITE:/002 WK_TEXT,  " BDC_CLOSE###
           170 SPACE.
    EXIT.
  ENDIF.

ENDFORM.                    " ERROR_RESULT
*&---------------------------------------------------------------------*
*&      Form  PRIOX_CHECK
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM PRIOX_CHECK .
*----- #########
  DATA: LWK_TYPE TYPE C.    " ####

  LWK_TYPE = CHARLEN( STR_INFILE_R01-PRIOX ).
  IF LWK_TYPE = 1.
*----- #############
  ELSE.
    FLG_ERR  = CNS_X.
*    */ ###### #### ## /*
    PERFORM INFILE_RESULT_RTN  USING   CNS_MSGCL
                                       CNS_MSG609
                                       TEXT-002  " ####
                                       SPACE
                                       SPACE
                                       SPACE.

  ENDIF.

ENDFORM.                    " PRIOX_CHECK

***** START(#101) ADD: 2005/10/01 Y.ISHII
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
    EV_ERRFLG = CNS_X.
  ENDIF.

ENDFORM.                    " CHECK_LENGTH
*&---------------------------------------------------------------------*
*&      Form  SET_ENCODE
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM SET_ENCODE.

  DATA : LV_CDPAGE TYPE CPCODEPAGE.

* ######
  SELECT  SINGLE CPCODEPAGE
  FROM    ZHRBPJPT_CDPAGE INTO LV_CDPAGE
  WHERE ZZFLGCP = CNS_X.

  IF SY-SUBRC = 0.
    P_ICDPG = LV_CDPAGE.
  ELSE.
    MESSAGE I607(ZHRBPJP) WITH TEXT-E01.
  ENDIF.

ENDFORM.                    " SET_ENCODE
*&---------------------------------------------------------------------*
*&      Form  CHECK_ENCODE
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*  -->  IV_CODEPAGE       ######
*  -->  IV_PARAM          #####ID
*  -->  IV_TEXT           #########
*----------------------------------------------------------------------*
FORM CHECK_ENCODE USING VALUE(IV_CDPAGE) TYPE CPCODEPAGE
                        VALUE(IV_PARAM)  TYPE C
                        VALUE(IV_TEXT)   TYPE C.

  DATA : LV_CDPAGE TYPE CPCODEPAGE.

  SELECT  SINGLE CPCODEPAGE
  FROM    ZHRBPJPT_CDPAGE INTO LV_CDPAGE
  WHERE   CPCODEPAGE = IV_CDPAGE.

  IF SY-SUBRC <> 0.
    SET CURSOR FIELD IV_PARAM.
    MESSAGE E609(ZHRBPJP) WITH IV_TEXT.
  ENDIF.

ENDFORM.                    " CHECK_ENCODE
*&---------------------------------------------------------------------*
*&      Form  GET_CPTEXT
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
*      --> IV_CDPG   #  ######
*      <-- EV_CPTXT      ##########
*----------------------------------------------------------------------*
FORM GET_CPTEXT  USING    VALUE(IV_CDPAGE)   TYPE CPCODEPAGE
                 CHANGING EV_CPTXT           TYPE  C.

  DATA : LV_CPTXT TYPE CPCOMMENT.

  SELECT  SINGLE CPCOMMENT
  FROM    ZHRBPJPT_CDPAGE INTO LV_CPTXT
  WHERE   CPCODEPAGE = IV_CDPAGE.

  IF SY-SUBRC = 0.
    EV_CPTXT = LV_CPTXT.
  ENDIF.

ENDFORM.                    " GET_CPTEXT
***** E N D(#101) ADD: 2005/10/01 Y.ISHII
