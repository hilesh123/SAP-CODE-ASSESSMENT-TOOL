*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_10003
*&---------------------------------------------------------------------*
*& ##### :  ############
*& ###     : NORIKO EHIRA
*& ####   : 2004/01/23
*& ####   :
*& ####   :
*&---------------------------------------------------------------------*
*& ####&
*& ######(TAB##)#################
*& ########################
*&
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2004/01/23              N.EHIRA
*& #001  2004/08/03  VISK900098  M.ONO     ######
*& #101  2005/10/01  VISK900691  H.Tokuyama Unicode##
*&---------------------------------------------------------------------*
REPORT ZHRBPJP_PA_10003 NO STANDARD PAGE HEADING
       LINE-SIZE 170                   " ######
       LINE-COUNT 58.                  " #######
*&---------------------------------------------------------------------*
*  ########
*&---------------------------------------------------------------------*
INCLUDE ZHRBPJPIN_00001.               " ##INCLUDE
*---------------------------------------------*
*  ######
*---------------------------------------------*
*#######
TABLES SSCRFIELDS.
*---------------------------------------------*
*  ###############
*---------------------------------------------*
* BDCDATA######
DATA: STR_BDCDATA TYPE BDCDATA,
      TAB_BDCDATA TYPE STANDARD TABLE OF BDCDATA.

* BDCMSG######
DATA: STR_BDCMSG TYPE BDCMSGCOLL,
      TAB_BDCMSG TYPE STANDARD TABLE OF BDCMSGCOLL.

* #############(#########)
TYPES: BEGIN OF TYP_UPLOAD,
       DATA(1000) TYPE C,
       END OF TYP_UPLOAD.
DATA: STR_UPLOAD TYPE TYP_UPLOAD,
      TAB_UPLOAD TYPE STANDARD TABLE OF TYP_UPLOAD.

* #############
TYPES: BEGIN OF TYP_INFO,
       KUBUN(01)      TYPE C,          " ####
       PERNR(08)      TYPE C,          " #####
       SUBTY(04)      TYPE C,          " #####
       BEGDA(08)      TYPE C,          " #####
       BETRG(09)      TYPE C,          " ##
       WAERS(05)      TYPE C,          " #####
       ANZHL(07)      TYPE C,          " ##
       EITXT(08)      TYPE C,          " ##/####
       ZUORD(20)      TYPE C,          " ####
       PREAS(02)      TYPE C,          " ##########
       BEGDA_OLD(08)  TYPE C,          " ######
       END OF TYP_INFO.
DATA: STR_INFO TYPE TYP_INFO,
      TAB_INFO TYPE STANDARD TABLE OF TYP_INFO.

* #############
TYPES: BEGIN OF TYP_ERR,
       LINENO(05)     TYPE C,          " #####
       KUBUN(01)      TYPE C,          " #######
       PERNR(08)      TYPE C,          " #####
       SUBTY(04)      TYPE C,          " #####
       BEGDA(08)      TYPE C,          " #####
       BEGDA_OLD(08)  TYPE C,          " ######
       KEKKA(06)      TYPE C,          " ####
       MESSAGE(100)   TYPE C,          " #######
       END OF TYP_ERR.
DATA: STR_ERR TYPE TYP_ERR,
      TAB_ERR TYPE STANDARD TABLE OF TYP_ERR.
*---------------------------------------------*
*  #########
*---------------------------------------------*
DATA: WK_MSG(200)  TYPE C,             " #####
      WK_DATE      TYPE SY-DATUM,      " ##
      WK_TABIX     TYPE SY-TABIX.      " LOOP##
*---------------------------------------------*
*  ######
*---------------------------------------------*
DATA: CNT_INP      TYPE I,                    " #####
      CNT_ERR      TYPE I,                    " #####
      CNT_INS      TYPE I.                    " ######
*---------------------------------------------*
*  #####
*---------------------------------------------*
DATA: FLG_LIST     TYPE C VALUE SPACE, " ##########
      FLG_ERR      TYPE C VALUE SPACE, " ##########
      FLG_STOP     TYPE C VALUE SPACE, " #########
      FLG_OPEN     TYPE C VALUE SPACE. " #####OPEN###
*---------------------------------------------*
*  ########
*---------------------------------------------*
CONSTANTS:
*###
  CNS_ON(01)        TYPE C VALUE 'X',
*########
  CNS_P00(08)       TYPE C VALUE '####',

*****START(#001) DEL:2004/08/03 M.ONO
*  CNS_P01(14)       TYPE C VALUE '#######',
*  CNS_P02(16)       TYPE C VALUE '######PC',
*  CNS_P03(14)       TYPE C VALUE 'R/3####',
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD/2004/08/03 M.ONO
  CNS_P01(14)       TYPE C VALUE '#######',
  CNS_P02(16)       TYPE C VALUE '######PC',
  CNS_P03(14)       TYPE C VALUE 'R/3####',
*****END  (#001) ADD:2004/08/03 M.ONO

  CNS_P04(10)       TYPE C VALUE '#####',
  CNS_P05(12)       TYPE C VALUE '######',
  CNS_P06(14)       TYPE C VALUE '#######',
  CNS_P07(12)       TYPE C VALUE '######',
  CNS_P08(20)       TYPE C VALUE '##########',
  CNS_P09(10)       TYPE C VALUE '#####',
***** START(#101) ADD: 2005/10/01 H.Tokuyama
  CNS_P10(14)      TYPE C VALUE '#######',
***** END(#101) ADD: 2005/10/01 H.Tokuyama

* ##########
  CNS_PARA_0(01)    TYPE C VALUE '0',             " ####
  CNS_PARA_1(01)    TYPE C VALUE '1',             " ####
  CNS_P_SNAME(07)   TYPE C VALUE 'P_SNAME',       " ######
  CNS_P_MODE(06)    TYPE C VALUE 'P_MODE',        " #####
  CNS_ONLI(04)      TYPE C VALUE 'ONLI',          " #####:##
* #####
  CNS_MODE_N(01)    TYPE C VALUE 'N',             " ###
*FILE_OPEN_DIALOG#
  CNS_T01           TYPE STRING VALUE '########',  " ####
  CNS_PATH(03)      TYPE C VALUE 'C:\',           " ######
  CNS_TXT(30)       TYPE C VALUE '######## (*.TXT)|*.TXT',
  CNS_GR8(03)       TYPE C VALUE 'GR8',
  CNS_GR9(03)       TYPE C VALUE 'GR9',
*GUI_UPLOAD#
  CNS_TYPE(10)      TYPE C VALUE 'ASC',           " #######
*########
  CNS_PERIOD(01)    TYPE C VALUE '.',             " ####(###)
  CNS_MINUS(01)     TYPE C VALUE '-',             " ####
  CNS_ZERO(01)      TYPE C VALUE '0',             " ###
  CNS_NUMERIC(04)   TYPE C VALUE 'NUMC',          " NUMERIC CHECK#
  CNS_KUBUN(04)     TYPE C VALUE '1235',          " ##########
* BATCH INPUT #####
  CNS_BI_INSERT(01) TYPE C VALUE '1',             " ##
  CNS_BI_COPY(01)   TYPE C VALUE '2',             " #####
  CNS_BI_MODIFY(01) TYPE C VALUE '3',             " ##
  CNS_BI_DELETE(01) TYPE C VALUE '5',             " ##
* BATCH INPUT # OKCODE
  CNS_OK_INSERT(05) TYPE C VALUE '=INS',          " ##
  CNS_OK_COPY(05)   TYPE C VALUE '=COP',          " #####
  CNS_OK_MODIFY(05) TYPE C VALUE '=MOD',          " ##
  CNS_OK_DELETE(05) TYPE C VALUE '=DEL',                    " ##(1##)
  CNS_OK_SAVE(05)   TYPE C VALUE '=UPD',                    " ##(2##)
  CNS_OK_UPDL(05)   TYPE C VALUE '=UPDL',                   " ####(2##)
* CALL TRANSACTION #####
  CNS_CT_SYNC       TYPE C VALUE 'S',             " ####
* BATCH INPUT #
  CNS_TRC           TYPE TSTC-TCODE VALUE 'PA30',           " TC(PA30)
  CNS_IT(04)        TYPE C VALUE '0015',          " #########
  CNS_ETYPE(01)     TYPE C VALUE 'E',             " ########
* ###
  CNS_MOLGA(02)     TYPE C VALUE '22',            " ###
* #####
  CNS_H01(04)       TYPE C VALUE 'LINE',
  CNS_H02(08)       TYPE C VALUE '####',
  CNS_H03(10)       TYPE C VALUE '#####',
  CNS_H04(10)       TYPE C VALUE '#####',
  CNS_H05(10)       TYPE C VALUE '#####',
  CNS_H06(12)       TYPE C VALUE '######',
  CNS_H07(10)       TYPE C VALUE '#####',
* ####
  CNS_S01(04)       TYPE C VALUE '##',
  CNS_S02(10)       TYPE C VALUE '#####',
  CNS_S03(04)       TYPE C VALUE '##',
  CNS_S04(04)       TYPE C VALUE '##',
* #########
  CNS_SK(11)        TYPE C VALUE '- ',

***** START(#101) ADD: 2005/10/01 H.Tokuyama
 CNS_GC_X            TYPE C VALUE 'X'.
**** E N D(#101) ADD: 2005/10/01 H.Tokuyama

***** START(#101) ADD: 2005/10/01 H.Tokuyama
DATA: GV_CDPAGE         TYPE CPCODEPAGE,             " ######
      GV_ZZFLGUC        TYPE ZHRBPJPT_CDPAGE-ZZFLGUC," UC##
      GV_ZZFLGSV        TYPE ZHRBPJPT_CDPAGE-ZZFLGSV," #######
      GV_ICPCOMMENT     TYPE ZHRBPJPT_CDPAGE-CPCOMMENT.        " ######
CONSTANTS:GC_X          TYPE C VALUE 'X',            " ###ON
          GC_FLG_Y(1)   TYPE C VALUE 'Y'.           " Yes

***** E N D(#101) ADD: 2005/10/01 H.Tokuyama




*&---------------------------------------------------------------------*
* ##### ###
*&---------------------------------------------------------------------*
*            ############
SELECTION-SCREEN BEGIN OF BLOCK B_PARA WITH FRAME TITLE WK_P00.

*****START(#001) DEL:2004/08/03 M.ONO
** #########PC OR SERVER#
**            ##############
*SELECTION-SCREEN BEGIN OF LINE.
*SELECTION-SCREEN COMMENT (29) WK_P01.
*SELECTION-SCREEN POSITION 33.
*PARAMETER P_PC   RADIOBUTTON GROUP RA1 DEFAULT 'X'.
*SELECTION-SCREEN COMMENT 36(14) WK_P02 FOR FIELD P_PC.
*SELECTION-SCREEN POSITION 57.
*PARAMETER P_SERV RADIOBUTTON GROUP RA1.
*SELECTION-SCREEN COMMENT 60(11) WK_P03 FOR FIELD P_SERV.
*SELECTION-SCREEN END   OF LINE.
**            ##############
*****END  (#001) DEL:004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
* #########PC OR SERVER#
*            ##############
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (29) WK_P01.
SELECTION-SCREEN POSITION 33.
PARAMETER P_PC   RADIOBUTTON GROUP RA1 DEFAULT 'X'.
SELECTION-SCREEN COMMENT 36(14) WK_P02 FOR FIELD P_PC.
SELECTION-SCREEN POSITION 57.
PARAMETER P_SERV RADIOBUTTON GROUP RA1.
SELECTION-SCREEN COMMENT 60(11) WK_P03 FOR FIELD P_SERV.
SELECTION-SCREEN END   OF LINE.
*            ##############
*****END  (#001) ADD:2004/08/03 M.ONO

* #######
PARAMETERS: P_FILE TYPE RLGRAP-FILENAME OBLIGATORY.

***** START(#101) ADD: 2005/10/01 H.Tokuyama
* #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (14) WK_P10.
SELECTION-SCREEN POSITION 33.

PARAMETERS: P_ICDPG TYPE CPCODEPAGE OBLIGATORY
                    MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(40) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
SELECTION-SCREEN END OF LINE.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

* #####
*            ##############
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(10) WK_P04.
SELECTION-SCREEN POSITION 33.
PARAMETER P_TEST AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END   OF LINE.
*            ##############
SELECTION-SCREEN END OF BLOCK B_PARA.
*            ############

*            ##############
SELECTION-SCREEN BEGIN OF BLOCK B_PARA1 WITH FRAME TITLE WK_P05.
SELECTION-SCREEN BEGIN OF LINE.
* #######
PARAMETERS: P_SES RADIOBUTTON GROUP RA2 DEFAULT 'X' USER-COMMAND UC1.
SELECTION-SCREEN COMMENT 4(20) WK_P06 FOR FIELD P_SES.
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(12) WK_P07.
SELECTION-SCREEN POSITION 23.
* #######
PARAMETERS: P_SNAME TYPE APQI-GROUPID MODIF ID 001.
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
* ##########
PARAMETERS: P_CALL RADIOBUTTON GROUP RA2.
SELECTION-SCREEN COMMENT 4(20)  WK_P08 FOR FIELD P_CALL.
SELECTION-SCREEN END OF LINE.
*
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 10(10) WK_P09.
SELECTION-SCREEN POSITION 23.
* #####
PARAMETERS: P_MODE TYPE BDC_STRUC-BDCMODE VALUE CHECK MODIF ID 002.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF BLOCK B_PARA1.
*            ##############
************************************************************************
* #######
************************************************************************
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
*----- ##############
  PERFORM SET_PARAMETER.
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_FILE.
*----- ############
  PERFORM GET_FILENAME.

AT SELECTION-SCREEN OUTPUT.
*----- ########
  PERFORM INPUT_SCREEN_CONTROL.

AT SELECTION-SCREEN.
  IF SSCRFIELDS-UCOMM = CNS_ONLI.
*----- #############
    PERFORM CHECK_PARAMETERS.
  ENDIF.

***** START(#101) ADD: 2005/10/01 H.Tokuyama
* ###########
  DATA : GV_CDPAGE TYPE CPCODEPAGE.

  SELECT SINGLE CPCODEPAGE ZZFLGUC ZZFLGSV
  FROM ZHRBPJPT_CDPAGE INTO (GV_CDPAGE,GV_ZZFLGUC,GV_ZZFLGSV)
  WHERE CPCODEPAGE = P_ICDPG.
  IF SY-SUBRC <> 0.
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E609(ZHRBPJP) WITH WK_P10.
  ENDIF.
  IF P_SERV = GC_X AND GV_ZZFLGSV <> GC_X. "########ON
    SET CURSOR FIELD 'P_ICDPG'.
    MESSAGE E633(ZHRBPJP).
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama


*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.
*----- ##############
  PERFORM UP_LOAD.

  LOOP AT TAB_INFO INTO STR_INFO.
*----- ########
    PERFORM INIT_LOOP.
*----- ############
    PERFORM DATA_CHECK.

    IF  P_TEST  IS INITIAL        " ######
    AND FLG_ERR IS INITIAL.       " ##########OFF###
      IF  P_SES    =  CNS_ON       " ###############
      AND FLG_OPEN IS INITIAL.     " #####OPEN##########
*----- BDC######
        PERFORM INC_BDC_OPEN.
      ENDIF.
*----- #############
      PERFORM BATCH_INPUT.
    ENDIF.

  ENDLOOP.

  IF FLG_OPEN = CNS_ON.           " #####OPEN#########
*----- BDC######
    PERFORM INC_BDC_CLOSE.
  ENDIF.
*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.
  CHECK FLG_STOP IS INITIAL.         " #####OFF###
*----- ########
  PERFORM WRITE_RESULT.
*&---------------------------------------------------------------------*
*  TOP-OF-PAGE
*----------------------------------------------------------------------*
TOP-OF-PAGE.
*----- #########
  PERFORM GD_WRITE_HEADER.
  SKIP.
  IF FLG_LIST = CNS_ON.              " ##########ON###
*----- #######
    PERFORM WRITE_HEADER.
  ENDIF.
************************************************************************
* ######
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  SET_PARAMETER
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
FORM SET_PARAMETER .



*#####################
  WK_P00 = CNS_P00.

*****START(#001) DEL:2004/08/03 M.ONO
*  WK_P01 = CNS_P01.
*  WK_P02 = CNS_P02.
*  WK_P03 = CNS_P03.
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
  WK_P01 = CNS_P01.
  WK_P02 = CNS_P02.
  WK_P03 = CNS_P03.
*****END  (#001) ADD:2004/08/03 M.ONO

  WK_P04 = CNS_P04.
  WK_P05 = CNS_P05.
  WK_P06 = CNS_P06.
  WK_P07 = CNS_P07.
  WK_P08 = CNS_P08.
  WK_P09 = CNS_P09.
  wk_p10 = cns_p10.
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


ENDFORM.                    " SET_PARAMETER
*&---------------------------------------------------------------------*
*&  ##Form  GET_FILENAME
*&---------------------------------------------------------------------*
*       ############(F4###)
*----------------------------------------------------------------------*
FORM GET_FILENAME.

* #########
  DATA: LWK_FILE TYPE FILETABLE,    " FILE SELECTOR##########
        LWK_FILTER TYPE STRING,     " Text Files (*.TXT)|*.TXT
        LWK_RC TYPE SY-SUBRC.       " #######

* #######
  LWK_FILTER = CNS_TXT.
* #####ID#C:\####
  SET PARAMETER ID CNS_GR8 FIELD CNS_PATH.
  SET PARAMETER ID CNS_GR9 FIELD CNS_PATH.
*###'CL_GUI_FRONTEND_SERVICES' ####'FILE_OPEN_DIALOG'
  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = CNS_T01       " #########
      FILE_FILTER             = LWK_FILTER    " ######
    CHANGING
      FILE_TABLE              = LWK_FILE      " ###########
      RC                      = LWK_RC        " #######
    EXCEPTIONS
      FILE_OPEN_DIALOG_FAILED = 1
      CNTL_ERROR              = 2
      ERROR_NO_GUI            = 3
      NOT_SUPPORTED_BY_GUI    = 4
      OTHERS                  = 5.
  IF SY-SUBRC <> 0.                              " #######
  ELSE.                                          " #######
    READ TABLE LWK_FILE INDEX 1 INTO P_FILE.     " #######
  ENDIF.
* #####ID#########
  SET PARAMETER ID CNS_GR8 FIELD SPACE.
  SET PARAMETER ID CNS_GR9 FIELD SPACE.

ENDFORM.                                         "GET_FILENAME
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       #############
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
*&      Form  INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM INPUT_SCREEN_CONTROL.

  IF P_SES = CNS_ON.               " ############
*----- ######
    PERFORM CHANGE_INPUT_STAT
            USING '001'                  " ######
                  CNS_PARA_1.            " ###
    PERFORM CHANGE_INPUT_STAT
            USING '002'                  " #####
                  CNS_PARA_0.            " ####
    IF P_SNAME IS INITIAL.               " #############
      P_SNAME = SY-REPID+8(8).             " ###########
    ENDIF.
  ELSE.                            " ################
*----- ######
    PERFORM CHANGE_INPUT_STAT
            USING '001'                  " ######
                  CNS_PARA_0.            " ####
    PERFORM CHANGE_INPUT_STAT
            USING '002'                  " #####
                  CNS_PARA_1.            " ###
    IF P_MODE IS INITIAL.                " ############
      P_MODE = CNS_MODE_N.                 " ##########
    ENDIF.
  ENDIF.

*###########*
  IF P_ICDPG IS NOT INITIAL.
    SELECT SINGLE CPCOMMENT FROM  ZHRBPJPT_CDPAGE
                  INTO (GV_ICPCOMMENT)
                  WHERE CPCODEPAGE = P_ICDPG.
    P_ICPTXT = GV_ICPCOMMENT.
  ENDIF.



ENDFORM.                    " INPUT_SCREEN_CONTROL
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->$_IN_MODID   MODIFY ID
*      -->$_IN_STATUS  SCREEN-INPUT#####
*----------------------------------------------------------------------*
FORM CHANGE_INPUT_STAT USING VALUE($_IN_MODID)  TYPE C
                             VALUE($_IN_STATUS) TYPE C.

  FIELD-SYMBOLS: <FS_FIELD_VALUE> TYPE ANY.

  LOOP AT SCREEN.
    CHECK SCREEN-GROUP1 = $_IN_MODID.
    SCREEN-INPUT = $_IN_STATUS.
    IF $_IN_STATUS = CNS_PARA_0.          "#######
      ASSIGN (SCREEN-NAME) TO <FS_FIELD_VALUE>.
      CHECK <FS_FIELD_VALUE> IS ASSIGNED.
      CLEAR <FS_FIELD_VALUE>.               "#####
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.

ENDFORM.                    "CHANGE_INPUT_STAT
*&---------------------------------------------------------------------*
*&      Form  UP_LOAD
*&--------------------------------------------------------------------*
*       ##############
*---------------------------------------------------------------------*
FORM UP_LOAD.

*****START(#001) DEL:2004/08/03 M.ONO
**  IF P_PC = CNS_ON.                       "PC##########
**----- PC########
*    PERFORM UP_LOAD_PC.
**  ELSE.                                   "R/3#########
***----- ###########
**    PERFORM UP_LOAD_SERV.
**  ENDIF.
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
  IF P_PC = CNS_ON.                       "PC##########
*----- PC########
    PERFORM UP_LOAD_PC.
  ELSE.                                   "R/3#########
*----- ###########
    PERFORM UP_LOAD_SERV.
  ENDIF.
*****END  (#001) ADD:2004/08/03

* #########
  DESCRIBE TABLE TAB_INFO LINES CNT_INP.

* #######0####
  IF CNT_INP = 0.
    FLG_STOP = CNS_ON.                    "#######
    CLEAR: WK_MSG.
    MESSAGE E605(ZHRBPJP) INTO WK_MSG.
    WRITE: 001 WK_MSG.
    STOP.
  ENDIF.

ENDFORM.                                         "UP_LOAD
*&---------------------------------------------------------------------*
*&      Form  UP_LOAD_PC
*&--------------------------------------------------------------------*
*       PC########
*---------------------------------------------------------------------*
FORM UP_LOAD_PC.


* #########
  DATA: LWK_FILE TYPE STRING.
***** START(#101) ADD: 2005/10/01 H.Tokuyama
  DATA: LV_ENCODING  TYPE ABAP_ENCODING .
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama
  LWK_FILE = P_FILE.
***** START(#101) ADD: 2005/10/01 H.Tokuyama
  LV_ENCODING  = P_ICDPG.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LWK_FILE       " #####
      FILETYPE                = CNS_TYPE       " #######
      HAS_FIELD_SEPARATOR     = CNS_ON         " SEPARATOR##
***** START(#101) ADD: 2005/10/01 H.Tokuyama
      CODEPAGE                = LV_ENCODING    " IN :######
*      CHECK_BOM              = 'X'            " IN :BOM
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

     TABLES
      DATA_TAB                = TAB_INFO       " ######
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

  IF SY-SUBRC <> 0.                           " #######
    FLG_STOP = CNS_ON.                         " #######
    CLEAR: WK_MSG.
    MESSAGE E600(ZHRBPJP) INTO WK_MSG.
    WRITE /001 WK_MSG.
    "##################
    STOP.                                      " ####
  ENDIF.

ENDFORM.                                         "UP_LOAD_PC
*&--------------------------------------------------------------------*
*&      Form  UP_LOAD_SERV
*&--------------------------------------------------------------------*
*       ###########
*---------------------------------------------------------------------*
FORM UP_LOAD_SERV.

*****START(#001) DEL:2004/08/03 M.ONO
*FORM UP_LOAD_SERV.
*
** ########
*  OPEN DATASET P_FILE IN LEGACY TEXT MODE FOR INPUT. " ########
*  IF SY-SUBRC <> 0.                      " #####OPEN######
*    FLG_STOP = CNS_ON.
*    CLEAR: WK_MSG.
*    MESSAGE E600(ZHRBPJP) INTO WK_MSG.
*    WRITE /001 WK_MSG.
*    "##################
*    STOP.                                     " ####
*  ENDIF.
** ##########
*  DO.
*    READ DATASET P_FILE INTO STR_UPLOAD.                    " 1###
*    IF SY-SUBRC = 0.                         " #######
*      APPEND STR_UPLOAD TO TAB_UPLOAD.       " #########
*    ELSE.                                    " #########
*      IF SY-SUBRC = 4.                       " #### AT END
*        CLOSE DATASET P_FILE.                " ##########
*        EXIT.
*      ELSE.                                  " AT END#####
*        FLG_STOP = CNS_ON.                   " #######
*        CLEAR: WK_MSG.
*        MESSAGE E600(ZHRBPJP) INTO WK_MSG.
*        WRITE /001 WK_MSG.
*        "##################
*        STOP.                                " ####
*      ENDIF.
*    ENDIF.
*  ENDDO.
*
**----- ###########
*  PERFORM EDIT_TAB_INFO.
*
*ENDFORM.                                      "UP_LOAD_SERV
*****END  (#001) DEL:2004/08/03 M.ONO

***** START(#101) ADD: 2005/10/01 H.Tokuyama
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
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama

*****START(#001) ADD:2004/08/03 M.ONO
* ########
* Unicode####
*  IF P_UC IS NOT INITIAL.
*    OPEN DATASET IV_IFILE IN TEXT MODE FOR INPUT ENCODING UTF-8.
*Non-Unicode####
* ELSE.
*      OPEN DATASET IV_IFILE IN TEXT MODE FOR INPUT ENCODING NON-UNICODE.
*       ENDIF.
* OPEN DATASET P_FILE IN LEGACY TEXT MODE FOR INPUT. " ########
* ##########
    DO.
      READ DATASET P_FILE INTO STR_UPLOAD.                  " 1###
      IF SY-SUBRC = 0.                         " #######
        APPEND STR_UPLOAD TO TAB_UPLOAD.       " #########
      ELSE.                                    " #########
        IF SY-SUBRC = 4.                       " #### AT END
          CLOSE DATASET P_FILE.                " ##########
          EXIT.
        ELSE.                                  " AT END#####
          FLG_STOP = CNS_ON.                   " #######
          CLEAR: WK_MSG.
          MESSAGE E600(ZHRBPJP) INTO WK_MSG.
          WRITE /001 WK_MSG.
          "##################
          STOP.                                " ####
        ENDIF.
      ENDIF.
    ENDDO.

***** START(#101) ADD: 2005/10/01 H.Tokuyama
  ENDCATCH.
  IF SY-SUBRC <> 0.
    FLG_STOP = GC_FLG_Y.                 "#######
    " #####OPEN######
    CLEAR: WK_MSG.
    MESSAGE E634(ZHRBPJP) INTO WK_MSG.
    WRITE /001 WK_MSG.
    "#######################
    STOP.                                     " ####
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 H.Tokuyama


*----- ###########
  PERFORM EDIT_TAB_INFO.

ENDFORM.                                      "UP_LOAD_SERV
*****END  (#001) ADD:2004/08/03 M.ONO
*&---------------------------------------------------------------------*
*&      Form  EDIT_TAB_INFO
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM EDIT_TAB_INFO.

*****START(#001) DEL:2004/08/03 M.ONO
*FORM EDIT_TAB_INFO.
*
** #########
*  TYPES: BEGIN OF LKT_SPRIT,
*         DATA(120) TYPE C,
*         END   OF LKT_SPRIT.
*  TYPES: LTT_SPRIT
*         TYPE STANDARD TABLE OF LKT_SPRIT
*         WITH NON-UNIQUE
*         DEFAULT KEY
*         INITIAL SIZE 8.
*  DATA:  LTAB_SPRIT TYPE LTT_SPRIT WITH HEADER LINE.
*
*  FIELD-SYMBOLS <FS>.
*
*  DATA: LWK_LEN LIKE SY-FDPOS.
*
*  LOOP AT TAB_UPLOAD INTO STR_UPLOAD.
*    CLEAR: STR_INFO.
*    SPLIT STR_UPLOAD-DATA AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
*          INTO TABLE LTAB_SPRIT.
*    LOOP AT LTAB_SPRIT.
*      ASSIGN COMPONENT SY-TABIX OF STRUCTURE TAB_INFO TO <FS>.
*      LWK_LEN = STRLEN( LTAB_SPRIT-DATA ).
*      IF LWK_LEN <> 0.
*        MOVE LTAB_SPRIT-DATA(LWK_LEN) TO <FS>.
*      ENDIF.
*    ENDLOOP.
*    APPEND STR_INFO TO TAB_INFO.
*    CLEAR: STR_INFO.
*  ENDLOOP.
*
*ENDFORM.                               "EDIT_TAB_INFO
*****END  (#001) DEL:2004/08/03 M.ONO

*****START(#001) ADD:2004/08/03 M.ONO
* #########
  TYPES: BEGIN OF LKT_SPRIT,
         DATA(120) TYPE C,
         END   OF LKT_SPRIT.
  DATA : LTAB_SPRIT TYPE STANDARD TABLE OF LKT_SPRIT
                             INITIAL SIZE 8,
         LSTR_SPRIT TYPE LKT_SPRIT.

  FIELD-SYMBOLS <FS>.

  DATA: LWK_LEN TYPE SY-FDPOS.

  LOOP AT TAB_UPLOAD INTO STR_UPLOAD.
    CLEAR: STR_INFO.
    SPLIT STR_UPLOAD-DATA AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
          INTO TABLE LTAB_SPRIT.

    LOOP AT LTAB_SPRIT INTO LSTR_SPRIT.
      ASSIGN COMPONENT SY-TABIX OF STRUCTURE STR_INFO TO <FS>.
      LWK_LEN = STRLEN( LSTR_SPRIT-DATA ).
      IF LWK_LEN <> 0.
        MOVE LSTR_SPRIT-DATA(LWK_LEN) TO <FS>.
      ENDIF.
    ENDLOOP.
    APPEND STR_INFO TO TAB_INFO.
    CLEAR: STR_INFO.
  ENDLOOP.

ENDFORM.                               "EDIT_TAB_INFO
*****END  (#001) ADD:2004/08/03 M.ONO
*&---------------------------------------------------------------------*
*&      Form  INC_BDC_OPEN
*&---------------------------------------------------------------------*
*       BDC######
*----------------------------------------------------------------------*
FORM INC_BDC_OPEN.

  CALL FUNCTION 'BDC_OPEN_GROUP'
    EXPORTING
      CLIENT              = SY-MANDT     " ######
      GROUP               = P_SNAME      " ######
      KEEP                = CNS_ON       " ###########
      USER                = SY-UNAME     " ###ID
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
    FLG_STOP = CNS_ON.                  " #######
    CLEAR: WK_MSG.
    MESSAGE E601(ZHRBPJP) INTO WK_MSG.
    WRITE /001 WK_MSG.                     " BDC_OPEN###
    STOP.
  ELSE.
    FLG_OPEN = CNS_ON.                  " #####OPEN#####
  ENDIF.

ENDFORM.                    " INC_BDC_OPEN
*&---------------------------------------------------------------------*
*&      Form  INIT_LOOP
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM INIT_LOOP.
******* START(#101) ADD: 2005/10/01 H.Tokuyama
*  DATA: LV_CDPAGE TYPE CPCODEPAGE.
******* E N D(#101) ADD: 2005/10/01 H.Tokuyama
  CLEAR: FLG_ERR,        " ######
         STR_ERR.        " ########

* ###########
  WK_TABIX = SY-TABIX.


ENDFORM.                    " INIT_LOOP
*&---------------------------------------------------------------------*
*&      Form  DATA_CHECK
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
FORM DATA_CHECK.

*----- #1########
  PERFORM FIRST_SCREEN_CHECK.

  CHECK FLG_ERR IS INITIAL.


*----- #1#############

  PERFORM TAB_INFO_CHECK.



ENDFORM.                    " DATA_CHECK
*&--------------------------------------------------------------------*
*&      FORM  FIRST_SCREEN_CHECK
*&--------------------------------------------------------------------*
*       #1########
*---------------------------------------------------------------------*
FORM FIRST_SCREEN_CHECK.

*----- ########
  PERFORM MODIFICATION_TYPE_CHECK.

*----- #########
  CHECK FLG_ERR IS INITIAL.
  PERFORM PERNR_CHECK.

*----- #########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN <> CNS_BI_DELETE.     " #######
    PERFORM NEW_BEGDA_CHECK.
  ENDIF.

*----- ##########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN = CNS_BI_INSERT.      " #######
    PERFORM NO_OLD_DATE_CHECK.
  ELSE.                                   " #######
    PERFORM OLD_DATE_CHECK.
  ENDIF.

* ######
  CLEAR: WK_DATE.
  IF STR_INFO-KUBUN = CNS_BI_DELETE.     " #######
    WK_DATE = STR_INFO-BEGDA_OLD.         " ######
  ELSE.                                  " #########
    WK_DATE = STR_INFO-BEGDA.             " #####
  ENDIF.

*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_SUBTY.

*----- ######
  CHECK FLG_ERR IS INITIAL.
  PERFORM ZAISEKI_CHECK.

*----- ##########
  CHECK FLG_ERR IS INITIAL.
  IF STR_INFO-KUBUN <> CNS_BI_INSERT.   " #########
    PERFORM RECORD_CHECK.
  ENDIF.

ENDFORM.                             " FIRST_SCREEN_CHECK
*&--------------------------------------------------------------------*
*&      Form  MODIFICATION_TYPE_CHECK
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
FORM MODIFICATION_TYPE_CHECK.

*----- ##########
  PERFORM CHECK_INIT
          USING STR_INFO-KUBUN
                TEXT-004.                       " ####
*----- ##########
  CHECK FLG_ERR IS INITIAL.
  IF CNS_KUBUN NA STR_INFO-KUBUN. " #####'1','2','3','5'#####
    MESSAGE E601(ZHRBPJP_PA) WITH TEXT-004         " ####
                                  STR_INFO-KUBUN   " ######
                             INTO STR_ERR-MESSAGE. " #######
    " #### STR_INFO-KUBUN ########
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    " MODIFICATION_TYPE_CHECK
*&--------------------------------------------------------------------*
*&      Form  CHECK_INIT
*&--------------------------------------------------------------------*
*       ##############
*---------------------------------------------------------------------*
*  --> $_IN_ITEM   ########
*  --> $_IN_MSG    #############
*---------------------------------------------------------------------*
FORM CHECK_INIT USING VALUE($_IN_ITEM) TYPE ANY
                      VALUE($_IN_MSG)  TYPE C.

  IF $_IN_ITEM IS INITIAL.                   " ##
    MESSAGE E609(ZHRBPJP_PA) WITH $_IN_MSG
                             INTO STR_ERR-MESSAGE.
    "&############
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    " CHECK_INIT
*&---------------------------------------------------------------------*
*&      Form  EDIT_ERR
*&---------------------------------------------------------------------*
*       ##########
*---------------------------------------------------------------------*
FORM EDIT_ERR.

  FLG_ERR = CNS_ON.                          " ##########
  STR_ERR-LINENO    = WK_TABIX.              " #####
  STR_ERR-KUBUN     = STR_INFO-KUBUN.        " #######
  STR_ERR-PERNR     = STR_INFO-PERNR.        " #####
  STR_ERR-SUBTY     = STR_INFO-SUBTY.        " #####
  STR_ERR-BEGDA     = STR_INFO-BEGDA.        " #####
  STR_ERR-BEGDA_OLD = STR_INFO-BEGDA_OLD.    " ######

  APPEND STR_ERR TO TAB_ERR.

ENDFORM.                                   "EDIT_ERR
*&--------------------------------------------------------------------*
*&      Form  PERNR_CHECK
*&--------------------------------------------------------------------*
*       #########
*---------------------------------------------------------------------*
FORM PERNR_CHECK.

* #########
  DATA: LSTR_PA0003 TYPE PA0003.               " #########

*----- ###########
  PERFORM CHECK_INIT
          USING STR_INFO-PERNR
                TEXT-005.                             " #####
*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_NUMERIC_ONLY
          USING STR_INFO-PERNR
                TEXT-005.                             " #####
*----- ###########
  CHECK FLG_ERR IS INITIAL.
* ###########
  SELECT SINGLE * FROM PA0003
         INTO LSTR_PA0003
        WHERE PERNR = STR_INFO-PERNR.

  IF SY-SUBRC <> 0.                             " #########
    CLEAR: STR_ERR-MESSAGE.
    MESSAGE E606(ZHRBPJP) WITH TEXT-005               " #####
                          INTO STR_ERR-MESSAGE.
    " ############
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    " PERNR_CHECK
*&--------------------------------------------------------------------*
*&      FORM  CHECK_NUMERIC_ONLY
*&--------------------------------------------------------------------*
*       ########
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM            ###
*       ->  $_IN_MSG             #####
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC_ONLY USING VALUE($_IN_ITEM) TYPE ANY
                              VALUE($_IN_MSG)  TYPE C.

* #########
  DATA: LFLG_ERR TYPE C .

*----- ######
  PERFORM CHECK_NUMERIC
          USING $_IN_ITEM                    " ##
          CHANGING LFLG_ERR.                 " ######

*----- ####
  IF LFLG_ERR = CNS_ON
  OR SY-SUBRC <> 0.                               " ######
    MESSAGE E607(ZHRBPJP_PA) WITH $_IN_MSG
                             INTO STR_ERR-MESSAGE.   " #######
    " ##################
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    " CHECK_NUMERIC_ONLY
*&--------------------------------------------------------------------*
*&      Form  CHECK_NUMERIC
*&--------------------------------------------------------------------*
*       ###########
*---------------------------------------------------------------------*
*  --> $_IN_ITEM   ########
* <--  $_OT_ERR    ###
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC USING VALUE($_IN_ITEM) TYPE ANY
                CHANGING VALUE($_OT_ERR)  TYPE C.

* #########
  DATA: LWK_TYPE LIKE DD01V-DATATYPE.

  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      STRING_IN = $_IN_ITEM
    IMPORTING
      HTYPE     = LWK_TYPE.
  IF  LWK_TYPE <> CNS_NUMERIC.       " 'NUMC'#####
    $_OT_ERR = CNS_ON.
  ENDIF.

ENDFORM.                    " CHECK_NUMERIC
*&--------------------------------------------------------------------*
*&      Form  NEW_BEGDA_CHECK
*&--------------------------------------------------------------------*
*       #########
*---------------------------------------------------------------------*
FORM NEW_BEGDA_CHECK.

*----- ###########
  PERFORM CHECK_INIT
          USING STR_INFO-BEGDA
                TEXT-002.                " #####

*----- ###########
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_VALID_DATE
          USING STR_INFO-BEGDA
                TEXT-002.                " #####

ENDFORM.                    " NEW_BEGDA_CHECK
*&--------------------------------------------------------------------*
*&      FORM  CHECK_VALID_DATE
*&--------------------------------------------------------------------*
*       #########
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM            ####
*       ->  $_IN_TEXT            ###
*---------------------------------------------------------------------*
FORM CHECK_VALID_DATE USING VALUE($_IN_ITEM) TYPE ANY
                            VALUE($_IN_TEXT) TYPE C.

* #########
  DATA: LWK_DATUM TYPE D.                    " ########

* #######
  LWK_DATUM = $_IN_ITEM.
* ####
  IF LWK_DATUM = 0.
    MESSAGE E609(ZHRBPJP) WITH $_IN_TEXT
                          INTO STR_ERR-MESSAGE. " #######
    " #############
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                                " CHECK_VALID_DATE
*&--------------------------------------------------------------------*
*&      Form  NO_OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*       ##########(#######)
*---------------------------------------------------------------------*
FORM NO_OLD_DATE_CHECK .

  IF NOT ( STR_INFO-BEGDA_OLD IS INITIAL ). " ###########
    MESSAGE E612(ZHRBPJP_PA) WITH TEXT-011     " ##
                                  TEXT-003     " ######
                             INTO STR_ERR-MESSAGE.
    " ##################
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    " NO_OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*&      Form  OLD_DATE_CHECK
*&--------------------------------------------------------------------*
*      ##########(#########)
*---------------------------------------------------------------------*
FORM OLD_DATE_CHECK.

* #########
  DATA: LWK_TEXT(10) TYPE C.                  " ########

* ############
  IF STR_INFO-BEGDA_OLD IS INITIAL.     " #############
*   ######
    CASE STR_INFO-KUBUN.
      WHEN 2.
        LWK_TEXT = TEXT-012.                 " #####
      WHEN 3.
        LWK_TEXT = TEXT-013.                 " ##
      WHEN 5.
        LWK_TEXT = TEXT-014.                 " ##
    ENDCASE.
*   #######
    MESSAGE E613(ZHRBPJP_PA) WITH LWK_TEXT         " ####
                                  TEXT-003         " ######
                             INTO STR_ERR-MESSAGE. " #######
    " #####################
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

*----- ############
  CHECK FLG_ERR IS INITIAL.
  PERFORM CHECK_VALID_DATE
          USING STR_INFO-BEGDA_OLD
                TEXT-003.               " ######

ENDFORM.                    " OLD_DATE_CHECK
*&---------------------------------------------------------------------*
*&      Form  CHECK_SUBTY
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
FORM CHECK_SUBTY .

* #########
  DATA: LWK_T512Z TYPE T512Z.

*----- ###########
  PERFORM CHECK_INIT
          USING STR_INFO-SUBTY
                TEXT-006.

  CHECK FLG_ERR IS INITIAL.

* #############
  SELECT * FROM T512Z INTO LWK_T512Z
           UP TO 1 ROWS
           WHERE INFTY = CNS_IT
           AND   MOLGA = CNS_MOLGA
           AND   LGART = STR_INFO-SUBTY
           AND   ENDDA >= WK_DATE
           AND   BEGDA <= WK_DATE.
  ENDSELECT.

  IF SY-SUBRC <> 0.               " #########
    MESSAGE E606(ZHRBPJP) WITH TEXT-015
                          INTO STR_ERR-MESSAGE.
    "##############
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    " CHECK_SUBTY
*&--------------------------------------------------------------------*
*&      FORM  ZAISEKI_CHECK
*&--------------------------------------------------------------------*
*       ######
*---------------------------------------------------------------------*
FORM ZAISEKI_CHECK.

* #########
  DATA: LSTR_P0000 TYPE P0000,              "###
        LTAB_P0000 TYPE TABLE OF P0000.     "#######

* #############
  RP-READ-INFOTYPE STR_INFO-PERNR 0000 LTAB_P0000 WK_DATE WK_DATE.

  LOOP AT LTAB_P0000 INTO LSTR_P0000. "#########
    EXIT.
  ENDLOOP.

* ##############
  IF SY-SUBRC <> 0.                          " ######:###
    MESSAGE E610(ZHRBPJP_PA) WITH WK_DATE
                             INTO STR_ERR-MESSAGE.
    " ????/??/??(###)###########
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                             " ZAISEKI_CHECK
*&--------------------------------------------------------------------*
*&      Form  RECORD_CHECK
*&--------------------------------------------------------------------*
*       ############
*---------------------------------------------------------------------*
FORM RECORD_CHECK .

* #########
  DATA: LSTR_PA0015 TYPE PA0015.               " ##########

* ################
  SELECT * FROM PA0015 INTO LSTR_PA0015
           UP TO 1 ROWS
           WHERE PERNR = STR_INFO-PERNR
             AND SUBTY = STR_INFO-SUBTY
             AND BEGDA = STR_INFO-BEGDA_OLD.
  ENDSELECT.

  IF SY-SUBRC <> 0.                  " #########
    MESSAGE E614(ZHRBPJP_PA) INTO STR_ERR-MESSAGE. " #######
    " #############################
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    " RECORD_CHECK
*&--------------------------------------------------------------------*
*&      Form  TAB_INFO_CHECK
*&--------------------------------------------------------------------*
*       #1#############
*---------------------------------------------------------------------*
FORM TAB_INFO_CHECK.

*----- ###########
  PERFORM CHECK_NUMERIC_SYMBOL
          USING STR_INFO-ANZHL                "##
                TEXT-008.

  CHECK FLG_ERR IS INITIAL.
*----- ###########
  PERFORM CHECK_NUMERIC_SYMBOL
          USING STR_INFO-BETRG                "##
                TEXT-007.

ENDFORM.                             " TAB_INFO_CHECK
*&--------------------------------------------------------------------*
*&      FORM  CHECK_NUMERIC_SYMBOL
*&--------------------------------------------------------------------*
*       ###########
*---------------------------------------------------------------------*
*       ->  $_IN_ITEM               ##
*       ->  $_IN_MSG                ###
*---------------------------------------------------------------------*
FORM CHECK_NUMERIC_SYMBOL USING VALUE($_IN_ITEM) TYPE ANY
                                VALUE($_IN_MSG)  TYPE C.
* #########
  DATA: LFLG_ERR TYPE C.

  CHECK NOT $_IN_ITEM IS INITIAL.
* '.'###'0'###
  REPLACE CNS_PERIOD WITH CNS_ZERO INTO $_IN_ITEM.

  IF $_IN_ITEM+0(1) = CNS_MINUS.          " 1###'-'###
* '-'###'0'###
    REPLACE CNS_MINUS WITH CNS_ZERO INTO $_IN_ITEM.
  ENDIF.

*----- ###########
  PERFORM CHECK_NUMERIC
          USING $_IN_ITEM                    " ##
          CHANGING LFLG_ERR.                 " ######

  IF LFLG_ERR = CNS_ON.                      " ######
    MESSAGE E615(ZHRBPJP_PA) WITH $_IN_MSG        " ###
                             INTO STR_ERR-MESSAGE.
    " ## #########################
*----- ##########
    PERFORM EDIT_ERR.
  ENDIF.

ENDFORM.                    "CHECK_NUMERIC_SYMBOL
*&---------------------------------------------------------------------*
*&      Form  BATCH_INPUT
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM BATCH_INPUT.

*----- #############
  PERFORM EDIT_GAMEN.

  IF P_SES = CNS_ON.
*----- #########
    PERFORM INC_BDC_INSERT.
    CNT_INS = CNT_INS + 1.              " ############
  ELSE.
*----- #############
    PERFORM CALL_TRAN.
    IF NOT ( STR_ERR-MESSAGE IS INITIAL ).    " CALL_TRAN######
*----- ##########
      PERFORM EDIT_ERR.
    ELSE.                                     " CALL_TRAN#####
      CNT_INS = CNT_INS + 1.             " ############
    ENDIF.
  ENDIF.

ENDFORM.                    " BATCH_INPUT
*&---------------------------------------------------------------------*
*&      Form  EDIT_GAMEN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM EDIT_GAMEN.

* #########
  DATA: LWK_BEGDA(08)  TYPE C,                " ########
        LWK_OKCODE     TYPE BDCDATA-FVAL.     " OKCODE###

  REFRESH: TAB_BDCDATA.

* ##########
  CASE STR_INFO-KUBUN.
    WHEN CNS_BI_INSERT.                                     " #####'1'
      LWK_BEGDA  = STR_INFO-BEGDA.               " #####
      LWK_OKCODE = CNS_OK_INSERT.                " OKCODE
    WHEN CNS_BI_COPY.                          " ########'2'
      LWK_BEGDA = STR_INFO-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_COPY.
    WHEN CNS_BI_MODIFY.                                     " #####'3'
      LWK_BEGDA = STR_INFO-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_MODIFY.
    WHEN CNS_BI_DELETE.                                     " #####'5'
      LWK_BEGDA = STR_INFO-BEGDA_OLD.
      LWK_OKCODE = CNS_OK_DELETE.
    WHEN OTHERS.
  ENDCASE.

* ####
  PERFORM BDC_DYNPRO
          USING 'SAPMP50A' '1000'.            " ######
  PERFORM BDC_FIELD
          USING: 'RP50G-PERNR' STR_INFO-PERNR,  " #####
                 'RP50G-SUBTY' STR_INFO-SUBTY,  " #####
                 'RP50G-BEGDA' LWK_BEGDA,       " #####
                 'RP50G-CHOIC' CNS_IT,          " #########
                 'BDC_OKCODE'  LWK_OKCODE.      " OKCODE

* ####
  IF STR_INFO-KUBUN = CNS_BI_DELETE.         " #######
    PERFORM EDIT_KUBUN5.
  ELSE.                                      " #########
    PERFORM EDIT_BDC.
  ENDIF.

ENDFORM.                               " EDIT_GAMEN
*&---------------------------------------------------------------------*
*&      Form  BDC_DYNPRO
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*        --> $_IN_PROGRAM  #####ID
*        --> $_IN_DYNPRO   :####
*----------------------------------------------------------------------*
FORM BDC_DYNPRO USING VALUE($_IN_PROGRAM) TYPE BDCDATA-PROGRAM
                      VALUE($_IN_DYNPRO)  TYPE BDCDATA-DYNPRO.

  CLEAR: STR_BDCDATA.
  STR_BDCDATA-PROGRAM  = $_IN_PROGRAM.
  STR_BDCDATA-DYNPRO   = $_IN_DYNPRO.
  STR_BDCDATA-DYNBEGIN = CNS_ON.
  APPEND STR_BDCDATA TO TAB_BDCDATA.

ENDFORM.                                             "BDC_DYNPRO
*&---------------------------------------------------------------------*
*&      Form  BDC_FIELD
*&---------------------------------------------------------------------*
*       BDC#####
*----------------------------------------------------------------------*
*        --> $_IN_FNAM  ###
*        --> $_IN_FVAL  BDC###
*----------------------------------------------------------------------*
FORM BDC_FIELD USING VALUE($_IN_FNAM) TYPE BDCDATA-FNAM
                     VALUE($_IN_FVAL) TYPE ANY.

  CLEAR: STR_BDCDATA.
  STR_BDCDATA-FNAM = $_IN_FNAM.
  STR_BDCDATA-FVAL = $_IN_FVAL.

* #######################
  SHIFT STR_BDCDATA-FVAL LEFT DELETING LEADING SPACE.
  APPEND STR_BDCDATA TO TAB_BDCDATA.

ENDFORM.                                             "BDC_FIELD
*&---------------------------------------------------------------------*
*&      Form  INC_BDC_INSERT
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
FORM INC_BDC_INSERT.

  CALL FUNCTION 'BDC_INSERT'
    EXPORTING
      TCODE            = CNS_TRC           " #############
    TABLES
      DYNPROTAB        = TAB_BDCDATA       " BDC####
    EXCEPTIONS
      INTERNAL_ERROR   = 1
      NOT_OPEN         = 2
      QUEUE_ERROR      = 3
      TCODE_INVALID    = 4
      PRINTING_INVALID = 5
      POSTING_INVALID  = 6
      OTHERS           = 7.

  IF SY-SUBRC <> 0.                        " #######
    FLG_STOP = CNS_ON.                       " #######
    CLEAR: WK_MSG.
    MESSAGE E602(ZHRBPJP) INTO WK_MSG.
    WRITE /001 WK_MSG.                       " BDC_INSERT###
    STOP.
  ENDIF.

ENDFORM.                    " INC_BDC_INSERT
*&---------------------------------------------------------------------*
*&      Form  EDIT_KUBUN5
*&---------------------------------------------------------------------*
*       #############(#######)
*----------------------------------------------------------------------*
FORM EDIT_KUBUN5.

  PERFORM BDC_DYNPRO
          USING 'MP001500' '2000'.                 " ######

  PERFORM BDC_FIELD
          USING 'BDC_OKCODE'  CNS_OK_UPDL.      " OKCODE

ENDFORM.                                        " EDIT_KUBUN5
*&---------------------------------------------------------------------*
*&      Form  EDIT_BDC
*&---------------------------------------------------------------------*
*       #############(#########)
*----------------------------------------------------------------------*
FORM EDIT_BDC.

  PERFORM BDC_DYNPRO
          USING 'MP001500' '2000'.               " ######

  PERFORM BDC_FIELD
          USING 'P0015-BEGDA' STR_INFO-BEGDA.    " #####

  IF NOT STR_INFO-BETRG IS INITIAL.
    PERFORM BDC_FIELD
            USING 'Q0015-BETRG' STR_INFO-BETRG.  " ##
  ENDIF.

  IF NOT STR_INFO-WAERS IS INITIAL.
    PERFORM BDC_FIELD
            USING 'P0015-WAERS' STR_INFO-WAERS.  " #####
  ENDIF.

  IF NOT STR_INFO-ANZHL IS INITIAL.
    PERFORM BDC_FIELD
            USING 'P0015-ANZHL' STR_INFO-ANZHL.  " ##
  ENDIF.

  IF NOT STR_INFO-EITXT IS INITIAL.
    PERFORM BDC_FIELD
            USING 'Q0015-EITXT' STR_INFO-EITXT.  " ##/####
  ENDIF.

  IF NOT STR_INFO-ZUORD IS INITIAL.
    PERFORM BDC_FIELD
            USING 'P0015-ZUORD' STR_INFO-ZUORD.  " ####
  ENDIF.

  IF NOT STR_INFO-PREAS IS INITIAL.
    PERFORM BDC_FIELD
            USING 'P0015-PREAS' STR_INFO-PREAS.  " ##########
  ENDIF.

  PERFORM BDC_FIELD
          USING 'BDC_OKCODE'  CNS_OK_SAVE.       " OKCODE

ENDFORM.                               " EDIT_BDC
*&---------------------------------------------------------------------*
*&      Form  CALL_TRAN
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
FORM CALL_TRAN.

* #########
  DATA: LWK_CTU_PARAMS TYPE CTU_PARAMS.

  LWK_CTU_PARAMS-DEFSIZE = CNS_ON.       " ##Dynpro###
  LWK_CTU_PARAMS-DISMODE = P_MODE.       " #####
  LWK_CTU_PARAMS-UPDMODE = CNS_CT_SYNC.  " ##########

  CLEAR: STR_BDCMSG,
         TAB_BDCMSG[].

* #############
  CALL TRANSACTION   CNS_TRC
       USING         TAB_BDCDATA
       OPTIONS  FROM LWK_CTU_PARAMS
       MESSAGES INTO TAB_BDCMSG.

  IF SY-SUBRC <> 0.      " #######
    LOOP AT TAB_BDCMSG INTO STR_BDCMSG
                      WHERE MSGTYP = CNS_ETYPE.
      EXIT.
    ENDLOOP.

    IF SY-SUBRC <> 0.    " E##############
* #######
      LOOP AT TAB_BDCMSG INTO STR_BDCMSG.
        EXIT .                                "1##########
      ENDLOOP.
    ENDIF.

    MESSAGE ID     STR_BDCMSG-MSGID
            TYPE   STR_BDCMSG-MSGTYP
            NUMBER STR_BDCMSG-MSGNR
            WITH   STR_BDCMSG-MSGV1
                   STR_BDCMSG-MSGV2
                   STR_BDCMSG-MSGV3
                   STR_BDCMSG-MSGV4
            INTO   STR_ERR-MESSAGE.
  ENDIF.

ENDFORM.                               " CALL_TRAN
*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM WRITE_HEADER.

  FORMAT COLOR COL_HEADING.
  ULINE.
  WRITE: /001 CNS_H01,                      " ##
          008 CNS_H02,                      " ####
          019 CNS_H03,                      " #####
          032 CNS_H04,                      " #####
          045 CNS_H05,                      " #####
          059 CNS_H06,                      " ######
          087(85) CNS_H07.                  " #####
  ULINE.
  FORMAT COLOR OFF.

ENDFORM.                               "WRITE_HEADER
*&---------------------------------------------------------------------*
*&      Form  INC_BDC_CLOSE
*&---------------------------------------------------------------------*
*       BDC######
*----------------------------------------------------------------------*
FORM INC_BDC_CLOSE.

  CALL FUNCTION 'BDC_CLOSE_GROUP'
    EXCEPTIONS
      NOT_OPEN    = 1
      QUEUE_ERROR = 2
      OTHERS      = 3.

  IF SY-SUBRC <> 0.                " #######
    FLG_STOP = CNS_ON.                   "#######
    CLEAR: WK_MSG.
    MESSAGE E603(ZHRBPJP) INTO WK_MSG.
    WRITE /001 WK_MSG.                   "BDC_CLOSE###
    STOP.
  ENDIF.

ENDFORM.                    " INC_BDC_CLOSE
*&---------------------------------------------------------------------*
*&      Form  WRITE_ERR
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
FORM WRITE_ERR.

  FLG_LIST = CNS_ON.                       " ##########ON

  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.

  LOOP AT TAB_ERR INTO STR_ERR.
    WRITE /001(05) STR_ERR-LINENO
                   NO-SIGN
                   RIGHT-JUSTIFIED .         " #####

    CASE STR_ERR-KUBUN.
      WHEN CNS_BI_INSERT.
        WRITE: 008 CNS_S01.                 " ##
      WHEN CNS_BI_COPY.
        WRITE: 008 CNS_S02.                 " #####
      WHEN CNS_BI_MODIFY.
        WRITE: 008 CNS_S03.                 " ##
      WHEN CNS_BI_DELETE.
        WRITE: 008 CNS_S04.                 " ##
      WHEN OTHERS.
        WRITE: 008 STR_ERR-KUBUN.
    ENDCASE.

    WRITE: 019 STR_ERR-PERNR,               " #####
           032 STR_ERR-SUBTY,               " #####
           045 STR_ERR-BEGDA,               " #####
           059 STR_ERR-BEGDA_OLD,           " ######
           087 STR_ERR-MESSAGE.             " ########

  ENDLOOP.

  FORMAT COLOR OFF.
  CLEAR: FLG_LIST.

ENDFORM.                                         "WRITE_ERR
*&---------------------------------------------------------------------*
*&      Form  WRITE_RESULT
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
FORM WRITE_RESULT .

* #########
  DESCRIBE TABLE TAB_ERR LINES CNT_ERR.

*  ##############
  IF P_TEST = CNS_ON.                     " ########
    CNT_INS = CNT_INP - CNT_ERR.
  ENDIF.

  IF CNT_ERR <> 0.
*----- ##########
    PERFORM WRITE_ERR.
  ENDIF.
  NEW-PAGE.

*----- ########
  PERFORM GD_WRITE_RESULT
          USING CNT_INP     " #####
                CNT_ERR     " #####
                CNS_SK      " ######
                CNT_INS     " ######
                P_TEST.     " #####

ENDFORM.                    " WRITE_RESULT
