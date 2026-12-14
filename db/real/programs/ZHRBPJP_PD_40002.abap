*&---------------------------------------------------------------------*
*&  Report      ZHRBPJP_PD_40002
*&---------------------------------------------------------------------*
*&#########/####(###)
*&#######ATSUSHI HANZAWA
*&#######2005/06/01
*&#######
*&#######
*&---------------------------------------------------------------------*
*&######&
*&######################/########
*&
*&---------------------------------------------------------------------*
*&#####
*&##########################
*&###  2005/06/01               A.HANZAWA
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PD_40002 NO STANDARD PAGE HEADING
                         LINE-SIZE 170
                         LINE-COUNT 58.

*&---------------------------------*
* ### ###
*----------------------------------*
* ###################
TYPES: BEGIN OF TYP_BUFFER,
         CONTENT(1024) TYPE C,
       END   OF TYP_BUFFER,
       TT_BUFFER TYPE STANDARD TABLE OF TYP_BUFFER.

* ################
TYPES: BEGIN OF TYP_RECORD,
         PERNR(8)      TYPE C,        " #####
         OTYPE(2)      TYPE C,        " #########
         OBJID(8)      TYPE C,        " ######ID
         BEGDA(8)      TYPE C,        " #####
         ENDDA(8)      TYPE C,        " #####
         RATING(4)     TYPE C,        " ####
       END OF TYP_RECORD,
       TT_RECORD TYPE STANDARD TABLE OF TYP_RECORD.

* #######
TYPES: BEGIN OF TYP_OUTPUT,
         SEQNR(4) TYPE N,
         PERNR         TYPE P0000-PERNR,    " #####
         OTYPE         TYPE HRP1000-OTYPE,  " #########
         OBJID         TYPE HRP1000-OBJID,  " ######ID
         BEGDA         TYPE D,              " #####
         ENDDA         TYPE D,              " #####
         STEXT         TYPE HRP1000-STEXT,  " ########
         RATING        TYPE T77SP-RATING,   " ####
         MESSAGE(100)  TYPE C,              " #####
       END   OF TYP_OUTPUT,
       TT_OUTPUT TYPE STANDARD TABLE OF TYP_OUTPUT.

* ###########
TYPES: TT_ADD TYPE STANDARD TABLE OF BAPIQUALIFIC_TAB.

* #############
TYPES: TYP_CDPAGE TYPE ZHRBPJPT_CDPAGE,
       TT_CDPAGE TYPE STANDARD TABLE OF TYP_CDPAGE.

*&---------------------------------*
* ###### ###
*----------------------------------*
* ###################
DATA: GT_BUFFER TYPE TT_BUFFER,
*---- ###################
      GT_RECORD  TYPE TT_RECORD,
*---- #######
      GT_OUTPUT    TYPE TT_OUTPUT,
* #############
      GT_CDPAGE      TYPE TT_CDPAGE.

*&---------------------------------*
* ## ###
*----------------------------------*
DATA: GV_MESSAGE(100) TYPE C.

*&---------------------------------*
* ### ###
*----------------------------------*
DATA: GV_FLG_H      TYPE C.     " ###########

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
    GC_CNS_X             TYPE C       VALUE 'X',
    GC_FILETYPE(10)      TYPE C       VALUE 'ASC',
    GC_PLVAR             TYPE PLVAR   VALUE '01',
    GC_OTYPE_P           TYPE OTYPE   VALUE 'P',
    GC_CHAR(4)           TYPE C       VALUE 'CHAR',
    GC_FIELD_CP(8)       TYPE C       VALUE 'P_CDPAGE'.

*&---------------------------------*
*#######
*----------------------------------*
* ########
INCLUDE ZHRBPJPIN_00001.

*&---------------------------------*
* ##### ###
*----------------------------------*
*  ####
SELECTION-SCREEN BEGIN OF BLOCK A WITH FRAME TITLE TEXT-S01.

*##########PC OR R/3#####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(20)  TEXT-S03.             "########

*#######PC
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS P_PC RADIOBUTTON GROUP RA_U DEFAULT 'X' USER-COMMAND UC1.
SELECTION-SCREEN COMMENT (16) FOR FIELD P_PC.
" ######PC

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
SELECTION-SCREEN COMMENT (20) FOR FIELD P_CDPAGE.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_CDPAGE TYPE CPCODEPAGE OBLIGATORY MODIF ID CDP
                     MATCHCODE OBJECT ZHRBPJPT_H_CDPAGE.
SELECTION-SCREEN COMMENT 40(50) P_CPTXT FOR FIELD P_CDPAGE MODIF ID CDP.
SELECTION-SCREEN END   OF LINE.

SELECTION-SCREEN END OF BLOCK A.

* ######
SELECTION-SCREEN BEGIN OF BLOCK BL_OP WITH FRAME TITLE TEXT-S02.

* #####
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT (10) FOR FIELD P_TEST.
SELECTION-SCREEN POSITION POS_LOW.
PARAMETERS: P_TEST AS CHECKBOX DEFAULT 'X'.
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
  PERFORM INIT USING    GC_CNS_X
               CHANGING GT_CDPAGE
                        P_CDPAGE.

*&---------------------------------------------------------------------*
*&  ######
*----------------------------------------------------------------------*
* ##########F4###
AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_IFILE.
  PERFORM GET_FILENAME     CHANGING P_IFILE.

AT SELECTION-SCREEN OUTPUT.
* ##########
  PERFORM GET_CODEPAGE_TEXT USING    GT_CDPAGE
                                     P_CDPAGE
                            CHANGING P_CPTXT.

AT SELECTION-SCREEN.
* #############
  PERFORM CHECK_PARAMETERS USING GT_CDPAGE
                                 P_CDPAGE
                                 P_SERV
                                 GC_FIELD_CP.
*&---------------------------------------------------------------------*
*&  #####
*----------------------------------------------------------------------*
START-OF-SELECTION.
  GV_FLG_H = GC_CNS_X.
* ###########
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

  IF GV_MESSAGE IS INITIAL.
*    ########(TAB###)
    PERFORM EDIT_IFILE USING    GT_BUFFER
                       CHANGING GT_RECORD.
*   #########
    DESCRIBE TABLE GT_RECORD LINES GV_CNT_INP.

*   #######0####
    IF GV_CNT_INP <= 0.
      MESSAGE E605(ZHRBPJP) INTO GV_MESSAGE.
    ENDIF.

    IF GV_MESSAGE IS INITIAL.
      CLEAR GV_FLG_H.
*     ######
      PERFORM UPDATE_DATA USING    GT_RECORD
                          CHANGING GT_OUTPUT
                                   GV_CNT_ERR
                                   GV_CNT_INS.

    ENDIF.
  ENDIF.
*&--------------------------------------------------------------------*
*####
*---------------------------------------------------------------------*
END-OF-SELECTION.

  IF GV_MESSAGE IS NOT INITIAL.
    WRITE /001 GV_MESSAGE.
    EXIT.
  ENDIF.

* ######
  PERFORM WRITE_DATA USING GT_OUTPUT.

  NEW-PAGE.
  GV_FLG_H = GC_CNS_X.
* ########
  PERFORM GD_WRITE_RESULT USING GV_CNT_INP
                                GV_CNT_ERR
                                GV_CNT_SKP
                                GV_CNT_INS
                                P_TEST.

*&--------------------------------------------------------------------*
*  TOP-OF-PAGE
*---------------------------------------------------------------------*
TOP-OF-PAGE.
* #####
  PERFORM GD_WRITE_HEADER.
  SKIP.
  IF GV_FLG_H <> GC_CNS_X.
    ULINE.
    FORMAT COLOR COL_HEADING INTENSIFIED ON.
    WRITE: /001(004) TEXT-H09,    " ##
            007(010) TEXT-H01,    " #####
            019(010) TEXT-H02,    " ObjectType
            031(008) TEXT-H03,    " ObjectID
            041(016) TEXT-H04,    " ########
            083(008) TEXT-H05,    " ####
            095(008) TEXT-H06,    " ####
            107(008) TEXT-H07,    " ####
            117(010) TEXT-H08,    " #####
            170      SPACE.
    ULINE.
  ENDIF.
*&---------------------------------------------------------------------*
*&      Form  GET_FILENAME
*&---------------------------------------------------------------------*
*       ##########F4###
*----------------------------------------------------------------------*
*      <--  EV_IFILE   #####(#######)
*----------------------------------------------------------------------*
FORM GET_FILENAME  CHANGING VALUE(EV_IFILE) TYPE RLGRAP-FILENAME.

* #########
  DATA: LV_TITLE        TYPE STRING,     "#########
        LV_FILENAME     TYPE STRING,     "#######
        LT_FILE_TAB     TYPE FILETABLE,  "#######(####)
        LV_FILE_NAME(1024)   TYPE C,     "#######
        LV_LEN               TYPE I,     "#######
        LV_RC           TYPE SY-SUBRC.   "#######

  MOVE TEXT-001 TO  LV_TITLE.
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
      MESSAGE S632(ZHRBPJP) WITH TEXT-E09.
      "#############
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
        P_CDPAGE TO LV_ENCODING.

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

  READ TABLE IT_CDPAGE WITH KEY CPCODEPAGE = P_CDPAGE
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
      OPEN DATASET IV_IFILE IN LEGACY TEXT MODE CODE PAGE P_CDPAGE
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
*       ########(######)
*----------------------------------------------------------------------*
*      -->IT_BUFFER  #######
*      <--ET_RECORD  #######
*----------------------------------------------------------------------*
FORM EDIT_IFILE  USING    VALUE(IT_BUFFER) TYPE TT_BUFFER
                 CHANGING ET_RECORD        TYPE TT_RECORD.

  DATA: LS_BUFFER TYPE TYP_BUFFER,
        LS_RECORD TYPE TYP_RECORD.

  LOOP AT IT_BUFFER INTO LS_BUFFER
                    WHERE CONTENT IS NOT INITIAL.
    SPLIT LS_BUFFER-CONTENT AT CL_ABAP_CHAR_UTILITIES=>HORIZONTAL_TAB
          INTO LS_RECORD-PERNR
               LS_RECORD-OTYPE
               LS_RECORD-OBJID
               LS_RECORD-BEGDA
               LS_RECORD-ENDDA
               LS_RECORD-RATING.
    APPEND LS_RECORD TO ET_RECORD.
    CLEAR LS_RECORD.
  ENDLOOP.

ENDFORM.                    " EDIT_IFILE
*&---------------------------------------------------------------------*
*&      Form  UPDATE_QUALIPROF
*&---------------------------------------------------------------------*
*       ######/#######
*----------------------------------------------------------------------*
*      -->EV_SEQNR     ##
*      -->EV_MESSAGE   #####
*      <--ET_OUTPUT    ###########
*      <->XS_EDIT      #########
*      <--EV_CNT_ERR   #####
*      <--EV_CNT_INS   ######
*----------------------------------------------------------------------*
FORM UPDATE_QUALIPROF USING    VALUE(IV_SEQNR)   TYPE N
                               VALUE(IV_MESSAGE) TYPE C
                      CHANGING ET_OUTPUT         TYPE TT_OUTPUT
                               XS_EDIT           TYPE TYP_OUTPUT
                               XV_CNT_ERR        TYPE I
                               XV_CNT_INS        TYPE I.

  DATA: LT_ADD    TYPE TT_ADD,
        LS_ADD    TYPE BAPIQUALIFIC_TAB,
        LT_DEL    TYPE STANDARD TABLE OF BAPIQUALIFIC_TAB,
        LV_SOBID  TYPE BAPIQUALIFIC-SOBID,  " #####
        LS_RETURN TYPE BAPIRETURN1.        " #############

  CLEAR LS_RETURN.

* ##############
  MOVE-CORRESPONDING XS_EDIT TO LS_ADD.
  LS_ADD-OBJ_ID = XS_EDIT-OBJID.
  APPEND LS_ADD TO LT_ADD.

  LV_SOBID = XS_EDIT-PERNR.

* ##
  CALL FUNCTION 'BAPI_QUALIPROF_CHANGE'
    EXPORTING
      PLVAR                = GC_PLVAR      "01:#######
      OTYPE                = GC_OTYPE_P    "P:###
      SOBID                = LV_SOBID
    IMPORTING
      RETURN               = LS_RETURN
    TABLES
      PROFILE_ADD          = LT_ADD
      PROFILE_DELETE       = LT_DEL
*     ERR_PROFILE          =
*     CHANGE_PROFILE       =
            .

  IF LS_RETURN-TYPE <> 'S'.  "####
    XV_CNT_ERR = XV_CNT_ERR + 1.
    XS_EDIT-MESSAGE = LS_RETURN-MESSAGE.
    XS_EDIT-SEQNR = IV_SEQNR.
    APPEND XS_EDIT TO ET_OUTPUT.

  ELSE.
    XV_CNT_INS = XV_CNT_INS + 1.
    IF NOT P_LIST IS INITIAL.
      XS_EDIT-MESSAGE = IV_MESSAGE.
      XS_EDIT-SEQNR = IV_SEQNR.
      APPEND XS_EDIT TO ET_OUTPUT.
    ENDIF.
  ENDIF.

ENDFORM.                    " update_QUALIPROF
*&---------------------------------------------------------------------*
*&      Form  CHECK_DATA
*&---------------------------------------------------------------------*
*       #######
*----------------------------------------------------------------------*
*      -->IS_RECORD    ###############
*      <->XS_EDIT      ###########
*      <--EV_FLG_ERR   ######
*      <--EV_MESSAGE   ########
*----------------------------------------------------------------------*
FORM CHECK_DATA  USING    VALUE(IS_RECORD) TYPE TYP_RECORD
                 CHANGING XS_EDIT          TYPE TYP_OUTPUT
                          EV_FLG_ERR       TYPE C
                          EV_MESSAGE       TYPE C.

  DATA: LV_STATE         TYPE P0000-STAT2,
        LV_PERNR         TYPE P0003-PERNR,
        LV_ENDDA         TYPE D,
        LV_DATE(10) TYPE C.

* #########
  PERFORM CHECK_INIT_NUM USING    IS_RECORD-PERNR
                                  TEXT-E01
                         CHANGING EV_FLG_ERR
                                  EV_MESSAGE.
  IF EV_FLG_ERR IS NOT INITIAL.
    EXIT.
  ENDIF.

  XS_EDIT-PERNR = IS_RECORD-PERNR.

* ###########
* ###########
  SELECT SINGLE PERNR FROM PA0003
    INTO (LV_PERNR)
    WHERE PERNR = XS_EDIT-PERNR.
  IF SY-SUBRC <> 0.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E606(ZHRBPJP) WITH TEXT-E01 INTO EV_MESSAGE.
    " ############
    EXIT.
  ENDIF.

* #############
  IF IS_RECORD-OTYPE IS INITIAL.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E609(ZHRBPJP_PA) WITH TEXT-E04 INTO EV_MESSAGE.
    " ###################
    EXIT.
  ENDIF.

* ######ID####
  PERFORM CHECK_INIT_NUM USING    IS_RECORD-OBJID
                                  TEXT-E05
                         CHANGING EV_FLG_ERR
                                  EV_MESSAGE.
  IF EV_FLG_ERR IS NOT INITIAL.
    EXIT.
  ENDIF.

* #########
  PERFORM DATE_CHECK USING    IS_RECORD-BEGDA
                              TEXT-E02
                     CHANGING EV_FLG_ERR
                              EV_MESSAGE.
  IF EV_FLG_ERR IS NOT INITIAL.
    EXIT.
  ENDIF.

* #########
  PERFORM DATE_CHECK USING    IS_RECORD-ENDDA
                              TEXT-E03
                     CHANGING EV_FLG_ERR
                              EV_MESSAGE.
  IF EV_FLG_ERR IS NOT INITIAL.
    EXIT.
  ENDIF.

  XS_EDIT-OTYPE = IS_RECORD-OTYPE.
  XS_EDIT-OBJID = IS_RECORD-OBJID.
  XS_EDIT-BEGDA = IS_RECORD-BEGDA.
  XS_EDIT-ENDDA = IS_RECORD-ENDDA.

* ##/########
  SELECT SINGLE ENDDA STEXT "OBJID BEGDA ENDDA STEXT
         INTO (LV_ENDDA, XS_EDIT-STEXT)
         FROM HRP1000
         WHERE PLVAR = GC_PLVAR
         AND   OTYPE = XS_EDIT-OTYPE
         AND   OBJID = XS_EDIT-OBJID
         AND   BEGDA <= XS_EDIT-BEGDA
         AND   ENDDA >= XS_EDIT-BEGDA.
  IF SY-SUBRC <> 0.
    EV_FLG_ERR = GC_CNS_X.  "######ON
    MESSAGE E606(ZHRBPJP) WITH TEXT-E06 INTO EV_MESSAGE.
    " ##/#########
    EXIT.
  ENDIF.

  IF XS_EDIT-ENDDA > LV_ENDDA.
    WRITE LV_ENDDA TO LV_DATE.
    CONCATENATE LV_DATE TEXT-W01 INTO EV_MESSAGE.
  ENDIF.

* ########
  PERFORM CHECK_INIT_NUM USING    IS_RECORD-RATING
                                  TEXT-E08
                         CHANGING EV_FLG_ERR
                                  EV_MESSAGE.
  IF EV_FLG_ERR IS NOT INITIAL.
    EXIT.
  ENDIF.

  XS_EDIT-RATING = IS_RECORD-RATING.

* ##########
  SELECT SINGLE STAT2
    FROM  PA0000  INTO  LV_STATE
    WHERE PERNR   =  XS_EDIT-PERNR
    AND   BEGDA  <=  XS_EDIT-BEGDA
    AND   ENDDA  >=  XS_EDIT-BEGDA.

  IF SY-SUBRC = 0 .
    IF  LV_STATE = '0'.
      EV_FLG_ERR = GC_CNS_X.  "######ON
      MESSAGE E606(ZHRBPJP) WITH TEXT-E07 INTO EV_MESSAGE.
      " ############
    ENDIF.
  ELSE.
    EV_FLG_ERR = GC_CNS_X.  "######ON
    MESSAGE E606(ZHRBPJP) WITH TEXT-E07 INTO EV_MESSAGE.
    " ############
  ENDIF.

ENDFORM.                    " CHECK_DATA
*&---------------------------------------------------------------------*
*&      Form  UPDATE_DATA
*&---------------------------------------------------------------------*
*       ##/######
*----------------------------------------------------------------------*
*      -->IT_RECORD          ###########
*      <--ET_OUTPUT          #######
*      <->XV_CNT_ERR         #####
*      <->XV_CNT_INS         ######
*----------------------------------------------------------------------*
FORM UPDATE_DATA  USING    VALUE(IT_RECORD) TYPE TT_RECORD
                  CHANGING ET_OUTPUT        TYPE TT_OUTPUT
                           XV_CNT_ERR       TYPE I
                           XV_CNT_INS       TYPE I.

  DATA: LS_RECORD        TYPE TYP_RECORD,
        LS_EDIT          TYPE TYP_OUTPUT,
        LV_SEQNR(4)      TYPE N,
        LV_FLG_ERR       TYPE C,
        LV_LIST_MSG(100) TYPE C.

  LOOP AT IT_RECORD INTO LS_RECORD.
    CLEAR: LS_EDIT,
           LV_FLG_ERR,
           LV_LIST_MSG.

    LV_SEQNR = LV_SEQNR + 1.

*   #######
    PERFORM CHECK_DATA USING    LS_RECORD
                       CHANGING LS_EDIT
                                LV_FLG_ERR
                                LV_LIST_MSG.
    IF LV_FLG_ERR IS NOT INITIAL.
      XV_CNT_ERR = XV_CNT_ERR + 1.
      MOVE-CORRESPONDING LS_RECORD TO LS_EDIT.
      LS_EDIT-SEQNR = LV_SEQNR.
      LS_EDIT-MESSAGE = LV_LIST_MSG.
      APPEND LS_EDIT TO ET_OUTPUT.
      CONTINUE.
    ELSEIF P_TEST IS NOT INITIAL
    AND    P_LIST IS NOT INITIAL.
      MOVE-CORRESPONDING LS_RECORD TO LS_EDIT.
      LS_EDIT-SEQNR = LV_SEQNR.
      LS_EDIT-MESSAGE = LV_LIST_MSG.
      APPEND LS_EDIT TO ET_OUTPUT.
      CONTINUE.
    ENDIF.

*-- ###########
    CHECK P_TEST IS INITIAL.

*-- ######/#######
    PERFORM UPDATE_QUALIPROF USING    LV_SEQNR
                                      LV_LIST_MSG
                             CHANGING ET_OUTPUT
                                      LS_EDIT
                                      XV_CNT_ERR
                                      XV_CNT_INS.
  ENDLOOP.

ENDFORM.                    " UPDATE_DATA
*&---------------------------------------------------------------------*
*&      Form  WRITE_DATA
*&---------------------------------------------------------------------*
*       ######
*----------------------------------------------------------------------*
*      -->IT_OUTPUT  #######
*----------------------------------------------------------------------*
FORM WRITE_DATA  USING    VALUE(IT_OUTPUT) TYPE TT_OUTPUT.

  DATA: LS_OUTPUT TYPE TYP_OUTPUT.

  FORMAT COLOR COL_NORMAL INTENSIFIED OFF.

  LOOP AT IT_OUTPUT INTO LS_OUTPUT.

    WRITE: /001(004) LS_OUTPUT-SEQNR,      " ##
            007(008) LS_OUTPUT-PERNR,      " #####
            019(002) LS_OUTPUT-OTYPE,      " #########
            031(008) LS_OUTPUT-OBJID,      " ######ID
            041(040) LS_OUTPUT-STEXT,      " ########
            083(010) LS_OUTPUT-BEGDA,      " #####
            095(010) LS_OUTPUT-ENDDA,      " #####
            107(004) LS_OUTPUT-RATING,     " ####
            117(053) LS_OUTPUT-MESSAGE.    " #####

*   ###57##########
    IF SY-LINNO > 57.
      NEW-PAGE.
    ENDIF.

  ENDLOOP.

  FORMAT COLOR COL_BACKGROUND INTENSIFIED ON.

ENDFORM.                    " WRITE_DATA
*&---------------------------------------------------------------------*
*&      Form  DATE_CHECK
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*      -->IV_DATE     ##
*      -->IV_TEXT     #######
*      <--EV_FLG_ERR  ######
*      <--EV_MESSAGE  ########
*----------------------------------------------------------------------*
FORM DATE_CHECK  USING    VALUE(IV_DATE)  TYPE C
                          VALUE(IV_TEXT)  TYPE C
                 CHANGING EV_FLG_ERR      TYPE C
                          EV_MESSAGE      TYPE C.

  DATA: LV_DATE  TYPE D,
        LV_HTYPE TYPE DD01V-DATATYPE. " NUMERIC_CHECK#

  PERFORM NUMERIC_CHECK USING    IV_DATE
                        CHANGING LV_HTYPE.
  IF LV_HTYPE = GC_CHAR.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E607(ZHRBPJP_PA) WITH IV_TEXT INTO EV_MESSAGE.
    " &################
    EXIT.
  ENDIF.

  LV_DATE = IV_DATE.

  CALL FUNCTION 'DATE_CHECK_PLAUSIBILITY'
    EXPORTING
      DATE                      = LV_DATE
    EXCEPTIONS
      PLAUSIBILITY_CHECK_FAILED = 1
      OTHERS                    = 2.
  IF SY-SUBRC <> 0.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E616(ZHRBPJP) INTO EV_MESSAGE.
    " ##############
  ENDIF.

ENDFORM.                    " DATE_CHECK
*&---------------------------------------------------------------------*
*&      Form  CHECK_INIT_NUM
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*      -->IV_DATA     #####
*      -->IV_TEXT     #######
*      <--EV_FLG_ERR  ######
*      <--EV_MESSAGE  ########
*----------------------------------------------------------------------*
FORM CHECK_INIT_NUM  USING    VALUE(IV_DATA) TYPE C
                              VALUE(IV_TEXT) TYPE C
                     CHANGING EV_FLG_ERR     TYPE C
                              EV_MESSAGE     TYPE C.

  DATA: LV_HTYPE TYPE DD01V-DATATYPE. " NUMERIC_CHECK#

* ######
  IF IV_DATA IS INITIAL.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E609(ZHRBPJP_PA) WITH IV_TEXT INTO EV_MESSAGE.
    " &##########
    EXIT.
  ENDIF.

* ######
  PERFORM NUMERIC_CHECK USING    IV_DATA
                        CHANGING LV_HTYPE.
  IF LV_HTYPE = GC_CHAR.
    EV_FLG_ERR = GC_CNS_X.
    MESSAGE E607(ZHRBPJP_PA) WITH IV_TEXT INTO EV_MESSAGE.
    " &################
    EXIT.
  ENDIF.

ENDFORM.                    " CHECK_INIT_NUM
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
      STRING_IN = IV_DATA_IN
    IMPORTING
      HTYPE     = EV_HTYPE.

ENDFORM.                    " NUMERIC_CHECK
*&---------------------------------------------------------------------*
*&      Form  INIT
*&---------------------------------------------------------------------*
*       #####
*----------------------------------------------------------------------*
*      -->IV_FLG_READ  ###############
*      <->XT_CDPAGE    ##########
*      <--EV_CDPAGE    ######
*----------------------------------------------------------------------*
FORM INIT USING    VALUE(IV_FLG_READ)
          CHANGING XT_CDPAGE TYPE TT_CDPAGE
                   EV_CDPAGE.

  DATA: LS_CDPAGE TYPE TYP_CDPAGE.

  SELECT * FROM ZHRBPJPT_CDPAGE INTO TABLE XT_CDPAGE.

  IF IV_FLG_READ IS NOT INITIAL.
    READ TABLE XT_CDPAGE WITH KEY ZZFLGCP = GC_CNS_X INTO LS_CDPAGE.
    IF SY-SUBRC = 0.
      EV_CDPAGE = LS_CDPAGE-CPCODEPAGE.
    ELSE.
      MESSAGE I607(ZHRBPJP) WITH TEXT-003.
    ENDIF.
  ENDIF.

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

*  DATA: LV_CPCOMMENT TYPE TCP00-CPCOMMENT.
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
*----------------------------------------------------------------------*
FORM CHECK_PARAMETERS  USING    VALUE(IT_CDPAGE) TYPE TT_CDPAGE
                                VALUE(IV_CDPAGE)
                                VALUE(IV_SERV)
                                VALUE(IV_FIELD_NAME).

  DATA: LS_CDPAGE TYPE TYP_CDPAGE.

  READ TABLE IT_CDPAGE WITH KEY CPCODEPAGE = IV_CDPAGE
                       INTO LS_CDPAGE
                       BINARY SEARCH.
  IF SY-SUBRC <> 0.
    SET CURSOR FIELD IV_FIELD_NAME.
    MESSAGE E609(ZHRBPJP) WITH TEXT-002.
    " #################
  ENDIF.

  IF  IV_SERV = GC_CNS_X
  AND LS_CDPAGE-ZZFLGSV <> GC_CNS_X. "########ON
    SET CURSOR FIELD IV_FIELD_NAME.
    MESSAGE E633(ZHRBPJP).
  ENDIF.

ENDFORM.                    " CHECK_PARAMETERS
