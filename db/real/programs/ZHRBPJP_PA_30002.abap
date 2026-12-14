*&---------------------------------------------------------------------*
*& Report  ZHRBPJP_PA_30002
*&
*&---------------------------------------------------------------------*
*& #####: ############
*& #####: ATSUSHI HANZAWA
*& #####: 2004/10/27
*& #####:
*& #####:
*&---------------------------------------------------------------------*
*& ####&
*&   ############################
*&
*&---------------------------------------------------------------------*
*& ####&
*& No.   ####    ####    ###    ####
*& ##  2004/10/27              A.HANZAWA
*&---------------------------------------------------------------------*
REPORT  ZHRBPJP_PA_30002 NO STANDARD PAGE HEADING
                         LINE-SIZE 170
                         LINE-COUNT 58.

************************************************************************
*  ######
************************************************************************
*&----------------------------------*
*$ ###### ##
*$----------------------------------*
* ###############
DATA: GT_ITLOG TYPE STANDARD TABLE OF ZHRBPJPT_ITLOG.

* #############
DATA: GT_DFIES TYPE STANDARD TABLE OF DFIES.

* ALV###
TYPE-POOLS: SLIS.
DATA: GT_FIELDCAT    TYPE SLIS_T_FIELDCAT_ALV, " ALV######
      GS_LAYOUT      TYPE SLIS_LAYOUT_ALV.     " ALV#######


DATA: GT_REF_TAB TYPE REF TO DATA.
DATA: GT_REF_ALV     TYPE REF TO DATA.

* ALV###
DATA:
*     ALV###########
      GT_COMP_TAB TYPE CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE,
*     ALV###########
      GS_COMP_LINE TYPE LINE OF CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE,
*     ALV#######
      TYP_NEW_LINETYPE TYPE REF TO CL_ABAP_STRUCTDESCR,
*     ALV#########
      TYP_STRUC_TYPE TYPE REF TO CL_ABAP_STRUCTDESCR,
*     ALV#############
      TYP_TABLETYPE TYPE REF TO CL_ABAP_TABLEDESCR.

*&----------------------------------*
*$ ### ##
*$----------------------------------*
DATA: GS_REF_STR TYPE REF TO DATA.

*&----------------------------------*
*$ ## ##
*$----------------------------------*
DATA: GV_STRUC(5)     TYPE C,    " ###########
      GV_STRUC_PS(6)  TYPE C,
      GV_MESSAGE(100) TYPE C,
      GV_PERNR        TYPE P0000-PERNR.

DATA: GV_REF_PS TYPE REF TO DATA.

*&----------------------------------*
*$ ### ##
*$----------------------------------*
DATA: GV_FLG_ERR   TYPE C.  " ######

*&----------------------------------*
*$ ## ##
*$----------------------------------*
CONSTANTS: GC_LINE_TYP_H   TYPE C VALUE 'H', "ALV#########H
           GC_STR(1)       TYPE C VALUE 'P',
           GC_STR_S(2)     TYPE C VALUE 'PS',
           GC_LOGTAB(14)   TYPE C VALUE 'ZHRBPJPT_ITLOG',
           GC_COMHEAD(9)   TYPE C VALUE 'GS_ITLOG-',
           GC_ON           TYPE C VALUE 'X',
           GC_FIELDNAME(8) TYPE C VALUE '.INCLUDE',
           GC_PERNR(5)     TYPE C VALUE 'PERNR'.

*&----------------------------------*
*$ ######### ##
*$----------------------------------*
FIELD-SYMBOLS: <TABLE> TYPE TABLE,
               <STRUC> TYPE ANY,
               <PS>    TYPE ANY,
               <VAL>   TYPE ANY,
               <ALV>   TYPE TABLE.

*&----------------------------------*
*$ ##### ##
*$----------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK BLPAR WITH FRAME TITLE TEXT-000.
SELECT-OPTIONS: SO_PERNR FOR GV_PERNR,    " #####
                SO_PERID FOR SY-DATUM NO-EXTENSION. " ####
PARAMETERS:     P_INFTY TYPE T582S-INFTY OBLIGATORY.
" #########
SELECTION-SCREEN END   OF BLOCK BLPAR.

***********************************************************************
* INCLUDE ##
***********************************************************************
INCLUDE ZHRBPJPIN_00001.    " ########

************************************************************************
*    ####
************************************************************************
INITIALIZATION.

* ###
  PERFORM INIT.

************************************************************************
*    ######
************************************************************************
AT SELECTION-SCREEN.
* ###################
  PERFORM CHECK_INFOTYPE USING P_INFTY.

************************************************************************
*    ###
************************************************************************
START-OF-SELECTION.

* #########################
  PERFORM GET_LOG_DATA TABLES GT_ITLOG
                       USING  P_INFTY.

* ####################
  IF GT_ITLOG IS NOT INITIAL.

*   ALV#################
    PERFORM CREATE_TABLE CHANGING GV_STRUC
                                  GV_STRUC_PS.

*   ALV#######
    PERFORM GET_ALV_DATA USING  GV_STRUC_PS.

*   ##############
    PERFORM GET_FIELDCAT TABLES GT_DFIES
                                GT_FIELDCAT
                         USING  GV_STRUC.

*   #######
    GS_LAYOUT-COLWIDTH_OPTIMIZE = GC_ON.

  ELSE.
    GV_FLG_ERR = GC_ON.
    MESSAGE E606(ZHRBPJP) WITH TEXT-002 INTO GV_MESSAGE.
                               " ############
  ENDIF.

************************************************************************
*    ###
************************************************************************
END-OF-SELECTION.

  IF GV_FLG_ERR = GC_ON.
*   ##########
    WRITE: GV_MESSAGE.

  ELSE.
*   ALV####
    PERFORM OUTPUT_ALV.
  ENDIF.

************************************************************************
*    #######
************************************************************************
TOP-OF-PAGE.
* #######
  PERFORM GD_WRITE_HEADER.
  SKIP 1.

************************************************************************
*    ######
***********************************************************************
*&---------------------------------------------------------------------*
*&      Form  CHECK_INFOTYPE
*&---------------------------------------------------------------------*
*       ###################
*----------------------------------------------------------------------*
*      -->IV_INFTY  #########
*----------------------------------------------------------------------*
FORM CHECK_INFOTYPE  USING    VALUE(IV_INFTY).

  DATA: LV_INFTY TYPE T582A-INFTY.  " ##########

* #############
  SELECT SINGLE INFTY FROM T582A
                      INTO LV_INFTY
                      WHERE INFTY = IV_INFTY.

  IF SY-SUBRC <> 0.
    SET CURSOR FIELD 'P_INFTY'.
    MESSAGE E606(ZHRBPJP) WITH TEXT-001.  " ##############
  ENDIF.

ENDFORM.                    " CHECK_INFOTYPE
*
*&---------------------------------------------------------------------*
*&      Form  GET_LOG_DATA
*&---------------------------------------------------------------------*
*       #########################
*----------------------------------------------------------------------*
*      <--ET_ITLOG  #########
*      -->IV_INFTY  #########
*----------------------------------------------------------------------*
FORM GET_LOG_DATA  TABLES   ET_ITLOG
                   USING    VALUE(IV_INFTY).

  SELECT * FROM ZHRBPJPT_ITLOG
           INTO CORRESPONDING FIELDS OF TABLE ET_ITLOG
           WHERE INFTY = IV_INFTY
           AND   PERNR IN SO_PERNR
           AND   CDATE IN SO_PERID.

ENDFORM.                    " GET_LOG_DATA
*&---------------------------------------------------------------------*
*&      Form  OUTPUT_ALV
*&---------------------------------------------------------------------*
*       ALV####
*----------------------------------------------------------------------*
FORM OUTPUT_ALV .

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM                = SY-REPID
      IS_LAYOUT                         = GS_LAYOUT
      IT_FIELDCAT                       = GT_FIELDCAT[]
      I_SAVE                            = 'A'
    TABLES
      T_OUTTAB                          = <TABLE>
    EXCEPTIONS
      PROGRAM_ERROR                     = 1
      OTHERS                            = 2
            .
  IF SY-SUBRC <> 0.
*MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*       WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    " OUTPUT_ALV
*&---------------------------------------------------------------------*
*&      Form  GET_FIELDCAT
*&---------------------------------------------------------------------*
*       ##############
*----------------------------------------------------------------------*
*      <--ET_DFIES       ###############
*      <--ET_FIELDCAT    ##############
*      -->IV_STRUC       #########
*----------------------------------------------------------------------*
FORM GET_FIELDCAT  TABLES   ET_DFIES
                            ET_FIELDCAT
                   USING    VALUE(IV_STRUC).

DATA: LS_DFIES    TYPE DFIES,    " ###############
      LS_FIELDCAT TYPE SLIS_FIELDCAT_ALV.  " ##########

DATA: LV_TABNAME TYPE DDOBJNAME.           " ############

  LV_TABNAME = IV_STRUC.

* ###########
  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      TABNAME              = LV_TABNAME
      LANGU                = SY-LANGU
    TABLES
      DFIES_TAB            = ET_DFIES
    EXCEPTIONS
      NOT_FOUND            = 1
      INTERNAL_ERROR       = 2
      OTHERS               = 3
            .
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

* #################
  LOOP AT ET_DFIES INTO LS_DFIES.

    CLEAR LS_FIELDCAT.
    LS_FIELDCAT-FIELDNAME   = LS_DFIES-FIELDNAME.
    LS_FIELDCAT-REF_TABNAME = LS_DFIES-TABNAME.
    LS_FIELDCAT-REF_FIELDNAME = LS_DFIES-FIELDNAME.
    IF LS_DFIES-FIELDNAME = GC_PERNR.
      LS_FIELDCAT-KEY = GC_ON.
    ENDIF.

    APPEND LS_FIELDCAT TO ET_FIELDCAT.

  ENDLOOP.

* ################
  PERFORM GET_COMMON_FDCAT TABLES ET_FIELDCAT.

ENDFORM.                    " GET_FIELDCAT
*&---------------------------------------------------------------------*
*&      Form  GET_COMMON_FDCAT
*&---------------------------------------------------------------------*
*       ################
*----------------------------------------------------------------------*
*      -->ET_FIELDCAT  ##############
*----------------------------------------------------------------------*
FORM GET_COMMON_FDCAT  TABLES  ET_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV.

DATA: LS_FIELDCAT TYPE SLIS_FIELDCAT_ALV.

* #######
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'OPERA'.
  LS_FIELDCAT-REF_TABNAME = GC_LOGTAB.
  LS_FIELDCAT-REF_FIELDNAME = 'OPERA'.
  LS_FIELDCAT-KEY = GC_ON.
  INSERT LS_FIELDCAT INTO ET_FIELDCAT INDEX 2.

* ###
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'ZZCNAME'.
  LS_FIELDCAT-REF_TABNAME = GC_LOGTAB.
  LS_FIELDCAT-REF_FIELDNAME = 'ZZCNAME'.
  LS_FIELDCAT-KEY = GC_ON.
  INSERT LS_FIELDCAT INTO ET_FIELDCAT INDEX 2.

* ####
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'CTIME'.
  LS_FIELDCAT-REF_TABNAME = GC_LOGTAB.
  LS_FIELDCAT-REF_FIELDNAME = 'CTIME'.
  LS_FIELDCAT-KEY = GC_ON.
  INSERT LS_FIELDCAT INTO ET_FIELDCAT INDEX 2.

* ###
  CLEAR LS_FIELDCAT.
  LS_FIELDCAT-FIELDNAME = 'CDATE'.
  LS_FIELDCAT-REF_TABNAME = GC_LOGTAB.
  LS_FIELDCAT-REF_FIELDNAME = 'CDATE'.
  LS_FIELDCAT-KEY = GC_ON.
  INSERT LS_FIELDCAT INTO ET_FIELDCAT INDEX 2.

ENDFORM.                    " GET_COMMON_FDCAT
*&---------------------------------------------------------------------*
*&      Form  INIT
*&---------------------------------------------------------------------*
*       ###
*----------------------------------------------------------------------*
FORM INIT .

* #########
  REFRESH: GT_ITLOG,
           GT_DFIES,
           GT_FIELDCAT.

* ######
  CLEAR: GS_LAYOUT.

* #####
  CLEAR: GV_STRUC,
         GV_STRUC_PS,
         GV_MESSAGE,
         GV_FLG_ERR.

ENDFORM.                    " INIT
*&---------------------------------------------------------------------*
*&      Form  CREATE_TABLE
*&---------------------------------------------------------------------*
*       ALV#################
*----------------------------------------------------------------------*
*      <--EV_STRUC     P#####
*      <--EV_STRUC_PS  PS#####
*----------------------------------------------------------------------*
FORM CREATE_TABLE CHANGING EV_STRUC
                           EV_STRUC_PS.

* ALV#######
  PERFORM GET_ALV_STRUC CHANGING EV_STRUC.

* ####
  TYP_NEW_LINETYPE = CL_ABAP_STRUCTDESCR=>CREATE( GT_COMP_TAB ).

  CREATE DATA GS_REF_STR TYPE HANDLE TYP_NEW_LINETYPE.
  ASSIGN GS_REF_STR->* TO <STRUC>.

* ########
  TYP_TABLETYPE = CL_ABAP_TABLEDESCR=>CREATE(
    P_LINE_TYPE = TYP_NEW_LINETYPE ).

  CREATE DATA GT_REF_TAB TYPE HANDLE TYP_TABLETYPE.
  ASSIGN GT_REF_TAB->* TO <TABLE>.

* PS####
  CONCATENATE GC_STR_S P_INFTY INTO EV_STRUC_PS.

* ####
  CREATE DATA GV_REF_PS TYPE (EV_STRUC_PS).
  ASSIGN GV_REF_PS->* TO <PS>.

ENDFORM.                    " CREATE_TABLE
*&---------------------------------------------------------------------*
*&      Form  GET_ALV_STRUC
*&---------------------------------------------------------------------*
*       ALV#######
*----------------------------------------------------------------------*
*      <--EV_STRUC     P#####
*----------------------------------------------------------------------*
FORM GET_ALV_STRUC CHANGING EV_STRUC.

* P####
  CONCATENATE GC_STR P_INFTY INTO EV_STRUC.

  TYP_STRUC_TYPE ?= CL_ABAP_TYPEDESCR=>DESCRIBE_BY_NAME( EV_STRUC ).

* #######P####
  GT_COMP_TAB = TYP_STRUC_TYPE->GET_COMPONENTS( ).

* ####
  GS_COMP_LINE-NAME = 'OPERA'.
  GS_COMP_LINE-TYPE = CL_ABAP_ELEMDESCR=>GET_C( 1 ).
  INSERT GS_COMP_LINE INTO GT_COMP_TAB INDEX 2.

* #####
  GS_COMP_LINE-NAME = 'ZZCNAME'.
  GS_COMP_LINE-TYPE = CL_ABAP_ELEMDESCR=>GET_C( 12 ).
  INSERT GS_COMP_LINE INTO GT_COMP_TAB INDEX 2.

* ######
  GS_COMP_LINE-NAME = 'CTIME'.
  GS_COMP_LINE-TYPE = CL_ABAP_ELEMDESCR=>GET_T( ).
  INSERT GS_COMP_LINE INTO GT_COMP_TAB INDEX 2.

* ######
  GS_COMP_LINE-NAME = 'CDATE'.
  GS_COMP_LINE-TYPE = CL_ABAP_ELEMDESCR=>GET_D( ).
  INSERT GS_COMP_LINE INTO GT_COMP_TAB INDEX 2.

ENDFORM.                    " GET_ALV_STRUC
*&---------------------------------------------------------------------*
*&      Form  GET_ALV_DATA
*&---------------------------------------------------------------------*
*       ALV#######
*----------------------------------------------------------------------*
*      -->IV_STRUC_PS  PS#####
*----------------------------------------------------------------------*
FORM GET_ALV_DATA USING IV_STRUC_PS.

DATA: LS_ITLOG            TYPE ZHRBPJPT_ITLOG,
      LV_NUM              TYPE N,
      LV_OFF              TYPE I,
      LV_INFTY_DATA(2250) TYPE C,
      LV_LOGDATA(14)      TYPE C VALUE 'LS_ITLOG-DATA'.

  CLEAR: LS_ITLOG,
         LV_NUM,
         LV_OFF,
         LV_INFTY_DATA.

* ####################
  SORT GT_ITLOG BY PERNR CDATE CTIME.

  LOOP AT GT_ITLOG INTO LS_ITLOG.

*   ######
    MOVE-CORRESPONDING LS_ITLOG TO <STRUC>.

*   PS#########
    DO 9 TIMES.
      LV_NUM = LV_NUM + 1.
      LV_LOGDATA+13(1) = LV_NUM.
      ASSIGN (LV_LOGDATA) TO <VAL>.
      LV_INFTY_DATA+LV_OFF(250) = <VAL>.
      LV_OFF = LV_OFF + 250.
    ENDDO.

*   ####
    ASSIGN LV_INFTY_DATA TO <PS> CASTING TYPE (IV_STRUC_PS).

    MOVE-CORRESPONDING <PS> TO <STRUC>.
    APPEND <STRUC> TO <TABLE>.

    CLEAR: LV_NUM,
           LV_OFF.
  ENDLOOP.

ENDFORM.                    " GET_ALV_DATA
