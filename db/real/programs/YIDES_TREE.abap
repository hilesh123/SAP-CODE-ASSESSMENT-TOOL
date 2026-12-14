REPORT YIDES MESSAGE-ID YI.
*
*&---------------------------------------------------------------------*
*& Include TREX1TOP                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
  INCLUDE <CTLDEF>.
  INCLUDE CNT4DEFS.
  INCLUDE <ICON>.
* CAUTION: YIS_MTREEITM is the name of the item structure which must
*          be defined by the programmer. Original is MTREEITM
  TYPES: NODE_TABLE_TYPE LIKE STANDARD TABLE OF TREEV_NODE
                         WITH DEFAULT KEY,
         ITEM_TABLE_TYPE LIKE STANDARD TABLE OF YIS_MTREEITM
                         WITH DEFAULT KEY.
* Handle of the Tree Control
  DATA: TREE TYPE CNTL_HANDLE,
        TREE_CONTROL_CREATED,
        OK_CODE LIKE SY-UCOMM.
* Fields on Dynpro 400
  DATA: G_EVENT(15),
        G_NODE_KEY LIKE TREEV_ITEM-NODE_KEY,
        G_ITEM_NAME LIKE TREEV_ITEM-ITEM_NAME.
* database
  TABLES: YIT_TREE, YIT_TREE_COMP, YIT_TREE_COMPT.
  DATA:   BEGIN OF TAB_TREE_COMP OCCURS 0,
            NODE_KEY LIKE YIT_TREE_COMP-NODE_KEY,
            KTEXT    LIKE YIT_TREE_COMPT-KTEXT,
          END   OF TAB_TREE_COMP.
* constants
  CONSTANTS: CONST_STYLE_TEXT_BLUE  LIKE MTREEITM-STYLE VALUE 2.
  CONSTANTS: CONST_STYLE_TEXT_GREY  LIKE MTREEITM-STYLE VALUE 3.
  CONSTANTS: CONST_STYLE_BACK_RED   LIKE MTREEITM-STYLE VALUE 5.
  CONSTANTS: CONST_STYLE_BACK_GREEN LIKE MTREEITM-STYLE VALUE 6.
  CONSTANTS: CONST_STYLE_BACK_YELLO LIKE MTREEITM-STYLE VALUE 7.
  CONSTANTS: CONST_FONT_TEXT_BOLD   LIKE  MTREEITM-FONT VALUE 1.
*&---------------------------------------------------------------------*
*& MAIN MAIN MAIN   MAIN MAIN MAIN   MAIN MAIN MAIN   MAIN MAIN MAIN   *
*&                                                                     *
*&---------------------------------------------------------------------*
  CALL FUNCTION 'CONTROL_INIT'. " Controls are used

  SET SCREEN 400.
*&---------------------------------------------------------------------*
*&      Module  pbo_400  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE PBO_400 OUTPUT.
  SET PF-STATUS SY-DYNNR.
* The Tree Control has not been created yet.
  IF TREE_CONTROL_CREATED IS INITIAL.
* -> Create a Tree Control and insert nodes into it.
    PERFORM CREATE_AND_INIT_TREE.
* -> Assign a callback to each event.
    PERFORM ASSIGN_CALLBACKS.
    TREE_CONTROL_CREATED = 'X'.
  ENDIF.

ENDMODULE.                 " STATUS_0400  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  pai_400  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE PAI_400 INPUT.

ENDMODULE.                 " USER_COMMAND_0400  INPUT
*&---------------------------------------------------------------------*
*&      Form  CREATE_AND_INIT_TREE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM CREATE_AND_INIT_TREE.
  DATA: COLUMNS LIKE TREEV_COL OCCURS 5,
        COLUMN LIKE TREEV_COL,
        HEADERS LIKE TREEV_HDR OCCURS 5,
        HEADER LIKE TREEV_HDR,
        HIERARCHY_HEADER LIKE TREEV_HDR,
        NODE_TABLE TYPE NODE_TABLE_TYPE,
        ITEM_TABLE TYPE ITEM_TABLE_TYPE,
        THIS_REPID LIKE SY-REPID,
        THIS_DYNNR LIKE SY-DYNNR.

* Each line of the table columns describes a column of the tree control.
  COLUMN-WIDTH      = 0.                              "  ....
  COLUMN-WIDTH_CHAR = ' '.
  COLUMN-HIDDEN     = ' '.
  COLUMN-NAME       = 'Column1'.                      "<< 01 >>
  COLUMN-ALIGNMENT  = TREEV_ALIGN_AUTO.
  COLUMN-SELECTABLE = 'X'.
  APPEND COLUMN TO COLUMNS.
  COLUMN-NAME = 'Column2'.                             "<< 02 >>
  COLUMN-ALIGNMENT  = TREEV_ALIGN_AUTO.
  COLUMN-HIDDEN     = ' '.
  COLUMN-SELECTABLE = 'X'.
  APPEND COLUMN TO COLUMNS.

* Definition of the column's headings (Header)
  HIERARCHY_HEADER-END_COL   = 'Column1'.       " Hierarchiy-Header
  HIERARCHY_HEADER-HEADING   = 'Komponenten'.   " extends over Column1
  HIERARCHY_HEADER-WIDTH     = 30.
  HIERARCHY_HEADER-WIDTH_PIX = ' '.
  HIERARCHY_HEADER-TYPE      = TREEV_HEADER_VARIABLE.
  HIERARCHY_HEADER-ALIGNMENT = TREEV_ALIGN_LEFT.
  HEADER-NAME                = 'Header2'.       " The next header
  HEADER-END_COL             = 'Column2'.       " extends over Column2.
  HEADER-HEADING             = ' '.
  HEADER-WIDTH               = 80.
  HEADER-WIDTH_PIX           = ' '.
  HEADER-TYPE                = TREEV_HEADER_VARIABLE.
  HEADER-ALIGNMENT           = TREEV_ALIGN_LEFT.
  APPEND HEADER TO HEADERS.
*
  PERFORM BUILD_NODE_AND_ITEM_TABLE USING NODE_TABLE ITEM_TABLE.

  THIS_REPID = SY-REPID. " Caution: These system fields must not be
  THIS_DYNNR = SY-DYNNR. "          passed to the create function
                         "          directly!!!

  CALL FUNCTION 'TREEV_CREATE_COLUMN_TREE'
       EXPORTING
            OWNER_REPID                   = THIS_REPID
            DYNNR                         = THIS_DYNNR
            CONTAINER                     = 'TREE_CONTAINER'
            LEFT                          = 0  " container on dynpro
            TOP                           = 0  " is used to size control
            WIDTH                         = 0  " => do not set position
            HEIGHT                        = 0  "
            REG_EVENT_EXPAND_NO_CHILDREN  = 'X'
            REGISTER_EVENT_ITEM_DBL_CLICK = 'X' " Definition of the
            REGISTER_EVENT_NODE_DBL_CLICK = 'X' " events which will be
            REGISTER_EVENT_HEADER_CLICK   = 'X' " passed to the backend.
            REGISTER_EVENT_NODE_CONTEXT_M = 'X' " See assign callbacks
            REGISTER_EVENT_ITEM_CONTEXT_M = 'X' " for the semantics of
            REGISTER_EVENT_LINK_CLICK     = 'X' " each event
            REGISTER_EVENT_BUTTON_CLICK   = 'X'
            REGISTER_EVENT_CHECKBOX_CHANGE = 'X'
            ITEM_SELECTION                = 'X'
            NODE_SELECTION_MODE           = TREEV_NODE_SEL_MODE_SINGLE
            HIERARCHY_HEADER              = HIERARCHY_HEADER
            ITEM_TABLE_STRUCTURE_NAME     = 'MTREEITM'
       TABLES
            COLUMNS                       = COLUMNS
            HEADERS                       = HEADERS
            NODE_TABLE                    = NODE_TABLE
            ITEM_TABLE                    = ITEM_TABLE
       CHANGING
            HANDLE                        = TREE
       EXCEPTIONS
            OTHERS                         = 8.

  IF SY-SUBRC <> 0.
    MESSAGE A001 WITH 'TREEV_CREATE_COLUMN_TREE'.
  ENDIF.


ENDFORM.                    " CREATE_AND_INIT_TREE
*&---------------------------------------------------------------------*
*&      Form  ASSIGN_CALLBACKS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ASSIGN_CALLBACKS.

ENDFORM.                    " ASSIGN_CALLBACKS
*&---------------------------------------------------------------------*
*&      Form  build_node_and_item_table
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*

FORM BUILD_NODE_AND_ITEM_TABLE
  USING
    NODE_TABLE TYPE NODE_TABLE_TYPE
    ITEM_TABLE TYPE ITEM_TABLE_TYPE.
  DATA: TAB_TREE_COMPT LIKE YIT_TREE_COMPT OCCURS 0 WITH HEADER LINE,
        NODE           LIKE TREEV_NODE,
        ITEM           LIKE YIS_MTREEITM.
*
*
  DATA LOC_NODE LIKE TREEV_NODE.
  DATA LOC_ITEM LIKE YIS_MTREEITM.
* Read the node table.
  DATA LOC_COUNT LIKE SY-DBCNT.
  SELECT * FROM YIT_TREE_COMPT
    APPENDING CORRESPONDING FIELDS OF TABLE TAB_TREE_COMPT
    WHERE LANGU = SY-LANGU.
  SELECT * FROM YIT_TREE
    APPENDING CORRESPONDING FIELDS OF TABLE NODE_TABLE
    WHERE ISFOLDER <> SPACE
*    where relatkey = space and isfolder <> space
    ORDER BY COUNTER.
*  loc_count = sy-dbcnt.
*  while loc_count > 0.
*    clear loc_count.
*    select * from yit_tree into corresponding fields of node
*      for all entries in node_table
**     read childs
*      where relatkey = node_table-node_key
**     only folders
*      and  isfolder <> space.
**     only new entries
*"     and  ( node_key <> node_table-node_key and
*"            relatkey <> node_table-relatkey     ).
*      read table node_table with key node transporting no fields.
*      check not sy-subrc is initial.
*      append node to node_table.
*      add 1 to loc_count.
*    endselect.
*  endwhile.
  DATA LOC_NUM(2).
  DATA: BEGIN OF LOC_KEY,
         NODE_KEY LIKE  TAB_TREE_COMPT-NODE_KEY,
         LANGU    LIKE  TAB_TREE_COMPT-LANGU,
       END   OF LOC_KEY.
  SORT TAB_TREE_COMPT.
  LOC_KEY-LANGU = SY-LANGU.
  LOOP AT NODE_TABLE INTO NODE.
    LOC_KEY-NODE_KEY = NODE-NODE_KEY.
* Node with key 'roots'
    CLEAR TAB_TREE_COMPT.
    READ TABLE TAB_TREE_COMPT WITH KEY LOC_KEY BINARY SEARCH.
    CLEAR ITEM.
    ITEM-NODE_KEY =  NODE-NODE_KEY.
    ITEM-ITEM_NAME = 'Column1'.     " Item of Column 'Column1'
    ITEM-CLASS = TREEV_ITEM_CLASS_TEXT.
    ITEM-TEXT = LOC_KEY-NODE_KEY+0(6).
    IF NODE-NODE_KEY = 'roots'.
      ITEM-TEXT = 'SAP R/3'.
    ENDIF.
    ITEM-T_IMAGE = ' '.
    APPEND ITEM TO ITEM_TABLE.
    CLEAR ITEM.
    ITEM-STYLE =  CONST_STYLE_TEXT_GREY.
"    item-font  =  const_font_text_bold.
    ITEM-NODE_KEY =  NODE-NODE_KEY.
    ITEM-ITEM_NAME = 'Column2'.     " Item of Column 'Column2'
    ITEM-CLASS = TREEV_ITEM_CLASS_TEXT.
    ITEM-TEXT = TAB_TREE_COMPT-KTEXT.
    APPEND ITEM TO ITEM_TABLE.
  ENDLOOP.
ENDFORM.                    " build_node_and_item_table
