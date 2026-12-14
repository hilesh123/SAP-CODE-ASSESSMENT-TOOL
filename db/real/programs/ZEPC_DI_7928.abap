*&---------------------------------------------------------------------*
*& Report  ZEPC_DI_7928_NEW
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZEPC_DI_7928 NO STANDARD PAGE HEADING
                         MESSAGE-ID 5A LINE-SIZE 145.

TYPE-POOLS : TRUXS,SLIS.

TABLES: ESTRH,ESTRI,ZSEPC_DI_7928,T100.

CLASS LCL_EVENT_RECEIVER DEFINITION DEFERRED.

DATA: GT_ESTRH TYPE STANDARD TABLE OF ESTRH,
      GT_ESTRI TYPE STANDARD TABLE OF ESTRI.

DATA: IT_OUT TYPE STANDARD TABLE OF ZSEPC_DI_7928.

DATA: BEGIN OF IINFOTAB OCCURS 0.
        INCLUDE STRUCTURE ZSEPC_DI_7928.
DATA: TLINE LIKE PT1002 OCCURS 0.
DATA: END OF IINFOTAB.

DATA: OK_CODE                   LIKE SY-UCOMM,
      SAVE_OK                   LIKE SY-UCOMM,
      GV_CONTAINER              TYPE SCRFNAME VALUE 'CC_CONTAINER',
      GV_GRID                   TYPE REF TO CL_GUI_ALV_GRID,
      GT_FIELDCAT               TYPE LVC_T_FCAT,
      GS_LAYOUT                 TYPE LVC_S_LAYO,
      GV_MAX                    TYPE I VALUE 100,
      GV_CUSTOM_CONTAINER       TYPE REF TO CL_GUI_CUSTOM_CONTAINER,
      GV_TARG_LANG              TYPE T100-SPRSL,
      GV_SOUR_LANG              TYPE T100-SPRSL,
      GV_REF_STABLE             TYPE LVC_S_STBL,
***      GT_IINFOTAB_DYN0100_TLINE TYPE STANDARD TABLE OF PT1002,
      G_EVENT_RECEIVER          TYPE REF TO LCL_EVENT_RECEIVER,
      GT_OUTTAB                 TYPE TABLE OF ZSEPC_DI_7928,
      GV_DATA_CHANGED           TYPE XFLAG. "if x data was changed, ask for saving

DATA: GT_IINFOTAB_TLINE TYPE STANDARD TABLE OF PT1002-TLINE, "THY270904
      GT_TLINE          TYPE STANDARD TABLE OF PT1002,      "THY270904
      GS_TLINE          LIKE LINE OF GT_TLINE.              "THY270904

FIELD-SYMBOLS: <GS_OUTTAB>           TYPE ZSEPC_DI_7928,
               <GFS_IINFO_TLINE>     LIKE LINE OF IINFOTAB-TLINE,
               <GFS_IINFOTAB_TLINE>  LIKE LINE OF GT_IINFOTAB_TLINE.

DATA: I1000 LIKE <GS_OUTTAB> OCCURS 0 WITH HEADER LINE.
*---------------------------------------------------------------------*
*       CLASS lcl_event_receiver DEFINITION
*---------------------------------------------------------------------*
* naming conventions:
* p  private
* pu public
* pr protected
* v  variable
* s  structure
* t  table
* i  importing
* e  exporting
* EX: pv_flag private variable flag
*---------------------------------------------------------------------*
CLASS LCL_EVENT_RECEIVER DEFINITION.
  PUBLIC SECTION.
    METHODS:

      HANDLE_DATA_CHANGED_FINISHED
         FOR EVENT DATA_CHANGED_FINISHED OF CL_GUI_ALV_GRID
             IMPORTING E_MODIFIED
                       ET_GOOD_CELLS,

      HANDLE_DATA_CHANGED
         FOR EVENT DATA_CHANGED OF CL_GUI_ALV_GRID
             IMPORTING ER_DATA_CHANGED,


      HOTSPOT_PROC
         FOR EVENT HOTSPOT_CLICK OF CL_GUI_ALV_GRID
             IMPORTING
               E_ROW_ID
               E_COLUMN_ID
               ES_ROW_NO,

    HANDLE_TOOLBAR
        FOR EVENT TOOLBAR OF CL_GUI_ALV_GRID
            IMPORTING E_OBJECT E_INTERACTIVE,

    HANDLE_USER_COMMAND
        FOR EVENT USER_COMMAND OF CL_GUI_ALV_GRID
            IMPORTING E_UCOMM.

  PRIVATE SECTION.
* This flag is set if any error occured in one of the
* following methods:
    DATA: PV_ERR_DATA TYPE C.

* Methods to modularize event handler method HANDLE_DATA_CHANGED:
    METHODS: CHECK_1000_1002
     IMPORTING
        IS_CURR_LINE    TYPE LVC_S_MODI
        IV_DATA_CHANGED TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL.

    METHODS: RESET_COLS_SHORT_STEXT.

ENDCLASS.                    "lcl_event_receiver DEFINITION
*---------------------------------------------------------
CLASS LCL_EVENT_RECEIVER IMPLEMENTATION.

  METHOD HANDLE_DATA_CHANGED.
    GV_DATA_CHANGED  = 'X'.                                 "THY130504#
  ENDMETHOD.                    "handle_data_changed

  METHOD CHECK_1000_1002.
  ENDMETHOD.                    "check_1000_1002

  METHOD HOTSPOT_PROC.

    FIELD-SYMBOLS: <LS_OUTTAB>    LIKE LINE OF GT_OUTTAB.

    READ TABLE GT_OUTTAB ASSIGNING <LS_OUTTAB> INDEX E_ROW_ID-INDEX.

***    CASE <LS_OUTTAB>-INFTY.
***      WHEN 1000.
**** Infotyp 1000 are not allowed to change via hotspot processing
***      WHEN 1002.
***        PERFORM PROC_IT1002 USING <LS_OUTTAB>.
***    ENDCASE.

    IF NOT GV_DATA_CHANGED IS INITIAL.
      CALL METHOD RESET_COLS_SHORT_STEXT.
    ENDIF.

  ENDMETHOD.                    "hotspot_proc

  METHOD RESET_COLS_SHORT_STEXT.
* user has changed a forbidden field,
* system should automatically reset to default values
***    PERFORM UPDATE_GT_OUTTAB CHANGING GT_OUTTAB.

    CALL METHOD GV_GRID->REFRESH_TABLE_DISPLAY
      EXPORTING
        IS_STABLE = GV_REF_STABLE.
  ENDMETHOD.                    "reset_cols_short_stext

  METHOD HANDLE_DATA_CHANGED_FINISHED.

    DATA: LS_CHG_CELLS TYPE LVC_S_MODI,
          LV_REFRESH   TYPE XFLAG.

    FIELD-SYMBOLS  <LS_OUTTAB> LIKE LINE OF GT_OUTTAB.

* check if column IT1000/1002 of this row was changed
    LOOP AT ET_GOOD_CELLS INTO LS_CHG_CELLS.

      READ TABLE GT_OUTTAB ASSIGNING <LS_OUTTAB> INDEX LS_CHG_CELLS-ROW_ID.

***      CASE <LS_OUTTAB>-INFTY.
***        WHEN '1000'.
***
***          IF ( LS_CHG_CELLS-FIELDNAME = 'SHORT' OR
***               LS_CHG_CELLS-FIELDNAME = 'STEXT' ) AND
***               <LS_OUTTAB>-LANGU = GV_SOUR_LANG.
**** cols stext/short are only editable in infotyp 1000 in targ. lang.
**** reset value in cols. stext/short, fill it with "not editable" label
***            LV_REFRESH = 'X'.
***          ENDIF.
***
***        WHEN '1002'.
***          IF LS_CHG_CELLS-FIELDNAME = 'SHORT' OR
***             LS_CHG_CELLS-FIELDNAME = 'STEXT'.
**** cols stext/short are only editable in infotyp 1000
**** reset value in cols. stext/short, fill it with "not editable" label
***            LV_REFRESH = 'X'.
***          ENDIF.
***      ENDCASE.
    ENDLOOP.

    IF LV_REFRESH IS NOT INITIAL.
* MESSAGE i899(5a) WITH text-fe1.
      CALL METHOD RESET_COLS_SHORT_STEXT.
    ENDIF.

  ENDMETHOD.                    "handle_data_changed_finished

  METHOD HANDLE_TOOLBAR.

    DATA: LS_TOOLBAR  TYPE STB_BUTTON.

  ENDMETHOD.                    "handle_toolbar

  METHOD HANDLE_USER_COMMAND.
    CASE E_UCOMM.
      WHEN 'DEL'.
***        PERFORM DEL_SEL_LINE.
    ENDCASE.
  ENDMETHOD.                    "handle_user_command

ENDCLASS.                    "lcl_event_receiver IMPLEMENTATION

SELECTION-SCREEN BEGIN OF BLOCK DATA WITH FRAME TITLE TEXT-001.
SELECT-OPTIONS S_SUBID FOR ESTRH-SUBID.
SELECTION-SCREEN END OF BLOCK DATA.

SELECTION-SCREEN BEGIN OF BLOCK LANGU WITH FRAME TITLE TEXT-002.
PARAMETERS: P_LANG LIKE T100-SPRSL DEFAULT SY-LANGU OBLIGATORY.
SELECT-OPTIONS S_LANG FOR T100-SPRSL NO INTERVALS.
SELECTION-SCREEN END OF BLOCK LANGU.

START-OF-SELECTION.

  CHECK S_LANG-LOW IS NOT INITIAL.
  PERFORM F_GET_DATA .
  PERFORM F_PROCESS_DATA.

END-OF-SELECTION.

* selected languages (for implementation of class lcl_event_receiver)
  GV_SOUR_LANG = P_LANG.            "(source lang.)
  GV_TARG_LANG = S_LANG-LOW.       "(target lang.)         "note 970143
* stable row/col
  GV_REF_STABLE-ROW = 'X'.
  GV_REF_STABLE-COL = 'X'.

  CALL SCREEN '2000'.
*&---------------------------------------------------------------------*
*&      Form  F_GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_IT_OUT  text
*----------------------------------------------------------------------*
FORM F_GET_DATA.

  SELECT * FROM ESTRH
           INTO TABLE GT_ESTRH
           WHERE SUBID IN S_SUBID.

  IF SY-SUBRC EQ 0.
    SELECT * FROM ESTRI
             INTO TABLE GT_ESTRI
             FOR ALL ENTRIES IN GT_ESTRH
             WHERE RECNROOT EQ GT_ESTRH-RECNROOT.
  ENDIF.
ENDFORM.                    " F_GET_DATA
*&---------------------------------------------------------------------*
*&      Form  F_PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM F_PROCESS_DATA .

  DATA: LS_ESTRH LIKE LINE OF GT_ESTRH,
        LS_ESTRI LIKE LINE OF GT_ESTRI,
        LS_OUTTAB LIKE LINE OF GT_OUTTAB.

  LOOP AT GT_ESTRH INTO LS_ESTRH.
    LOOP AT GT_ESTRI INTO LS_ESTRI
                     WHERE RECNROOT EQ LS_ESTRH-RECNROOT.
      MOVE-CORRESPONDING: LS_ESTRH TO LS_OUTTAB,
                          LS_ESTRI TO LS_OUTTAB.
      APPEND LS_OUTTAB TO GT_OUTTAB.
      MOVE-CORRESPONDING LS_OUTTAB TO iinfotab.
*      iinfotab-tline[] = t1002[].
      APPEND IINFOTAB.
      CLEAR LS_OUTTAB.
    ENDLOOP.
  ENDLOOP.

ENDFORM.                    " F_PROCESS_DATA
*&---------------------------------------------------------------------*
*&      Module  SET_STATUS_TITLE  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE SET_STATUS_TITLE OUTPUT.
  SET PF-STATUS 'SUST'.
  IF GV_CUSTOM_CONTAINER IS INITIAL.

    PERFORM CREATE_AND_INIT_ALV CHANGING GT_OUTTAB
                                         GT_FIELDCAT
                                         GS_LAYOUT.
  ENDIF.
ENDMODULE.                 " SET_STATUS_TITLE  OUTPUT
*&---------------------------------------------------------------------*
*&      Form  CREATE_AND_INIT_ALV
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_GT_OUTTAB  text
*      <--P_GT_FIELDCAT  text
*      <--P_GS_LAYOUT  text
*----------------------------------------------------------------------*
FORM CREATE_AND_INIT_ALV  CHANGING CT_OUTTAB   LIKE   GT_OUTTAB[]
                                  CT_FIELDCAT TYPE   LVC_T_FCAT
                                  CS_LAYOUT   TYPE   LVC_S_LAYO.

  DATA: LT_EXCLUDE TYPE UI_FUNCTIONS.
  DATA: LS_VARIANT TYPE DISVARIANT.            "Note 1509188

  CREATE OBJECT GV_CUSTOM_CONTAINER
    EXPORTING
      CONTAINER_NAME = GV_CONTAINER.
  CREATE OBJECT GV_GRID
    EXPORTING
      I_PARENT = GV_CUSTOM_CONTAINER.
* build fieldcatalog with editable col. stext, shortt, description
* edit enabled.
  PERFORM BUILD_FCAT CHANGING CT_FIELDCAT.
* 2.Optionally restrict generic functions to 'change only'.
*   (The user shall not be able to add new lines).
  PERFORM EXCLUDE_TB_FUNCTIONS CHANGING LT_EXCLUDE.

  PERFORM F_FINAL_PROCESS CHANGING CT_OUTTAB.

* provide the fieldname for style (input/display field)
  CS_LAYOUT-STYLEFNAME = 'CELLTAB'.
* translate language-dependent data sets
  CS_LAYOUT-GRID_TITLE = TEXT-SAS.

  LS_VARIANT = 'ZEPC_DI_7928_NEW'.                      "Note 1509188

  CALL METHOD GV_GRID->SET_TABLE_FOR_FIRST_DISPLAY
    EXPORTING
      IS_LAYOUT            = CS_LAYOUT
      IT_TOOLBAR_EXCLUDING = LT_EXCLUDE
      IS_VARIANT           = LS_VARIANT         "Note 1509188
    CHANGING
      IT_FIELDCATALOG      = CT_FIELDCAT
      IT_OUTTAB            = CT_OUTTAB.

* set editable cells to ready for input
  CALL METHOD GV_GRID->SET_READY_FOR_INPUT
    EXPORTING
      I_READY_FOR_INPUT = 1.

* Optionally register ENTER to raise event DATA_CHANGED.
* (Per default the user may check data by using the check icon).
  CALL METHOD GV_GRID->REGISTER_EDIT_EVENT
    EXPORTING
      I_EVENT_ID = CL_GUI_ALV_GRID=>MC_EVT_ENTER.

*  CALL METHOD gv_grid->register_edit_event
*    EXPORTING
*      i_event_id = cl_gui_alv_grid=>MC_STYLE_HOTSPOT.

  CREATE OBJECT G_EVENT_RECEIVER.
  SET HANDLER G_EVENT_RECEIVER->HANDLE_DATA_CHANGED             FOR GV_GRID.
  SET HANDLER G_EVENT_RECEIVER->HOTSPOT_PROC                    FOR GV_GRID.
  SET HANDLER G_EVENT_RECEIVER->HANDLE_DATA_CHANGED_FINISHED    FOR GV_GRID.
  SET HANDLER G_EVENT_RECEIVER->HANDLE_USER_COMMAND             FOR GV_GRID.
  SET HANDLER G_EVENT_RECEIVER->HANDLE_TOOLBAR                  FOR GV_GRID.

  CALL METHOD GV_GRID->SET_TOOLBAR_INTERACTIVE.

ENDFORM.                    " CREATE_AND_INIT_ALV
*&---------------------------------------------------------------------*
*&      Form  BUILD_FCAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_CT_FIELDCAT  text
*----------------------------------------------------------------------*
FORM BUILD_FCAT  CHANGING CT_FCAT TYPE LVC_T_FCAT.

  DATA: WA_CT_FCAT LIKE LINE OF CT_FCAT.    "Note 1509188
  FIELD-SYMBOLS <LS_FCAT> TYPE LVC_S_FCAT.

  CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
    EXPORTING
      I_STRUCTURE_NAME = 'ZSEPC_DI_7928'
    CHANGING
      CT_FIELDCAT      = CT_FCAT.

  CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
    EXPORTING
      I_STRUCTURE_NAME = 'PT1002'
    CHANGING
      CT_FIELDCAT      = CT_FCAT.

  CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
    EXPORTING
      I_STRUCTURE_NAME = 'ICON'
    CHANGING
      CT_FIELDCAT      = CT_FCAT.

  LOOP AT CT_FCAT ASSIGNING <LS_FCAT>.

    IF <LS_FCAT>-FIELDNAME = 'SHORT' OR
       <LS_FCAT>-FIELDNAME = 'STEXT' .
* for IT1002/object descriptions field "TLINE" must not be editable!
* description will be edited by explicit call via an icon
      <LS_FCAT>-EDIT = 'X'.
      <LS_FCAT>-COL_OPT = 'X'.

      MODIFY CT_FCAT FROM <LS_FCAT>.

    ELSEIF  <LS_FCAT>-FIELDNAME = 'TLINE' OR
            <LS_FCAT>-FIELDNAME = 'NAME'.

      IF <LS_FCAT>-FIELDNAME = 'TLINE'.
        <LS_FCAT>-HOTSPOT = 'X'.
        <LS_FCAT>-COLTEXT    = TEXT-011.
        <LS_FCAT>-TOOLTIP    = TEXT-011.
        <LS_FCAT>-SCRTEXT_L  = TEXT-011.
        <LS_FCAT>-SCRTEXT_M  = TEXT-011.
        <LS_FCAT>-SCRTEXT_S  = TEXT-011.
      ENDIF.

      IF <LS_FCAT>-FIELDNAME = 'NAME'.
        <LS_FCAT>-ICON       = 'X'.                         "for IT1002
        <LS_FCAT>-HOTSPOT    = 'X'.
        <LS_FCAT>-COLTEXT    = TEXT-MAT.
        <LS_FCAT>-TOOLTIP    = TEXT-MAT.
        <LS_FCAT>-SCRTEXT_L  = TEXT-MAT.
        <LS_FCAT>-SCRTEXT_M  = TEXT-MAT.
        <LS_FCAT>-SCRTEXT_S  = TEXT-MAT.
      ENDIF.

      <LS_FCAT>-COL_OPT = 'X'.

      MODIFY CT_FCAT FROM <LS_FCAT>.

    ENDIF.
  ENDLOOP.
ENDFORM.                    " BUILD_FCAT
*&---------------------------------------------------------------------*
*&      Form  EXCLUDE_TB_FUNCTIONS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LT_EXCLUDE  text
*----------------------------------------------------------------------*
FORM EXCLUDE_TB_FUNCTIONS  CHANGING PT_EXCLUDE TYPE UI_FUNCTIONS.
* Only allow to change data not to create new entries (exclude
* generic functions).

  DATA LS_EXCLUDE TYPE UI_FUNC.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_COPY_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_DELETE_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_APPEND_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_INSERT_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_MOVE_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_CUT.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_UNDO.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_MOVE_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_REFRESH.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE_NEW_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_SUBTOT.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_MB_FILTER.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_CHECK.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_MB_SUM.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_VIEWS.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_DETAIL.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_URL_COPY_TO_CLIPBOARD.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_INFO.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_SORT.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_SORT_ASC.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_SORT_DSC.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_SUBTOT.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_MB_EXPORT.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_SUM.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_GRAPH.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_PRINT_PREV.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_COPY_ROW.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.


  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOC_COPY.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.


  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_LOAD_VARIANT.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_MB_VARIANT.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.

  LS_EXCLUDE = CL_GUI_ALV_GRID=>MC_FC_DESELECT_ALL.
  APPEND LS_EXCLUDE TO PT_EXCLUDE.
ENDFORM.                    " EXCLUDE_TB_FUNCTIONS
*&---------------------------------------------------------------------*
*&      Form  F_FINAL_PROCESS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_CT_OUTTAB  text
*----------------------------------------------------------------------*
FORM F_FINAL_PROCESS  CHANGING CT_OUTTAB LIKE GT_OUTTAB.

***  DATA:   LS_OUTTAB       LIKE LINE OF GT_OUTTAB,
***          LV_OUTTAB       LIKE LINE OF GT_OUTTAB,
***          LV_1000         TYPE P1000,
***          LV_TABIX        TYPE SY-TABIX,
***          LV_LINES        TYPE I,
***          LV_IGNORE_PRED  TYPE XFLAG,
***          LC_ICON_CH_TXT  TYPE TV_IMAGE VALUE 'ICON_CHANGE_TEXT',
***          LC_ICON_SHW_TXT TYPE TV_IMAGE VALUE 'ICON_DISPLAY_TEXT',
***          LV_ICON_CH_TXT  TYPE TV_IMAGE,
***          LV_ICON_SHW_TXT TYPE TV_IMAGE,
***          LT_CELLTAB      TYPE LVC_T_STYL.
***
***
***  FIELD-SYMBOLS: <LS_TLINE> TYPE PT1002,
***                 <LV_P1000> TYPE ZSEPC_DI_7928.
***
***  LV_LINES = LINES( I1000 ).
***
**** first assign all Infotyp 1000 entries
***  LOOP AT I1000 ASSIGNING <LV_P1000>.
**** fill text for infty and subtype
******    PERFORM GET_SUBTY_TXT USING <LV_P1000>-INFTY   "Note 1509188
******                                <LV_P1000>-SUBTY
******                        CHANGING LV_OUTTAB-SUTXT.
***
******    PERFORM GET_INFTY_TXT USING <LV_P1000>-INFTY   "Note 1509188
******                        CHANGING LV_OUTTAB-ITEXT.
***
******    MOVE-CORRESPONDING <LV_P1000> TO LV_OUTTAB.
***
******    IF LV_1000 IS INITIAL.
******      LV_1000 = <LV_P1000>.
******    ENDIF.
***
**** last IT 1000 entry
***    IF SY-TABIX = LV_LINES.
***      LV_IGNORE_PRED = 'X'.
***    ENDIF.
***
******    IF ( <LV_P1000>-PLVAR <> LV_1000-PLVAR OR
******         <LV_P1000>-OTYPE <> LV_1000-OTYPE OR
******         <LV_P1000>-OBJID <> LV_1000-OBJID ).
******* another object is in process before adding this
******* object to the global table, fill global table with
******* IT 1002 entries from predecessor
******      READ TABLE IINFOTAB WITH KEY PLVAR = LV_1000-PLVAR
******                                   OTYPE = LV_1000-OTYPE
******                                   OBJID = LV_1000-OBJID
******                                   TRANSPORTING NO FIELDS.
******* find 1002 entries
******      IF SY-SUBRC IS INITIAL.
******
******* add them to global table
******        LOOP AT IINFOTAB WHERE
******                         PLVAR = LV_1000-PLVAR AND
******                         OTYPE = LV_1000-OTYPE AND
******                         OBJID = LV_1000-OBJID.
******
******          LS_OUTTAB-PLVAR  = IINFOTAB-PLVAR.
******          LS_OUTTAB-OTYPE  = IINFOTAB-OTYPE.
******          LS_OUTTAB-OBJID  = IINFOTAB-OBJID.
******          LS_OUTTAB-INFTY  = IINFOTAB-INFTY.
******          LS_OUTTAB-SUBTY  = IINFOTAB-SUBTY.
******          LS_OUTTAB-BEGDA  = IINFOTAB-BEGDA.
******          LS_OUTTAB-ENDDA  = IINFOTAB-ENDDA.
******          LS_OUTTAB-SHORT  = ''.
******          LS_OUTTAB-STEXT  = ''.
******* fill text for infty and subtype
******          PERFORM GET_SUBTY_TXT USING IINFOTAB-INFTY  "Note 1509188
******                                      IINFOTAB-SUBTY
******                             CHANGING LS_OUTTAB-SUTXT.
******
******          PERFORM GET_INFTY_TXT USING IINFOTAB-INFTY  "Note 1509188
******                             CHANGING LS_OUTTAB-ITEXT.
***
***
******* show only the first line of the "object description"
******* (Editor!)
******          READ TABLE IINFOTAB-TLINE ASSIGNING <LS_TLINE> INDEX 1.
******          IF <LS_TLINE> IS ASSIGNED.
******            LS_OUTTAB-TLINE  = <LS_TLINE>.
******          ENDIF.
**** set icon for displaying/editing it 1002 text
**** source language - display
***    IF IINFOTAB-LANGU = P_LANG.
***      LS_OUTTAB-LANGU = IINFOTAB-LANGU.
***      PERFORM CREATE_ICON   USING    LC_ICON_SHW_TXT
***                                     TEXT-SHW
***                            CHANGING LV_ICON_SHW_TXT.
***
***      LS_OUTTAB-NAME  = LV_ICON_SHW_TXT.
***    ENDIF.
***
**** target language - edit
***    READ TABLE S_LANG WITH KEY LOW = IINFOTAB-LANGU.        "THY270904
***
***    IF SY-SUBRC IS INITIAL.                                 "THY270904
***      IF IINFOTAB-LANGU = S_LANG-LOW.
***        LS_OUTTAB-LANGU = IINFOTAB-LANGU.
***        PERFORM CREATE_ICON   USING    LC_ICON_CH_TXT
***                                       TEXT-CHG
***                              CHANGING LV_ICON_CH_TXT.
***
***        LS_OUTTAB-NAME  =  LV_ICON_CH_TXT.
***      ENDIF.
***    ENDIF.                                                  "THY270904
***
***    PERFORM FILL_CELLTAB_1000 USING    '1002'
***                                        LS_OUTTAB-LANGU
***                              CHANGING  LT_CELLTAB.
***
***    LS_OUTTAB-CELLTAB = LT_CELLTAB.
***
***
***    APPEND LS_OUTTAB TO CT_OUTTAB.
***    CLEAR: LS_OUTTAB, LT_CELLTAB[].
***  ENDLOOP.
***
***ENDIF.
***ENDIF.
***
**** get processed object for next turn
***LV_1000 = <LV_P1000>.
***
**** add infotyp 1000 entry
***PERFORM FILL_CELLTAB_1000 USING   '1000'
***                                   LV_OUTTAB-LANGU
***                          CHANGING LT_CELLTAB.
***LV_OUTTAB-CELLTAB = LT_CELLTAB.
***APPEND LV_OUTTAB TO CT_OUTTAB.
***CLEAR LT_CELLTAB[].
***
***IF LV_IGNORE_PRED IS NOT INITIAL.
**** last object in last line
***READ TABLE IINFOTAB WITH KEY PLVAR = <LV_P1000>-PLVAR
***                             OTYPE = <LV_P1000>-OTYPE
***                             OBJID = <LV_P1000>-OBJID
***                             TRANSPORTING NO FIELDS.
**** find 1002 entries
***IF SY-SUBRC IS INITIAL.
**** add them to global table
***  LOOP AT IINFOTAB WHERE
***                   PLVAR = <LV_P1000>-PLVAR AND
***                   OTYPE = <LV_P1000>-OTYPE AND
***                   OBJID = <LV_P1000>-OBJID.
***
***    LS_OUTTAB-PLVAR  = IINFOTAB-PLVAR.
***    LS_OUTTAB-OTYPE  = IINFOTAB-OTYPE.
***    LS_OUTTAB-OBJID  = IINFOTAB-OBJID.
***    LS_OUTTAB-INFTY  = IINFOTAB-INFTY.
***    LS_OUTTAB-SUBTY  = IINFOTAB-SUBTY.
***    LS_OUTTAB-BEGDA  = IINFOTAB-BEGDA.
***    LS_OUTTAB-ENDDA  = IINFOTAB-ENDDA.
***    LS_OUTTAB-SHORT  = ''.
***    LS_OUTTAB-STEXT  = ''.
***
**** fill text for infty and subtype
***    PERFORM GET_SUBTY_TXT USING IINFOTAB-INFTY  "Note 1509188
***                                IINFOTAB-SUBTY
***                       CHANGING LS_OUTTAB-SUTXT.
***
***    PERFORM GET_INFTY_TXT USING IINFOTAB-INFTY  "Note 1509188
***                       CHANGING LS_OUTTAB-ITEXT.
***
**** show only the first line of the "object description"
**** (Editor!)
***    READ TABLE IINFOTAB-TLINE ASSIGNING <LS_TLINE> INDEX 1.
***    IF <LS_TLINE> IS ASSIGNED.
***      LS_OUTTAB-TLINE  = <LS_TLINE>.
***    ENDIF.
***
**** set icon for displaying/editing it 1002 text
**** source language - display
***    IF IINFOTAB-LANGU = ZLANG.
***      LS_OUTTAB-LANGU = IINFOTAB-LANGU.
***
***      PERFORM CREATE_ICON   USING    LC_ICON_SHW_TXT
***                                     TEXT-SHW
***                            CHANGING LV_ICON_SHW_TXT.
***
***      LS_OUTTAB-NAME  = LV_ICON_SHW_TXT.
***    ENDIF.
**** target language - edit
***    READ TABLE PZLANG WITH KEY LOW = IINFOTAB-LANGU.        "THY270904
***
***    IF SY-SUBRC IS INITIAL.                                 "THY270904
***      IF IINFOTAB-LANGU = PZLANG-LOW.
***        LS_OUTTAB-LANGU = IINFOTAB-LANGU.
***
***        PERFORM CREATE_ICON   USING    LC_ICON_CH_TXT
***                                       TEXT-CHG
***                              CHANGING LV_ICON_CH_TXT.
***
***        LS_OUTTAB-NAME  = LV_ICON_CH_TXT.
***      ENDIF.
***    ENDIF.                                                  "THY270904
***
***    PERFORM FILL_CELLTAB_1000 USING    '1002'
***                                       LS_OUTTAB-LANGU
***                             CHANGING  LT_CELLTAB.
***    LS_OUTTAB-CELLTAB = LT_CELLTAB..
***
***    APPEND LS_OUTTAB TO CT_OUTTAB.
***    CLEAR: LS_OUTTAB, LT_CELLTAB[].
***  ENDLOOP.
***
***ENDIF.
***ENDIF.
***
***ENDLOOP.

ENDFORM.                    " F_FINAL_PROCESS
