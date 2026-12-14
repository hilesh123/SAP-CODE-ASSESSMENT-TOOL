*&---------------------------------------------------------------------*
*& Report  ZBNK_RULE_TRANSPORT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZBNK_RULE_TRANSPORT.                                "nte1107851
*
* Transport of Batching Rules
*
TYPE-POOLS: SLIS.
TABLES: TBNK_RULE.

* List table
DATA: BEGIN OF GT_RULE_TAB OCCURS 0,
         CHECKBOX,
         RULE_ID        LIKE TBNK_RULE-RULE_ID,
         TEXT           LIKE TBNK_RULE_T-TEXT,
         SING_PMNT_FLG  LIKE TBNK_RULE-SING_PMNT_FLG,
         AUT_PMNT_FLG   LIKE TBNK_RULE-AUT_PMNT_FLG,
         DRLDWN_REQ_FLG LIKE TBNK_RULE-DRLDWN_REQ_FLG,
         GROUP_FIELD1   LIKE TBNK_RULE-GROUP_FIELD1,
         GROUP_FIELD2   LIKE TBNK_RULE-GROUP_FIELD2,
      END OF GT_RULE_TAB.

* Definitions for ALV
DATA: GT_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV.
DATA: GS_LAYOUT TYPE SLIS_LAYOUT_ALV.
DATA: G_REPID LIKE SY-REPID.
DATA: GS_VARIANT LIKE DISVARIANT,
      G_SAVE VALUE 'A'.
* Request
DATA: CATEGORY TYPE TRCATEG VALUE 'CUST', "alternativ  'SYST'
      CORRNR   LIKE E070-TRKORR,
      TASK     LIKE E070-TRKORR.

************************************************************************

* selection-screen
SELECT-OPTIONS:
   S_RULEID FOR TBNK_RULE-RULE_ID.

************************************************************************
INITIALIZATION.
************************************************************************
  G_REPID = SY-REPID.
  GS_VARIANT-REPORT = G_REPID.
  PERFORM FIELDCAT_INIT USING GT_FIELDCAT[].
  GS_LAYOUT-F2CODE             = 'PIC1'.
  GS_LAYOUT-DETAIL_POPUP       = 'X'.
  GS_LAYOUT-BOX_FIELDNAME      = 'CHECKBOX'.

************************************************************************
START-OF-SELECTION.
************************************************************************

*----- Data selection
  PERFORM SELECT_DATA.

*----- Output
  CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
    EXPORTING
      I_CALLBACK_PROGRAM       = G_REPID
      I_CALLBACK_USER_COMMAND  = 'USER_COMMAND'
      I_CALLBACK_PF_STATUS_SET = 'PF_STATUS_SET'
      IS_LAYOUT                = GS_LAYOUT
      IT_FIELDCAT              = GT_FIELDCAT
      I_SAVE                   = G_SAVE
      IS_VARIANT               = GS_VARIANT
    TABLES
      T_OUTTAB                 = GT_RULE_TAB
    EXCEPTIONS
      PROGRAM_ERROR            = 1
      OTHERS                   = 2.

  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

*&---------------------------------------------------------------------
*&      Form  FIELDCAT_INIT
*&---------------------------------------------------------------------
FORM FIELDCAT_INIT USING RT_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV.

  DATA: LS_FIELDCAT TYPE SLIS_FIELDCAT_ALV.
  DATA: LT_FIELDCAT TYPE SLIS_T_FIELDCAT_ALV.


  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      I_PROGRAM_NAME     = G_REPID
      I_INTERNAL_TABNAME = 'GT_RULE_TAB'
      I_INCLNAME         = G_REPID
    CHANGING
      CT_FIELDCAT        = LT_FIELDCAT.

  LS_FIELDCAT-FIELDNAME      = 'CHECKBOX'.
  LS_FIELDCAT-COL_POS        = 1.
  LS_FIELDCAT-INTLEN         = 1.
  LS_FIELDCAT-DDIC_OUTPUTLEN = 1.
  LS_FIELDCAT-CHECKBOX       = 'X'.
  LS_FIELDCAT-EMPHASIZE       = 'X'.
  INSERT LS_FIELDCAT INTO TABLE LT_FIELDCAT.

  LOOP AT LT_FIELDCAT INTO LS_FIELDCAT.

    IF LS_FIELDCAT-KEY = 'X'.
      CLEAR LS_FIELDCAT-KEY.
      LS_FIELDCAT-EMPHASIZE       = 'X'.
    ENDIF.

    IF LS_FIELDCAT-EMPHASIZE = 'X' OR
       LS_FIELDCAT-FIELDNAME = 'TEXT'.
    ELSE.
      LS_FIELDCAT-NO_OUT = 'X'.
    ENDIF.

    APPEND LS_FIELDCAT TO RT_FIELDCAT.
  ENDLOOP.

ENDFORM.                "FIELDCAT_INIT
*&---------------------------------------------------------------------*
*&      Form  SELECT_DATA
*&---------------------------------------------------------------------*
FORM  SELECT_DATA.

  SELECT  RULE_ID FROM  TBNK_RULE
    INTO CORRESPONDING FIELDS OF TABLE GT_RULE_TAB
         WHERE  RULE_ID  IN S_RULEID.

  SORT GT_RULE_TAB.
  DELETE ADJACENT DUPLICATES FROM  GT_RULE_TAB.

  LOOP AT  GT_RULE_TAB.

    SELECT SINGLE * FROM  TBNK_RULE
      INTO CORRESPONDING FIELDS OF GT_RULE_TAB
           WHERE  RULE_ID  = GT_RULE_TAB-RULE_ID.

    SELECT SINGLE TEXT FROM  TBNK_RULE_T INTO GT_RULE_TAB-TEXT
           WHERE  RULE_ID  = GT_RULE_TAB-RULE_ID
           AND    LANGU    = SY-LANGU.

    MODIFY GT_RULE_TAB.
  ENDLOOP.

ENDFORM.                    " SELECT_DATA

*&---------------------------------------------------------------------*
*&      Form  USER_COMMAND
*&---------------------------------------------------------------------*
FORM USER_COMMAND USING U_UCOMM  LIKE SY-UCOMM
                        SELFIELD TYPE SLIS_SELFIELD.

  DATA: BEGIN OF LT_ID OCCURS 0,
          RULE_ID TYPE BNK_COM_RULE_ID,
          END OF LT_ID,
        BEGIN OF LT_PRIO OCCURS 0,
          PRIORITY TYPE BNK_COM_RULE_PRIORITY,
          END OF LT_PRIO,
       LT_SVAL LIKE SVAL OCCURS 0 WITH HEADER LINE,
       LT_RULE_COND  TYPE BNK_TAB_RULE_CUST_DISPLAY,
       LS_FIELDCAT   TYPE SLIS_FIELDCAT_ALV,
       LT_FIELDCAT   TYPE SLIS_T_FIELDCAT_ALV,
       L_SELFIELD    TYPE SLIS_SELFIELD.

  CASE U_UCOMM.
    WHEN 'PIC1'.
      READ TABLE GT_RULE_TAB INDEX SELFIELD-TABINDEX.
      CHECK SY-SUBRC = 0.

      SELECT  PRIORITY FROM  TBNK_RULE
        INTO CORRESPONDING FIELDS OF TABLE  LT_PRIO
             WHERE  RULE_ID  = GT_RULE_TAB-RULE_ID.

      CHECK SY-SUBRC = 0.
      DESCRIBE TABLE LT_PRIO LINES SY-TFILL.
      IF SY-TFILL = 1.
        READ TABLE LT_PRIO INDEX 1.
      ELSE.

        LS_FIELDCAT-FIELDNAME      = 'PRIORITY'.
        LS_FIELDCAT-COL_POS        = 1.
        LS_FIELDCAT-INTLEN         = 10.
        LS_FIELDCAT-DDIC_OUTPUTLEN = 20.
        LS_FIELDCAT-EMPHASIZE       = 'X'.
        LS_FIELDCAT-SELTEXT_S = LS_FIELDCAT-SELTEXT_M = 'Priority'(PRI).

        INSERT LS_FIELDCAT INTO TABLE LT_FIELDCAT.

        CALL FUNCTION 'REUSE_ALV_POPUP_TO_SELECT'
          EXPORTING
            I_TITLE     = 'Priority'(PRI)
            I_SELECTION = 'X'
            I_TABNAME   = '1'
            IT_FIELDCAT = LT_FIELDCAT
          IMPORTING
            ES_SELFIELD = L_SELFIELD
          TABLES
            T_OUTTAB    = LT_PRIO.

        CHECK  L_SELFIELD-FIELDNAME = 'PRIORITY'.
        READ TABLE LT_PRIO INDEX L_SELFIELD-TABINDEX.
      ENDIF.

      SELECT        * FROM  TBNK_RULE_SELOP
        INTO CORRESPONDING FIELDS OF TABLE LT_RULE_COND
             WHERE  RULE_ID   =  GT_RULE_TAB-RULE_ID
             AND    PRIORITY  =  LT_PRIO-PRIORITY.

      CALL FUNCTION 'BNK_UI_DISPLAY_ALL_RUL'
        EXPORTING
          I_RULE_ID               = GT_RULE_TAB-RULE_ID
          I_TEXT                  = GT_RULE_TAB-TEXT
          I_TAB_RULE_CUST_DISPLAY = LT_RULE_COND.

    WHEN '&TRN'.

      LOOP AT GT_RULE_TAB WHERE CHECKBOX <> SPACE.
        LT_ID-RULE_ID = GT_RULE_TAB-RULE_ID.
        APPEND LT_ID.
      ENDLOOP.

      IF SY-SUBRC <> 0.
        MESSAGE I453(SF). EXIT.
*   Bitte eine Auswahl treffen
      ENDIF.

    WHEN '&TRD'.

      LT_SVAL-TABNAME   = 'TBNK_RULE'.
      LT_SVAL-FIELDNAME = 'RULE_ID'.
      LT_SVAL-FIELD_OBL = 'X'.
      APPEND LT_SVAL.

      CALL FUNCTION 'POPUP_GET_VALUES'
        EXPORTING
*   NO_VALUE_CHECK        = ' '
          POPUP_TITLE           = 'Deleted Batching Rule'(DEL)
        TABLES
          FIELDS                = LT_SVAL.

      READ TABLE LT_SVAL INDEX 1.
      IF SY-SUBRC = 0 AND  LT_SVAL-VALUE <> SPACE.
        LT_ID-RULE_ID = LT_SVAL-VALUE.
        APPEND LT_ID.
      ELSE.
        EXIT.
      ENDIF.
  ENDCASE.

  CHECK U_UCOMM = '&TRN' OR U_UCOMM = '&TRD'.

*----- Obtain Request
  CALL FUNCTION 'TR_ORDER_CHOICE_CORRECTION'
    EXPORTING
      IV_CATEGORY            = CATEGORY
      IV_CLI_DEP             = ' '
    IMPORTING
      EV_ORDER               = CORRNR
      EV_TASK                = TASK
    EXCEPTIONS
      INVALID_CATEGORY       = 1
      NO_CORRECTION_SELECTED = 2
      OTHERS                 = 3.

  IF SY-SUBRC <> 0.
    MESSAGE I254(SF).
*   Es wurde kein Transportauftrag ausgewaehlt
    EXIT.
  ENDIF.

  PERFORM TRANSPORT_RULE  TABLES LT_ID USING 'TBNK_RULE'.
  PERFORM TRANSPORT_RULE  TABLES LT_ID USING 'TBNK_RULE_T'.
  PERFORM TRANSPORT_RULE  TABLES LT_ID USING 'TBNK_RULE_SELOP'.

  COMMIT WORK.
  MESSAGE I122(SF).
*   Daten wurden gesichert
  LEAVE PROGRAM.


ENDFORM.                        " USER_COMMAND

*&---------------------------------------------------------------------*
*&      Form  PF_STATUS_SET
*&---------------------------------------------------------------------*
FORM PF_STATUS_SET USING EXTAB TYPE SLIS_T_EXTAB.

  SET PF-STATUS 'LISTTOOL' EXCLUDING EXTAB.

ENDFORM.                    " PF_STATUS_SET

*&---------------------------------------------------------------------*
*&      Form  TRANSPORT_RULE "idea from program SU22_TRANSPORT_TABLES
*&---------------------------------------------------------------------*
FORM TRANSPORT_RULE  TABLES   UT_ID USING VALUE(U_TABNAME).

  DATA: E071_TAB  LIKE E071  OCCURS 0 WITH HEADER LINE,
        E071K_TAB LIKE E071K OCCURS 0 WITH HEADER LINE.

  PERFORM TRANSPORT_HEADER USING E071_TAB E071K_TAB U_TABNAME.
  APPEND E071_TAB.

  PERFORM TRANSPORT_KEY_DATA TABLES E071K_TAB UT_ID.

  CALL FUNCTION 'TR_APPEND_TO_COMM_OBJS_KEYS'
    EXPORTING
      WI_TRKORR = TASK
    TABLES
      WT_E071   = E071_TAB
      WT_E071K  = E071K_TAB.

ENDFORM.                    " TRANSPORT_RULE

*&---------------------------------------------------------------------*
*&      Form  TRANSPORT_HEADER
*&---------------------------------------------------------------------*
FORM TRANSPORT_HEADER  USING    E071_LINE   STRUCTURE E071
                                E071K_LINE  STRUCTURE E071K
                                VALUE(U_TABNAME).

  E071_LINE-TRKORR     =  TASK.
  E071_LINE-PGMID      = 'R3TR'.
  E071_LINE-OBJECT     = 'TABU'.
  E071_LINE-OBJ_NAME   = U_TABNAME.
  E071_LINE-OBJFUNC    = 'K'.

  E071K_LINE-TRKORR     = TASK.
  E071K_LINE-PGMID      = 'R3TR'.
  E071K_LINE-OBJECT     = 'TABU'.
  E071K_LINE-OBJNAME    = U_TABNAME.
  E071K_LINE-MASTERTYPE = 'TABU'.
  E071K_LINE-MASTERNAME = U_TABNAME.
  E071K_LINE-OBJFUNC    = ' '.

ENDFORM.                    " TRANSPORT_HEADER

*&---------------------------------------------------------------------*
*&      Form  TRANSPORT_KEY_DATA
*&---------------------------------------------------------------------*
FORM TRANSPORT_KEY_DATA  TABLES  E071K_TAB STRUCTURE  E071K
                                 UT_ID.

  DATA: L_RULE_ID TYPE BNK_COM_RULE_ID,
        KEY_CHAR(112) TYPE C.

  LOOP AT UT_ID INTO  L_RULE_ID.
    KEY_CHAR(3) = SY-MANDT.
    KEY_CHAR+3(10) = L_RULE_ID.
    KEY_CHAR+13(1) = '*'.
    E071K_TAB-TABKEY = KEY_CHAR.
    APPEND E071K_TAB.
  ENDLOOP.

ENDFORM.                    " TRANSPORT_KEY_DATA
