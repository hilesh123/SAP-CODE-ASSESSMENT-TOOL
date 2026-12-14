REPORT ZHIERA .
DATA STRUCTURE_ID LIKE TTREE-ID
                  VALUE   '34DDD80DAEFD4A0FE00008000986C8E0'.
DATA: ALL_NODES      LIKE HIER_IFACE OCCURS 1 WITH HEADER LINE,
      ALL_REFERENCES LIKE HIER_REF   OCCURS 1 WITH HEADER LINE,
      ALL_TEXTS      LIKE HIER_TEXTS OCCURS 1 WITH HEADER LINE.
DATA: TAB_SNODETEXT  LIKE SNODETEXT OCCURS 0 WITH HEADER LINE.


  PERFORM START_BROWSER
                   TABLES TAB_SNODETEXT
                          ALL_NODES
                          ALL_REFERENCES
                          ALL_TEXTS
                   USING  STRUCTURE_ID.
  CALL FUNCTION 'RS_TREE_CONSTRUCT'
       EXPORTING
            INSERT_ID          = '000000'
            RELATIONSHIP       = ' '
       TABLES
            NODETAB            = TAB_SNODETEXT
       EXCEPTIONS
            TREE_FAILURE       = 1
            ID_NOT_FOUND       = 2
            WRONG_RELATIONSHIP = 3
            OTHERS             = 4.

  CALL FUNCTION 'RS_TREE_LIST_DISPLAY'
       EXPORTING
          CALLBACK_PROGRAM          = 'ZHIERA'
          CALLBACK_USER_COMMAND     = 'F1'
          CALLBACK_TEXT_DISPLAY     = 'F2'
          CALLBACK_MOREINFO_DISPLAY = 'F3'
*         CALLBACK_COLOR_DISPLAY    = ' '
*         CALLBACK_TOP_OF_PAGE      = ' '
          CALLBACK_GUI_STATUS       = 'F4'
          STATUS                    = 'OWN'
*         CHECK_DUPLICATE_NAME      = '1'
*            color_of_node             = '3'
*            color_of_mark             = '3'
*            color_of_link             = '1'
*            color_of_match            = '5'
*         LOWER_CASE_SENSITIVE      = ' '
*         MODIFICATION_LOG          = ' '
*         NODE_LENGTH               = 30
*         TEXT_LENGTH               = 75
*         TEXT_LENGTH1              = 0
*         TEXT_LENGTH2              = 0
           RETURN_MARKED_SUBTREE     = 'X'
*         SCREEN_START_COLUMN       = 0
*         SCREEN_START_LINE         = 0
*         SCREEN_END_COLUMN         = 0
*         SCREEN_END_LINE           = 0
*         suppress_node_output      = ' '
*         LAYOUT_MODE               = ' '
          USE_CONTROL               = 'L'
*    IMPORTING
*         F15                       =
       EXCEPTIONS
            OTHERS                    = 1.

BREAK-POINT.


FORM F1 TABLES NODE_LIST STRUCTURE HIER_IFACE
        USING    UC      LIKE RSNEWLENG-FCODE
        CHANGING EXIT
                 LIST_REFRESH.
BREAK-POINT. "callback_user_command
  LIST_REFRESH = 'X'.
* loop at node_list.
*   node_list-ok = 'X'.
*   modify node_list.
* endloop.
ENDFORM.
FORM F2 TABLES NODE_LIST STRUCTURE HIER_IFACE.
BREAK-POINT. "callback_text_display
ENDFORM.
FORM F3 TABLES NODE_LIST STRUCTURE HIER_IFACE.
BREAK-POINT. "callback_moreinfo_display
ENDFORM.
FORM F4.
BREAK-POINT.
  SET PF-STATUS 'DISPLAY'.
ENDFORM.



*
FORM START_BROWSER TABLES P_STRUCTURE      STRUCTURE SNODETEXT
                          P_ALL_NODES      STRUCTURE HIER_IFACE
                          P_ALL_REFERENCES STRUCTURE HIER_REF
                          P_ALL_TEXTS      STRUCTURE HIER_TEXTS
                   USING  P_STRUCTURE_ID   LIKE  TTREE-ID.
  DATA: LIST_OF_NODES LIKE HIER_IFACE OCCURS 0 WITH HEADER LINE,
        TEXTS LIKE HIER_TEXTS OCCURS 0 WITH HEADER LINE,
        REFERENCES LIKE HIER_REF OCCURS 0 WITH HEADER LINE,
        NEW_NODES LIKE HIER_IFACE OCCURS 0 WITH HEADER LINE,
        NEW_TEXTS LIKE HIER_TEXTS OCCURS 0 WITH HEADER LINE,
        NEW_REFERENCES LIKE HIER_REF OCCURS 0 WITH HEADER LINE.
  DATA: STRUCTURE_HEADER LIKE TTREE.
* check if structure exists
  CALL FUNCTION 'STREE_STRUCTURE_EXIST'
       EXPORTING
            STRUCTURE_ID     = P_STRUCTURE_ID
       IMPORTING
*             message      = message
            STRUCTURE_HEADER = STRUCTURE_HEADER
       EXCEPTIONS
            OTHERS           = 1.
*
  CALL FUNCTION 'STREE_STRUCTURE_READ_TOP_LEVEL'
       EXPORTING
            STRUCTURE_ID    = P_STRUCTURE_ID
            DISPLAY_MODE    = 'D'
*     IMPORTING
*          MESSAGE         =
       TABLES
            STRUCTURE_TABLE =  LIST_OF_NODES
       EXCEPTIONS
            OTHERS          = 1.

  CALL FUNCTION 'STREE_STRUCTURE_READ_REFERENCE'
       EXPORTING
            STRUCTURE_ID       =  P_STRUCTURE_ID
       TABLES
            LIST_OF_NODES      =  LIST_OF_NODES
            LIST_OF_REFERENCES =  REFERENCES
       EXCEPTIONS
            OTHERS             = 1.

  CALL FUNCTION 'STREE_STRUCTURE_READ_TEXTS'
       EXPORTING
            STRUCTURE_ID  =  P_STRUCTURE_ID
            LANGUAGE      = SY-LANGU
            DISPLAY_MODE  = 'D'
       TABLES
            LIST_OF_NODES =  LIST_OF_NODES
            LIST_OF_TEXTS =  TEXTS
            LIST_OF_REFERENCES = REFERENCES
       EXCEPTIONS
            OTHERS        = 1.
  CALL FUNCTION 'STREE_STRUCTURE_BUILD_DISPLAY'
       TABLES
            LIST_OF_NODES            = LIST_OF_NODES
            LIST_OF_TEXTS            = TEXTS
            LIST_OF_REFERENCES       = REFERENCES
*            excluded_reference_types = excl_ref_types
            STRUCTURE_TABLE          = P_STRUCTURE
       EXCEPTIONS
            OTHERS                   = 1.
*
  P_ALL_NODES[]      = LIST_OF_NODES[].
  P_ALL_REFERENCES[] = REFERENCES[].
  P_ALL_TEXTS[]      = TEXTS[].
  P_STRUCTURE-COLOR = '3'.
  MODIFY P_STRUCTURE TRANSPORTING COLOR WHERE COLOR NE  '3'.
ENDFORM.
