*&---------------------------------------------------------------------*
*& Report  ZCREATE_DYN
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZCREATE_DYN.
DATA : MY_CONTAINER TYPE REF TO CL_GUI_DIALOGBOX_CONTAINER,
MY_TREE TYPE REF TO CL_SIMPLE_TREE_MODEL,
MY_DOCK TYPE REF TO CL_GUI_DOCKING_CONTAINER,
MY_ALV TYPE REF TO CL_GUI_ALV_GRID.
DATA : IT_TABLE TYPE TABLE OF SFLIGHT ,
WA_SFLIGHT TYPE SFLIGHT,
IT_CATALOG TYPE TABLE OF LVC_S_FCAT,
WA_LAY LIKE LINE OF IT_CATALOG.
DATA : IT_EVENTS TYPE CNTL_SIMPLE_EVENTs  ,
WA_EVENTS LIKE LINE OF IT_EVENTS.
data :  new_nodekey type TM_NODEKEY,

       V_CARRID TYPE spfli-carrid,
       V_CONNID TYPE spfli-connid,
       wt_spfli TYPE TABLE OF spfli,
       wa_spfli TYPE spfli,
       wt_egstx TYPE TABLE OF BAPICATEGORY-egstx,
       wa_egstx TYPE BAPICATEGORY-egstx,
       wt_EGRID type table of BAPICATEGORY-EGRID,
       wa_egrid type BAPICATEGORY-EGRID,
       WA_ETYID TYPE BAPIETDAT-ETYID,
       wa_eveid type BAPIEVDAT-eveid,
       wa_carrid TYPE spfli-carrid,
       wt TYPE treemsnota ,
       outnode TYPE TM_NODEKEY,
       wa TYPE treemsnodt.
DATA : STRUC TYPE HRHCTOBJC.
DATA : COURSE TYPE hrvpv6a-OBJID.
*---------------------------------------------------------------------*
*       CLASS LCL_HANDLER DEFINITION
*---------------------------------------------------------------------*
*
*---------------------------------------------------------------------*
CLASS LCL_HANDLER DEFINITION.
  PUBLIC SECTION .
    CLASS-METHODS :
ON_CLOSE FOR EVENT CLOSE OF CL_GUI_DIALOGBOX_CONTAINER IMPORTING SENDER,
HANDLE_NODE_DOUBLE_CLICK FOR EVENT NODE_DOUBLE_CLICK OF
    CL_SIMPLE_TREE_model IMPORTING NODE_KEY,
*get selected node
key_pressed for EVENT NODE_KEYPRESS of CL_SIMPLE_TREE_MODEL importing NODE_KEY key.
ENDCLASS.                    "LCL_HANDLER DEFINITION
*---------------------------------------------------------------------*
*       CLASS LCL_HANDLER IMPLEMENTATION
*---------------------------------------------------------------------*
*
*---------------------------------------------------------------------*
CLASS LCL_HANDLER IMPLEMENTATION.
  METHOD ON_CLOSE.
    CALL METHOD SENDER->FREE.
    FREE MY_CONTAINER.
  ENDMETHOD.     "ON_CLOSE

  method key_pressed.
    outnode = node_key .
  endmethod.                    "key_pressed
  METHOD HANDLE_NODE_DOUBLE_CLICK.
    NEW_nodekey = node_key.

    SPLIT new_nodekey AT ';' INTO wa_egrid WA_ETYID wa_eveid.


    if wa_etyid = ' ' and wa_eveid = ' '.
      STRUC-OTYPE = 'L'.

      STRUC-OBJID = WA_EGRID.
      CALL FUNCTION 'ZRHV6_CATALOGUE_DISPLAY'
        EXPORTING
          PLVAR                  = '01'
          OBJECT                 = STRUC
*   BEGDA                  = $LODATE
*   ENDDA                  = $HIDATE
* IMPORTING
*   CHANGED_OBJECT         =
       EXCEPTIONS
         OBJECT_NOT_FOUND       = 1
         NO_INFTY_1000          = 2
         NO_AUTHORITY           = 3
         OTHERS                 = 4
                .
      IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.
      NEW_nodekey = WA_EGRID.
    endif.
*    CLEAR new_nodekey.
*    NEW_nodekey = node_key.
    if wa_eveid = ' ' and wa_etyid <> ' '.
      STRUC-OTYPE = 'D'.

      STRUC-OBJID = WA_ETYID.
      CALL FUNCTION 'ZRHV6_CATALOGUE_DISPLAY'
        EXPORTING
          PLVAR                  = '01'
          OBJECT                 = STRUC
*   BEGDA                  = $LODATE
*   ENDDA                  = $HIDATE
* IMPORTING
*   CHANGED_OBJECT         =
       EXCEPTIONS
         OBJECT_NOT_FOUND       = 1
         NO_INFTY_1000          = 2
         NO_AUTHORITY           = 3
         OTHERS                 = 4
                .
      IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.
      NEW_nodekey = WA_ETYID.
    else .

      CALL FUNCTION 'LSO_POPUP_SCHEDULE'
        EXPORTING
          PLVAR                     = '01'
          OTYPE                     = 'E'
          OBJID                     = WA_EVEID
*         STEXT                     = ' '
*         SHORT                     = ' '
*         READ_EVE_TEXT             = 'X'
       EXCEPTIONS
         GET_SCHEDULE_FAILED       = 1
         OBJECT_NOT_FOUND          = 2
         OTHERS                    = 3
                .
      IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.
      NEW_nodekey = wa_eveid.
*      STRUC-OTYPE = 'D'.
*
*    STRUC-OBJID = WA_eveID.
*    CALL FUNCTION 'ZRHV6_CATALOGUE_DISPLAY'
*      EXPORTING
*        PLVAR                  = '01'
*        OBJECT                 = STRUC
**   BEGDA                  = $LODATE
**   ENDDA                  = $HIDATE
** IMPORTING
**   CHANGED_OBJECT         =
*     EXCEPTIONS
*       OBJECT_NOT_FOUND       = 1
*       NO_INFTY_1000          = 2
*       NO_AUTHORITY           = 3
*       OTHERS                 = 4
*              .
*    IF SY-SUBRC <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*    ENDIF.
    ENDIF.



  ENDMETHOD.                    "HANDLE_NODE_DOUBLE_CLICK
ENDCLASS.                    "LCL_HANDLER IMPLEMENTATION
tables : spfli , sflight.
*********************************************************************************************
START-OF-SELECTION.
*I035834
  DATA : EVENTTABLE TYPE TABLE OF BAPICATEGORY WITH HEADER LINE.
  data : eventlist type TABLE OF BAPIETDAT with header line.
*CALL BAPI TO GET DYANMIC MENU
  clear eventtable.
  clear eventlist.
  CALL FUNCTION 'BAPI_BUS_EVENTGROUP_CATEGORY'
   EXPORTING
     BEGIN_DATE            = '20070101'
    END_DATE              = '20070301'
   PLVAR                 = '01'
* IMPORTING
*   RETURN                =
    TABLES
      EVENTGROUP_LIST       = EVENTTABLE
            .
*I035834
*  read table EVENTTABLE .
*  SORT EVENTTABLE AS TEXT.


  CALL SCREEN 1000.

*write outnode.
*&---------------------------------------------------------------------*
*&      Module  INSTANTIATION  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE INSTANTIATION OUTPUT.
  IF My_DOCK IS INITIAL.
    CREATE OBJECT MY_DOCK
      EXPORTING
   SIDE                        = CL_GUI_DOCKING_CONTAINER=>DOCK_AT_LEFT
       EXTENSION                   = 450
        .
    IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    CREATE OBJECT MY_TREE
      EXPORTING
        NODE_SELECTION_MODE         =
    CL_SIMPLE_TREE_MODEL=>NODE_SEL_mode_SINGLE
        .
    IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    CALL METHOD MY_TREE->CREATE_TREE_CONTROL
      EXPORTING
*    LIFETIME                     =
        PARENT                       = mY_dock
            .
    IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*****************************

    LOOP AT eventtable WHERE EGRID <> WA-NODE_KEY."wt_egstx INTO wa_egstx.

      CLEAR wa.
      wa-node_key = eventtable-egrid.

      wa-isfolder = 'X'.
      wa-relatship = cl_simple_tree_model=>relat_last_sibling.
      wa-text     = eventtable-egstx.
      INSERT wa INTO TABLE wt.


      CALL FUNCTION 'BAPI_BUS_EVENTTYPE_LIST'
        EXPORTING
          PLVAR             = '01'
          OBJID             = eventtable-egrid
        TABLES
          EVENTTYPE_LIST    = eventlist
        EXCEPTIONS
          NO_EVENTTYPES     = 1
          NO_ACTIVE_PLVAR   = 2
          ROOT_NOT_FOUND    = 3
          WEGID_NOT_FOUND   = 4
          UNKNOWN_EXCEPTION = 5
          OTHERS            = 6.
      IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.


      read table eventlist.
*i035834*
*      CLEAR wa.

      LOOP AT eventlist ."where ETYID <> WA-NODE_KEY."wt_spfli INTO wa_spfli.
        IF eventlist-ETYID is not initial."EQ wa_egrid.
          CLEAR wa.
*
          CLEAR wa.
*            wa-node_key = eventlist-ETYID.
*          ELSE.
*            CLEAR wa.
          CONCATENATE eventtable-egrid eventlist-ETYID INTO wa-node_key separated by ';'.
*             read table wt into wa with key node_key = wa-NODE_KEY.
*          if sy-SUBRC <> 0.
          " SEPARATED BY ';'.
*          ENDIF."LOOP B
          wa-relatkey = eventtable-egrid.
          wa-relatship = cl_simple_tree_model=>relat_last_child.
          wa-isfolder = ' '.
          wa-text     = eventlist-etstx.
          INSERT wa INTO TABLE wt.

          data : eventlist1 type TABLE OF BAPIEVDAT with header line.
          CALL FUNCTION 'BAPI_BUS_EVENT_LIST'
            EXPORTING
              PLVAR             = '01'
              OBJID             = EVENTLIST-EtyID
            TABLES
              EVENT_LIST        = EVENTLIST1
            EXCEPTIONS
              NO_EVENTS         = 1
              NO_ACTIVE_PLVAR   = 2
              UNKNOWN_EXCEPTION = 3
              OTHERS            = 4.
          IF SY-SUBRC <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
          ENDIF.
          read table eventlist1.
*i035834*
*          CLEAR wa.
          LOOP AT eventlist1 where EveID is NOT INITIAL ."AND EVEID <> WA-NODE_KEY."wt_spfli INTO wa_spfli.
*
            CLEAR wa.
*
            CONCATENATE eventtable-egrid eventlist-etyid eventlist1-EveID INTO wa-node_key separated by ';'.
*
            CONCATENATE eventtable-egrid eventLIST-etyid INTO wa-RELATKEY separated by ';'.
*
            wa-relatship = cl_simple_tree_model=>relat_LAST_child.
            wa-isfolder = ' '.
            wa-text     = eventlist1-EVSTX.
            INSERT wa INTO TABLE wt.

            CLEAR EVENTLIST1.
          endloop.
*ENDIF."2
        ENDIF.

        clear eventlist.
*        endif."new
      ENDLOOP.


*ENDIF."1
      clear eventtable.
*      exit.
    ENDLOOP.


    CALL METHOD my_tree->add_nodes
      EXPORTING
        node_table          = wt
      EXCEPTIONS
        ERROR_IN_NODE_TABLE = 1
        others              = 2.

    CLEAR it_events.
    wa_events-eventid = cl_simple_tree_model=>eventid_node_double_click.
    APPEND wa_events TO it_events.
* get nodes selected
*    CALL METHOD MY_TREE->GET_SELECTED_NODE
*      IMPORTING
*        NODE_KEY                   = new_NODEKEY
*      EXCEPTIONS
*        CONTROL_NOT_EXISTING       = 1
*        CONTROL_DEAD               = 2
*        CNTL_SYSTEM_ERROR          = 3
*        FAILED                     = 4
*        SINGLE_NODE_SELECTION_ONLY = 5
*        others                     = 6.
*    IF SY-SUBRC <> 0.
**     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*    ENDIF.

    wa_events-eventid = cl_simple_tree_model=>eventid_NODE_KEYPRESS ."exporting NODE_KEY = new_nodekey.
    APPEND wa_events TO it_events.
*end seelct
    CALL METHOD my_tree->set_registered_events
      EXPORTING
        events = it_events.
*zi041413


*zi041413
    SET HANDLER lcl_handler=>handle_node_double_click FOR my_tree.
    SET HANDLER lcl_handler=>key_pressed FOR my_tree.

  ENDIF.
ENDMODULE.                 " INSTANTIATION  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_1000 OUTPUT.
  SET PF-STATUS 'STATUS_1000'.
  SET TITLEBAR 'TITLE_1000'.

ENDMODULE.                 " STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_1000 INPUT.
  CASE SY-UCOMM.
    WHEN 'BACK'.
      CALL METHOD MY_TREE->GET_SELECTED_NODE
        IMPORTING
          NODE_KEY                   = new_NODEKEY
        EXCEPTIONS
          CONTROL_NOT_EXISTING       = 1
          CONTROL_DEAD               = 2
          CNTL_SYSTEM_ERROR          = 3
          FAILED                     = 4
          SINGLE_NODE_SELECTION_ONLY = 5
          others                     = 6.
      IF SY-SUBRC <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

      WRITE new_nodekey TO COURSE.
      SET PARAMETER ID 'COU' FIELD COURSE.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL' .
      LEAVE PROGRAM .
    WHEN 'EXIT' .
      LEAVE PROGRAM .
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_1000  INPUT
