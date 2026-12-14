*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PY_00005
*&
*&---------------------------------------------------------------------*
*& ###################
*& ###    #YASUKO SATO
*& ####  #2003/12/05
*& ####  #
*& ####  #
*&---------------------------------------------------------------------*
*& ####&
*&   1.#########(######)################
*&     #####
*&   2.#############'0'(##)##########
*&     ###################(#######)####
*&     ##########
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2003/12/05              Y.SATO
*& #001  2004/07/15  VISK900098  Y.MACHIDA ###########
*& #002  2004/07/16  VISK900098  Y.MACHIDA ############
*& #003  2004/07/20  VISK900098  Y.MACHIDA ########
*& #004  2004/09/02  VISK900098  Y.MACHIDA ######
*& #005  2005/02/01  VISK900406  A.HANZAWA ##########
*&                                         ##PGM:RPCUEMJ0####
*&                                         ####
*& #101  2005/10/01  VISK900691  K.Ikutaya  Unicode##
*& #102  2006/03/20  UE4K900197  Y.NAGASAKU ###########
*&                                          ##########
*&---------------------------------------------------------------------*
REPORT ZHRBPJP_PY_00005 NO STANDARD PAGE HEADING
                        LINE-SIZE   132
                        LINE-COUNT   65
                        USING DATABASE PNPCE.

*&---------------------------------------------------------------------*
*  INCLUDE
*&---------------------------------------------------------------------*
* #####
INCLUDE ZHRBPJPIN_30006.

*&---------------------------------*
* ## ###
*----------------------------------*
CONSTANTS:
*  #####
  GC_FORM(22)               TYPE C VALUE 'ZHRBPJPSF_PY_00003'.

*&---------------------------------*
* ##### ###
*----------------------------------*
* ####
* ###
SELECTION-SCREEN BEGIN OF BLOCK SEL_DATUM
                 WITH FRAME TITLE TEXT-009.
SELECT-OPTIONS: SO_RDATE FOR SY-DATUM NO-EXTENSION.
SELECTION-SCREEN END   OF BLOCK SEL_DATUM.

* ######
SELECTION-SCREEN BEGIN OF BLOCK SEL_FORM WITH FRAME TITLE TEXT-008.
* #####
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS: P_LIST RADIOBUTTON GROUP G1 DEFAULT 'X'.
SELECTION-SCREEN COMMENT 4(10) FOR FIELD P_LIST.
SELECTION-SCREEN END OF LINE.

* ######
SELECTION-SCREEN BEGIN OF LINE.
PARAMETERS: P_FORM RADIOBUTTON GROUP G1.
SELECTION-SCREEN COMMENT 4(16) FOR FIELD P_FORM.

SELECTION-SCREEN POSITION POS_LOW.
PARAMETER: P_FMTXT TYPE TDSFNAME DEFAULT GC_FORM.
SELECTION-SCREEN END   OF LINE.
SELECTION-SCREEN END   OF BLOCK SEL_FORM.

*&---------------------------------------------------------------------*
*  INCLUDE
*&---------------------------------------------------------------------*
INCLUDE ZHRBPJPIN_30002.            " ############

*&---------------------------------------------------------------------*
*  #####
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
INITIALIZATION.
*  ######
  PNPTIMED = GC_INIT_TIME.

* ##############
  PERFORM SET_INIT_DATE.

  CLEAR: GV_E_COUNT.
*&---------------------------------------------------------------------*
*  ######
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
* #########
  PERFORM CHECK_SCREEN.

*&---------------------------------------------------------------------*
*  LOAD-OF-PROGRAM
*----------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  PERFORM DO_NOTHING(SAPFP50P).

*&---------------------------------------------------------------------*
*  ####
*----------------------------------------------------------------------*
START-OF-SELECTION.

* ################
  GV_REPID = SY-REPID.
  PERFORM SET_NAME_FORMAT USING    GV_REPID
                          CHANGING GV_FORMAT.

* IT0559#########
  PERFORM GET_FLG_READ_0559 CHANGING GV_FLG_0559
                                     GV_FLG_ERR.

  IF GV_FLG_ERR IS NOT INITIAL.
    EXIT.
  ENDIF.

GET PERAS.
*  ###
  PERFORM INIT_INFOTYPES.

* ########
  PERFORM GET_LOST_NOTICE USING    GV_FORMAT
                          CHANGING GT_INTABL
                                   GT_ERT
                                   GS_INTABL
                                   GV_E_COUNT.
*  ######
  IF P2001 IS NOT INITIAL.
    APPEND LINES OF P2001 TO GT_P2001.
  ENDIF.

*&---------------------------------------------------------------------*
*####
*----------------------------------------------------------------------*
END-OF-SELECTION.

*  ###############
  IF GT_INTABL[] IS INITIAL.
    GV_FLG_ERR = GC_TRUE.
    PERFORM WRITE_NO_DATA.
  ENDIF.

*  GUI#########
  PERFORM SET_GUI_STATUS1 USING GV_FLG_ERR
                                GV_E_COUNT.
  IF GV_FLG_ERR IS INITIAL.
*   ##########
    PERFORM WRITE_LIST1 USING    GT_INTABL
                        CHANGING GS_INTABL
                                 GV_MARKFIELD.
  ENDIF.

*&---------------------------------------------------------------------*
*  TOP-OF-PAGE#
*----------------------------------------------------------------------*
TOP-OF-PAGE.
*  #########
  PERFORM TITLE.
  FORMAT COLOR COL_HEADING INTENSIFIED.
*  #####
  IF GV_FLG_ERR IS INITIAL.
    PERFORM WRITE_HEADER.
  ENDIF.

TOP-OF-PAGE DURING LINE-SELECTION.
*  #########
  PERFORM TITLE.
  FORMAT COLOR COL_HEADING INTENSIFIED.
*  #####(###########)
  IF  GV_FLG_ERR IS INITIAL
  AND GV_FLG_SFORM = GC_TRUE.
    PERFORM WRITE_HEADER2.
  ENDIF.

*&---------------------------------------------------------------------*
*  AT USER-COMMAND.#
*----------------------------------------------------------------------*
AT USER-COMMAND.
  REFRESH: GT_SFRESULT.
  CLEAR: GV_FLG_SFORM,
         GV_FLG_ERR,
         GV_MESSAGE.

  CASE SY-UCOMM.
    WHEN GC_LOS.
*     ###################
      IF P_FORM = GC_TRUE.
        PERFORM GET_MODULE_NAME USING    P_FMTXT
                                CHANGING GV_FLG_ERR
                                         GV_FNAME
                                         GV_MESSAGE.
      ENDIF.

      DO.
        SY-INDEX = SY-INDEX + 4.
        CLEAR: GV_MARKFIELD,
               GS_INTABL-PERNR.
        READ LINE SY-INDEX FIELD VALUE GV_MARKFIELD
                                       GS_INTABL-PERNR
                                 INTO  GV_PERNR.
        IF SY-SUBRC <> 0.
          EXIT.
        ENDIF.

        CHECK GV_PERNR IS NOT INITIAL.

*       ########
        IF P_LIST = GC_TRUE.
*         #####
          PERFORM  TRANSFERLIST USING GT_INTABL[]
                                      GV_PERNR
                                      GV_MARKFIELD.
          IF GV_MARKFIELD <> SPACE.
*           ########
            PERFORM IMPORT_CLUSTER USING    GT_INTABL[]
                                            GT_P2001[]
                                            GV_PERNR
                                            GV_FLG_0559
                                   CHANGING GT_SUBTAB
                                            GT_EVP
                                            GT_ERT
                                            GV_E_COUNT.
*           ####################
            PERFORM WRITE_LIST2 USING GT_INTABL[]
                                      GT_SUBTAB[]
                                      GV_PERNR.
          ENDIF.
*       #########
        ELSE.
          IF GV_MARKFIELD <> SPACE.
*           ########
            PERFORM IMPORT_CLUSTER USING    GT_INTABL[]
                                            GT_P2001
                                            GV_PERNR
                                            GV_FLG_0559
                                   CHANGING GT_SUBTAB
                                            GT_EVP
                                            GT_ERT
                                            GV_E_COUNT.
*           ##########
            PERFORM PRINT_DATA USING    GT_INTABL[]
                                        GT_SUBTAB[]
                                        GV_PERNR
                                        GV_FNAME
                                        GV_MARKFIELD
                               CHANGING GT_SFRESULT
                                        GV_FLG_SFORM
                                        GV_FLG_ERR
                                        GV_MESSAGE.
            IF GV_FLG_ERR IS NOT INITIAL.
              EXIT.
            ENDIF.
          ENDIF.
        ENDIF.

        CLEAR   GV_PERNR.
        REFRESH GT_SUBTAB.
      ENDDO.

*     ########: #######(CLOSE)
      IF GV_FLG_SFORM = GC_TRUE.
        PERFORM FORM_CLOSE CHANGING GV_FLG_ERR
                                    GV_MESSAGE.
      ENDIF.

*      GUI#########
      PERFORM SET_GUI_STATUS2 USING GV_E_COUNT.

      IF GV_FLG_ERR IS NOT INITIAL.
        SKIP 2.
        WRITE /05 GV_MESSAGE.
        EXIT.
      ENDIF.

      IF  P_FORM = GC_TRUE
      AND GT_SFRESULT IS NOT INITIAL.
*       ###############
        PERFORM WRITE_SF_RESULT USING GT_SFRESULT.
      ENDIF.

*   #########
    WHEN GC_ERR.
      PERFORM DISPLAY_ERROR_LIST USING GT_ERT[].

*   #########
    WHEN GC_MKAL.
      DO.
        CLEAR: GV_MARKFIELD.
        READ LINE SY-INDEX FIELD VALUE GV_MARKFIELD.
        IF SY-SUBRC = 0.
          GV_MARKFIELD = GC_TRUE.
          MODIFY LINE SY-INDEX FIELD VALUE GV_MARKFIELD.
        ELSE.
          EXIT.
        ENDIF.
      ENDDO.

*   ###########
    WHEN GC_MKLO.
      DO.
        CLEAR: GV_MARKFIELD.
        READ LINE SY-INDEX FIELD VALUE GV_MARKFIELD.
        IF SY-SUBRC = 0.
          GV_MARKFIELD = SPACE.
          MODIFY LINE SY-INDEX FIELD VALUE GV_MARKFIELD.
        ELSE.
          EXIT.
        ENDIF.
      ENDDO.

  ENDCASE.
*&---------------------------------------------------------------------*
*&      Form  get_lost_notice
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->IV_FORMAT  ######
*      <--ET_INTABL  #########
*      <--ET_ERT     #########
*      <--ES_INTABL  #########
*      <--EV_E_COUNT #######
*----------------------------------------------------------------------*
FORM GET_LOST_NOTICE USING    IV_FORMAT
                     CHANGING ET_INTABL TYPE TT_INTABL
                              ET_ERT    TYPE TT_ERT
                              ES_INTABL TYPE TYP_INTABL
                              EV_E_COUNT.

  DATA: LS_P0001       TYPE P0001,
        LV_PERSK       TYPE P0001-PERSK,
        LV_DATE_CHANGE TYPE D.

*  ######
  RP_PROVIDE_FROM_LAST P0001 SPACE PN-BEGDA PN-ENDDA.
  IF PNP-SW-FOUND <> GC_INFOTYPE_ENTRY_FOUND.
    REJECT.
  ENDIF.

*  ###########
  DATA: LP_SELECTION_DATE TYPE REF TO LCL_SEL_DATE_LOST_NOTICE.
  CREATE OBJECT LP_SELECTION_DATE
    EXPORTING IT_P0140 = P0140[]
              IV_EVAL_BEGDA = PN-BEGDA
              IV_EVAL_ENDDA = PN-ENDDA.

  IF  LP_SELECTION_DATE->LV_ACQUIRED IS INITIAL
  AND LP_SELECTION_DATE->LV_LI_LOST IS INITIAL.
    REJECT.
  ENDIF.

  IF NOT LP_SELECTION_DATE->LV_RETIRED IN SO_RDATE.
    REJECT.
  ENDIF.

*  ###########
  PERFORM P0000 CHANGING ES_INTABL.

*  ##########
  PERFORM SET_NONEED_UNEMP_CERT_FLAG
    USING    P0140[]
             P0000[]
             LP_SELECTION_DATE
    CHANGING ES_INTABL-NONEED_UNEMP_CERT.

*  ##########
  PERFORM GET_0140 USING    LP_SELECTION_DATE
                   CHANGING ES_INTABL.

*  ##############
  RP_PROVIDE_FROM_LAST P0001 SPACE
    LP_SELECTION_DATE->LV_RETIRED
    LP_SELECTION_DATE->LV_RETIRED.

  IF PNP-SW-FOUND = GC_INFOTYPE_ENTRY_FOUND.
    ES_INTABL-ORGEHF = P0001-ORGEH.
    ES_INTABL-BTRTLF = P0001-BTRTL.
    ES_INTABL-WERKSF = P0001-WERKS.
    ES_INTABL-PERSGF = P0001-PERSG.
    ES_INTABL-PERSKF = P0001-PERSK.
  ELSE.
    REJECT.
  ENDIF.

  LV_DATE_CHANGE = LP_SELECTION_DATE->LV_RETIRED.
*  2/29####
  IF LV_DATE_CHANGE+4(4) = GC_LEAP_YEAR_DAY.
    LV_DATE_CHANGE = LV_DATE_CHANGE - 1.
  ENDIF.
  LV_DATE_CHANGE(4) = LV_DATE_CHANGE(4) - 1.

*  ##########
  LV_PERSK = P0001-PERSK.
  LOOP AT P0001 INTO LS_P0001
                WHERE ENDDA >= LV_DATE_CHANGE
                AND   ENDDA <= LP_SELECTION_DATE->LV_RETIRED.
    IF LV_PERSK <> LS_P0001-PERSK.
      ES_INTABL-FLG_CHANGE = GC_TRUE.
    ENDIF.
  ENDLOOP.

*  ########
  PERFORM PERREAD_SOCIAL CHANGING ES_INTABL
                                  ET_ERT
                                  EV_E_COUNT.

*  #########
  PERFORM GET_STATUS2 CHANGING ET_ERT
                               ES_INTABL
                               EV_E_COUNT.

*  ########
  PERFORM EDIT_HIR_FIR CHANGING ES_INTABL-FIREDATE.

*  #######
  RP_PROVIDE_FROM_LAST
    P0002
    SPACE
    LP_SELECTION_DATE->LV_RETIRED
    LP_SELECTION_DATE->LV_RETIRED.

  IF PNP-SW-FOUND <> GC_INFOTYPE_ENTRY_FOUND.
    REJECT.
  ENDIF.

*  ###########
  PERFORM RE001P USING    P0001-WERKS
                          P0001-BTRTL
                          PERNR-PERNR
                 CHANGING ET_ERT
                          EV_E_COUNT.
*  ####
  PERFORM EDITNAME USING    IV_FORMAT
                            SY-LANGU
                            T001P-MOLGA
                            P0002
                   CHANGING ES_INTABL-NAME
                            ES_INTABL-KANA
                            ET_ERT
                            EV_E_COUNT.

  ES_INTABL-TITEL  = P0002-TITEL.  " ####
  ES_INTABL-GBDAT  = P0002-GBDAT.
  ES_INTABL-GESCH  = P0002-GESCH.

*  ############
  PERFORM RE0006 USING    LP_SELECTION_DATE->LV_RETIRED
                 CHANGING ES_INTABL.

*  ######
  PERFORM WORK_TIME USING    LP_SELECTION_DATE->LV_ACQUIRED
                    CHANGING ES_INTABL-WOSTD
                             ES_INTABL-SCHKZ.

*  ###########
  PERFORM WORK_TIME USING    LP_SELECTION_DATE->LV_RETIRED
                    CHANGING ES_INTABL-WOSTDN
                             ES_INTABL-SCHKZ.

  ES_INTABL-PERNR  = PERNR-PERNR.

  APPEND ES_INTABL TO ET_INTABL.

ENDFORM.                    " get_lost_notice
*&---------------------------------------------------------------------*
*&      Form  P0000
*&---------------------------------------------------------------------*
*       #########
*----------------------------------------------------------------------*
*      <--ES_INTABL  #########
*----------------------------------------------------------------------*
FORM P0000 CHANGING ES_INTABL TYPE TYP_INTABL.

  RP_READ_INFOTYPE PERNR-PERNR 0000 J000 GC_LOWDATE GC_HIGHDATE.
  CHECK: PNP-SW-FOUND = '1'.

  READ TABLE J000 WITH KEY STAT2 = '1'.
*  ###########
  IF SY-SUBRC = 0.
    PERFORM RET529T USING    J000-MASSN
                    CHANGING ES_INTABL-TEXT2.
    ES_INTABL-FLG3  = 'X'.
  ENDIF.

ENDFORM.                                                    " P0000
*&---------------------------------------------------------------------*
*&      Form  SET_NONEED_UNEMP_CERT_FLAG
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->IT_P0140  ##########TAB
*      -->IT_P0000  ######TAB
*      -->IP_SEL_DATE_LOST_NOTICE  #############
*      <--EV_IS_NONEED_UNEMP_CER   #########
*----------------------------------------------------------------------*
FORM SET_NONEED_UNEMP_CERT_FLAG
       USING
         VALUE(IT_P0140) TYPE TT_P0140
         VALUE(IT_P0000) TYPE TT_P0000
         VALUE(IP_SEL_DATE_LOST_NOTICE)
          TYPE REF TO LCL_SEL_DATE_LOST_NOTICE
       CHANGING
         EV_IS_NONEED_UNEMP_CERT TYPE FLAG.

  FIELD-SYMBOLS: <FS_P0000> TYPE P0000.

  SORT IT_P0000 BY ENDDA DESCENDING.
*  ################
  LOOP AT IT_P0000 ASSIGNING <FS_P0000>
    WHERE ENDDA >= IP_SEL_DATE_LOST_NOTICE->LV_LI_LOST
    AND   STAT2 =  GC_STAT2_ACTIVE.
    EXIT.
  ENDLOOP.

  IF SY-SUBRC = 0.
    EV_IS_NONEED_UNEMP_CERT = GC_TRUE.
    EXIT.
  ENDIF.

  SORT IT_P0140 BY ENDDA DESCENDING.

  FIELD-SYMBOLS <FS_P0140> TYPE P0140.
  LOOP AT IT_P0140 ASSIGNING <FS_P0140>
    WHERE
     ( SUBTY =  GC_SUBTYPE_EMPLOYMENT_INS )
    AND
     ( ENDDA BETWEEN IP_SEL_DATE_LOST_NOTICE->LV_ACQUIRED
                 AND IP_SEL_DATE_LOST_NOTICE->LV_RETIRED
    OR
       BEGDA BETWEEN IP_SEL_DATE_LOST_NOTICE->LV_ACQUIRED
                 AND IP_SEL_DATE_LOST_NOTICE->LV_RETIRED )
    AND
     ( NOT ( SIIID IN LCL_SIIID_ATTRIB=>LR_SIIID_NEEDS_UNEMP_CERT ) ).

    EXIT.
  ENDLOOP.

  IF SY-SUBRC = 0.
    EV_IS_NONEED_UNEMP_CERT = GC_TRUE.
  ENDIF.

ENDFORM.                    " SET_NONEED_UNEMP_CERT_FLAG
*&---------------------------------------------------------------------*
*&      Form  IMPORT_CLUSTER
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->IT_INTABL    ###############
*      -->IT_P2001     #############
*      -->IV_PERNR     #####
*      -->IV_FLG_0559  IT0559#######
*      <--ET_SUBTAB    ###########
*      <--ET_EVP       ############
*      <--ET_ERT       #########
*      <--EV_E_COUNT   #####
*----------------------------------------------------------------------*
FORM IMPORT_CLUSTER USING    VALUE(IT_INTABL)   TYPE TT_INTABL
                             VALUE(IT_P2001)    TYPE TT_P2001
                             VALUE(IV_PERNR)    TYPE PERNR-PERNR
                             VALUE(IV_FLG_0559) TYPE C
                    CHANGING ET_SUBTAB          TYPE TT_SUBTAB
                             XT_EVP             TYPE TT_EVP
                             ET_ERT             TYPE TT_ERT
                             EV_E_COUNT.

  DATA: LS_INTABL        TYPE TYP_INTABL,
        LS_SUBTAB        TYPE TYP_SUBTAB,
        LS_EVP           TYPE TS_EVP,
        LV_LI_EVAL_BEGDA TYPE PC261-FPBEG.

  READ TABLE IT_INTABL WITH KEY PERNR = IV_PERNR
                       INTO LS_INTABL.

*  ###########
  PERFORM GET_EVAL_PERIOD_BEGDA
    USING    IV_PERNR
             LS_INTABL-BEG
             LS_INTABL-PREBEG      " ###
             LS_INTABL-SIIID
    CHANGING LV_LI_EVAL_BEGDA.

  CD-KEY-PERNR = LS_INTABL-PERNR.
  RP-IMP-C2-CU.

  CALL FUNCTION 'CD_EVALUATION_PERIODS_J'
    EXPORTING
      FOR_PERIOD_BEGDA = LV_LI_EVAL_BEGDA
      FOR_PERIOD_ENDDA = GC_HIGHDATE
      PAY_TYPE         = SPACE
      PAY_IDENT        = SPACE
      STATUS           = 'A'
      WITH_OVERLAP     = SPACE
    TABLES
      EVPDIR           = XT_EVP
      RGDIR            = RGDIR
    EXCEPTIONS
      NO_RECORD_FOUND  = 1.

  IF SY-SUBRC = 1.
    EXIT.
  ENDIF.

* ####RJ##
  PERFORM CLUSTER_RJ USING    XT_EVP[]
                              IT_P2001[]
                              IV_FLG_0559
                     CHANGING LS_INTABL
                              ET_SUBTAB
                              ET_ERT
                              EV_E_COUNT.

ENDFORM.                    " IMPORT_CLUSTER
*&---------------------------------------------------------------------*
*&      Form  GET_EVAL_PERIOD_BEGDA
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      -->IV_PERNR                #####
*      -->IV_ACQUIRED_DATE        ###
*      -->IV_LAST_IN_OFFICE_DATE  ###
*      -->IV_SIIID                ######
*      <--EV_BEGDA                #########
*----------------------------------------------------------------------*
FORM GET_EVAL_PERIOD_BEGDA
       USING
         VALUE(IV_PERNR) TYPE PERNR-PERNR
         VALUE(IV_ACQUIRED_DATE) TYPE D
         VALUE(IV_LAST_IN_OFFICE_DATE) TYPE D
         VALUE(IV_SIIID) TYPE P0140-SIIID
       CHANGING
         EV_BEGDA TYPE PC261-FPBEG.

  DATA: LV_YEAR_BEFORE_ENDDA TYPE D.

*  ### 1 OR 2 ######
  PERFORM GET_DATE_YEAR_BEFORE
    USING    IV_LAST_IN_OFFICE_DATE
             IV_SIIID
    CHANGING LV_YEAR_BEFORE_ENDDA.

*  ###1#############
  IF LV_YEAR_BEFORE_ENDDA > IV_ACQUIRED_DATE.
    EV_BEGDA = LV_YEAR_BEFORE_ENDDA.
  ELSE.
    EV_BEGDA = IV_ACQUIRED_DATE.
  ENDIF.

*  ############
  PERFORM ADJUST_EVP_BEGDA_FOR_LEAVE
    USING    IV_PERNR
             IV_LAST_IN_OFFICE_DATE
    CHANGING EV_BEGDA.

ENDFORM.                    " get_eval_period_begda
*&---------------------------------------------------------------------*
*&      Form  get_date_year_before
*&---------------------------------------------------------------------*
*       1######
*----------------------------------------------------------------------*
*      -->IV_BASE_DATE          ##
*      -->IV_SIIID              ######
*      <--EV_DATE_YEAR_BEFORE   1####
*----------------------------------------------------------------------*
FORM GET_DATE_YEAR_BEFORE
       USING
         VALUE(IV_BASE_DATE)  TYPE D
         VALUE(IV_SIIID)
       CHANGING
         EV_DATE_YEAR_BEFORE TYPE D.

  DATA: LV_BASE_DATE TYPE D.

  LV_BASE_DATE = IV_BASE_DATE.

*  2/29####
  IF IV_BASE_DATE+4(4) = GC_LEAP_YEAR_DAY.
    LV_BASE_DATE = LV_BASE_DATE - 1.
  ENDIF.

*  ############
  IF IV_SIIID = GC_TANJIKAN
  OR IV_SIIID = GC_TANJIKAN_MENJO
  OR IV_SIIID = GC_TANKI.
    LV_BASE_DATE(4) = LV_BASE_DATE(4) - 2.
    EV_DATE_YEAR_BEFORE = LV_BASE_DATE.

*  #########
  ELSE.
    LV_BASE_DATE(4) = LV_BASE_DATE(4) - 1.
    EV_DATE_YEAR_BEFORE = LV_BASE_DATE.
  ENDIF.

ENDFORM.                    " get_date_year_before
*&---------------------------------------------------------------------*
*&      Form  TRANSFERLIST
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      -->IT_INTABL    #########
*      -->IV_PERNR     #####
*      -->IV_MARKFIELD ########
*----------------------------------------------------------------------*
FORM TRANSFERLIST USING VALUE(IT_INTABL) TYPE TT_INTABL
                        VALUE(IV_PERNR)  TYPE PERNR-PERNR
                        VALUE(IV_MARKFIELD).

  DATA: LS_INTABL   TYPE TYP_INTABL,
        LV_ADDRESS  TYPE RPLXXXJX-ADDRS,
        LV_ADDRESS2 TYPE RPLXXXJX-ADDRS.

  SORT IT_INTABL BY LBIMF .
  NEW-PAGE.
  LOOP AT IT_INTABL INTO LS_INTABL
                    WHERE PERNR = IV_PERNR.
*    ##########
    PERFORM GET_HEADER_DATA CHANGING LS_INTABL
                                     LV_ADDRESS.
*    #######
    PERFORM OFFICE_DATA USING LS_INTABL
                              LV_ADDRESS.
*    ##############
    PERFORM GET_EMP_OUT_DATA CHANGING LS_INTABL
                                      LV_ADDRESS2.
*    ########
    PERFORM EMPLOYEE USING LS_INTABL
                           LV_ADDRESS2
                           IV_MARKFIELD.
  ENDLOOP.

ENDFORM.                               " TRANSFERLIST
*&---------------------------------------------------------------------*
*&      Form  EMPLOYEE
*&---------------------------------------------------------------------*
*       ########
*----------------------------------------------------------------------*
*      -->IS_INTABL    #########
*      -->IV_ADDRESS2  #####
*      -->IV_MARKFIELD ########
*----------------------------------------------------------------------*
FORM EMPLOYEE USING VALUE(IS_INTABL) TYPE TYP_INTABL
                    VALUE(IV_ADDRESS2)
                    VALUE(IV_MARKFIELD).

  DATA: LV_RYAKU      TYPE LDERA-SHERA,
        LV_NEN(02),
        LV_TSUKI(02),
        LV_HI(02),
        LV_LENGTH     TYPE  P,
        LV_ADDRESS1   TYPE RPLXXXJX-ADDRS,
        LV_ADDRESS2   TYPE RPLXXXJX-ADDRS.

***** START(#101) ADD: 2005/10/01 K.Ikutaya
  DATA: LV_LINE_TEXT TYPE TYP_INTABL-ENTTXN,
        LV_LEST_TEXT TYPE TYP_INTABL-ENTTXN,
        LV_ERRFLG    TYPE C.
  CLEAR: LV_LINE_TEXT,
         LV_LEST_TEXT,
         LV_ERRFLG.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

*  1##
  WRITE:  / SY-VLINE NO-GAP.
  WRITE:    (14) TEXT-H17,          " #####   :
          16(8)  IS_INTABL-PERNR,
          56(24) TEXT-F05,          " ###### (###)  :
          81(25) IS_INTABL-ORGTX.
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  PERFORM SKIP.

*  2##
  WRITE: / SY-VLINE NO-GAP.
  WRITE:  (14)    TEXT-F07,         " #####   :
          16(40)  IS_INTABL-NAME   COLOR 5 NO-GAP,
          56(14)  TEXT-F06,         " ## (##)  :
          70(40)  IS_INTABL-KANA   COLOR 5 NO-GAP.
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  PERFORM SKIP.

*  3##
  WRITE:  / SY-VLINE NO-GAP.
  WRITE:   (14)     TEXT-F17,       " ##         :
           16(5)    IS_INTABL-TEXT  COLOR 5 NO-GAP,
           56(14)   TEXT-H18.       " ####     :

  PERFORM  CONVERT_WAREKI USING    IS_INTABL-GBDAT
                          CHANGING LV_RYAKU
                                   LV_NEN
                                   LV_TSUKI
                                   LV_HI.
  WRITE:    70(01) LV_RYAKU         COLOR 5 NO-GAP,
            71(01) SPACE            COLOR 5 NO-GAP,
            72(02) LV_NEN           COLOR 5 NO-GAP,
            74(01) TEXT-H37         COLOR 5 NO-GAP,
            75(02) LV_TSUKI         COLOR 5 NO-GAP,
            77(01) TEXT-H37         COLOR 5 NO-GAP,
            78(2)  LV_HI            COLOR 5 NO-GAP,
            90     SPACE.
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  PERFORM SKIP.

*  4##
  WRITE:  / SY-VLINE NO-GAP.
  WRITE:   TEXT-P12.              " * #########
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.

  WRITE:  / SY-VLINE NO-GAP.
  IF IS_INTABL-SIINR CS TEXT-H38.
    WRITE:  (14) TEXT-H13 ,       " ###### :
           16    IS_INTABL-SIINR       COLOR 5 NO-GAP.
  ELSE.
    WRITE:  (14) TEXT-H13 ,                            " ###### :
           16(4) IS_INTABL-SIINR(4)    COLOR 5 NO-GAP,
           20(1) TEXT-H38              COLOR 5 NO-GAP, " -
           21(6) IS_INTABL-SIINR+4(6)  COLOR 5 NO-GAP,
           27(1) TEXT-H38              COLOR 5 NO-GAP, " -
           28(1) IS_INTABL-SIINR+10(1) COLOR 5 NO-GAP.
  ENDIF.
  PERFORM  CONVERT_WAREKI USING    IS_INTABL-BEG
                          CHANGING LV_RYAKU
                                   LV_NEN
                                   LV_TSUKI
                                   LV_HI.
  WRITE:  56(14)  TEXT-H15,
          70(1)   LV_RYAKU           COLOR 5 NO-GAP,
          71(1)   SPACE              COLOR 5 NO-GAP,
          72(02)  LV_NEN             COLOR 5 NO-GAP,
          74(01)  TEXT-H37           COLOR 5 NO-GAP,
          75(02)  LV_TSUKI           COLOR 5 NO-GAP,
          77(01)  TEXT-H37           COLOR 5 NO-GAP,
          78(2)   LV_HI              COLOR 5 NO-GAP.
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  PERFORM SKIP.

*  5##
  WRITE:  / SY-VLINE NO-GAP.
  WRITE:   (14)     TEXT-F10,        " ####/##:
           16(40)   IS_INTABL-ENTTX    COLOR 5 NO-GAP,
           56(14)   TEXT-F08,        " ###### :
           70(20)   IS_INTABL-SCITX    COLOR 5 NO-GAP.
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  PERFORM SKIP.

  WRITE : / SY-VLINE NO-GAP.
  WRITE : TEXT-P14.                  " * #######
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
*  6##
  WRITE : / SY-VLINE NO-GAP.
  WRITE :  (14)  TEXT-F18.           " ####     :
  PERFORM CONVERT_WAREKI USING    IS_INTABL-PREBEG
                         CHANGING LV_RYAKU
                                  LV_NEN
                                  LV_TSUKI
                                  LV_HI.

***** START(#101) ADD: 2005/10/01 K.Ikutaya
  PERFORM CHECK_LENGTH
                USING    22
                         IS_INTABL-ENTTXN
                CHANGING LV_LINE_TEXT
                         LV_LEST_TEXT
                         LV_ERRFLG.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya

  WRITE:   16(01)  LV_RYAKU       COLOR 5 NO-GAP,
           17(01)  SPACE          COLOR 5 NO-GAP,
           18(02)  LV_NEN         COLOR 5 NO-GAP,
           20(01)  TEXT-H37       COLOR 5 NO-GAP,
           21(02)  LV_TSUKI       COLOR 5 NO-GAP,
           23(01)  TEXT-H37       COLOR 5 NO-GAP,
           24(02)  LV_HI          COLOR 5 NO-GAP,
           56(14)  TEXT-F19,                       " ###### :
***** START(#101) ADD: 2005/10/01 K.Ikutaya
           70(22)  LV_LINE_TEXT COLOR 5 NO-GAP,
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
***** START(#101) DEL: 2005/10/01 K.Ikutaya
*           70(22)  IS_INTABL-ENTTXN COLOR 5 NO-GAP,
***** E N D(#101) DEL: 2005/10/01 K.Ikutaya
           93(14)  TEXT-F20.                       " #####   :

  IF IV_MARKFIELD = GC_TRUE.
    WRITE: 107(6) TEXT-F21  COLOR 5 NO-GAP.        " ##
  ELSE.
    WRITE: 107(6) TEXT-F22  COLOR 5 NO-GAP.        " ###
  ENDIF.
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.

***** START(#101) ADD: 2005/10/01 K.Ikutaya
  IF LV_LEST_TEXT IS NOT INITIAL.
    WRITE: / SY-VLINE  NO-GAP.
    WRITE: 70(22)  LV_LEST_TEXT COLOR 5 NO-GAP.
    WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  ENDIF.
***** E N D(#101) ADD: 2005/10/01 K.Ikutaya
***** START(#101) DEL: 2005/10/01 K.Ikutaya
*  CLEAR LV_LENGTH.
*  LV_LENGTH = CL_ABAP_LIST_UTILITIES=>DYNAMIC_OUTPUT_LENGTH(
*  IS_INTABL-ENTTXN ).
*  IF LV_LENGTH  > 22.
*    WRITE: / SY-VLINE  NO-GAP.
*    WRITE: 70(22)  IS_INTABL-ENTTXN+22(18) COLOR 5 NO-GAP.
*    WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
*  ENDIF.
***** E N D(#101) DEL: 2005/10/01 K.Ikutaya

  PERFORM SKIP.

*  7##
  CLEAR LV_LENGTH.
  PERFORM DIVIDE_ADDRESS USING    IV_ADDRESS2
                                  60
                         CHANGING LV_ADDRESS1
                                  LV_ADDRESS2.
  WRITE: / SY-VLINE NO-GAP.
  WRITE:  (14)  TEXT-F23,          " ###### :
          16(10) IS_INTABL-PSTLZI COLOR 5 NO-GAP,
          26(60) LV_ADDRESS1(60)  COLOR 5 NO-GAP.
  WRITE: 88 TEXT-F24,              " TEL:
            IS_INTABL-TELNRI COLOR 5 NO-GAP.
  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  LV_LENGTH = CL_ABAP_LIST_UTILITIES=>DYNAMIC_OUTPUT_LENGTH(
  IV_ADDRESS2 ).
  IF LV_LENGTH  > 60.
    WRITE: / SY-VLINE  NO-GAP.
    WRITE: 16(70) LV_ADDRESS2(70)  COLOR 5 NO-GAP.
    WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  ENDIF.
  CLEAR IV_ADDRESS2.
*
  PERFORM SKIP.
*  8##
  WRITE:  / SY-VLINE NO-GAP.
  WRITE:  (21)   TEXT-H29,        " ###### (#)   :
          23(3)  IS_INTABL-WOSTDN(3)    COLOR 5 NO-GAP,
          26(5)  TEXT-H40               COLOR 5 NO-GAP,  " ##
          32(2)  IS_INTABL-WOSTDN+4(2)  COLOR 5 NO-GAP,
          34(6)  TEXT-H41               COLOR 5 NO-GAP,  " #
          57(35) TEXT-H28,        " ###### (#/#####)      :
          92(3)  IS_INTABL-WOSTD(3)     COLOR 5 NO-GAP,
          95(5)  TEXT-H40               COLOR 5 NO-GAP,  " ##
          101(2) IS_INTABL-WOSTD+4(2)   COLOR 5 NO-GAP,
          103(6) TEXT-H41               COLOR 5 NO-GAP.  " #

  WRITE: AT GC_WIDTH SY-VLINE  NO-GAP.
  ULINE.

ENDFORM.                               " EMPLOYEE
*&---------------------------------------------------------------------*
*&      Form  PRINT_DATA
*&---------------------------------------------------------------------*
*       ############
*----------------------------------------------------------------------*
*      -->IT_INTABL      ###############
*      -->IT_SUBTAB      ###########
*      -->IV_PERNR       #####
*      -->IV_FNAME       ########
*      -->IV_MARKFIELD   ########
*      <--ET_SFRESULT    ################
*      <--EV_FLG_SFORM   ########OPEN###
*      <--EV_FLG_ERR     ######
*      <--EV_MESSAGE     ########
*----------------------------------------------------------------------*
FORM PRINT_DATA USING    VALUE(IT_INTABL) TYPE TT_INTABL
                         VALUE(IT_SUBTAB) TYPE TT_SUBTAB
                         VALUE(IV_PERNR)
                         VALUE(IV_FNAME)
                         VALUE(IV_MARKFIELD)
                CHANGING ET_SFRESULT TYPE TT_SFRESULT
                         EV_FLG_SFORM
                         EV_FLG_ERR
                         EV_MESSAGE.

  DATA: LT_SUBTAB_TEMP TYPE TT_SUBTAB,
        LS_SUBTAB   TYPE TYP_SUBTAB,
        LS_CONTROL  TYPE SSFCTRLOP,
        LS_INTABL   TYPE TYP_INTABL,
        LS_FORM01   TYPE TS_FORM,
        LS_FORM02   TYPE TS_FORM,
        LS_FORM03   TYPE TS_FORM,
        LS_FORM04   TYPE TS_FORM,
        LS_FORM05   TYPE TS_FORM,
        LS_FORM06   TYPE TS_FORM,
        LS_FORM07   TYPE TS_FORM,
        LS_FORM08   TYPE TS_FORM,
        LS_FORM09   TYPE TS_FORM,
        LS_FORM10   TYPE TS_FORM,
        LS_FORM11   TYPE TS_FORM,
        LS_FORM12   TYPE TS_FORM,
        LS_FORM13   TYPE TS_FORM,
        LS_SFRESULT TYPE TYP_SFRESULT,
        LV_FORM_NAME(9) TYPE C VALUE 'LS_FORM',
        LV_CTR_ROW(2)   TYPE N,
        LV_OFADDRS1 TYPE RPLXXXJX-ADDRS,        " #####1
        LV_OFADDRS2 TYPE RPLXXXJX-ADDRS,        " #####2
        LV_EPADDRS1 TYPE RPLXXXJX-ADDRS,        " #####1
        LV_EPADDRS2 TYPE RPLXXXJX-ADDRS,        " #####2
        LS_FLG      TYPE TS_FLG.

  FIELD-SYMBOLS: <FORM>       TYPE TS_FORM,
                 <FS_SUBTAB2> TYPE TS_SUBTAB2.

  READ TABLE IT_INTABL WITH KEY PERNR = IV_PERNR INTO LS_INTABL.

*  ##########
  LS_CONTROL-NO_DIALOG = GC_TRUE.
  LS_CONTROL-PREVIEW   = GC_TRUE.                   "#######
  LS_CONTROL-NO_OPEN   = GC_TRUE.
  LS_CONTROL-NO_CLOSE  = GC_TRUE.

  IF EV_FLG_SFORM IS INITIAL.
*   ########: #######(OPEN)
    PERFORM FORM_OPEN USING    LS_CONTROL
                      CHANGING EV_FLG_ERR
                               EV_MESSAGE.

    CHECK EV_FLG_ERR IS INITIAL.
    EV_FLG_SFORM = GC_TRUE.
  ENDIF.

*  ###########
  PERFORM EDIT_PRINT_DATA CHANGING LS_INTABL
                                   LV_OFADDRS1
                                   LV_OFADDRS2
                                   LV_EPADDRS1
                                   LV_EPADDRS2.

*  #######
  LOOP AT IT_SUBTAB INTO  LS_SUBTAB
                    WHERE PERNR = LS_INTABL-PERNR.

    IF SY-TABIX <> 1
    AND LS_SUBTAB-BETRG_SUM IS INITIAL.
      READ TABLE LS_SUBTAB-SUBTAB2
                 WITH KEY FLGG =  GC_TRUE
                          ZDATE = LS_SUBTAB-FPBEG
                          STAT2 = GC_STAT2_INACTIVE
                 ASSIGNING <FS_SUBTAB2>.
      LS_FLG-KYUGAI = GC_TRUE.
      CONTINUE.
    ENDIF.

*    ######
    IF LS_INTABL-FIREDATE < LS_SUBTAB-FPBEG.
      CONTINUE.
    ENDIF.

    LV_CTR_ROW = LV_CTR_ROW + 1.

    IF LV_CTR_ROW <= 13.
      LV_FORM_NAME+7(2) = LV_CTR_ROW.

      ASSIGN (LV_FORM_NAME) TO <FORM>.
      MOVE-CORRESPONDING LS_SUBTAB TO <FORM>.
      PERFORM COVERT_CURRENCY2 USING    LS_SUBTAB-BETRG_A
                               CHANGING <FORM>-BETRG_A.
      PERFORM COVERT_CURRENCY2 USING    LS_SUBTAB-BETRG_B
                               CHANGING <FORM>-BETRG_B.
      PERFORM COVERT_CURRENCY2 USING    LS_SUBTAB-BETRG_SUM
                               CHANGING <FORM>-BETRG_SUM.

*      #####
      PERFORM INFOMATION2 USING    LS_SUBTAB-SUBTAB2[]
                                   LS_SUBTAB-FPBEG
                          CHANGING LS_FLG
                                   <FORM>-BIKOU.
*    2####
    ELSE.
      APPEND LS_SUBTAB TO LT_SUBTAB_TEMP.
    ENDIF.
  ENDLOOP.

* ###########
  PERFORM CALL_SF_FUNCTION USING    LS_INTABL
                                    LS_CONTROL
                                    IV_FNAME
                                    LS_FORM01
                                    LS_FORM02
                                    LS_FORM03
                                    LS_FORM04
                                    LS_FORM05
                                    LS_FORM06
                                    LS_FORM07
                                    LS_FORM08
                                    LS_FORM09
                                    LS_FORM10
                                    LS_FORM11
                                    LS_FORM12
                                    LS_FORM13
                                    LV_OFADDRS1
                                    LV_OFADDRS2
                                    LV_EPADDRS1
                                    LV_EPADDRS2
                           CHANGING EV_FLG_ERR
                                    EV_MESSAGE.

  LS_SFRESULT-MARKFIELD = IV_MARKFIELD.
  LS_SFRESULT-PERNR     = LS_INTABL-PERNR.
  LS_SFRESULT-NAME      = LS_INTABL-NAME.

  IF EV_FLG_ERR IS NOT INITIAL.
    LS_SFRESULT-MESSAGE = EV_MESSAGE.
    APPEND LS_SFRESULT TO ET_SFRESULT.
    CLEAR EV_FLG_ERR.
    EXIT.
  ENDIF.

*  2######
  IF LT_SUBTAB_TEMP IS NOT INITIAL
  AND ( LS_INTABL-SIIID = GC_TANJIKAN
  OR    LS_INTABL-SIIID = GC_TANJIKAN_MENJO
  OR    LS_INTABL-SIIID = GC_TANKI ).

    CLEAR: LS_FORM01,
           LS_FORM02,
           LS_FORM03,
           LS_FORM04,
           LS_FORM05,
           LS_FORM06,
           LS_FORM07,
           LS_FORM08,
           LS_FORM09,
           LS_FORM10,
           LS_FORM11,
           LS_FORM12,
           LS_FORM13,
           LV_CTR_ROW,
           LS_INTABL-JGSNM,
           LS_INTABL-BEGN,
           LS_INTABL-TELNR,
           LS_INTABL-PSTLZ,
           LS_INTABL-TELNRI.

    LS_FLG-NEW_PAGE = GC_TRUE.
    LV_CTR_ROW = '1'.

    LOOP AT LT_SUBTAB_TEMP INTO  LS_SUBTAB
                           WHERE PERNR = LS_INTABL-PERNR.
      IF LS_SUBTAB-BETRG_SUM IS INITIAL.
        READ TABLE LS_SUBTAB-SUBTAB2
                   WITH KEY FLGG =  GC_TRUE
                            ZDATE = LS_SUBTAB-FPBEG
                            STAT2 = GC_STAT2_INACTIVE
                   ASSIGNING <FS_SUBTAB2>.
        LS_FLG-KYUGAI = GC_TRUE.
        CONTINUE.
      ENDIF.

      LV_CTR_ROW = LV_CTR_ROW + 1.

      IF LV_CTR_ROW > 12.
        EXIT.
      ENDIF.

      LV_FORM_NAME+7(2) = LV_CTR_ROW.

      ASSIGN (LV_FORM_NAME) TO <FORM>.
      MOVE-CORRESPONDING LS_SUBTAB TO <FORM>.
      PERFORM COVERT_CURRENCY2 USING    LS_SUBTAB-BETRG_A
                               CHANGING <FORM>-BETRG_A.
      PERFORM COVERT_CURRENCY2 USING    LS_SUBTAB-BETRG_B
                               CHANGING <FORM>-BETRG_B.
      PERFORM COVERT_CURRENCY2 USING    LS_SUBTAB-BETRG_SUM
                               CHANGING <FORM>-BETRG_SUM.

*      #####
      PERFORM INFOMATION2 USING    LS_SUBTAB-SUBTAB2[]
                                   LS_SUBTAB-FPBEG
                          CHANGING LS_FLG
                                   <FORM>-BIKOU.
    ENDLOOP.

*    ###########
    PERFORM CALL_SF_FUNCTION USING    LS_INTABL
                                      LS_CONTROL
                                      IV_FNAME
                                      LS_FORM01
                                      LS_FORM02
                                      LS_FORM03
                                      LS_FORM04
                                      LS_FORM05
                                      LS_FORM06
                                      LS_FORM07
                                      LS_FORM08
                                      LS_FORM09
                                      LS_FORM10
                                      LS_FORM11
                                      LS_FORM12
                                      LS_FORM13
                                      SPACE
                                      SPACE
                                      SPACE
                                      SPACE
                             CHANGING EV_FLG_ERR
                                      EV_MESSAGE.

    IF EV_FLG_ERR IS NOT INITIAL.
      LS_SFRESULT-MESSAGE = EV_MESSAGE.
      APPEND LS_SFRESULT TO ET_SFRESULT.
      CLEAR EV_FLG_ERR.
      EXIT.
    ENDIF.
  ENDIF.

*  ######
  PERFORM WRITE_PRINT_LIST USING    LS_INTABL
                                    LS_FLG
                                    IV_MARKFIELD
                           CHANGING ET_SFRESULT
                                    LS_SFRESULT.

ENDFORM.                    " PRINT_DATA
*&---------------------------------------------------------------------*
*&      Form  CALL_SF_FUNCTION
*&---------------------------------------------------------------------*
*       ###########
*----------------------------------------------------------------------*
*      -->IS_INTABL      #########
*      -->IS_CONTROL     ###########
*      -->IV_FNAME       ########
*      -->IS_FORM01#13  #######
*      -->IV_OFADDRS1    #####1##
*      -->IV_OFADDRS2    #####2##
*      -->IV_EPADDRS1    #####1##
*      -->IV_EPADDRS1    #####2##
*      <--EV_FLG_ERR     ######
*      <--EV_MESSAGE     ########
*----------------------------------------------------------------------*
FORM CALL_SF_FUNCTION  USING    VALUE(IS_INTABL)   TYPE TYP_INTABL
                                VALUE(IS_CONTROL)  TYPE SSFCTRLOP
                                VALUE(IV_FNAME)
                                VALUE(IS_FORM01)   TYPE TS_FORM
                                VALUE(IS_FORM02)   TYPE TS_FORM
                                VALUE(IS_FORM03)   TYPE TS_FORM
                                VALUE(IS_FORM04)   TYPE TS_FORM
                                VALUE(IS_FORM05)   TYPE TS_FORM
                                VALUE(IS_FORM06)   TYPE TS_FORM
                                VALUE(IS_FORM07)   TYPE TS_FORM
                                VALUE(IS_FORM08)   TYPE TS_FORM
                                VALUE(IS_FORM09)   TYPE TS_FORM
                                VALUE(IS_FORM10)   TYPE TS_FORM
                                VALUE(IS_FORM11)   TYPE TS_FORM
                                VALUE(IS_FORM12)   TYPE TS_FORM
                                VALUE(IS_FORM13)   TYPE TS_FORM
                                VALUE(IV_OFADDRS1) TYPE RPLXXXJX-ADDRS
                                VALUE(IV_OFADDRS2) TYPE RPLXXXJX-ADDRS
                                VALUE(IV_EPADDRS1) TYPE RPLXXXJX-ADDRS
                                VALUE(IV_EPADDRS2) TYPE RPLXXXJX-ADDRS
                       CHANGING EV_FLG_ERR
                                EV_MESSAGE.

  DATA: LV_BEGDA(8)   TYPE C,
        LV_RYAKU      TYPE LDERA-SHERA,
        LV_NEN(02)    TYPE C,
        LV_TSUKI(02)  TYPE C,
        LV_HI(02)     TYPE C.

*  ####
  PERFORM CONVERT_WAREKI USING    IS_INTABL-PREBEG
                         CHANGING LV_RYAKU
                                  LV_NEN
                                  LV_TSUKI
                                  LV_HI.
  CONCATENATE LV_RYAKU LV_NEN LV_TSUKI LV_HI INTO LV_BEGDA.

*  ##############################
  CALL FUNCTION IV_FNAME
       EXPORTING
         CONTROL_PARAMETERS   = IS_CONTROL
         SIINR                = IS_INTABL-SIINR     "######
         LBINO                = IS_INTABL-LBINO     "#####
         NAME_K               = IS_INTABL-KANA      "######(##)
         NAME                 = IS_INTABL-NAME      "######
         YMD_RD_JPN           = LV_BEGDA             "###
         JGSNM                = IS_INTABL-JGSNM     "#####
         ADR_J01              = IV_OFADDRS1         "######1##
         ADR_J02              = IV_OFADDRS2         "######2##
         TELNR_J              = IS_INTABL-TELNR     "#######
***** START(#102) ADD: 2006/03/20 Y.NAGASAKU
         PSTLZ                = IS_INTABL-PSTLZI    "########
***** END  (#102) ADD: 2006/03/20 Y.NAGASAKU
***** START(#102) DEL: 2006/03/20 Y.NAGASAKU
*         PSTLZ                = IS_INTABL-PSTLZ     "#######
***** END  (#102) DEL: 2006/03/20 Y.NAGASAKU
         ADR_H01              = IV_EPADDRS1         "######1##
         ADR_H02              = IV_EPADDRS2         "######2##
         TELNR_H              = IS_INTABL-TELNRI    "########
*          ADR_JN01             =                    "#####1##
*          ADR_JN02             =                    "#####2##
         JGNNM                = IS_INTABL-JGNNM     "#####
         NAME_JN              = IS_INTABL-TITLE     "#####/##
         YMD_RD_P1D           = IS_INTABL-BEGN      "#####
* ########-01
         DAY_SK01             = IS_FORM01-DAY1
         DAYSS01              = IS_FORM01-DAY3+6(2)
         DAY_HK01             = IS_FORM01-FPBEG
         DAYS01               = IS_FORM01-ANZHL
         KIN_A01              = IS_FORM01-BETRG_A
         KIN_B01              = IS_FORM01-BETRG_B
         KIN_SUM01            = IS_FORM01-BETRG_SUM
         BIKO01               = IS_FORM01-BIKOU
* ########-02
         DAY_SK02             = IS_FORM02-DAY1       "#####
         DAY_SS02             = IS_FORM02-DAY2       "#####
         DAYSS02              = IS_FORM02-DAY3+6(2)  "######
         DAY_HK02             = IS_FORM02-FPBEG      "#######
         DAY_HS02             = IS_FORM02-FPEND      "#######
         DAYS02               = IS_FORM02-ANZHL      "########
         KIN_A02              = IS_FORM02-BETRG_A    "####
         KIN_B02              = IS_FORM02-BETRG_B    "####
         KIN_SUM02            = IS_FORM02-BETRG_SUM  "#####
         BIKO02               = IS_FORM02-BIKOU      "##
* ########-03
         DAY_SK03             = IS_FORM03-DAY1
         DAY_SS03             = IS_FORM03-DAY2
         DAYSS03              = IS_FORM03-DAY3+6(2)
         DAY_HK03             = IS_FORM03-FPBEG
         DAY_HS03             = IS_FORM03-FPEND
         DAYS03               = IS_FORM03-ANZHL
         KIN_A03              = IS_FORM03-BETRG_A
         KIN_B03              = IS_FORM03-BETRG_B
         KIN_SUM03            = IS_FORM03-BETRG_SUM
         BIKO03               = IS_FORM03-BIKOU
* ########-04
         DAY_SK04             = IS_FORM04-DAY1
         DAY_SS04             = IS_FORM04-DAY2
         DAYSS04              = IS_FORM04-DAY3+6(2)
         DAY_HK04             = IS_FORM04-FPBEG
         DAY_HS04             = IS_FORM04-FPEND
         DAYS04               = IS_FORM04-ANZHL
         KIN_A04              = IS_FORM04-BETRG_A
         KIN_B04              = IS_FORM04-BETRG_B
         KIN_SUM04            = IS_FORM04-BETRG_SUM
         BIKO04               = IS_FORM04-BIKOU
* ########-05
         DAY_SK05             = IS_FORM05-DAY1
         DAY_SS05             = IS_FORM05-DAY2
         DAYSS05              = IS_FORM05-DAY3+6(2)
         DAY_HK05             = IS_FORM05-FPBEG
         DAY_HS05             = IS_FORM05-FPEND
         DAYS05               = IS_FORM05-ANZHL
         KIN_A05              = IS_FORM05-BETRG_A
         KIN_B05              = IS_FORM05-BETRG_B
         KIN_SUM05            = IS_FORM05-BETRG_SUM
         BIKO05               = IS_FORM05-BIKOU
* ########-06
         DAY_SK06             = IS_FORM06-DAY1
         DAY_SS06             = IS_FORM06-DAY2
         DAYSS06              = IS_FORM06-DAY3+6(2)
         DAY_HK06             = IS_FORM06-FPBEG
         DAY_HS06             = IS_FORM06-FPEND
         DAYS06               = IS_FORM06-ANZHL
         KIN_A06              = IS_FORM06-BETRG_A
         KIN_B06              = IS_FORM06-BETRG_B
         KIN_SUM06            = IS_FORM06-BETRG_SUM
         BIKO06               = IS_FORM06-BIKOU
* ########-07
         DAY_SK07             = IS_FORM07-DAY1
         DAY_SS07             = IS_FORM07-DAY2
         DAYSS07              = IS_FORM07-DAY3+6(2)
         DAY_HK07             = IS_FORM07-FPBEG
         DAY_HS07             = IS_FORM07-FPEND
         DAYS07               = IS_FORM07-ANZHL
         KIN_A07              = IS_FORM07-BETRG_A
         KIN_B07              = IS_FORM07-BETRG_B
         KIN_SUM07            = IS_FORM07-BETRG_SUM
         BIKO07               = IS_FORM07-BIKOU
* ########-08
         DAY_SK08             = IS_FORM08-DAY1
         DAY_SS08             = IS_FORM08-DAY2
         DAYSS08              = IS_FORM08-DAY3+6(2)
         DAY_HK08             = IS_FORM08-FPBEG
         DAY_HS08             = IS_FORM08-FPEND
         DAYS08               = IS_FORM08-ANZHL
         KIN_A08              = IS_FORM08-BETRG_A
         KIN_B08              = IS_FORM08-BETRG_B
         KIN_SUM08            = IS_FORM08-BETRG_SUM
         BIKO08               = IS_FORM08-BIKOU
* ########-09
         DAY_SK09             = IS_FORM09-DAY1
         DAY_SS09             = IS_FORM09-DAY2
         DAYSS09              = IS_FORM09-DAY3+6(2)
         DAY_HK09             = IS_FORM09-FPBEG
         DAY_HS09             = IS_FORM09-FPEND
         DAYS09               = IS_FORM09-ANZHL
         KIN_A09              = IS_FORM09-BETRG_A
         KIN_B09              = IS_FORM09-BETRG_B
         KIN_SUM09            = IS_FORM09-BETRG_SUM
         BIKO09               = IS_FORM09-BIKOU
* ########-10
         DAY_SK10             = IS_FORM10-DAY1
         DAY_SS10             = IS_FORM10-DAY2
         DAYSS10              = IS_FORM10-DAY3+6(2)
         DAY_HK10             = IS_FORM10-FPBEG
         DAY_HS10             = IS_FORM10-FPEND
         DAYS10               = IS_FORM10-ANZHL
         KIN_A10              = IS_FORM10-BETRG_A
         KIN_B10              = IS_FORM10-BETRG_B
         KIN_SUM10            = IS_FORM10-BETRG_SUM
         BIKO10               = IS_FORM10-BIKOU
* ########-11
         DAY_SK11             = IS_FORM11-DAY1
         DAY_SS11             = IS_FORM11-DAY2
         DAYSS11              = IS_FORM11-DAY3+6(2)
         DAY_HK11             = IS_FORM11-FPBEG
         DAY_HS11             = IS_FORM11-FPEND
         DAYS11               = IS_FORM11-ANZHL
         KIN_A11              = IS_FORM11-BETRG_A
         KIN_B11              = IS_FORM11-BETRG_B
         KIN_SUM11            = IS_FORM11-BETRG_SUM
         BIKO11               = IS_FORM11-BIKOU
* ########-12
         DAY_SK12             = IS_FORM12-DAY1
         DAY_SS12             = IS_FORM12-DAY2
         DAYSS12              = IS_FORM12-DAY3+6(2)
         DAY_HK12             = IS_FORM12-FPBEG
         DAY_HS12             = IS_FORM12-FPEND
         DAYS12               = IS_FORM12-ANZHL
         KIN_A12              = IS_FORM12-BETRG_A
         KIN_B12              = IS_FORM12-BETRG_B
         KIN_SUM12            = IS_FORM12-BETRG_SUM
         BIKO12               = IS_FORM12-BIKOU
* ########-13
         DAY_SK13             = IS_FORM13-DAY1
         DAY_SS13             = IS_FORM13-DAY2
         DAYSS13              = IS_FORM13-DAY3+6(2)
         DAY_HK13             = IS_FORM13-FPBEG
         DAY_HS13             = IS_FORM13-FPEND
         DAYS13               = IS_FORM13-ANZHL
         KIN_A13              = IS_FORM13-BETRG_A
         KIN_B13              = IS_FORM13-BETRG_B
         KIN_SUM13            = IS_FORM13-BETRG_SUM
         BIKO13               = IS_FORM13-BIKOU
       EXCEPTIONS FORMATTING_ERROR     = 1
                  INTERNAL_ERROR       = 2
                  SEND_ERROR           = 3
                  USER_CANCELED        = 4
                  OTHERS               = 5.
  IF SY-SUBRC <> 0.
    EV_FLG_ERR = GC_TRUE.
    MESSAGE E614(ZHRBPJP) INTO EV_MESSAGE.
        " ################
  ENDIF.

ENDFORM.                    " CALL_SF_FUNCTION
*&---------------------------------------------------------------------*
*&      Form  GET_0140
*&---------------------------------------------------------------------*
*       ##########
*----------------------------------------------------------------------*
*      -->IP_SELECTION_DATE  #############
*      <--ES_INTABL          #########
*----------------------------------------------------------------------*
FORM GET_0140  USING    VALUE(IP_SELECTION_DATE)
                         TYPE REF TO LCL_SEL_DATE_LOST_NOTICE
               CHANGING ES_INTABL       TYPE TYP_INTABL.

*  #################
  RP_PROVIDE_FROM_LAST
    P0140
    GC_SUBTYPE_EMPLOYMENT_INS
    IP_SELECTION_DATE->LV_ACQUIRED
    IP_SELECTION_DATE->LV_ACQUIRED.

  IF PNP-SW-FOUND = GC_INFOTYPE_ENTRY_FOUND.
    ES_INTABL-BEG = IP_SELECTION_DATE->LV_ACQUIRED.
    ES_INTABL-SIINR = P0140-SIINR.
    ES_INTABL-SIIID = P0140-SIIID.
    ES_INTABL-EALID = P0140-EALID.
    ES_INTABL-ENTID = P0140-ENTID.
  ELSE.
    REJECT.
  ENDIF.

*  #################
  RP_PROVIDE_FROM_LAST
    P0140
    GC_SUBTYPE_EMPLOYMENT_INS
    IP_SELECTION_DATE->LV_LI_LOST
    IP_SELECTION_DATE->LV_LI_LOST.

  IF PNP-SW-FOUND = GC_INFOTYPE_ENTRY_FOUND.
    ES_INTABL-BEGN   = IP_SELECTION_DATE->LV_LI_LOST.
    ES_INTABL-PREBEG = IP_SELECTION_DATE->LV_RETIRED.
    ES_INTABL-EALIDN = P0140-EALID.
    ES_INTABL-SIINRN = P0140-SIINR.
    ES_INTABL-ENTIDN = P0140-ENTID.
  ELSE.
    REJECT.
  ENDIF.

ENDFORM.                                                    " GET_0140
