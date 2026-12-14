REPORT YIDES MESSAGE-ID YI.
*
*&---------------------------------------------------------------------*
*& Include TREX1TOP                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
  INCLUDE <CTLDEF>.
  INCLUDE CNT4DEFS.
  INCLUDE <ICON>.
*
  TYPES: NODE_TABLE_TYPE LIKE STANDARD TABLE OF TREEV_NODE
           WITH DEFAULT KEY,
* CAUTION: YIS_MTREEITM is the name of the item structure which must
*          be defined by the programmer. Original is MTREEITM
         ITEM_TABLE_TYPE LIKE STANDARD TABLE OF YIS_MTREEITM
           WITH DEFAULT KEY.

  DATA: TREE TYPE CNTL_HANDLE,  " Handle of the Tree Control
        TREE_CONTROL_CREATED,
        OK_CODE LIKE SY-UCOMM.


* Fields on Dynpro 400
  DATA: G_EVENT(15),
        G_NODE_KEY LIKE TREEV_ITEM-NODE_KEY,
        G_ITEM_NAME LIKE TREEV_ITEM-ITEM_NAME.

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
* The tree control will have three columns with the names Column1,
* Column2, Column3 and Column4.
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
  COLUMN-NAME       = 'Column3'.                       "<< 03 >>
  COLUMN-ALIGNMENT  = TREEV_ALIGN_RIGHT.
  COLUMN-SELECTABLE = 'X'.
  APPEND COLUMN TO COLUMNS.
  COLUMN-NAME = 'Column4'.                             "<< 04 >>
  COLUMN-ALIGNMENT  = TREEV_ALIGN_RIGHT.
  COLUMN-SELECTABLE = 'X'.
  APPEND COLUMN TO COLUMNS.

* Definition of the column's headings (Header)
* The Hierarchie-Header is the first header from the left.
* The left edge of the columns which are below the Hierarchy Header
* lows with the hierarchy level of the nodes. The hierarchy-part of
* the tree control has its own scrollbar if necessary.
* Usually, the Hierarchy Header extents over the first text column.
  HIERARCHY_HEADER-HEADING   = 'Ides Prozesse'. " Hierarchiy-Header
  HIERARCHY_HEADER-END_COL   = 'Column1'.       " extends over Column1
  HIERARCHY_HEADER-WIDTH     = 60.
  HIERARCHY_HEADER-WIDTH_PIX = ' '.
  HIERARCHY_HEADER-TYPE      = TREEV_HEADER_VARIABLE.
  HIERARCHY_HEADER-ALIGNMENT = TREEV_ALIGN_LEFT.
  HEADER-NAME                = 'Header2'.       " The next header
  HEADER-END_COL             = 'Column2'.       " extends over Column2.
  HEADER-HEADING             = ' '.
  HEADER-WIDTH               = 5.
  HEADER-WIDTH_PIX           = ' '.
  HEADER-TYPE                = TREEV_HEADER_VARIABLE.
  HEADER-ALIGNMENT           = TREEV_ALIGN_LEFT.
  APPEND HEADER TO HEADERS.
  HEADER-NAME                = 'Header3'.       " The next header
  HEADER-END_COL             = 'Column3'.       " extends over Column3.
  APPEND HEADER TO HEADERS.
  HEADER-NAME                = 'Header4'.       " The next header
  HEADER-END_COL             = 'Column4'.       " extends over Column4.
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
*           alignment                     =
*           METRIC                        = CNTL_METRIC_DYNPRO
*           FONT                          = CNTL_FONT_DEFAULTS
*           NO_FLUSH                      =
*           LINK_REPID                    =
*           SHELLSTYLE                    =
*           PARENTID                      =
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
*           GROUP_HEADERS                 =
*           HIDE_SELECTION                =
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
            CREATE_ERROR                   = 1
            TREE_CONTROL_NOT_EXISTING      = 2
            CNTL_SYSTEM_ERROR              = 3
            FAILED                         = 4
            ILLEGAL_NODE_SELECTION_MODE    = 5
            ILLEGAL_COLUMN_NAME            = 6
            ILLEGAL_COLUMN_ALIGNMENT       = 7
            ILLEGAL_HEADER_ALIGNMENT       = 8
            ILLEGAL_HEADER_TYPE            = 9
            ILLEGAL_HEADER_NAME            = 10
            DUPLICATED_COLUMN_NAME         = 11
            DUPLICATED_HEADER_NAME         = 12
            ILLEGAL_END_COL                = 13
            END_COL_NOT_FOUND              = 14
            MISSING_ITEM_STRUCTURE_NAME    = 15
            EMPTY_NODE_TABLE               = 16
            ERROR_IN_TABLES                = 17
            DP_ERROR                       = 18
            ILLEGAL_OWNER_REPID            = 19
            TOO_MANY_COLUMNS               = 20
            TABLE_STRUCTURE_NAME_NOT_FOUND = 21
            OTHERS                         = 22.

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
*
  DATA: NODE LIKE TREEV_NODE,
        ITEM LIKE MTREEITM.
* Build the node table.
*   Caution: The nodes are inserted into the tree according to the order
*            in which they occur in the table. In consequence, a node
*            must not occur in the node table before its parent node.
*
* Node with key 'roots'
  NODE-NODE_KEY = 'roots'.
  CLEAR NODE-RELATKEY.                 " Special case: A roots node
  CLEAR NODE-RELATSHIP.                " has no parent node.
  NODE-HIDDEN = ' '.
  NODE-DISABLED = ' '.
  NODE-ISFOLDER = 'X'.
  CLEAR NODE-N_IMAGE.
  CLEAR NODE-EXP_IMAGE.
  CLEAR NODE-EXPANDER.
  APPEND NODE TO NODE_TABLE.
  CLEAR ITEM.
  ITEM-NODE_KEY = 'roots'.
  ITEM-ITEM_NAME = 'Column1'.          " Item of Column 'Column1'
  ITEM-CLASS = TREEV_ITEM_CLASS_TEXT.  " Item of class Text
  ITEM-TEXT = 'SAP R/3'.
  ITEM-T_IMAGE = ' '.
  APPEND ITEM TO ITEM_TABLE.
*
  PERFORM BUILD_APP_NODE   USING NODE_TABLE ITEM_TABLE.
*  clear item.
*  item-node_key = 'Child1'.
*  item-item_name = 'Column3'.
*  item-class = treev_item_class_checkbox. " Item is a checkbox
*  item-editable = 'X'.
*  item-text = 'Child1 Col. 3'. "#EC NOTEXT
*  item-t_image = '@0C@'.
*  append item to item_table.

* Node with key 'Child2'
  CLEAR ITEM.
  ITEM-NODE_KEY = 'Child2'.
  ITEM-ITEM_NAME = 'Column1'.
  ITEM-CLASS = TREEV_ITEM_CLASS_TEXT.
  ITEM-TEXT = 'IBU'. "#EC NOTEXT
  ITEM-T_IMAGE = ' '.      " Item with icon!
  APPEND ITEM TO ITEM_TABLE.
ENDFORM.                    " build_node_and_item_table
**IDES >
FORM BUILD_APP_NODE
  USING
    NODE_TABLE TYPE NODE_TABLE_TYPE
    ITEM_TABLE TYPE ITEM_TABLE_TYPE.
DATA LOC_NODE LIKE TREEV_NODE.
DATA LOC_ITEM LIKE YIS_MTREEITM.
TABLES: YIT_SAP.
DATA ITAB_SAP LIKE YIT_SAP OCCURS 0 WITH HEADER LINE.

SELECT * FROM YIT_SAP INTO TABLE ITAB_SAP.
SORT ITAB_SAP BY POSIT.
DATA LOC_REL LIKE TREEV_NODE-RELATSHIP.
LOC_REL = TREEV_RELAT_FIRST_CHILD.
LOOP AT ITAB_SAP WHERE POSIT > 0.
* Node with key 'Child'
  LOC_NODE-NODE_KEY = ITAB_SAP-SCOMP. "#EC NOTEXT
                            " Key of the node
  " Node is inserted as the first child of the node with key 'roots'.
  LOC_NODE-RELATKEY = 'roots'.
  LOC_NODE-RELATSHIP = LOC_REL.
  LOC_REL = SPACE.
  LOC_NODE-HIDDEN = ' '.
  LOC_NODE-DISABLED = ' '.
  LOC_NODE-ISFOLDER = 'X'.
  CLEAR LOC_NODE-N_IMAGE.
  CLEAR LOC_NODE-EXP_IMAGE.
  LOC_NODE-EXPANDER = 'X'. " The node is marked with a '+', although
                       " it has no children. When the user clicks on the
                       " + to open the node, the event expand_nc is
                       " fired. The programmerr can
                       " add the children of the
                       " node within the event handler of the expand_nc
                       " event  (see callback handle_expand_nc).
  APPEND LOC_NODE TO NODE_TABLE.
* Node with key 'Child'
  CLEAR ITEM.
  ITEM-NODE_KEY = ITAB_SAP-SCOMP.
  ITEM-ITEM_NAME = 'Column1'.
  ITEM-CLASS = TREEV_ITEM_CLASS_TEXT.
  ITEM-TEXT = 'Core'. "#EC NOTEXT
  ITEM-T_IMAGE = ' '.      " Item with icon!
  APPEND ITEM TO ITEM_TABLE.

  CLEAR ITEM.
  ITEM-NODE_KEY = 'Child1'.
  ITEM-ITEM_NAME = 'Column2'.     "
  ITEM-CLASS = TREEV_ITEM_CLASS_BUTTON. " Item is a button
  ITEM-TEXT = ' '. "#EC NOTEXT
  ITEM-T_IMAGE = ' '.
  APPEND ITEM TO ITEM_TABLE.









ENDLOOP.










ENDFORM.
**IDES <
