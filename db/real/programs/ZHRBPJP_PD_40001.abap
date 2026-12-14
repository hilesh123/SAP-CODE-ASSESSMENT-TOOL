*&---------------------------------------------------------------------*
*&  Report      ZHRBPJP_PD_40001
*&---------------------------------------------------------------------*
*&###############
*&#######ATSUSHI HANZAWA
*&#######2005/05/13
*&#######
*&#######
*&---------------------------------------------------------------------*
*&######&
*&##################/#########/##
*&#########
*&---------------------------------------------------------------------*
*&#####
*&##########################
*&###  2005/05/13                A.HANZAWA
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PD_40001 NO STANDARD PAGE HEADING
                         LINE-SIZE 170
                         LINE-COUNT 58.
*&---------------------------------*
*#######
*----------------------------------*
* ########
INCLUDE ZHRBPJPIN_00001.

*&---------------------------------*
* ### ###
*----------------------------------*
* ###################
TYPES: BEGIN OF TYP_BUFFER,
         CONTENT(4096) TYPE C,
       END   OF TYP_BUFFER,
       TT_BUFFER TYPE STANDARD TABLE OF TYP_BUFFER.

* ##########(#####)######
TYPES: BEGIN OF TYP_RECORD,
         SEQNR(8)       TYPE N,               " ########
         OTYPE          TYPE HRP1000-OTYPE,   " #########
         STEXT          TYPE HRP1000-STEXT,   " ########
         TEMP_BEG(8)    TYPE C,               " ####
         TEMP_END(8)    TYPE C,               " ####
         TEMP_SID(8)    TYPE C,               " ####ID
         PRIOX(2)       TYPE C,               " ####
         LEVEL(2)       TYPE N,               " ##
         OBJID          TYPE HRP1000-OBJID,   " ######ID
         BEGDA          TYPE HRP1000-BEGDA,   " ####
         ENDDA          TYPE HRP1000-ENDDA,   " ####
         SCALE_ID       TYPE T77SK-SCALE_ID,  " ####ID
         UPR_SEQNR(8)   TYPE N,               " ##########
         SCLAS          TYPE HRP1001-SCLAS,
         SOBID          TYPE HRP1000-OBJID,
       END OF TYP_RECORD,
       TT_RECORD TYPE STANDARD TABLE OF TYP_RECORD.

* #######
TYPES: BEGIN OF TYP_RECDATA,
         SEQNR(8)       TYPE N,               " ########
         OTYPE          TYPE HRP1000-OTYPE,   " #########
         OBJID          TYPE HRP1000-OBJID,   " ######ID
         STEXT          TYPE HRP1000-STEXT,   " ########
         BEGDA          TYPE HRP1000-BEGDA,   " ####
         ENDDA          TYPE HRP1000-ENDDA,   " ####
       END OF TYP_RECDATA,
       TT_RECDATA TYPE STANDARD TABLE OF TYP_RECDATA.

* #########
TYPES: BEGIN OF TYP_TEMP_DATA,
         QUALIID(8)     TYPE N,
         SEQNR(8)       TYPE N,
         PRIOX(2)       TYPE N,
         FLG_CHANGE(1)  TYPE C,
       END   OF TYP_TEMP_DATA,
       TT_TEMP_DATA TYPE STANDARD TABLE OF TYP_TEMP_DATA.

* ############
TYPES: BEGIN OF TYP_SPLIT,
         DATA(100)      TYPE C,
       END   OF TYP_SPLIT,
       TT_SPLIT TYPE STANDARD TABLE OF TYP_SPLIT.

* ###
TYPES: BEGIN OF TYP_LIST,
         SEQNR(8)       TYPE N,               " ########
         LEVEL(2)       TYPE N,               " ##
         OTYPE          TYPE HRP1000-OTYPE,   " #########
         OBJID          TYPE HRP1000-OBJID,   " ######ID
         STEXT          TYPE HRP1000-STEXT,   " ##
         PRIOX          TYPE HRP1001-PRIOX,   " ####
         MESSAGE(100)   TYPE C,               " #####
       END OF TYP_LIST,
       TT_LIST TYPE STANDARD TABLE OF TYP_LIST.

TYPES: TT_1001 TYPE STANDARD TABLE OF P1001.

* #############
TYPES: TYP_CDPAGE TYPE ZHRBPJPT_CDPAGE,
       TT_CDPAGE TYPE STANDARD TABLE OF TYP_CDPAGE.

*&---------------------------------*
* ###### ###
*----------------------------------*
* ###################
DATA: GT_BUFFER      TYPE TT_BUFFER,
      GT_E_BUFFER TYPE TT_BUFFER,
* ##########(#####)######
      GT_RECORD      TYPE TT_RECORD,
* #######
      GT_LIST        TYPE TT_LIST,
      GT_ERR_LIST    TYPE TT_RECORD,
* ###########
      GT_RECDATA     TYPE TT_RECDATA,
* #############
      GT_CDPAGE      TYPE TT_CDPAGE.

*&---------------------------------*
* ## ###
*----------------------------------*
DATA: GV_RECNO(4) TYPE N,
      GV_MESSAGE(100) TYPE C,
      GV_DL_MESSAGE(100) TYPE C.

*&---------------------------------*
* ### ###
*----------------------------------*
DATA: GV_FLG_H      TYPE C,     " ###########
      GV_FLG_STOP   TYPE C.     " #######

*&---------------------------------*
* ###### ###
*----------------------------------*
* ###
DATA: GV_CNT_INP    TYPE I,     " #####
      GV_CNT_ERR    TYPE I,     " #####
      GV_CNT_SKP    TYPE I,     " ######
      GV_CNT_INS    TYPE I.     " ######

*&---------------------------------*
*#####
*----------------------------------*
CONSTANTS:
*----- #########
  GC_ZERO              TYPE C       VALUE '0',
  GC_CNS_X             TYPE C       VALUE 'X',
  GC_FILETYPE(10)      TYPE C       VALUE 'ASC',
  GC_PLVAR             TYPE PLVAR   VALUE '01',
  GC_OTYPE_QK          TYPE OTYPE   VALUE 'QK',
  GC_OTYPE_Q           TYPE OTYPE   VALUE 'Q',
  GC_CHAR(4)           TYPE C       VALUE 'CHAR',
  GC_INIT_PRIOX(2)     TYPE C       VALUE '01',
  GC_1001(4)           TYPE C       VALUE '1001',
  GC_SUBTY(5)          TYPE C       VALUE 'SUBTY',
  GC_BEGDA(5)          TYPE C       VALUE 'BEGDA',
  GC_ENDDA(5)          TYPE C       VALUE 'ENDDA',
  GC_EQ(2)             TYPE C       VALUE 'EQ',
  GC_LE(2)             TYPE C       VALUE 'LE',
  GC_GE(2)             TYPE C       VALUE 'GE',
  GC_B030(4)           TYPE C       VALUE 'B030',
  GC_DIV               TYPE C       VALUE '6',
  GC_FIELD_ICP(8)      TYPE C       VALUE 'P_ICDPG',
  GC_FIELD_OCP(8)      TYPE C       VALUE 'P_OCDPG'.

*&---------------------------------*
* ##### ###
*----------------------------------*
*  ####
SELECTION-SCREEN BEGIN OF BLOCK A WITH FRAME TITLE TEXT-S01.

*##########PC OR R/3#####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(20)  TEXT-S02.            " ########

*#######PC
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS P_PC RADIOBUTTON GROUP RA_U DEFAULT 'X' USER-COMMAND UC_I.
SELECTION-SCREEN COMMENT (16) FOR FIELD P_PC.        " ######PC

*#R/3####
SELECTION-SCREEN POSITION 58.
PARAMETERS P_SERV RADIOBUTTON GROUP RA_U.
SELECTION-SCREEN COMMENT (11) FOR FIELD P_SERV. " R/3####
SELECTION-SCREEN END   OF LINE.

*########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (20) FOR FIELD P_IFILE.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_IFILE TYPE RLGRAP-FILENAME LOWER CASE OBLIGATORY.
SELECTION-SCREEN END   OF LINE.

* ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (20) FOR FIELD P_ICDPG.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_ICDPG TYPE CPCODEPAGE OBLIGATORY MODIF ID CDP
                     MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(50) P_ICPTXT FOR FIELD P_ICDPG MODIF ID CDP.
SELECTION-SCREEN END   OF LINE.

SELECTION-SCREEN END OF BLOCK A.

* #######
SELECTION-SCREEN BEGIN OF BLOCK BL_INS WITH FRAME TITLE TEXT-S03.

* ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT  (12) TEXT-S04.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS P_INNR RADIOBUTTON GROUP GR2 DEFAULT 'X'.
SELECTION-SCREEN COMMENT  (8) FOR FIELD P_INNR.    " ####
SELECTION-SCREEN POSITION 58.
PARAMETERS P_EXTNR RADIOBUTTON GROUP GR2.
SELECTION-SCREEN COMMENT  (8) FOR FIELD P_EXTNR.   " ####
SELECTION-SCREEN END   OF LINE.


* ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (12) FOR FIELD P_PRIOX.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_PRIOX AS CHECKBOX DEFAULT GC_CNS_X.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK BL_INS.

* ###########
SELECTION-SCREEN BEGIN OF BLOCK BL_ERR WITH FRAME TITLE TEXT-S07.
* #########
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (18) FOR FIELD P_EFILE.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_EFILE AS CHECKBOX DEFAULT GC_CNS_X USER-COMMAND UC2.
SELECTION-SCREEN END OF LINE.

*##########PC OR R/3#####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(20)  TEXT-S08.           " ########

*#######PC
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS P_EPC RADIOBUTTON GROUP RA_E DEFAULT 'X' USER-COMMAND UC_O.
SELECTION-SCREEN COMMENT (16) FOR FIELD P_EPC.
" ######PC

*#R/3####
SELECTION-SCREEN POSITION 58.
PARAMETERS P_ESERV RADIOBUTTON GROUP RA_E.
SELECTION-SCREEN COMMENT (11) FOR FIELD P_ESERV. " R/3####
SELECTION-SCREEN END   OF LINE.

* #######
PARAMETERS: P_EFNAME TYPE RLGRAP-FILENAME LOWER CASE.

* ######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (20) FOR FIELD P_OCDPG.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_OCDPG TYPE CPCODEPAGE MODIF ID CDP
                     MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(50) P_OCPTXT FOR FIELD P_OCDPG MODIF ID CDP.
SELECTION-SCREEN END   OF LINE.

SELECTION-SCREEN END OF BLOCK BL_ERR.

* ######
SELECTION-SCREEN BEGIN OF BLOCK BL_OP WITH FRAME TITLE TEXT-S05.

* #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (10) FOR FIELD P_TEST.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_TEST AS CHECKBOX DEFAULT GC_CNS_X.
SELECTION-SCREEN END OF LINE.

* #######
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (14) FOR FIELD P_LIST.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_LIST AS CHECKBOX.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN END OF BLOCK BL_OP.
*&---------------------------------------------------------------------*
*&  ####
*----------------------------------------------------------------------*
INITIALIZATION.
* #####
  PERFORM INIT "USING    GC_CNS_X
               CHANGING GT_CDPAGE
                        P_ICDPG.
  P_OCDPG = P_ICDPG.

*&---------------------------------------------------------------------*
*&  ######
*----------------------------------------------------------------------*
* ##########F4###
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_IFILE.
  PERFORM GET_FILENAME USING    TEXT-001
                                TEXT-E01
                       CHANGING P_IFILE.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_EFNAME.
  PERFORM GET_FILENAME USING    TEXT-002
                                TEXT-E19
                       CHANGING P_EFNAME.

AT SELECTION-SCREEN OUTPUT.
* ####
  PERFORM CONTROL_INPUT_FIELD.

* ##########
  PERFORM GET_CODEPAGE_TEXT USING    GT_CDPAGE
                                     P_ICDPG
                            CHANGING P_ICPTXT.
  PERFORM GET_CODEPAGE_TEXT USING    GT_CDPAGE
                                     P_OCDPG
                            CHANGING P_OCPTXT.

AT SELECTION-SCREEN.
* #############
  IF  P_EFILE IS NOT INITIAL
  AND P_EFNAME IS INITIAL
  AND P_TEST IS INITIAL
  AND NOT ( P_EPC IS INITIAL
  AND       P_ESERV IS INITIAL ).
    MESSAGE E610(ZHRBPJP) WITH TEXT-E19.
    " ################
  ENDIF.

* #############
  PERFORM CHECK_PARAMETERS USING    GT_CDPAGE
                                    P_ICDPG
                                    P_SERV
                                    GC_FIELD_ICP
                           CHANGING P_ICDPG.
  PERFORM CHECK_PARAMETERS USING GT_CDPAGE
                                    P_OCDPG
                                    P_ESERV
                                    GC_FIELD_OCP
                           CHANGING P_OCDPG.

*&---------------------------------------------------------------------*
*&  #####
*----------------------------------------------------------------------*
START-OF-SELECTION.

*-----###########
  IF P_PC = GC_CNS_X.
    PERFORM UPLOAD_LOCAL_FILE USING    P_IFILE
                              CHANGING GT_BUFFER
                                       GV_MESSAGE.
  ELSE.
    PERFORM UPLOAD_SERVER_FILE USING    GT_CDPAGE
                                        P_IFILE
                               CHANGING GT_BUFFER
                                        GV_MESSAGE.
  ENDIF.

  CHECK GV_MESSAGE IS INITIAL.

* ########(TAB###)
  PERFORM EDIT_IFILE CHANGING GT_BUFFER
                              GT_RECORD
                              GT_RECDATA
                              GV_RECNO
                              GV_MESSAGE.

  CHECK GV_MESSAGE IS INITIAL.

* #######0#######
  DESCRIBE TABLE GT_RECORD LINES GV_CNT_INP.
  IF GV_CNT_INP = 0.
    MESSAGE E605(ZHRBPJP) INTO GV_MESSAGE.
    " ######0###
  ENDIF.

  CHECK GV_MESSAGE IS INITIAL.

* ########
  PERFORM QUALI_CATALOG_CREATE USING    GT_RECORD
                               CHANGING GT_RECDATA
                                        GT_LIST
                                        GT_ERR_LIST
                                        GV_CNT_ERR
                                        GV_CNT_INS
                                        GV_CNT_SKP.

* ########
  IF  P_EFILE IS NOT INITIAL
  AND P_TEST IS INITIAL
  AND GT_ERR_LIST IS NOT INITIAL.
    PERFORM EDIT_ERROR_DATA USING    GT_ERR_LIST
                            CHANGING GT_E_BUFFER.
*-- #############
*-- ####PC
    IF P_EPC = GC_CNS_X.
      PERFORM DOWNLOAD_LOCAL_FILE USING    GT_E_BUFFER
                                  CHANGING GV_DL_MESSAGE.
*-- ####
    ELSE.
      PERFORM DOWNLOAD_SERVER_FILE USING    GT_E_BUFFER
                                            GT_CDPAGE
                                   CHANGING GV_DL_MESSAGE.
    ENDIF.
  ENDIF.

*&--------------------------------------------------------------------*
*####
*---------------------------------------------------------------------*
END-OF-SELECTION.

  GV_FLG_H = GC_CNS_X.
  IF NOT GV_MESSAGE IS INITIAL.
    GV_FLG_STOP = GC_CNS_X.
    WRITE: /03(4)   GV_RECNO,    " ######
            18(100) GV_MESSAGE.  " #####
    EXIT.
  ENDIF.

  CLEAR: GV_FLG_H.
* ######
  PERFORM WRITE_DATA USING GT_LIST.

  GV_FLG_H = GC_CNS_X.

  IF GV_DL_MESSAGE IS NOT INITIAL.
    NEW-PAGE.
    CLEAR GV_RECNO.
    GV_FLG_STOP = GC_CNS_X.
    FORMAT COLOR OFF INTENSIFIED ON.
    WRITE: /03(4)   GV_RECNO,       " ######
            18(100) GV_DL_MESSAGE.  " #####
  ENDIF.

  NEW-PAGE.
  FORMAT COLOR OFF INTENSIFIED ON.

* ########
  PERFORM GD_WRITE_RESULT USING GV_CNT_INP      "######
                                GV_CNT_ERR      "#####
                                GV_CNT_SKP      "######(##)
                                GV_CNT_INS      "######
                                P_TEST.         "#######

*&--------------------------------------------------------------------*
*  TOP-OF-PAGE
*---------------------------------------------------------------------*
TOP-OF-PAGE.

* #####
  PERFORM GD_WRITE_HEADER.

  SKIP.

* #####
  IF GV_FLG_H IS INITIAL.
    ULINE.
    FORMAT COLOR COL_HEADING INTENSIFIED ON.
    PERFORM WRITE_HEADER.
  ENDIF.

* ##########
  CHECK GV_FLG_STOP IS NOT INITIAL.
  ULINE.
  FORMAT COLOR COL_HEADING INTENSIFIED ON.
  WRITE: /03(12) TEXT-H08,  " ######
          18(10) TEXT-H04,  " #####
          170    SPACE.
  ULINE.
  CLEAR GV_FLG_STOP.
************************************************************************
*  ######
************************************************************************
*&---------------------------------------------------------------------*
*&      Form  GET_FILENAME
*&---------------------------------------------------------------------*
*       ##########F4###
*----------------------------------------------------------------------*
*      -->  IC_TEXT    #############
*      <--  EV_IFILE   #####(#######)
*----------------------------------------------------------------------*
FORM GET_FILENAME USING    VALUE(IC_TEXT)  TYPE C
                           VALUE(IC_ETEXT) TYPE C
                  CHANGING VALUE(EV_IFILE) TYPE RLGRAP-FILENAME.

* #########
  DATA: LV_TITLE        TYPE STRING,     "#########
        LV_FILENAME     TYPE STRING,     "#######
        LT_FILE_TAB     TYPE FILETABLE,  "#######(####)
        LV_FILE_NAME(1024)   TYPE C,     "#######
        LV_LEN               TYPE I,     "#######
        LV_RC           TYPE SY-SUBRC.   "#######

  MOVE IC_TEXT TO  LV_TITLE.
  MOVE EV_IFILE TO  LV_FILENAME.
  CLEAR LV_RC.
  REFRESH LT_FILE_TAB.
  CALL METHOD CL_GUI_FRONTEND_SERVICES=>FILE_OPEN_DIALOG
    EXPORTING
      WINDOW_TITLE            = LV_TITLE
      DEFAULT_FILENAME        = LV_FILENAME
    CHANGING
      FILE_TABLE              = LT_FILE_TAB
      RC                      = LV_RC
    EXCEPTIONS
      FILE_OPEN_DIALOG_FAILED = 1
      CNTL_ERROR              = 2
      ERROR_NO_GUI            = 3
      NOT_SUPPORTED_BY_GUI    = 4
      OTHERS                  = 5.

* ##############
  CLEAR: LV_FILE_NAME,
         LV_LEN.
  READ TABLE LT_FILE_TAB INTO LV_FILE_NAME INDEX 1.
  IF SY-SUBRC = 0.
    LV_LEN = STRLEN( LV_FILE_NAME ).
    IF LV_LEN > 128.
      MESSAGE S632(ZHRBPJP) WITH IC_ETEXT.                  "TEXT-E01.
      "[##][##]###########
    ELSE.
      EV_IFILE = LV_FILE_NAME.
    ENDIF.
  ENDIF.

ENDFORM.                    " GET_FILENAME
*&---------------------------------------------------------------------*
*&      Form  upload_local_file
*&---------------------------------------------------------------------*
*       #####################
*----------------------------------------------------------------------*
*  -->  IV_IFILE     #######
*  <--  ET_BUFFER    ################
*  <--  EV_MESSAGE   ########
*----------------------------------------------------------------------*
FORM UPLOAD_LOCAL_FILE USING    VALUE(IV_IFILE) TYPE RLGRAP-FILENAME
                       CHANGING ET_BUFFER       TYPE TT_BUFFER
                                EV_MESSAGE      TYPE C.

* #####
  DATA: LV_FILENAME TYPE STRING,
        LV_ENCODING TYPE ABAP_ENCODING.

  MOVE: IV_IFILE TO LV_FILENAME,
        P_ICDPG TO LV_ENCODING.

  CALL FUNCTION 'GUI_UPLOAD'
    EXPORTING
      FILENAME                = LV_FILENAME
      FILETYPE                = GC_FILETYPE  "ASC
*      HAS_FIELD_SEPARATOR     = GC_CNS_X
      CODEPAGE                = LV_ENCODING
*      CHECK_BOM               =
    TABLES
      DATA_TAB                = ET_BUFFER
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
    MESSAGE E600(ZHRBPJP) INTO EV_MESSAGE.
    " ##################
  ENDIF.
ENDFORM.                    " upload_local_file
*&---------------------------------------------------------------------*
*&      Form  upload_server_file
*&---------------------------------------------------------------------*
*       ###################
*----------------------------------------------------------------------*
*  -->  IV_IFILE     #######
*  <--  ET_BUFFER    ################
*  <--  EV_MESSAGE   ########
*----------------------------------------------------------------------*
FORM UPLOAD_SERVER_FILE USING    VALUE(IT_CDPAGE) TYPE TT_CDPAGE
                                 VALUE(IV_IFILE)  TYPE RLGRAP-FILENAME
                        CHANGING ET_BUFFER        TYPE TT_BUFFER
                                 EV_MESSAGE       TYPE C.

* ######################
  DATA: LS_BUFFER TYPE TYP_BUFFER,
        LS_CDPAGE TYPE TYP_CDPAGE.

  READ TABLE IT_CDPAGE WITH KEY CPCODEPAGE = P_ICDPG
                       INTO LS_CDPAGE
                       BINARY SEARCH.

  CATCH SYSTEM-EXCEPTIONS CONVT_CODEPAGE      = 1
                          CONVT_CODEPAGE_INIT = 2
                          OTHERS              = 3.

* ##########
*  OPEN DATASET IV_IFILE IN LEGACY TEXT MODE FOR INPUT.
    IF LS_CDPAGE-ZZFLGUC = GC_CNS_X. "##########ON
      OPEN DATASET IV_IFILE IN TEXT MODE ENCODING UTF-8 FOR INPUT.
    ELSE.
      OPEN DATASET IV_IFILE IN LEGACY TEXT MODE CODE PAGE P_ICDPG
                   FOR INPUT.
    ENDIF.
    IF SY-SUBRC <> 0.           "#####OPEN######'.
      MESSAGE E604(ZHRBPJP) INTO EV_MESSAGE.
      "#####OPEN########'.
      EXIT.
    ENDIF.

* #######
    DO.
      READ DATASET IV_IFILE INTO LS_BUFFER.                 " 1###
      IF SY-SUBRC = 0.                      " #######
        APPEND LS_BUFFER TO ET_BUFFER.      " #########
      ELSE.                                 " #########
        IF SY-SUBRC = 4.                    " #### AT END
          CLOSE DATASET IV_IFILE.
          EXIT.
        ELSE.                              " AT END#####
          MESSAGE E600(ZHRBPJP) INTO EV_MESSAGE.
          " ##################
        ENDIF.
      ENDIF.
    ENDDO.
  ENDCATCH.

  IF SY-SUBRC <> 0.
    MESSAGE E634(ZHRBPJP) INTO EV_MESSAGE.
    " #######################
    EXIT.
  ENDIF.

ENDFORM.                    " upload_server_file
*&---------------------------------------------------------------------*
*&      Form  EDIT_IFILE
*&---------------------------------------------------------------------*
*       ########(TAB###)
*----------------------------------------------------------------------*
*      <->XT_BUFFER    #######
*      <--ET_RECORD    #######
*      <--ET_RECDATA   ###########
*      <--EV_RECNO     ######
*      <--EV_MESSAGE   ########
*----------------------------------------------------------------------*
FORM EDIT_IFILE  CHANGING XT_BUFFER  TYPE TT_BUFFER
                          ET_RECORD  TYPE TT_RECORD
                          ET_RECDATA TYPE TT_RECDATA
                          EV_RECNO   TYPE N
                          EV_MESSAGE TYPE C.

  DATA:
    LT_SPLIT           TYPE TT_SPLIT,
    LS_BUFFER          TYPE TYP_BUFFER,
    LT_TEMP_DATA       TYPE TT_TEMP_DATA,   " ############
    LS_UPR_TEMP        TYPE TYP_TEMP_DATA,
    LV_FLG_ERR         TYPE C,              " ######
    LV_FLG_NEW         TYPE C,
    LV_SEQNR(8)        TYPE N,              " ##
    LS_OTYPE           TYPE TYP_SPLIT,
    LS_OBJID           TYPE TYP_SPLIT,
    LS_PRIOX           TYPE TYP_SPLIT,
    LV_LINE            TYPE I,              " ###########
    LV_DIV             TYPE I.

  CLEAR: EV_MESSAGE.

  LV_DIV = GC_DIV.

  LOOP AT XT_BUFFER INTO LS_BUFFER.
    REFRESH LT_SPLIT.
    CLEAR: LS_OTYPE,
           LS_OBJID.
    EV_RECNO = EV_RECNO + 1.
    SPLIT LS_BUFFER AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
          INTO TABLE LT_SPLIT.

*-- #############
    READ TABLE LT_SPLIT INTO LS_OTYPE INDEX 1.
*-- ########ID##
    READ TABLE LT_SPLIT INTO LS_OBJID INDEX 2.
*-- ######
    READ TABLE LT_SPLIT INTO LS_PRIOX INDEX 3.

* ##################
    DELETE LT_SPLIT FROM 1 TO 3.

*-- ##########
    DELETE LT_SPLIT WHERE DATA IS INITIAL.
    IF LT_SPLIT IS INITIAL.
      CONTINUE.
    ENDIF.
    DESCRIBE TABLE LT_SPLIT LINES LV_LINE.
    LV_LINE = LV_LINE MOD LV_DIV.
    IF LV_LINE <> 0.
      MESSAGE E609(ZHRBPJP) WITH TEXT-E20 INTO EV_MESSAGE.
      " ##################
      RETURN.
    ENDIF.

*-- ###############
    PERFORM CHECK_PARENT_QUALI USING    LS_OTYPE-DATA
                                        LS_OBJID-DATA
                                        LS_PRIOX-DATA
                               CHANGING ET_RECDATA
                                        LS_UPR_TEMP
                                        LV_SEQNR
                                        LV_FLG_NEW
                                        LV_FLG_ERR
                                        EV_MESSAGE.
    IF LV_FLG_ERR IS NOT INITIAL.
      RETURN.
    ENDIF.

*-- ##############/#########/###
    PERFORM EDIT_OBJECT_DATA USING    LT_SPLIT
                                      LV_DIV
                                      LV_FLG_NEW
                             CHANGING ET_RECORD
                                      LT_TEMP_DATA
                                      LS_UPR_TEMP
                                      LV_SEQNR
                                      LV_FLG_ERR
                                      EV_MESSAGE.
    IF LV_FLG_ERR IS NOT INITIAL.
      RETURN.
    ENDIF.

  ENDLOOP.
ENDFORM.                    " EDIT_IFILE
*&---------------------------------------------------------------------*
*&      Form  QUALI_CATALOG_CREATE
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->IT_REOCRD    #########
*      <->XT_RECDATA   ###########
*      <--ET_LIST      #######
*      <--ET_ERR_LIST  ##############
*      <->XV_CNT_ERR   #####
*      <->XV_CNT_INS   ######
*      <->XV_CNT_SKP   ######
*----------------------------------------------------------------------*
FORM QUALI_CATALOG_CREATE USING    VALUE(IT_RECORD) TYPE TT_RECORD
                          CHANGING XT_RECDATA       TYPE TT_RECDATA
                                   ET_LIST          TYPE TT_LIST
                                   ET_ERR_LIST      TYPE TT_RECORD
                                   XV_CNT_ERR       TYPE I
                                   XV_CNT_INS       TYPE I
                                   XV_CNT_SKP       TYPE I.

  DATA: LT_C1001         TYPE TT_1001,  " ####
        LS_RECDATA       TYPE TYP_RECDATA,
        LS_UPR_RECDATA   TYPE TYP_RECDATA,
        LS_RECORD        TYPE TYP_RECORD,
        LV_FLG_PRIOX     TYPE C,
        LV_FLG_ERR       TYPE C,
        LV_MESSAGE(100)  TYPE C.

* ########
  SORT IT_RECORD BY SEQNR.

* ##/############
  LOOP AT IT_RECORD INTO LS_RECORD.
    CLEAR: LS_RECDATA,
           LS_UPR_RECDATA,
           LV_FLG_ERR,
           LV_MESSAGE.
*-- #######
    PERFORM CHECK_DATA CHANGING LS_RECORD
                                LV_FLG_ERR
                                LV_MESSAGE.
    IF LV_FLG_ERR IS NOT INITIAL.
      IF P_TEST IS NOT INITIAL.
        PERFORM SET_LIST USING    LS_RECORD
                                  LV_MESSAGE
                         CHANGING ET_LIST.
      ELSE.
        IF LS_RECORD-UPR_SEQNR IS NOT INITIAL.
*-------- #############
          SORT XT_RECDATA BY SEQNR.
          READ TABLE XT_RECDATA
               WITH KEY SEQNR = LS_RECORD-UPR_SEQNR
               INTO LS_UPR_RECDATA
               BINARY SEARCH.
          IF SY-SUBRC <> 0.
            CLEAR: LS_UPR_RECDATA.
          ENDIF.
        ENDIF.
        PERFORM SET_ERR_LIST USING    LS_RECORD
                                      LS_UPR_RECDATA
                                      LV_MESSAGE
                             CHANGING ET_LIST
                                      ET_ERR_LIST.
      ENDIF.
      XV_CNT_ERR = XV_CNT_ERR + 1.
      CLEAR LV_FLG_ERR.
      CONTINUE.
    ELSEIF P_TEST IS NOT INITIAL
    AND    P_LIST IS NOT INITIAL.
      PERFORM SET_LIST USING    LS_RECORD
                                LV_MESSAGE
                       CHANGING ET_LIST.
    ENDIF.

*-- ##############
    CHECK P_TEST IS INITIAL.

*-- ###########
    IF LS_RECORD-UPR_SEQNR IS NOT INITIAL.
*---- #############
      SORT XT_RECDATA BY SEQNR.
      READ TABLE XT_RECDATA
           WITH KEY SEQNR = LS_RECORD-UPR_SEQNR
           INTO LS_UPR_RECDATA
           BINARY SEARCH.
      IF SY-SUBRC <> 0.
        LV_MESSAGE = TEXT-E16.
        " #################
        " ###############
        XV_CNT_SKP = XV_CNT_SKP + 1.
        CLEAR: LS_UPR_RECDATA,
               LV_FLG_ERR.
        PERFORM SET_ERR_LIST USING    LS_RECORD
                                      LS_UPR_RECDATA
                                      LV_MESSAGE
                             CHANGING ET_LIST
                                      ET_ERR_LIST.
        CONTINUE.
      ENDIF.

      LV_FLG_PRIOX = GC_CNS_X.
      MOVE-CORRESPONDING LS_UPR_RECDATA TO LS_RECDATA.
      CLEAR LV_FLG_ERR.
    ELSE.
      CLEAR LV_FLG_PRIOX.
    ENDIF.

    IF LS_RECORD-OTYPE = GC_OTYPE_QK.
*---- ##/########
      PERFORM Q_CLASS_CREATE USING    LS_RECORD
                             CHANGING LS_RECDATA
                                      LV_FLG_ERR
                                      LV_MESSAGE.
    ELSE.
*---- ##/####
      PERFORM QUALI_CREATE USING    LS_RECORD
                           CHANGING LS_RECDATA
                                    LV_FLG_ERR
                                    LV_MESSAGE.
    ENDIF.

*-- ##########
    IF LV_FLG_ERR IS NOT INITIAL.
      XV_CNT_ERR = XV_CNT_ERR + 1.
      PERFORM SET_ERR_LIST USING    LS_RECORD
                                    LS_UPR_RECDATA
                                    LV_MESSAGE
                           CHANGING ET_LIST
                                    ET_ERR_LIST.
      CLEAR LV_FLG_ERR.
      CONTINUE.
    ENDIF.

*-- #######
    APPEND LS_RECDATA TO XT_RECDATA.

    IF  LV_FLG_PRIOX IS NOT INITIAL
    AND P_PRIOX IS NOT INITIAL.
*---- ##############
      PERFORM TREE_GET_ALL_CHILDREN USING    LS_UPR_RECDATA
                                    CHANGING LT_C1001
                                             LV_FLG_ERR
                                             LV_MESSAGE.
      IF LV_FLG_ERR IS INITIAL.
*------ ######
        PERFORM INSERT_PRIOX USING    LT_C1001
                                      LS_RECDATA
                                      LS_RECORD-LEVEL
                             CHANGING LS_RECORD-PRIOX
                                      LV_FLG_ERR
                                      LV_MESSAGE.
      ENDIF.
    ENDIF.

*-- ######
    IF LV_FLG_ERR IS NOT INITIAL.
      XV_CNT_ERR = XV_CNT_ERR + 1.
      LS_RECORD-OBJID = LS_RECDATA-OBJID.
      PERFORM SET_LIST USING    LS_RECORD
                                LV_MESSAGE
                       CHANGING ET_LIST.
*-- #######
    ELSE.
      XV_CNT_INS = XV_CNT_INS + 1.

*---- #######
      IF P_LIST IS NOT INITIAL.
        CLEAR LV_MESSAGE.
        LS_RECORD-OBJID = LS_RECDATA-OBJID.
        PERFORM SET_LIST USING    LS_RECORD
                                  LV_MESSAGE
                         CHANGING ET_LIST.
      ENDIF.
    ENDIF.

    CLEAR: LS_RECDATA,
           LS_UPR_RECDATA,
           LV_FLG_ERR,
           LV_MESSAGE.

  ENDLOOP.

ENDFORM.                    " QUALI_CATALOG_CREATE
*&---------------------------------------------------------------------*
*&      Form  Q_CLASS_CREATE
*&---------------------------------------------------------------------*
*       ##/########
*----------------------------------------------------------------------*
*      -->IS_RECORD    #####
*      <->XS_RECDATA   ##(########)/#######
*      <--EV_FLG_ERR   ######
*      <--EV_MESSAGE   ########
*----------------------------------------------------------------------*
FORM Q_CLASS_CREATE  USING    VALUE(IS_RECORD) TYPE TYP_RECORD
                     CHANGING XS_RECDATA       TYPE TYP_RECDATA
                              EV_FLG_ERR       TYPE C
                              EV_MESSAGE       TYPE C.

  DATA: LV_OBJID TYPE HRP1000-OBJID,
        LV_EXT_NUM TYPE HRP1000-OBJID.

  CASE GC_CNS_X.
    WHEN P_INNR.
      CLEAR: LV_EXT_NUM.
    WHEN P_EXTNR.
      LV_EXT_NUM = IS_RECORD-OBJID.
  ENDCASE.

  CALL FUNCTION 'RHPE_Q_CLASS_CREATE'
    EXPORTING
      LANGU                = SY-LANGU
      PLVAR                = GC_PLVAR
      EXT_NUMBER           = LV_EXT_NUM
      STEXT                = IS_RECORD-STEXT
      BEGDA                = IS_RECORD-BEGDA
      ENDDA                = IS_RECORD-ENDDA
      VOBJID               = XS_RECDATA-OBJID
      VBEGDA               = XS_RECDATA-BEGDA
      VENDDA               = XS_RECDATA-ENDDA
      SCALE_ID             = IS_RECORD-SCALE_ID
    IMPORTING
      OBJID                = LV_OBJID
    EXCEPTIONS
      NO_AUTHORIZATION     = 1
      ERROR_DURING_INSERT  = 2
      BEGDA_GREATER_ENDDA  = 3
      WRONG_DESTINATION    = 4
      WRONG_DATE_FORMAT    = 5
      SCALE_REQUIRED       = 6
      DESCRIPTION_REQUIRED = 7
      TIME_NOT_VALID       = 8
      ERROR_EXT_NUMBER     = 9
      UNDEFINED            = 10
      OTHERS               = 11.
  CASE SY-SUBRC.
    WHEN 0.
      CLEAR: XS_RECDATA.
      MOVE-CORRESPONDING IS_RECORD TO XS_RECDATA.
      XS_RECDATA-OBJID = LV_OBJID.
    WHEN 3.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E616(ZHRBPJP_PA) WITH TEXT-E23 TEXT-E24 INTO EV_MESSAGE.
      " ##################
    WHEN 5.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E616(ZHRBPJP) INTO EV_MESSAGE.
      " ##############
    WHEN 6.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E628(ZHRBPJP) WITH TEXT-E22 INTO EV_MESSAGE.
      " ####ID################
    WHEN 9.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E628(ZHRBPJP) WITH TEXT-E21 INTO EV_MESSAGE.
      " ##########ID################
    WHEN OTHERS.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E628(ZHRBPJP) WITH TEXT-E03 INTO EV_MESSAGE.
      " ##/##########################
  ENDCASE.

ENDFORM.                    " Q_CLASS_CREATE
*&---------------------------------------------------------------------*
*&      Form  QUALI_CREATE
*&---------------------------------------------------------------------*
*       ##/####
*----------------------------------------------------------------------*
*      -->IS_RECORD    #####
*      <->XS_RECDATA   ##(########)/#######
*      <--EV_FLG_ERR   ######
*      <--EV_MESSAGE   ########
*----------------------------------------------------------------------*
FORM QUALI_CREATE  USING    VALUE(IS_RECORD)  TYPE TYP_RECORD
                   CHANGING XS_RECDATA        TYPE TYP_RECDATA
                            EV_FLG_ERR        TYPE C
                            EV_MESSAGE        TYPE C.

  DATA: LV_OBJID TYPE HRP1000-OBJID,
        LV_EXT_NUM TYPE HRP1000-OBJID.

  CASE GC_CNS_X.
    WHEN P_INNR.
      CLEAR: LV_EXT_NUM.
    WHEN P_EXTNR.
      LV_EXT_NUM = IS_RECORD-OBJID.
  ENDCASE.

  CALL FUNCTION 'RHPE_QUALI_CREATE'
    EXPORTING
      LANGU                = SY-LANGU
      PLVAR                = GC_PLVAR
      EXT_NUMBER           = LV_EXT_NUM
      STEXT                = IS_RECORD-STEXT
      BEGDA                = IS_RECORD-BEGDA
      ENDDA                = IS_RECORD-ENDDA
      VOTYPE               = XS_RECDATA-OTYPE
      VOBJID               = XS_RECDATA-OBJID
      VBEGDA               = XS_RECDATA-BEGDA
      VENDDA               = XS_RECDATA-ENDDA
    IMPORTING
      OBJID                = LV_OBJID
    EXCEPTIONS
      NO_AUTHORIZATION     = 1
      ERROR_DURING_INSERT  = 2
      BEGDA_GREATER_ENDDA  = 3
      OBJECT_NOT_FOUND     = 4
      WRONG_OTYPE          = 5
      WRONG_DESTINATION    = 6
      WRONG_DATE_FORMAT    = 7
      SCALE_REQUIRED       = 8
      DESCRIPTION_REQUIRED = 9
      TIME_NOT_VALID       = 10
      ERROR_EXT_NUMBER     = 11
      UNDEFINED            = 12
      OTHERS               = 13.

  CASE SY-SUBRC.
    WHEN 0.
      CLEAR: XS_RECDATA.
      MOVE-CORRESPONDING IS_RECORD TO XS_RECDATA.
      XS_RECDATA-OBJID = LV_OBJID.
    WHEN 3.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E616(ZHRBPJP_PA) WITH TEXT-E23 TEXT-E24 INTO EV_MESSAGE.
      " ##################
    WHEN 7.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E616(ZHRBPJP) INTO EV_MESSAGE.
      " ##############
    WHEN 11.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E628(ZHRBPJP) WITH TEXT-E21 INTO EV_MESSAGE.
      " ##########ID################
    WHEN OTHERS.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E628(ZHRBPJP) WITH TEXT-E04 INTO EV_MESSAGE.
      " ##/######################
  ENDCASE.

ENDFORM.                    " QUALI_CREATE
*&---------------------------------------------------------------------*
*&      Form  SET_LIST
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->IS_RECORD   #####
*      -->IV_MESSAGE  #####
*      <--ET_LIST     #######
*----------------------------------------------------------------------*
FORM SET_LIST  USING    VALUE(IS_RECORD)  TYPE TYP_RECORD
                        VALUE(IV_MESSAGE) TYPE C
               CHANGING ET_LIST           TYPE TT_LIST.

  DATA: LS_LIST TYPE TYP_LIST.

  LS_LIST-SEQNR = IS_RECORD-SEQNR.    " ########
  LS_LIST-LEVEL = IS_RECORD-LEVEL.    " ########
  LS_LIST-OTYPE = IS_RECORD-OTYPE.    " #########
  LS_LIST-OBJID = IS_RECORD-OBJID.    " ######ID
  LS_LIST-STEXT = IS_RECORD-STEXT.    " ########
  LS_LIST-PRIOX = IS_RECORD-PRIOX.    " ####
  LS_LIST-MESSAGE = IV_MESSAGE.       " #####

  APPEND LS_LIST TO ET_LIST.

ENDFORM.                    " SET_LIST
*&---------------------------------------------------------------------*
*&      Form  WRITE_HEADER
*&---------------------------------------------------------------------*
*       ###############
*----------------------------------------------------------------------*
FORM WRITE_HEADER .

  WRITE : /001(04) TEXT-H01,                 " ##
           011(04) TEXT-H05,                 " ##
           017(18) TEXT-H02,                 " #########
           037(14) TEXT-H06,                 " ######ID
           053(16) TEXT-H03,                 " ########
           085(08) TEXT-H07,                 " ####
           095(10) TEXT-H04,                 " #####
           170     SPACE.
  ULINE.

ENDFORM.                    " WRITE_HEADER
*&---------------------------------------------------------------------*
*&      Form  WRITE_DATA_NEW
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->IT_LIST    #######
*----------------------------------------------------------------------*
FORM WRITE_DATA  USING    VALUE(IT_LIST) TYPE TT_LIST.

  DATA: LS_LIST TYPE TYP_LIST.

  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.

  LOOP AT IT_LIST INTO LS_LIST.
    WRITE : /001(08) LS_LIST-SEQNR,         " ##
             011(02) LS_LIST-LEVEL,         " ##
             017(02) LS_LIST-OTYPE,         " #########
             037(08) LS_LIST-OBJID,         " ######ID
             053(40) LS_LIST-STEXT,         " ########
             085(02) LS_LIST-PRIOX,         " ####
             095(75) LS_LIST-MESSAGE.       " #####

*   ###57##########
    IF SY-LINNO > 57.
      NEW-PAGE.
    ENDIF.

  ENDLOOP.

ENDFORM.                    " WRITE_DATA
*&---------------------------------------------------------------------*
*&      Form  CHECK_DATA
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      <->XS_RECORD    #####
*      <--EV_FLG_ERR   ######
*      <--EV_MESSAGE   ########
*----------------------------------------------------------------------*
FORM CHECK_DATA  CHANGING XS_RECORD   TYPE TYP_RECORD
                          EV_FLG_ERR  TYPE C
                          EV_MESSAGE  TYPE C.

  DATA: LV_HTYPE TYPE DD01V-DATATYPE,
        LV_OTYPE TYPE HRP1000-OTYPE,
        LV_OBJID TYPE HRP1000-OBJID.

* #############
  IF NOT ( XS_RECORD-OTYPE = GC_OTYPE_QK
  OR XS_RECORD-OTYPE = GC_OTYPE_Q ).
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E610(ZHRBPJP) WITH TEXT-E10 INTO EV_MESSAGE.
    " ##########QK#Q#########
*    RETURN.
  ENDIF.

* ######
* #####
  PERFORM NUMERIC_CHECK USING    XS_RECORD-TEMP_BEG
                        CHANGING LV_HTYPE.
  IF  LV_HTYPE = GC_CHAR
  AND EV_FLG_ERR IS INITIAL.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E610(ZHRBPJP) WITH TEXT-E06 INTO EV_MESSAGE.
    " #################
*    RETURN.
  ENDIF.

  XS_RECORD-BEGDA = XS_RECORD-TEMP_BEG.      " #####

* #####
  PERFORM NUMERIC_CHECK USING    XS_RECORD-TEMP_END
                        CHANGING LV_HTYPE.
  IF  LV_HTYPE = GC_CHAR
  AND EV_FLG_ERR IS INITIAL.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E610(ZHRBPJP) WITH TEXT-E07 INTO EV_MESSAGE.
    " #################
*    RETURN.
  ENDIF.

  XS_RECORD-ENDDA = XS_RECORD-TEMP_END.      " #####

* ####ID####
  IF XS_RECORD-OTYPE = GC_OTYPE_QK.
    PERFORM NUMERIC_CHECK USING    XS_RECORD-TEMP_SID
                          CHANGING LV_HTYPE.
    IF  LV_HTYPE = GC_CHAR
    AND EV_FLG_ERR IS INITIAL.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E610(ZHRBPJP) WITH TEXT-E08 INTO EV_MESSAGE.
      " ####ID############
*      RETURN.
    ENDIF.
  ENDIF.

  XS_RECORD-SCALE_ID = XS_RECORD-TEMP_SID.   " ####ID

* ##############ID####
  IF P_INNR IS INITIAL.
    SELECT SINGLE OTYPE OBJID FROM HRP1000
           INTO (LV_OTYPE, LV_OBJID )
           WHERE PLVAR = GC_PLVAR
           AND OBJID = XS_RECORD-OBJID
           AND BEGDA <= XS_RECORD-ENDDA
           AND ENDDA >= XS_RECORD-BEGDA.
    IF  SY-SUBRC = 0
    AND EV_FLG_ERR IS INITIAL.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E630(ZHRBPJP) WITH TEXT-E13 INTO EV_MESSAGE.
      " #####################
*      RETURN.
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_DATA
*&---------------------------------------------------------------------*
*&      Form  NUMERIC_CHECK
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->IV_DATA_IN  #######
*      <--EV_HTYPE    ######
*----------------------------------------------------------------------*
FORM NUMERIC_CHECK  USING    VALUE(IV_DATA_IN) TYPE C
                    CHANGING EV_HTYPE          TYPE C.

  CLEAR: EV_HTYPE.

  CALL FUNCTION 'NUMERIC_CHECK'
    EXPORTING
      STRING_IN        = IV_DATA_IN
    IMPORTING
*      STRING_OUT       =
      HTYPE            = EV_HTYPE
            .

ENDFORM.                    " NUMERIC_CHECK
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARENT_QUALI
*&---------------------------------------------------------------------*
*       ########ID##########(####)
*----------------------------------------------------------------------*
*      -->IV_OTYPE       ###########
*      -->IV_OBJID       ########ID
*      -->IV_PRIOX       ####
*      <--ET_RECDATA     ###########
*      <->XS_UPR_TEMP    ##############
*      <->XV_SEQNR       ########
*      <--EV_FLG_NEW     #######
*      <--EV_FLG_ERR     ######
*      <--EV_MESSAGE     ########
*----------------------------------------------------------------------*
FORM CHECK_PARENT_QUALI USING    VALUE(IV_OTYPE)  TYPE C
                                 VALUE(IV_OBJID)  TYPE C
                                 VALUE(IV_PRIOX)  TYPE C
                        CHANGING ET_RECDATA       TYPE TT_RECDATA
                                 XS_UPR_TEMP      TYPE TYP_TEMP_DATA
                                 XV_SEQNR         TYPE N
                                 EV_FLG_NEW       TYPE C
                                 EV_FLG_ERR       TYPE C
                                 EV_MESSAGE       TYPE C.

  DATA: LS_RECDATA         TYPE TYP_RECDATA,
        LV_OBJID           TYPE HRP1000-OBJID,
        LV_HTYPE           TYPE DD01V-DATATYPE. " NUMERIC_CHECK#

* #############
  IF IV_OTYPE IS INITIAL
  OR NOT ( IV_OTYPE = GC_OTYPE_QK
  OR       IV_OTYPE = GC_OTYPE_Q
  OR       IV_OTYPE = GC_ZERO ).
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E610(ZHRBPJP) WITH TEXT-E17 INTO EV_MESSAGE.
    " #############QK,Q###0
    EXIT.
  ENDIF.

* ########ID##
  IF IV_OBJID IS INITIAL.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E610(ZHRBPJP) WITH TEXT-E18 INTO EV_MESSAGE.
    " ########ID########ID#0#########
    EXIT.
  ENDIF.

* ######ID######
  PERFORM NUMERIC_CHECK USING    IV_OBJID
                        CHANGING LV_HTYPE.
  IF LV_HTYPE = GC_CHAR.
    EV_FLG_ERR = GC_CNS_X.
    EV_MESSAGE = TEXT-E12.
    " ######ID##########
    EXIT.
  ENDIF.

  LV_OBJID = IV_OBJID.

* ######ID#0########
  IF LV_OBJID IS INITIAL.
    EV_FLG_NEW = GC_CNS_X.
  ELSE.
    CLEAR EV_FLG_NEW.
  ENDIF.

* ########
  IF IV_PRIOX IS INITIAL.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E610(ZHRBPJP) WITH TEXT-E27 INTO EV_MESSAGE.
    " ###########0#########
    EXIT.
  ENDIF.

* ##################
  IF EV_FLG_NEW IS INITIAL.
    PERFORM NUMERIC_CHECK USING    IV_PRIOX
                          CHANGING LV_HTYPE.
    IF LV_HTYPE = GC_CHAR.
      EV_FLG_ERR = GC_CNS_X.
      EV_MESSAGE = TEXT-E26.
      " ##############
      EXIT.
    ENDIF.
    XS_UPR_TEMP-PRIOX = IV_PRIOX.
  ENDIF.

  IF IV_OBJID <> XS_UPR_TEMP-QUALIID
  AND EV_FLG_NEW IS INITIAL.
    CLEAR: LS_RECDATA.
    XS_UPR_TEMP-QUALIID = IV_OBJID.
*-- ###########
*-- ##########
    SELECT SINGLE OTYPE OBJID STEXT BEGDA ENDDA
           FROM HRP1000
           INTO CORRESPONDING FIELDS OF LS_RECDATA
           WHERE PLVAR = GC_PLVAR
           AND   OTYPE = IV_OTYPE
           AND   OBJID = XS_UPR_TEMP-QUALIID.
    IF SY-SUBRC <> 0.
      EV_FLG_ERR = GC_CNS_X.
      MESSAGE E606(ZHRBPJP) WITH TEXT-E05 INTO EV_MESSAGE.
      " ###############
      RETURN.
    ENDIF.

    XV_SEQNR = XV_SEQNR + 1.
    LS_RECDATA-SEQNR = XV_SEQNR.
    APPEND LS_RECDATA TO ET_RECDATA.
    XS_UPR_TEMP-SEQNR = XV_SEQNR.
  ENDIF.

ENDFORM.                    " CHECK_PARENT_QUALI
*&---------------------------------------------------------------------*
*&      Form  EDIT_OBJECT_DATA
*&---------------------------------------------------------------------*
*       ##############/#########/###
*----------------------------------------------------------------------*
*      -->IT_SPLIT       ###########
*      -->IV_DIV         1######
*      -->IV_FLG_NEW     #######
*      <->XT_RECORD      ###########
*      <->XT_TEMP_DATA   ############
*      <->XS_UPR_TEMP    ##############
*      <->XV_SEQNR       ########
*      <--EV_FLG_ERR     ######
*      <--EV_MESSAGE     ########
*----------------------------------------------------------------------*
FORM EDIT_OBJECT_DATA  USING    VALUE(IT_SPLIT)    TYPE TT_SPLIT
                                VALUE(IV_DIV)      TYPE I
                                VALUE(IV_FLG_NEW)  TYPE C
                       CHANGING XT_RECORD          TYPE TT_RECORD
                                XT_TEMP_DATA       TYPE TT_TEMP_DATA
                                XS_UPR_TEMP        TYPE TYP_TEMP_DATA
                                XV_SEQNR           TYPE N
                                EV_FLG_ERR         TYPE C
                                EV_MESSAGE         TYPE C.

  DATA:
    LS_SPLIT           TYPE TYP_SPLIT,
    LS_RECORD          TYPE TYP_RECORD,
    LS_TEMP_DATA       TYPE TYP_TEMP_DATA,
    LV_HTYPE           TYPE DD01V-DATATYPE, " NUMERIC_CHECK#
    LV_SUBRC           TYPE SY-SUBRC,
    LV_INDEX           TYPE SY-TABIX,   " ######
    LV_INDEX_BEG       TYPE SY-TABIX,   " ##############
    LV_INDEX_END       TYPE SY-TABIX,   " ##############
    LV_FLG_CHANGE      TYPE C,
    LV_OBJID           TYPE HRP1000-OBJID,
    LV_CTR_OBJ         TYPE I,          " ########
    LV_UPR_OBJ         TYPE I,          " ##########
    LV_FLG_INS         TYPE C.          " ###########

  FIELD-SYMBOLS : <QUALIDATA> TYPE ANY.

  LV_INDEX_BEG = 1.
  LV_INDEX = 1.

  LOOP AT IT_SPLIT INTO LS_SPLIT.
    IF SY-TABIX = LV_INDEX_BEG.
*---- ##############
      PERFORM NUMERIC_CHECK USING    LS_SPLIT-DATA
                            CHANGING LV_HTYPE.
      IF LV_HTYPE = GC_CHAR.
        EV_FLG_ERR = GC_CNS_X.
        EV_MESSAGE = TEXT-E09.
        " ##################
        RETURN.
      ENDIF.
      LV_CTR_OBJ = LV_CTR_OBJ + 1.  " ########
      LV_INDEX_BEG = LV_INDEX_BEG + IV_DIV.
      " #################
      LV_INDEX_END = LV_INDEX_BEG - 1.
      " #################

*---- ############
      READ TABLE XT_TEMP_DATA INDEX LV_CTR_OBJ
                 INTO LS_TEMP_DATA.
*---- ###############
      IF  SY-SUBRC = 0
      AND LS_SPLIT-DATA = LS_TEMP_DATA-QUALIID.
*------ ######ON###########
        IF LS_TEMP_DATA-FLG_CHANGE IS NOT INITIAL.
          CLEAR LS_TEMP_DATA-FLG_CHANGE.
          MODIFY XT_TEMP_DATA INDEX LV_CTR_OBJ FROM LS_TEMP_DATA.
        ENDIF.
        CLEAR LS_TEMP_DATA.
        CONTINUE.
      ENDIF.

      LV_SUBRC = SY-SUBRC.
      LV_FLG_INS = GC_CNS_X.
      XV_SEQNR = XV_SEQNR + 1.

*---- #######
      IF P_EXTNR IS NOT INITIAL.
        LV_OBJID = LS_SPLIT-DATA.
      ENDIF.

      LS_TEMP_DATA-QUALIID = LS_SPLIT-DATA.
      LS_TEMP_DATA-SEQNR = XV_SEQNR.
      LS_TEMP_DATA-FLG_CHANGE = GC_CNS_X.

*---- ############# # ######
      IF LV_SUBRC = 0.
        MODIFY XT_TEMP_DATA INDEX LV_CTR_OBJ FROM LS_TEMP_DATA.
*---- ############# # ######
      ELSE.
        APPEND LS_TEMP_DATA TO XT_TEMP_DATA.
      ENDIF.

      CLEAR: LS_TEMP_DATA.
      CONTINUE.
    ENDIF.

    CHECK LV_FLG_INS IS NOT INITIAL.
    LV_INDEX = LV_INDEX + 1.
    ASSIGN COMPONENT LV_INDEX OF STRUCTURE LS_RECORD
                     TO <QUALIDATA>.
    <QUALIDATA> = LS_SPLIT-DATA.

*-- ##############
    CHECK SY-TABIX = LV_INDEX_END.
    LS_RECORD-SEQNR = XV_SEQNR.
    LS_RECORD-LEVEL = LV_CTR_OBJ.
*-- #######
    IF P_EXTNR IS NOT INITIAL.
      LS_RECORD-OBJID = LV_OBJID.
    ENDIF.

*-- #########################
*   #####
    IF LV_CTR_OBJ > 1.
      LV_UPR_OBJ = LV_CTR_OBJ - 1.
*---- #########
      READ TABLE XT_TEMP_DATA INDEX LV_UPR_OBJ
                 INTO LS_TEMP_DATA.
      LS_RECORD-UPR_SEQNR = LS_TEMP_DATA-SEQNR.
      LV_FLG_CHANGE = LS_TEMP_DATA-FLG_CHANGE.

*------ ########
      READ TABLE XT_TEMP_DATA INDEX LV_CTR_OBJ
                 INTO LS_TEMP_DATA.
      IF LV_FLG_CHANGE IS INITIAL.
        LS_TEMP_DATA-PRIOX = LS_TEMP_DATA-PRIOX + 1.
      ELSE.
        LS_TEMP_DATA-PRIOX = GC_INIT_PRIOX.
      ENDIF.
      LS_RECORD-PRIOX = LS_TEMP_DATA-PRIOX.
      MODIFY XT_TEMP_DATA INDEX LV_CTR_OBJ FROM LS_TEMP_DATA.

*-- 1##########
    ELSE.
      IF IV_FLG_NEW IS INITIAL.
        LS_RECORD-UPR_SEQNR = XS_UPR_TEMP-SEQNR.
        LS_RECORD-PRIOX = XS_UPR_TEMP-PRIOX.
      ENDIF.
    ENDIF.

    APPEND LS_RECORD TO XT_RECORD.
    CLEAR: LS_RECORD,
           LS_TEMP_DATA,
           LV_OBJID,
           LV_FLG_INS,
           LV_UPR_OBJ.
    LV_INDEX = 1.
  ENDLOOP.

ENDFORM.                    " EDIT_OBJECT_DATA
*&---------------------------------------------------------------------*
*&      Form  INSERT_PRIOX
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->IT_C1001        ###########
*      -->IS_RECDATA      ###########
*      -->IV_LEVEL        #####
*      <->XV_PRIOX        ####
*      <--EV_FLG_ERR      ######
*      <--EV_MESSAGE      ########
*----------------------------------------------------------------------*
FORM INSERT_PRIOX  USING    VALUE(IT_C1001)       TYPE TT_1001
                            VALUE(IS_RECDATA)     TYPE TYP_RECDATA
                            VALUE(IV_LEVEL)       TYPE N
                   CHANGING XV_PRIOX              TYPE C
                            EV_FLG_ERR            TYPE C
                            EV_MESSAGE            TYPE C.

  DATA: LT_I1001        TYPE TT_1001,
        LS_C1001        TYPE P1001,
        LV_PRIOX(2)     TYPE N,
        LV_LINE_COUNTER TYPE I.

* ##################
  IF  IV_LEVEL = '01'
  AND XV_PRIOX = '00'.
*---- #############
    DESCRIBE TABLE IT_C1001 LINES LV_LINE_COUNTER.
    SORT IT_C1001 BY PRIOX.

    READ TABLE IT_C1001 INDEX LV_LINE_COUNTER INTO LS_C1001.
    IF LS_C1001-PRIOX CO '1234567890 '.
      LV_PRIOX = LS_C1001-PRIOX + 1.
    ELSE.
      LV_PRIOX = 1.
    ENDIF.
  ELSE.
    LV_PRIOX = XV_PRIOX.

  ENDIF.

* ###################
  READ TABLE IT_C1001 WITH KEY SCLAS = IS_RECDATA-OTYPE
                               SOBID = IS_RECDATA-OBJID
                      INTO LS_C1001.

  XV_PRIOX = LV_PRIOX.
  LS_C1001-PRIOX = LV_PRIOX.
  APPEND LS_C1001 TO LT_I1001.

  CALL FUNCTION 'RH_INSERT_INFTY'
    EXPORTING
      FCODE               = 'INSE'
      VTASK               = 'D'
    TABLES
      INNNN               = LT_I1001
    EXCEPTIONS
      NO_AUTHORIZATION    = 1
      ERROR_DURING_INSERT = 2
      REPID_FORM_INITIAL  = 3
      CORR_EXIT           = 4
      BEGDA_GREATER_ENDDA = 5
      OTHERS              = 6.
  IF SY-SUBRC <> 0.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E628(ZHRBPJP) WITH TEXT-E14 INTO EV_MESSAGE.
    " ########################
    RETURN.
  ENDIF.

ENDFORM.                    " INSERT_PRIOX
*&---------------------------------------------------------------------*
*&      Form  TREE_GET_ALL_CHILDREN
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
*      -->IS_PARENT_DATA  #############
*      <--ET_C1001      ####
*      <--EV_FLG_ERR    ######
*      <--EV_MESSAGE    ########
*----------------------------------------------------------------------*
FORM TREE_GET_ALL_CHILDREN
            USING    VALUE(IS_PARENT_DATA) TYPE TYP_RECDATA
            CHANGING ET_C1001              TYPE TT_1001
                     EV_FLG_ERR            TYPE C
                     EV_MESSAGE            TYPE C.

  DATA: LT_OBJECTS       TYPE STANDARD TABLE OF HROBJECT,
        LS_OBJECTS       TYPE HROBJECT,
        LT_CONDITIONS    TYPE STANDARD TABLE OF HRCOND,
        LS_CONDITIONS    TYPE HRCOND,
        LV_CONDITION_ID  TYPE HRRHDB-CONDITION.

* initialize
  CLEAR LS_OBJECTS.
  REFRESH LT_OBJECTS.

  LS_OBJECTS-PLVAR = GC_PLVAR.
  LS_OBJECTS-OTYPE = IS_PARENT_DATA-OTYPE.
  LS_OBJECTS-OBJID = IS_PARENT_DATA-OBJID.
  APPEND LS_OBJECTS TO LT_OBJECTS.

** fill the tabel for condition
* Verkn#fungsart:
  LS_CONDITIONS-FIELD = GC_SUBTY.
  LS_CONDITIONS-OPERA = GC_EQ.
  LS_CONDITIONS-LOW = GC_B030.
  APPEND LS_CONDITIONS TO LT_CONDITIONS.

* Zeitraumeingrenzung #ernehmen
  LS_CONDITIONS-FIELD = GC_BEGDA.
  LS_CONDITIONS-OPERA = GC_LE.
  LS_CONDITIONS-LOW = IS_PARENT_DATA-ENDDA.
  APPEND LS_CONDITIONS TO LT_CONDITIONS.

  LS_CONDITIONS-FIELD = GC_ENDDA.
  LS_CONDITIONS-OPERA = GC_GE.
  LS_CONDITIONS-LOW = IS_PARENT_DATA-BEGDA.
  APPEND LS_CONDITIONS TO LT_CONDITIONS.

* Bedingungstabelle f# select generieren
  CALL FUNCTION 'RH_CONDITION_BUILD'
    EXPORTING
      INFTY            = GC_1001
    IMPORTING
      CONDITION        = LV_CONDITION_ID
    TABLES
      CONDTAB          = LT_CONDITIONS
    EXCEPTIONS
      EMPTY_CONDTAB    = 1
      NO_DB_FIELD      = 2
      UNKNOWN_INFTY_DB = 3
      WRONG_CONDITION  = 4
      UNKNOWN_PAD_DB   = 5
      OTHERS           = 6.
  IF SY-SUBRC <> 0.

  ENDIF.

*Passende Objekte suchen. Extend = 'D' -> Conditions beachten
  CALL FUNCTION 'RH_READ_INFTY_1001'
    EXPORTING
      EXTEND          = 'D'
      CONDITION       = LV_CONDITION_ID
      ADATA           = SPACE
    TABLES
      I1001           = ET_C1001
      OBJECTS         = LT_OBJECTS
    EXCEPTIONS
      NOTHING_FOUND   = 1
      WRONG_CONDITION = 2
      OTHERS          = 3.
  IF SY-SUBRC <> 0.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E607(ZHRBPJP) WITH TEXT-E25 INTO EV_MESSAGE.
    " ############
  ENDIF.

* Condition wieder l#chen
  CALL FUNCTION 'RH_CONDITION_DELETE'
    EXPORTING
      CONDITION = LV_CONDITION_ID
    EXCEPTIONS
      OTHERS    = 1.
  IF SY-SUBRC <> 0.

  ENDIF.

ENDFORM.                    " TREE_GET_ALL_CHILDREN
*&---------------------------------------------------------------------*
*&      Form  SET_ERR_LIST
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->IS_RECORD       ###########
*      -->IS_UPR_RECDATA  #############
*      -->IV_MESSAGE      #####
*      <--ET_LIST         #######
*      <--ET_ERR_LIST     ##############
*----------------------------------------------------------------------*
FORM SET_ERR_LIST  USING    VALUE(IS_RECORD)      TYPE TYP_RECORD
                            VALUE(IS_UPR_RECDATA) TYPE TYP_RECDATA
                            VALUE(IV_MESSAGE)     TYPE C
                   CHANGING ET_LIST               TYPE TT_LIST
                            ET_ERR_LIST           TYPE TT_RECORD.

  DATA: LS_ERR_LIST TYPE TYP_RECORD.

* ###############
  MOVE-CORRESPONDING IS_RECORD TO LS_ERR_LIST.
  LS_ERR_LIST-SCLAS = IS_UPR_RECDATA-OTYPE.
  LS_ERR_LIST-SOBID = IS_UPR_RECDATA-OBJID.
  APPEND LS_ERR_LIST TO ET_ERR_LIST.

* ###########
  PERFORM SET_LIST USING    IS_RECORD
                            IV_MESSAGE
                   CHANGING ET_LIST.

ENDFORM.                    " SET_ERR_LIST
*&---------------------------------------------------------------------*
*&      Form  EDIT_ERROR_DATA
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->IT_ERR_LIST  #############
*      <--ET_E_BUFFER  ###############
*----------------------------------------------------------------------*
FORM EDIT_ERROR_DATA  USING    VALUE(IT_ERR_LIST) TYPE TT_RECORD
                      CHANGING ET_E_BUFFER        TYPE TT_BUFFER.

  DATA:
    LT_TEMP_REC       TYPE TT_RECORD,     " ##########
    LS_TEMP_REC       TYPE TYP_RECORD,
    LS_ERR_LIST       TYPE TYP_RECORD,
    LV_PARENT_OBJ(20) TYPE C,             " ######3#######
    LV_SOBID          TYPE HRP1000-OBJID, " #########ID
    LV_SCLAS          TYPE HRP1001-SCLAS, " ############
    LV_PRIOX          TYPE HRP1001-PRIOX, " ####
    LV_LINES          TYPE I,
    LV_TABIX          TYPE I.

  SORT IT_ERR_LIST BY SEQNR.

  LOOP AT IT_ERR_LIST INTO LS_ERR_LIST.
    CLEAR: LS_TEMP_REC.

*-- #################
    IF  LS_ERR_LIST-UPR_SEQNR IS INITIAL
    AND LS_ERR_LIST-SOBID IS INITIAL.
      IF LT_TEMP_REC IS NOT INITIAL.
*------ #####
        PERFORM CONCATENATE_DATA USING    LT_TEMP_REC
                                          LV_PARENT_OBJ
                                 CHANGING ET_E_BUFFER.
        REFRESH LT_TEMP_REC.
      ENDIF.
      CLEAR: LV_PARENT_OBJ,
             LV_SOBID.
      LV_SCLAS = GC_ZERO.
      LV_PRIOX = GC_ZERO.
      CONCATENATE LV_SCLAS LV_SOBID LV_PRIOX INTO LV_PARENT_OBJ
                  SEPARATED BY CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB.
      MOVE-CORRESPONDING LS_ERR_LIST TO LS_TEMP_REC.
      APPEND LS_TEMP_REC TO LT_TEMP_REC.
      CONTINUE.
    ENDIF.

*-- ###################
    IF  LS_ERR_LIST-SOBID IS INITIAL.
      DESCRIBE TABLE LT_TEMP_REC LINES LV_LINES.
      READ TABLE LT_TEMP_REC WITH KEY SEQNR = LS_ERR_LIST-UPR_SEQNR
                 INTO LS_TEMP_REC.
      IF SY-TABIX = LV_LINES.
        CLEAR LS_TEMP_REC.
        MOVE-CORRESPONDING LS_ERR_LIST TO LS_TEMP_REC.
        APPEND LS_TEMP_REC TO LT_TEMP_REC.
      ELSE.
        LV_TABIX = SY-TABIX + 1.
*------ #####
        PERFORM CONCATENATE_DATA USING    LT_TEMP_REC
                                          LV_PARENT_OBJ
                                 CHANGING ET_E_BUFFER.
        DELETE LT_TEMP_REC FROM LV_TABIX TO LV_LINES.
        CLEAR LS_TEMP_REC.
        MOVE-CORRESPONDING LS_ERR_LIST TO LS_TEMP_REC.
        APPEND LS_TEMP_REC TO LT_TEMP_REC.
      ENDIF.

*-- ####################
    ELSE.
      IF LT_TEMP_REC IS NOT INITIAL.
*------ #####
        PERFORM CONCATENATE_DATA USING    LT_TEMP_REC
                                          LV_PARENT_OBJ
                                 CHANGING ET_E_BUFFER.
        REFRESH LT_TEMP_REC.
      ENDIF.
      CLEAR: LV_PARENT_OBJ.
      LV_SCLAS = LS_ERR_LIST-SCLAS.
      LV_SOBID = LS_ERR_LIST-SOBID.
      LV_PRIOX = LS_ERR_LIST-PRIOX.
      CONCATENATE LV_SCLAS LV_SOBID LV_PRIOX INTO LV_PARENT_OBJ
                  SEPARATED BY CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB.
      MOVE-CORRESPONDING LS_ERR_LIST TO LS_TEMP_REC.
      APPEND LS_TEMP_REC TO LT_TEMP_REC.
    ENDIF.
  ENDLOOP.

  IF LT_TEMP_REC IS NOT INITIAL.
*-- #####
    PERFORM CONCATENATE_DATA USING    LT_TEMP_REC
                                      LV_PARENT_OBJ
                             CHANGING ET_E_BUFFER.
    REFRESH LT_TEMP_REC.
  ENDIF.

ENDFORM.                    " EDIT_ERROR_DATA
*&---------------------------------------------------------------------*
*&      Form  CONCATENATE_DATA
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
*      -->IT_TEMP_REC    ##############
*      -->IV_PARENT_OBJ  ###########
*      <--ET_E_BUFFER    #########
*----------------------------------------------------------------------*
FORM CONCATENATE_DATA  USING    VALUE(IT_TEMP_REC)   TYPE TT_RECORD
                                VALUE(IV_PARENT_OBJ) TYPE C
                       CHANGING ET_E_BUFFER          TYPE TT_BUFFER.

  DATA: LS_TEMP_REC TYPE TYP_RECORD,
        LS_BUFFER TYPE TYP_BUFFER.

  LS_BUFFER-CONTENT = IV_PARENT_OBJ.

* #######
  IF P_INNR IS INITIAL.
    LOOP AT IT_TEMP_REC INTO LS_TEMP_REC.
      CONCATENATE LS_BUFFER-CONTENT
                  LS_TEMP_REC-OBJID
                  LS_TEMP_REC-OTYPE
                  LS_TEMP_REC-STEXT
                  LS_TEMP_REC-BEGDA
                  LS_TEMP_REC-ENDDA
                  LS_TEMP_REC-SCALE_ID
                  INTO LS_BUFFER-CONTENT
                  SEPARATED BY
                    CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB.
    ENDLOOP.
* #######
  ELSE.
    LOOP AT IT_TEMP_REC INTO LS_TEMP_REC.
      CONCATENATE LS_BUFFER-CONTENT
                  LS_TEMP_REC-SEQNR
                  LS_TEMP_REC-OTYPE
                  LS_TEMP_REC-STEXT
                  LS_TEMP_REC-BEGDA
                  LS_TEMP_REC-ENDDA
                  LS_TEMP_REC-SCALE_ID
                  INTO LS_BUFFER-CONTENT
                  SEPARATED BY
                    CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB.
    ENDLOOP.
  ENDIF.

  APPEND LS_BUFFER TO ET_E_BUFFER.

ENDFORM.                    " CONCATENATE_DATA
*&---------------------------------------------------------------------*
*&      Form  DOWNLOAD_LOCAL_FILE
*&---------------------------------------------------------------------*
*       ###############PC#
*----------------------------------------------------------------------*
*      -->IT_E_BUFFER    ############
*      <--EV_MESSAGE     ########
*----------------------------------------------------------------------*
FORM DOWNLOAD_LOCAL_FILE  USING    VALUE(IT_E_BUFFER) TYPE TT_BUFFER
                          CHANGING EV_MESSAGE         TYPE C.
* #####
  DATA: LV_FILENAME TYPE STRING,
        LV_ENCODING TYPE ABAP_ENCODING.

  MOVE: P_EFNAME TO LV_FILENAME,
        P_OCDPG TO LV_ENCODING.

  CALL FUNCTION 'GUI_DOWNLOAD'
    EXPORTING
      FILENAME                = LV_FILENAME
      FILETYPE                = GC_FILETYPE
      DAT_MODE                = GC_CNS_X
      CODEPAGE                = LV_ENCODING
*      WRITE_BOM               =
    TABLES
      DATA_TAB                = IT_E_BUFFER
    EXCEPTIONS
      FILE_WRITE_ERROR        = 1
      NO_BATCH                = 2
      GUI_REFUSE_FILETRANSFER = 3
      INVALID_TYPE            = 4
      NO_AUTHORITY            = 5
      UNKNOWN_ERROR           = 6
      HEADER_NOT_ALLOWED      = 7
      SEPARATOR_NOT_ALLOWED   = 8
      FILESIZE_NOT_ALLOWED    = 9
      HEADER_TOO_LONG         = 10
      DP_ERROR_CREATE         = 11
      DP_ERROR_SEND           = 12
      DP_ERROR_WRITE          = 13
      UNKNOWN_DP_ERROR        = 14
      ACCESS_DENIED           = 15
      DP_OUT_OF_MEMORY        = 16
      DISK_FULL               = 17
      DP_TIMEOUT              = 18
      FILE_NOT_FOUND          = 19
      DATAPROVIDER_EXCEPTION  = 20
      CONTROL_FLUSH_ERROR     = 21
      OTHERS                  = 22.
  IF SY-SUBRC <> 0.
    MESSAGE E613(ZHRBPJP) INTO EV_MESSAGE.
    " ##################
  ELSE.
    MESSAGE S003(ZHRBPJP) INTO EV_MESSAGE.
    " ###############
  ENDIF.

ENDFORM.                    " DOWNLOAD_LOCAL_FILE
*&---------------------------------------------------------------------*
*&      Form  DOWNLOAD_SERVER_FILE
*&---------------------------------------------------------------------*
*       ###########R/3#####
*----------------------------------------------------------------------*
*      -->IT_E_BUFFER    ############
*      <--EV_MESSAGE     ########
*----------------------------------------------------------------------*
FORM DOWNLOAD_SERVER_FILE  USING    VALUE(IT_E_BUFFER) TYPE TT_BUFFER
                                    VALUE(IT_CDPAGE)   TYPE TT_CDPAGE
                           CHANGING EV_MESSAGE         TYPE C.

  DATA: LS_BUFFER TYPE TYP_BUFFER,
        LS_CDPAGE TYPE TYP_CDPAGE.

* ############
  READ TABLE IT_CDPAGE WITH KEY CPCODEPAGE = P_OCDPG
                       INTO LS_CDPAGE
                       BINARY SEARCH.

  CATCH SYSTEM-EXCEPTIONS CONVT_CODEPAGE      = 1
                          CONVT_CODEPAGE_INIT = 2
                          OTHERS              = 3.

* ########
*  OPEN DATASET P_EFNAME FOR OUTPUT IN TEXT MODE ENCODING DEFAULT.
    IF LS_CDPAGE-ZZFLGUC = GC_CNS_X. "##########ON
      OPEN DATASET P_EFNAME IN TEXT MODE ENCODING UTF-8 FOR OUTPUT.
    ELSE.
      OPEN DATASET P_EFNAME IN LEGACY TEXT MODE CODE PAGE P_OCDPG
                   FOR OUTPUT.
    ENDIF.
    IF SY-SUBRC <> 0.
      MESSAGE E604(ZHRBPJP) INTO EV_MESSAGE.
      "#####OPEN########'.
      EXIT.
    ENDIF.

* #########
    LOOP AT IT_E_BUFFER INTO LS_BUFFER.
      TRANSFER LS_BUFFER-CONTENT TO P_EFNAME.
    ENDLOOP.

* ########
    CLOSE DATASET P_EFNAME.
    IF SY-SUBRC <> 0.
      MESSAGE E613(ZHRBPJP) INTO EV_MESSAGE.
      " ##################
    ELSE.
      MESSAGE S003(ZHRBPJP) INTO EV_MESSAGE.
      " ###############
    ENDIF.
  ENDCATCH.

  IF SY-SUBRC <> 0.
    MESSAGE E635(ZHRBPJP) INTO EV_MESSAGE.
    " #######################
    EXIT.
  ENDIF.

ENDFORM.                    " DOWNLOAD_SERVER_FILE
*&---------------------------------------------------------------------*
*&      Form  CONTROL_INPUT_FIELD
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
FORM CONTROL_INPUT_FIELD .

  FIELD-SYMBOLS: <FS_FIELD_VALUE> TYPE ANY.

  LOOP AT SCREEN.
    IF  P_EFILE IS INITIAL
    AND ( SCREEN-NAME = 'P_EPC'
    OR    SCREEN-NAME = 'P_ESERV'
    OR    SCREEN-NAME = 'P_EFNAME'
    OR    SCREEN-NAME = 'P_OCDPG' ).
      SCREEN-INPUT = '0'.                       "####
      ASSIGN (SCREEN-NAME) TO <FS_FIELD_VALUE>.
      CHECK <FS_FIELD_VALUE> IS ASSIGNED.
      CLEAR <FS_FIELD_VALUE>.                   "#####
    ELSE.
      SCREEN-INPUT = '1'.                       "###
    ENDIF.

    MODIFY SCREEN.
  ENDLOOP.

ENDFORM.                    " CONTROL_INPUT_FIELD
*&---------------------------------------------------------------------*
*&      Form  INIT
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
*      -->IV_FLG_READ  ###############
*      <->XT_CDPAGE    ##########
*      <--EV_CDPAGE    ######
*----------------------------------------------------------------------*
FORM INIT "USING    VALUE(IV_FLG_READ)
          CHANGING XT_CDPAGE TYPE TT_CDPAGE
                   EV_CDPAGE.

  DATA: LS_CDPAGE TYPE TYP_CDPAGE.

  SELECT * FROM ZHRBPJPT_CDPAGE INTO TABLE XT_CDPAGE.

*  IF IV_FLG_READ IS NOT INITIAL.
  READ TABLE XT_CDPAGE WITH KEY ZZFLGCP = GC_CNS_X INTO LS_CDPAGE.
  IF SY-SUBRC = 0.
    EV_CDPAGE = LS_CDPAGE-CPCODEPAGE.
  ELSE.
    MESSAGE I607(ZHRBPJP) WITH TEXT-004.
  ENDIF.
*  ENDIF.

ENDFORM.                    " INIT
*&---------------------------------------------------------------------*
*&      Form  GET_CODEPAGE_TEXT
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->IT_CDPAGE    ##########
*      -->IV_CDPAGE    ######
*      <--EV_CPTXT     ########
*----------------------------------------------------------------------*
FORM GET_CODEPAGE_TEXT  USING    VALUE(IT_CDPAGE) TYPE TT_CDPAGE
                                 VALUE(IV_CDPAGE)
                        CHANGING EV_CPTXT.

  DATA: LS_CDPAGE TYPE ZHRBPJPT_CDPAGE.

  CLEAR: LS_CDPAGE,
         EV_CPTXT.

  IF IV_CDPAGE IS NOT INITIAL.
    READ TABLE IT_CDPAGE WITH KEY CPCODEPAGE = IV_CDPAGE
               INTO LS_CDPAGE.

*    SELECT SINGLE CPCOMMENT FROM TCP00
*                  INTO (LV_CPCOMMENT)
*                  WHERE CPCODEPAGE = IV_CDPAGE.
    EV_CPTXT = LS_CDPAGE-CPCOMMENT.
  ENDIF.

ENDFORM.                    " GET_CODEPAGE_TEXT
*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       #############
*----------------------------------------------------------------------*
*      -->IT_CDPAGE     ##########
*      -->IV_CDPAGE     ######
*      -->IV_SERV       #########
*      -->IV_FIELD_NAME #######
*      <--EV_CDPAGE     ######
*----------------------------------------------------------------------*
FORM CHECK_PARAMETERS  USING    VALUE(IT_CDPAGE) TYPE TT_CDPAGE
                                VALUE(IV_CDPAGE)
                                VALUE(IV_SERV)
                                VALUE(IV_FIELD_NAME)
                       CHANGING EV_CDPAGE.

  DATA: LS_CDPAGE TYPE TYP_CDPAGE.

  IF IV_CDPAGE IS INITIAL.
    READ TABLE IT_CDPAGE WITH KEY ZZFLGCP = GC_CNS_X INTO LS_CDPAGE.
    EV_CDPAGE = LS_CDPAGE-CPCODEPAGE.
  ELSE.
    READ TABLE IT_CDPAGE WITH KEY CPCODEPAGE = IV_CDPAGE
                         INTO LS_CDPAGE
                         BINARY SEARCH.
    IF SY-SUBRC <> 0.
      SET CURSOR FIELD IV_FIELD_NAME.
      MESSAGE E609(ZHRBPJP) WITH TEXT-003.
      " ################
    ENDIF.

    IF  IV_SERV = GC_CNS_X
    AND LS_CDPAGE-ZZFLGSV <> GC_CNS_X. "########ON
      SET CURSOR FIELD IV_FIELD_NAME.
      MESSAGE E633(ZHRBPJP).
    ENDIF.
  ENDIF.

ENDFORM.                    " CHECK_PARAMETERS
