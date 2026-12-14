*&---------------------------------------------------------------------*
*& Report  ZCPDISPUTEBONUS                                             *
*&                                                                     *
*&---------------------------------------------------------------------*
*& Autor: D025771 Philipp L blein                                      *
*&                                                                     *
*&---------------------------------------------------------------------*
INCLUDE ZCPDISPUTEBONUS_TOP                     .    " global Data

* This Report does a manual payout for bonus agreements for demo
* purposes

* Batch Input
* include BDCRECXX.

SELECTION-SCREEN BEGIN OF BLOCK 001 WITH FRAME.
SELECT-OPTIONS: ZKUNRG FOR  VBRK-KUNRG.
PARAMETERS:     ZGDAT  LIKE SY-DATUM.
SELECTION-SCREEN END OF BLOCK 001.

PARAMETERS:
      PBATCH(1) TYPE C DEFAULT ' ' NO-DISPLAY.
*      GROUP(12)        NO-DISPLAY, "group name of session
*      USER(12)         NO-DISPLAY, "user for start session in batch
*      KEEP(1) TYPE C   NO-DISPLAY, "' ' = delete session if finished
*                                   "'X' = keep   session if finished
*      HOLDDATE    LIKE SY-DATUM          NO-DISPLAY,
*      SMALLLOG(1) TYPE C                 NO-DISPLAY,
*      NODATA      DEFAULT '/' LOWER CASE NO-DISPLAY."nodata-character

* Initialization
INITIALIZATION.
  G_REPID = SY-REPID.
  G_TABNAME_HEADER = 'XHDTAB'.
*  G_TABNAME_HEADER = 'CMPB_MAP'.
  G_TABNAME_ITEM   = 'XOUTTAB'.
*  G_TABNAME_ITEM   = 'KONA'.

  CLEAR GS_KEYINFO.
  GS_KEYINFO-HEADER01 = 'CMPGN_ID'.
  GS_KEYINFO-ITEM01   = 'CMPGN_ID'.
  GS_KEYINFO-HEADER02 = SPACE.
  GS_KEYINFO-ITEM02   = 'KNUMA'.

* Set Options: save variants userspecific or general
  G_SAVE = 'A'.

  PERFORM FIELDCAT_INIT  USING GT_FIELDCAT[].
  PERFORM EVENTTAB_BUILD USING GT_EVENTS[].
  PERFORM COMMENT_BUILD  USING GT_LIST_TOP_OF_PAGE[].
  PERFORM GROUP_BUILD    USING GT_SP_GROUP[].

  PERFORM VARIANT_INIT.

* Get default variant
  GX_VARIANT = G_VARIANT.
  CALL FUNCTION 'REUSE_ALV_VARIANT_DEFAULT_GET'
    EXPORTING
      I_SAVE     = G_SAVE
    CHANGING
      CS_VARIANT = GX_VARIANT
    EXCEPTIONS
      NOT_FOUND  = 2.
  IF SY-SUBRC = 0.
    P_VARI = GX_VARIANT-VARIANT.
  ENDIF.

* Main Programm
START-OF-SELECTION.

* Determine possible Bonus-agreements.
  PERFORM BONUS_AGREEMENT TABLES XKONA.
* Fill ALV Output tables
  PERFORM BONUS_READ_AND_FILL_TABLE TABLES XKONA
                                           XOUTTAB
                                           XHDTAB.
* ALV Layout
  PERFORM LAYOUT_BUILD USING GS_LAYOUT.
* Call ALV
  PERFORM BONUSDISPLAY TABLES XOUTTAB
                              XHDTAB.


END-OF-SELECTION.

*&---------------------------------------------------------------------*
*&      Form  bonus_agreement
*&---------------------------------------------------------------------*

FORM BONUS_AGREEMENT  TABLES   P_XKONA STRUCTURE KONA.

  SELECT * FROM KONA INTO TABLE P_XKONA WHERE
                                      BONEM IN ZKUNRG AND
                                      ABTYP = 'A'   AND
                                      KAPPL = 'V '."  AND
*                                      DATAB => ZGDAT AND
*                                      DATBI <= ZGDAT.

ENDFORM.                    " bonus_agreement

*&---------------------------------------------------------------------*
*&      Form  BONUS_READ_AND_FILL_TABLE
*&---------------------------------------------------------------------*

FORM BONUS_READ_AND_FILL_TABLE  TABLES P_XKONA   STRUCTURE KONA
                                       P_XOUTTAB STRUCTURE SOUTTAB
                                       P_XHDTAB  STRUCTURE SHDTAB.

  LOOP AT P_XKONA.
    CLEAR P_XOUTTAB.
    MOVE-CORRESPONDING P_XKONA TO P_XOUTTAB.
    SELECT SINGLE * FROM V_AGR_REL_CM INTO SV_AGR_REL_CM
    WHERE KNUMA = P_XKONA-KNUMA.
    IF SY-SUBRC = 0.
      MOVE-CORRESPONDING SV_AGR_REL_CM TO P_XOUTTAB.
      MOVE-CORRESPONDING SV_AGR_REL_CM TO P_XHDTAB.
*     Name hinzulesen
      SELECT SINGLE NAME1 FROM KNA1 INTO P_XOUTTAB-BNAME.
*     R ckstellungen zur Absprache ermitteln.
      SELECT SINGLE * FROM T6B1 WHERE BOART = P_XKONA-BOART.
      DATA: S_XKONA LIKE KONA.
      S_XKONA = P_XKONA.

      CALL FUNCTION 'SD_BONUS_KONPD_FILL'
        EXPORTING
          REBATE_AGREEMENT      = S_XKONA
          REBATE_AGREEMENT_TYPE = T6B1
*                IMPORTING
*                  OPEN_CORRECTIONS      = OPEN_B2_EXISTS
        TABLES
          COND_ITEM             = ZKONP
          COND_SCALES           = ZSTAFFEL
          COND_KEYS             = ZVAKE
        EXCEPTIONS
          INVALID_BONUS_TYPE    = 1
          OTHERS                = 2.
* Fehlerhandling
      IF SY-SUBRC = 0.
* Vorschlagswerte  bernehmen
        LOOP AT ZKONP.
          P_XOUTTAB-MAXBO = ZKONP-MPWRT.
        ENDLOOP.
      ENDIF.

      APPEND P_XOUTTAB.
      COLLECT P_XHDTAB.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " BONUS_READ_AND_FILL_TABLE


*&---------------------------------------------------------------------*
*&      Form  BONUSDISPLAY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_XOUTTAB  text
*----------------------------------------------------------------------*
FORM BONUSDISPLAY  TABLES   P_XOUTTAB STRUCTURE SOUTTAB
                            P_XHDTAB  STRUCTURE SHDTAB.
*  SORT P_XOUTTAB BY CMPGN_ID KNUMA.


  CALL FUNCTION 'REUSE_ALV_HIERSEQ_LIST_DISPLAY'
    EXPORTING
    I_INTERFACE_CHECK              = ''
    I_CALLBACK_PROGRAM             = G_REPID
    I_CALLBACK_PF_STATUS_SET       = 'SET_PF_STATUS'
    I_CALLBACK_USER_COMMAND        = 'USER_COMMAND'
    IS_LAYOUT                      = GS_LAYOUT
    IT_FIELDCAT                    = GT_FIELDCAT[]
*   IT_EXCLUDING                   =
*   IT_SPECIAL_GROUPS              = GT_SP_GROUP[]
*   IT_SORT                        =
*   IT_FILTER                      =
*   IS_SEL_HIDE                    =
*   I_SCREEN_START_COLUMN          = 0
*   I_SCREEN_START_LINE            = 0
*   I_SCREEN_END_COLUMN            = 0
*   I_SCREEN_END_LINE              = 0
*   I_DEFAULT                      = 'X'
    I_SAVE                         = G_SAVE
    IS_VARIANT                     = G_VARIANT
    IT_EVENTS                      = GT_EVENTS[]
*   IT_EVENT_EXIT                  =
    I_TABNAME_HEADER               = G_TABNAME_HEADER
    I_TABNAME_ITEM                 = G_TABNAME_ITEM
*   I_STRUCTURE_NAME_HEADER        =
*   I_STRUCTURE_NAME_ITEM          =
    IS_KEYINFO                     = GS_KEYINFO
*   IS_PRINT                       =
*   I_BYPASSING_BUFFER             =
*   I_BUFFER_ACTIVE                =
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER        =
*   ES_EXIT_CAUSED_BY_USER         =
  TABLES
    T_OUTTAB_HEADER                = P_XHDTAB
    T_OUTTAB_ITEM                  = P_XOUTTAB
 EXCEPTIONS
    PROGRAM_ERROR                  = 1
    OTHERS                         = 2.
  .
  IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.




ENDFORM.                    " BONUSDISPLAY

*&---------------------------------------------------------------------*
*&      Form  FIELDCAT_INIT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GT_FIELDCAT[]  text
*----------------------------------------------------------------------*
FORM FIELDCAT_INIT  USING    P_GT_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      I_PROGRAM_NAME     = G_REPID
      I_INTERNAL_TABNAME = G_TABNAME_HEADER
      I_STRUCTURE_NAME   = 'CMPB_MAP'
    CHANGING
      CT_FIELDCAT        = P_GT_FIELDCAT[].

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      I_PROGRAM_NAME         = G_REPID
      I_INTERNAL_TABNAME     = G_TABNAME_ITEM
      I_STRUCTURE_NAME       = 'KONA'
    CHANGING
      CT_FIELDCAT            = P_GT_FIELDCAT[]
    EXCEPTIONS
      INCONSISTENT_INTERFACE = 1
      PROGRAM_ERROR          = 2
      OTHERS                 = 3.

  DELETE P_GT_FIELDCAT WHERE NOT
       ( FIELDNAME EQ  'MANDT'        OR
         FIELDNAME EQ  'CMPGN_ID'     OR
         FIELDNAME EQ  'CMPGN_EXTID'  OR
         FIELDNAME EQ  'BOX'          OR
         FIELDNAME EQ  'KNUMA'        OR
         FIELDNAME EQ  'VKORG'        OR
         FIELDNAME EQ  'VTWEG'        OR
         FIELDNAME EQ  'SPART'        OR
         FIELDNAME EQ  'BOART'        OR
         FIELDNAME EQ  'BONEM'        OR
         FIELDNAME EQ  'BNAME'        OR
         FIELDNAME EQ  'WAERS'        OR
         FIELDNAME EQ  'MAXBO'        OR
         FIELDNAME EQ  'ABREX'        OR
         FIELDNAME EQ  'BOSTA'        OR
         FIELDNAME EQ  'DATBI'        OR
         FIELDNAME EQ  'DATAB'        OR
         FIELDNAME EQ  'KOBOG'        OR
         FIELDNAME EQ  'KFRST'        OR
         FIELDNAME EQ  'FLAG1'        OR
         FIELDNAME EQ  'CMPGN_ID'     OR
         FIELDNAME EQ  'CMPGN_EXTID' ).
*
*
*

ENDFORM.                    " FIELDCAT_INIT
*&---------------------------------------------------------------------*
*&      Form  EVENTTAB_BUILD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GT_EVENTS[]  text
*----------------------------------------------------------------------*
FORM EVENTTAB_BUILD  USING    P_GT_EVENTS TYPE SLIS_T_EVENT.
  DATA: LS_EVENT TYPE SLIS_ALV_EVENT.
*
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      I_LIST_TYPE = 0
    IMPORTING
      ET_EVENTS   = P_GT_EVENTS.
  READ TABLE P_GT_EVENTS WITH KEY NAME = SLIS_EV_TOP_OF_PAGE
                         INTO LS_EVENT.
  IF SY-SUBRC = 0.
    MOVE GC_FORMNAME_TOP_OF_PAGE TO LS_EVENT-FORM.
    APPEND LS_EVENT TO P_GT_EVENTS.
  ENDIF.


ENDFORM.                    " EVENTTAB_BUILD
*&---------------------------------------------------------------------*
*&      Form  COMMENT_BUILD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GT_LIST_TOP_OF_PAGE[]  text
*----------------------------------------------------------------------*
FORM COMMENT_BUILD  USING    P_GT_TOP_OF_PAGE TYPE SLIS_T_LISTHEADER.
  DATA: LS_LINE TYPE SLIS_LISTHEADER.
*
* Listen berschrift: Typ H
  CLEAR LS_LINE.
  LS_LINE-TYP  = 'H'.
* LS_LINE-KEY:  not used for this type
  LS_LINE-INFO = TEXT-001.
  APPEND LS_LINE TO P_GT_TOP_OF_PAGE.

ENDFORM.                    " COMMENT_BUILD
*&---------------------------------------------------------------------*
*&      Form  GROUP_BUILD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GT_SP_GROUP[]  text
*----------------------------------------------------------------------*
FORM GROUP_BUILD  USING    P_GT_SP_GROUP TYPE SLIS_T_SP_GROUP_ALV.
  DATA: LS_SP_GROUP TYPE SLIS_SP_GROUP_ALV.
*
  CLEAR  LS_SP_GROUP.
  LS_SP_GROUP-SP_GROUP = 'A'.
  LS_SP_GROUP-TEXT     = TEXT-005.
  APPEND LS_SP_GROUP TO P_GT_SP_GROUP.

ENDFORM.                    " GROUP_BUILD
*&---------------------------------------------------------------------*
*&      Form  VARIANT_INIT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM VARIANT_INIT .
*
  CLEAR G_VARIANT.
  G_VARIANT-REPORT = G_REPID.

ENDFORM.                    " VARIANT_INIT
*&---------------------------------------------------------------------*
*&      Form  LAYOUT_BUILD
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_GS_LAYOUT  text
*----------------------------------------------------------------------*
FORM LAYOUT_BUILD  USING    P_GS_LAYOUT TYPE SLIS_LAYOUT_ALV.
* no exceptions
  P_GS_LAYOUT-BOX_FIELDNAME     = G_BOXNAM.
  P_GS_LAYOUT-BOX_TABNAME       = G_TABNAME_HEADER.
  P_GS_LAYOUT-HEADER_TEXT       = TEXT-071.
  P_GS_LAYOUT-ITEM_TEXT         = TEXT-072.
  P_GS_LAYOUT-DEFAULT_ITEM      = 'X'.
  P_GS_LAYOUT-F2CODE            = ''.                       "P_F2CODE.
  P_GS_LAYOUT-ZEBRA             = ''.  "P_ZEBRA.
  P_GS_LAYOUT-COLWIDTH_OPTIMIZE = ''.  "P_COLOPT.
  P_GS_LAYOUT-NO_INPUT          = ''.  "P_NOINPT.
  P_GS_LAYOUT-NO_COLHEAD        = ''.  "P_NOCOLH.
  P_GS_LAYOUT-TOTALS_TEXT       = ''.  "P_TOTEXT.
  P_GS_LAYOUT-SUBTOTALS_TEXT    = ''.  "P_STTEXT.
  P_GS_LAYOUT-TOTALS_ONLY       = ''.  "P_TOTONL.
  P_GS_LAYOUT-KEY_HOTSPOT       = ''.   "P_KEYHOT.
*  P_GS_LAYOUT-hotspot_fieldname = 'CMPGN_ID'.

  P_GS_LAYOUT-DETAIL_POPUP      = ''.  "P_DETPOP.
  P_GS_LAYOUT-GROUP_CHANGE_EDIT = ''.   "P_GROUPS.
* E05_LS_LAYOUT-GROUP_BUTTONS     = P_GROUPB.
  P_GS_LAYOUT-GROUP_BUTTONS     = SPACE.
  P_GS_LAYOUT-NO_SUMCHOICE(1)   = 'X'.     " no choice for summing up
  P_GS_LAYOUT-NO_TOTALLINE(1)   = 'X'.     " no total line
  P_GS_LAYOUT-NO_SUBCHOICE(1)   = 'X'.     " no choice for subtotals
  P_GS_LAYOUT-NO_SUBTOTALS(1)   = 'X'.     " no subtotals possible
  P_GS_LAYOUT-NO_UNIT_SPLITTING = 'X'.


ENDFORM.                    " LAYOUT_BUILD

*---------------------------------------------------------------------*
*       FORM TOP_OF_PAGE                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM TOP_OF_PAGE.
*
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      IT_LIST_COMMENTARY = GT_LIST_TOP_OF_PAGE.
ENDFORM.                    "TOP_OF_PAGE

*&---------------------------------------------------------------------*
*&    FORM USER_COMMAND                                                *
*----------------------------------------------------------------------*
FORM USER_COMMAND  USING R_UCOMM    LIKE SY-UCOMM
                         RS_SELFIELD TYPE SLIS_SELFIELD.
* Read table values from ALV interface
  READ TABLE XHDTAB INTO SHDTAB INDEX RS_SELFIELD-TABINDEX.
  LOOP AT XOUTTAB INTO SOUTTAB
                WHERE CMPGN_ID = SHDTAB-CMPGN_ID.
  ENDLOOP.

* Perform User action
* Show Rebate agreement
  IF R_UCOMM = 'ANZE'.
    IF RS_SELFIELD-SEL_TAB_FIELD NE 'XOUTTAB-KNUMA'.
*    Message 'Bitte auf Bonusabsprache Positionieren'
    ELSE.
      SET PARAMETER ID 'VBO' FIELD RS_SELFIELD-VALUE.
      CALL TRANSACTION 'VBO2' AND SKIP FIRST SCREEN.
    ENDIF.
* Perform Rebate Payout
  ELSEIF R_UCOMM = 'AUSZ'.
    IF RS_SELFIELD-TABNAME NE 'XHDTAB'.
*    Message 'Bitte Cursor auf Kampagne Positionieren'
    ELSE.
*  Prepare Popup for Rebate Value
      REFRESH XFIELDS.
      CLEAR SFIELDS.
      SFIELDS-TABNAME   = 'KONPD'.
      SFIELDS-FIELDNAME = 'BZWRT'.
      SFIELDS-COMP_TAB  = 'KONA'.
      SFIELDS-COMP_FIELD = 'WAERS'.
      SFIELDS-FIELD_ATTR  = '01'.
      SFIELDS-FIELD_OBL  = 'X'.
      APPEND SFIELDS TO XFIELDS.
      CLEAR SFIELDS.
      SFIELDS-TABNAME     = 'KONA'.
      SFIELDS-FIELDNAME   = 'WAERS'.
      SFIELDS-VALUE       = 'USD'.
      SFIELDS-FIELD_ATTR  = '02'.
      APPEND SFIELDS TO XFIELDS.

      CALL FUNCTION 'POPUP_GET_VALUES'
        EXPORTING
          POPUP_TITLE  = TEXT-001
          START_COLUMN = '5'
          START_ROW    = '5'
        IMPORTING
          RETURNCODE   = SRETURN
        TABLES
          FIELDS       = XFIELDS.

      IF SRETURN NE 'A'.
*       Read input value
        LOOP AT XFIELDS INTO SFIELDS WHERE FIELDNAME = 'BZWRT'.
          WRITE SFIELDS-VALUE+117(15) TO ZBZWRT.
        ENDLOOP.
        IF PBATCH = 'X'.  "Batch mode
**         Value must be XXX,XX
*          ZBZWRT+11(1) = ','.
*          PERFORM BDC_DYNPRO      USING 'SAPMV13A' '0401'.
*          PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                        '/00'.
*          PERFORM BDC_FIELD       USING 'RV13A-KNUMA_BO'
*                                        SOUTTAB-KNUMA.
*          PERFORM BDC_DYNPRO      USING 'SAPMV13A' '0410'.
*          PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                        '=MAUS'.
*          PERFORM BDC_DYNPRO      USING 'SAPMV13A' '3007'.
**          perform bdc_field       using 'KONPD-BZWRT'
**                                          zbzwrt.
*          PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                        '=MARL'.
*          PERFORM BDC_DYNPRO      USING 'SAPMV13A' '3007'.
*          PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                        '=PDMB'.
*          PERFORM BDC_DYNPRO      USING 'SAPMV13A' '0306'.
*          PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                        '/00'.
*          PERFORM BDC_FIELD       USING 'KONPD-BZWRT'
*                                         ZBZWRT.
*          PERFORM BDC_DYNPRO      USING 'SAPMV13A' '0306'.
*          PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                        '=BACK'.
**          perform bdc_field       using 'KONPD-BZWRT'
**                                          zbzwrt.
*          PERFORM BDC_DYNPRO      USING 'SAPMV13A' '3007'.
*          PERFORM BDC_FIELD       USING 'BDC_OKCODE'
*                                        '=SICH'.
*          CALL TRANSACTION 'VBO2' USING BDCDATA MODE 'A'.
**                       mode: 'A' Anzeigen der Dynpros
**                             'E' Anzeigen nur, wenn ein Fehler auftrat
**                             'N' keine Anzeige
**                             'P' keine Anzeige. Debugging ist m glich
*
        ELSE.        " Function mode
          CALL FUNCTION 'Z_BONUSPAYOUT_PREPARE'
            EXPORTING
              ZKNUMA  = SOUTTAB-KNUMA
            IMPORTING
              ZKONA   = ZKONA
            TABLES
              ZKONPDB = ZKONPDB
            EXCEPTIONS
              ERROR1  = 1
              OTHERS  = 3.
          IF SY-SUBRC <> 0.
            MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          ENDIF.

*         Werte in ZKONPD schreiben.

          BREAK LOEBLEIN.
          LOOP AT ZKONPDB INTO SKONPDB.
            MOVE ZBZWRT TO SKONPDB-BZWRT.
            SKONPDB-BZWRT = SKONPDB-BZWRT * MINUS1.
            MODIFY ZKONPDB FROM SKONPDB.
          ENDLOOP.

*         Gutschrift anlegen
          CALL FUNCTION 'Z_BONUSPAYOUT'
            EXPORTING
              ZKNUMA  = SOUTTAB-KNUMA
              ZKONA   = ZKONA
            IMPORTING
              VBAK    = VBAK
            TABLES
              ZKONPDB = ZKONPDB
            EXCEPTIONS
              ERROR1  = 1
              ERROR2  = 2
              ERROR3  = 3
              OTHERS  = 4.
          IF SY-SUBRC <> 0.
*         MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          ELSE.
            MESSAGE ID 'VK' TYPE 'I' NUMBER '477'
            WITH TEXT-002 VBAK-VBELN.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.                    " zuser_command



*---------------------------------------------------------------------*
*       FORM SET_PF_STATUS                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM SET_PF_STATUS USING RT_EXTAB TYPE SLIS_T_EXTAB.

  SET PF-STATUS 'ZCPSTANDARD' EXCLUDING RT_EXTAB.

ENDFORM.                    "SET_PF_STATUS



**----------------------------------------------------------------------
**
**   open dataset
**
**----------------------------------------------------------------------
**
*FORM OPEN_DATASET USING P_DATASET.
*  OPEN DATASET P_DATASET
*               FOR INPUT IN TEXT MODE
*               ENCODING DEFAULT.
*  IF SY-SUBRC <> 0.
*    WRITE: / TEXT-E00, SY-SUBRC.
*    STOP.
*  ENDIF.
*ENDFORM.                    "OPEN_DATASET
*
**----------------------------------------------------------------------
**
**   close dataset
**
**----------------------------------------------------------------------
**
*FORM CLOSE_DATASET USING P_DATASET.
*  CLOSE DATASET P_DATASET.
*ENDFORM.                    "CLOSE_DATASET
*
**----------------------------------------------------------------------
**
**   create batchinput session
**
**----------------------------------------------------------------------
**
*FORM OPEN_GROUP.
*  SKIP.
*  WRITE: /(20) 'Create group'(I01), GROUP.
*  SKIP.
** open batchinput group
*  CALL FUNCTION 'BDC_OPEN_GROUP'
*    EXPORTING
*      CLIENT   = SY-MANDT
*      GROUP    = GROUP
*      USER     = USER
*      KEEP     = KEEP
*      HOLDDATE = HOLDDATE.
*  WRITE: /(30) 'BDC_OPEN_GROUP'(I02),
*          (12) 'returncode:'(I05),
*               SY-SUBRC.
*ENDFORM.                    "OPEN_GROUP
*
**----------------------------------------------------------------------
**
**   end batchinput session
**
**----------------------------------------------------------------------
**
*FORM CLOSE_GROUP.
** close batchinput group
*  CALL FUNCTION 'BDC_CLOSE_GROUP'.
*  WRITE: /(30) 'BDC_CLOSE_GROUP'(I04),
*          (12) 'returncode:'(I05),
*               SY-SUBRC.
*ENDFORM.                    "CLOSE_GROUP
*
**----------------------------------------------------------------------
**
**        Start new transaction
**
**----------------------------------------------------------------------
**
*FORM BDC_TRANSACTION USING TCODE.
*  CALL FUNCTION 'BDC_INSERT'
*    EXPORTING
*      TCODE     = TCODE
*    TABLES
*      DYNPROTAB = BDCDATA.
*  IF SMALLLOG <> 'X'.
*    WRITE: /(25) 'BDC_INSERT'(I03),
*                 TCODE,
*            (12) 'returncode:'(I05),
*                 SY-SUBRC,
*                 'RECORD:',
*                 SY-INDEX.
*  ENDIF.
*  REFRESH BDCDATA.
*ENDFORM.                    "BDC_TRANSACTION
*
**----------------------------------------------------------------------
**
**        Start new screen
**
**----------------------------------------------------------------------
**
*FORM BDC_DYNPRO USING PROGRAM DYNPRO.
*  CLEAR BDCDATA.
*  BDCDATA-PROGRAM  = PROGRAM.
*  BDCDATA-DYNPRO   = DYNPRO.
*  BDCDATA-DYNBEGIN = 'X'.
*  APPEND BDCDATA.
*ENDFORM.                    "BDC_DYNPRO
*
**----------------------------------------------------------------------
**
**        Insert field
**
**----------------------------------------------------------------------
**
*FORM BDC_FIELD USING FNAM FVAL.
*  IF FVAL <> NODATA.
*    CLEAR BDCDATA.
*    BDCDATA-FNAM = FNAM.
*    BDCDATA-FVAL = FVAL.
*    APPEND BDCDATA.
*  ENDIF.
*ENDFORM.                    "BDC_FIELD
