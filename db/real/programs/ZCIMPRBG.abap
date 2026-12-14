*&---------------------------------------------------------------------*
*& Module pool       ZCIMPRBG                                          *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE ZCRBGTOP.                      " global Data

* INCLUDE ZCRBGO01.                    " PBO-Modules                   *
* INCLUDE ZCRBGI01.                    " PAI-Modules                   *
* INCLUDE ZCRBGF01.                    " FORM-Routines                 *


*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0100 INPUT.
  CASE OK_CODE.
    WHEN 'BACK' OR 'CANC' OR 'EXIT'.
      CLEAR OK_CODE.
      SET SCREEN 0. LEAVE SCREEN.
    WHEN 'EDIT'.
      CLEAR OK_CODE.
      IF SELECTED_DBNAME NE '' OR SELECTED_RELID NE ''.
        SET SCREEN 0300.
        LEAVE SCREEN.
      ENDIF.
    WHEN 'DEL'.
      CLEAR OK_CODE.

      CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_VALUE'
      EXPORTING
        DEFAULTOPTION = 'J'
        OBJECTVALUE = ''
        TEXT_AFTER  = ' id and associated data definitions?'(DE2)
      TEXT_BEFORE = 'Are you sure you want to delete this cluster'(DE1)
        TITEL       = 'Delete?'(DEL)
      IMPORTING
        ANSWER = ANSWER
      EXCEPTIONS
        TEXT_TOO_LONG = 2.

      IF ANSWER = 'J'.
        DELETE FROM ZCLUSTKEY WHERE DBNAME = SELECTED_DBNAME AND
                                     RELID = SELECTED_RELID.
        DELETE FROM ZCLUSTDATA WHERE DBNAME = SELECTED_DBNAME AND
                                     RELID = SELECTED_RELID.
        DELETE FROM ZCLUSTID WHERE DBNAME = SELECTED_DBNAME AND
                                     RELID = SELECTED_RELID.
      ENDIF.

    WHEN 'ADD'.
      CLEAR SELECTED_DBNAME.
      CLEAR SELECTED_RELID.
      CALL SCREEN 200.

      CLEAR OK_CODE.
    WHEN OTHERS.
      CLEAR OK_CODE.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  POPULATE_TABLE  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE POPULATE_TABLE OUTPUT.
  REFRESH INT_CLUSTERID.
  SELECT * FROM ZCLUSTID INTO CORRESPONDING FIELDS
               OF TABLE INT_CLUSTERID.

ENDMODULE.                 " POPULATE_TABLE  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0100 OUTPUT.
  SET PF-STATUS 'RG0100'.
  SET TITLEBAR '100'.
  DIRTY = 'N'.

ENDMODULE.                 " STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0200 INPUT.
  CASE OK_CODE.
    WHEN 'BACK' OR 'CANC' OR 'EXIT'.
      CLEAR OK_CODE.
      " 'D' implies that we need to pop up a confirmation dialog.
      ANSWER = 'D'.
      PERFORM UPDATE_ID_TABLE CHANGING ANSWER.
      IF ANSWER = 'N' OR ANSWER = 'J' OR ANSWER = 'D'.
        SET SCREEN 0. LEAVE SCREEN.
      ELSE.
        SET SCREEN 200. LEAVE SCREEN.
      ENDIF.
    WHEN 'ADD' OR 'REFR' OR 'SAVE'.
      CLEAR OK_CODE.
      " 'N' implies that we do not need to pop up a confirmation dialog.
      ANSWER = 'N'.
      PERFORM UPDATE_ID_TABLE CHANGING ANSWER.
      SET SCREEN 200. LEAVE SCREEN.
    WHEN 'NEW'.
      CLEAR OK_CODE.
      " 'D' implies that we need to pop up a confirmation dialog.
      ANSWER = 'D'.
      PERFORM UPDATE_ID_TABLE CHANGING ANSWER.
      IF ANSWER = 'N' OR ANSWER = 'J' OR ANSWER = 'D'.
        SELECTED_DBNAME = ''.
        SELECTED_RELID = ''.
      ENDIF.
      SET SCREEN 200. LEAVE SCREEN.
    WHEN 'ENT'.
      CLEAR OK_CODE.
      SELECTED_DBNAME = DBNAME.
      SELECTED_RELID = RELID.

      IF SELECTED_DBNAME <> EDIT_DBNAME OR
         SELECTED_RELID <> EDIT_RELID.
        DIRTY = 'Y'.
      ENDIF.
      SET SCREEN 200. LEAVE SCREEN.
    WHEN OTHERS.
      CLEAR OK_CODE.
      SET SCREEN 0. LEAVE SCREEN.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_SELECTED_ROW  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE GET_SELECTED_ROW INPUT.
  IF INT_CLUSTERID-SELECTED = 'X'.
    SELECTED_DBNAME = INT_CLUSTERID-DBNAME.
    SELECTED_RELID = INT_CLUSTERID-RELID.
  ENDIF.
ENDMODULE.                 " GET_SELECTED_ROW  INPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0200 OUTPUT.
  SET PF-STATUS 'RG0200'.
  SET TITLEBAR '200'.
  DBNAME = SELECTED_DBNAME.
  RELID = SELECTED_RELID.

  IF DIRTY <> 'Y'.
    EDIT_DBNAME = SELECTED_DBNAME.
    EDIT_RELID = SELECTED_RELID.
  ENDIF.

ENDMODULE.                 " STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  POPULATE_KEY_TABLE  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE POPULATE_KEY_TABLE OUTPUT.
  REFRESH INT_CLUSTERKEY.
  SELECT * FROM ZCLUSTKEY INTO CORRESPONDING FIELDS
                         OF TABLE INT_CLUSTERKEY
                         WHERE RELID = RELID AND
                               DBNAME = DBNAME.
ENDMODULE.                 " POPULATE_KEY_TABLE  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  POPULATE_DATA_TABLE  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE POPULATE_DATA_TABLE OUTPUT.
  REFRESH INT_CLUSTERDATA.
  SELECT * FROM ZCLUSTDATA INTO CORRESPONDING FIELDS
                           OF TABLE INT_CLUSTERDATA
                           WHERE RELID = RELID AND
                                 DBNAME = DBNAME.
ENDMODULE.                 " POPULATE_DATA_TABLE  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0300  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0300 OUTPUT.
  SET PF-STATUS 'RG0300'.
  SET TITLEBAR '300'.
  IF SELECTED_RELID = '' OR SELECTED_DBNAME = ''.
    SET SCREEN 100. LEAVE SCREEN.
  ELSE.
    RELID = SELECTED_RELID.
    DBNAME = SELECTED_DBNAME.
    SELECTED_KEYNUM = ''.
    SELECTED_KEYNAME = ''.
    SELECTED_REFTABNAME = ''.
    SELECTED_FIELDNAME = ''.
    SELECTED_INTTYPE = ''.
    SELECTED_INTLEN = ''.
    SELECTED_DISPNAME = ''.
    SELECTED_PIECENAME = ''.
    SELECTED_PIECECLASS = ''.
    DIRTY = 'N'.
  ENDIF.
ENDMODULE.                 " STATUS_0300  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  VAL_REQ_DBNAME  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE VAL_REQ_DBNAME INPUT.
  DATA SELECT_FIELDS LIKE DYNPREAD OCCURS 1 WITH HEADER LINE.
  REFRESH SELECT_FIELDS.
  SELECT_FIELDS-FIELDNAME = 'DBNAME'.
  APPEND SELECT_FIELDS.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      DYNAME         = 'ZCIMPRBG'
      DYNUMB         = SY-DYNNR
    TABLES
      DYNPFIELDS     = SELECT_FIELDS
    EXCEPTIONS
      UNDEFIND_ERROR = 08
      OTHERS         = 04.
  READ TABLE SELECT_FIELDS INDEX 1.
  DBNAME = SELECT_FIELDS-FIELDVALUE.
  CALL FUNCTION 'F4_DD_TABLES'
    EXPORTING
      OBJECT = DBNAME
      SUPPRESS_SELECTION = 'X'
    IMPORTING
      RESULT = DBNAME.

ENDMODULE.                 " VAL_REQ_DBNAME  INPUT
*&---------------------------------------------------------------------*
*&      Module  VAL_REQ_RELID  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE VAL_REQ_RELID INPUT.
  DATA TEMP_SELECT LIKE DBNAME.

  REFRESH SELECT_FIELDS.
  SELECT_FIELDS-FIELDNAME = 'RELID'.
  APPEND SELECT_FIELDS.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      DYNAME         = 'ZCIMPRBG'
      DYNUMB         = SY-DYNNR
    TABLES
      DYNPFIELDS     = SELECT_FIELDS
    EXCEPTIONS
      UNDEFIND_ERROR = 08
      OTHERS         = 04.
  READ TABLE SELECT_FIELDS INDEX 1.
  RELID = SELECT_FIELDS-FIELDVALUE.
  SELECTED_RELID = RELID.

  REFRESH SELECT_FIELDS.
  SELECT_FIELDS-FIELDNAME = 'DBNAME'.
  APPEND SELECT_FIELDS.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      DYNAME         = 'ZCIMPRBG'
      DYNUMB         = SY-DYNNR
    TABLES
      DYNPFIELDS     = SELECT_FIELDS
    EXCEPTIONS
      UNDEFIND_ERROR = 08
      OTHERS         = 04.
  READ TABLE SELECT_FIELDS INDEX 1.
  DBNAME = SELECT_FIELDS-FIELDVALUE.
  SELECTED_DBNAME = DBNAME.

*  TRANSLATE SELECTED_DBNAME TO UPPER CASE.
  DBNAME_REQUIRED = 'N'.
  SELECT SINGLE * FROM DD02L WHERE TABNAME = SELECTED_DBNAME.
  IF SY-SUBRC EQ 0.
    VALID_UPDATE = 'Y'.
  ENDIF.

  IF VALID_UPDATE = 'N'.
    CALL FUNCTION 'POPUP_TO_INFORM'
    EXPORTING
      TITEL       = 'Invalid Database'(IDB)
      TXT1  = 'A valid cluster database must be'(DB1)
      TXT2 = 'specified.'(DB2).
    EXIT.
  ENDIF.

  VALID_UPDATE = 'N'.
  SELECT SINGLE * FROM DD03L WHERE TABNAME = SELECTED_DBNAME AND
                                   FIELDNAME = 'RELID'.
  IF SY-SUBRC EQ 0.
    VALID_UPDATE = 'Y'.
  ENDIF.

  IF VALID_UPDATE = 'N'.
    CALL FUNCTION 'POPUP_TO_INFORM'
    EXPORTING
      TITEL       = 'Invalid Database'(IDB)
      TXT1  = 'This database is not a valid'(DB3)
      TXT2 = 'cluster database.'(DB4).
    EXIT.
  ENDIF.

  VALID_UPDATE = 'Y'.
  CALL SCREEN 310 STARTING AT 1 1
                  ENDING AT 8 15.
  RELID = SELECTED_RELID.
ENDMODULE.                 " VAL_REQ_RELID  INPUT
*&---------------------------------------------------------------------*
*&      Module  RELID_SELECTION  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE RELID_SELECTION OUTPUT.
  DATA MODIFIED_RELID LIKE SELECTED_RELID.

  MODIFIED_RELID = SELECTED_RELID.
*  TRANSLATE MODIFIED_RELID TO UPPER CASE.

  IF MODIFIED_RELID CA '+*'.
     TRANSLATE MODIFIED_RELID USING '*%+'.
  ELSEIF MODIFIED_RELID = '' OR MODIFIED_RELID = ' '.
     MODIFIED_RELID = '%'.
  ENDIF.

  LEAVE TO LIST-PROCESSING AND RETURN TO SCREEN 0.

    NEW-PAGE LINE-SIZE 8.

    SET PF-STATUS 'RG0310'.
    SET TITLEBAR '310'.

    WRITE:
       SY-VLINE,
       'Area'(ARE),
       SY-VLINE NO-GAP.
    ULINE.

    SELECT DISTINCT RELID FROM (SELECTED_DBNAME) INTO
                      CORRESPONDING FIELDS OF TABLE INT_CLUSTERID
                      WHERE RELID LIKE MODIFIED_RELID.

    LOOP AT INT_CLUSTERID.
    WRITE: SY-VLINE,
      INT_CLUSTERID-RELID COLOR 4,
      ' ',
      SY-VLINE NO-GAP.
      HIDE INT_CLUSTERID.
    ENDLOOP.
    ULINE.
    INT_CLUSTERID-RELID = RELID.

    LEAVE SCREEN.

ENDMODULE.                 " RELID_SELECTION  OUTPUT

AT LINE-SELECTION.
  IF ( INT_CLUSTERID-RELID <> '' AND INT_CLUSTERID-DBNAME <> '' ) OR
     ( DBNAME_REQUIRED = 'N' AND INT_CLUSTERID-RELID <> '' ).
    SELECTED_RELID = INT_CLUSTERID-RELID.
    SELECTED_DBNAME = INT_CLUSTERID-DBNAME.
  ENDIF.
  LEAVE LIST-PROCESSING.
  LEAVE SCREEN.

AT USER-COMMAND.
  CASE SY-UCOMM.
  WHEN 'EXIT' OR 'BACK' OR 'CANC'.
    LEAVE LIST-PROCESSING.
  ENDCASE.

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0310  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0310 INPUT.
  CASE SY-UCOMM.
    WHEN 'CANC'. LEAVE LIST-PROCESSING.
    WHEN 'EXIT' OR 'BACK' OR 'PICK'.
      RELID = INT_CLUSTERID-RELID.
      LEAVE LIST-PROCESSING.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0310  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0300  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0300 INPUT.
  SELECTED_DBNAME = DBNAME.
  SELECTED_RELID = RELID.
  CASE OK_CODE.
    WHEN 'BACK' OR 'EXIT' OR 'CANC'.
      CLEAR OK_CODE.
      SET SCREEN 100.
      LEAVE SCREEN.
    WHEN 'REFR'.
      CLEAR OK_CODE.
      SET SCREEN 300.
      LEAVE SCREEN.
    WHEN 'EDIT'.
      CLEAR OK_CODE.
      CALL SCREEN 200.
    WHEN 'NEW'.
      CLEAR OK_CODE.
      SELECTED_DBNAME = ''.
      SELECTED_RELID = ''.
      CALL SCREEN 200.
    WHEN 'DEL'.
      CLEAR OK_CODE.

      CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_VALUE'
      EXPORTING
        DEFAULTOPTION = 'J'
        OBJECTVALUE = ''
        TEXT_AFTER  = ' id and associated data definitions?'(DE2)
      TEXT_BEFORE = 'Are you sure you want to delete this cluster'(DE1)
        TITEL       = 'Delete?'(DEL)
      IMPORTING
        ANSWER = ANSWER
      EXCEPTIONS
        TEXT_TOO_LONG = 2.

      IF ANSWER = 'J'.
        DELETE FROM ZCLUSTKEY WHERE DBNAME = SELECTED_DBNAME AND
                                     RELID = SELECTED_RELID.
        DELETE FROM ZCLUSTDATA WHERE DBNAME = SELECTED_DBNAME AND
                                     RELID = SELECTED_RELID.
        DELETE FROM ZCLUSTID WHERE DBNAME = SELECTED_DBNAME AND
                                     RELID = SELECTED_RELID.
        SELECTED_RELID = ''.
        SELECTED_DBNAME = ''.
      ENDIF.

      SET SCREEN 300.
      LEAVE SCREEN.
    WHEN 'NEDA'.  "New cluster data
      CLEAR OK_CODE.
      SELECTED_PIECENAME = ''.
      SELECTED_DISPNAME = ''.
      SELECTED_PIECECLASS = ''.
      SELECTED_REFTABNAME = ''.
      SELECTED_FIELDNAME = ''.
      SELECTED_INTTYPE = ''.
      SELECTED_INTLEN = ''.
      SET SCREEN 500.
      LEAVE SCREEN.
    WHEN 'NEKY'. "New cluster key
      CLEAR OK_CODE.
      SELECTED_KEYNUM = ''.
      SELECTED_KEYNAME = ''.
      SELECTED_REFTABNAME = ''.
      SELECTED_FIELDNAME = ''.
      SELECTED_INTTYPE = ''.
      SELECTED_INTLEN = ''.
      SET SCREEN 400.
      LEAVE SCREEN.
   WHEN 'EDDA'.  "Edit cluster data
      CLEAR OK_CODE.
      IF SELECTED_DISPNAME <> ''.
        SET SCREEN 500.
        LEAVE SCREEN.
      ELSE.
        SET SCREEN 300.
        LEAVE SCREEN.
      ENDIF.
    WHEN 'EDKY'. "Edit cluster key
      CLEAR OK_CODE.
      IF SELECTED_KEYNUM <> ''.
        SET SCREEN 400.
        LEAVE SCREEN.
      ELSE.
        SET SCREEN 300.
        LEAVE SCREEN.
      ENDIF.
    WHEN 'DEDA'.  "Delete cluster data.
      CLEAR OK_CODE.

      CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_VALUE'
      EXPORTING
        DEFAULTOPTION = 'J'
        OBJECTVALUE = ''
        TEXT_AFTER  = ' cluster data definition?'(DE4)
        TEXT_BEFORE = 'Are you sure you want to delete this'(DE3)
        TITEL       = 'Delete?'(DEL)
      IMPORTING
        ANSWER = ANSWER
      EXCEPTIONS
        TEXT_TOO_LONG = 2.

      IF ANSWER = 'J'.
        DELETE FROM ZCLUSTDATA WHERE DBNAME = DBNAME AND
                                    RELID = RELID AND
                                    DISPNAME = SELECTED_DISPNAME AND
                                    PIECECLASS = SELECTED_PIECECLASS AND
                                    PIECENAME = SELECTED_PIECENAME AND
                                    REFTAB = SELECTED_REFTABNAME AND
                                    REFFIELD = SELECTED_FIELDNAME AND
                                    INTTYPE = SELECTED_INTTYPE AND
                                    INTLEN = SELECTED_INTLEN.
      ENDIF.
      SET SCREEN 300.
      LEAVE SCREEN.
    WHEN 'DEKY'.  "Delete cluster key.
      CLEAR OK_CODE.

      CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_VALUE'
      EXPORTING
        DEFAULTOPTION = 'J'
        OBJECTVALUE = ''
        TEXT_AFTER  = ' cluster key definition?'(DE6)
        TEXT_BEFORE = 'Are you sure you want to delete this '(DE5)
        TITEL       = 'Delete?'(DEL)
      IMPORTING
        ANSWER = ANSWER
      EXCEPTIONS
        TEXT_TOO_LONG = 2.

      IF ANSWER = 'J'.
        DELETE FROM ZCLUSTKEY WHERE DBNAME = DBNAME AND
                                    RELID = RELID AND
                                    KEYNUM = SELECTED_KEYNUM AND
                                    KEYNAME = SELECTED_KEYNAME AND
                                    REFTABNAME = SELECTED_REFTABNAME AND
                                    FIELDNAME = SELECTED_FIELDNAME AND
                                    INTTYPE = SELECTED_INTTYPE AND
                                    INTLEN = SELECTED_INTLEN.
      ENDIF.
      SET SCREEN 300.
      LEAVE SCREEN.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0300  INPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0400  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0400 OUTPUT.
  SET PF-STATUS 'RG0200'.
  SET TITLEBAR '400'.
  DBNAME = SELECTED_DBNAME.
  RELID = SELECTED_RELID.
  KEYNUM = SELECTED_KEYNUM.
  KEYNAME = SELECTED_KEYNAME.
  REFTABNAME = SELECTED_REFTABNAME.
  FIELDNAME = SELECTED_FIELDNAME.
  INTTYPE = SELECTED_INTTYPE.
  INTLEN = SELECTED_INTLEN.

  IF DIRTY <> 'Y'.
    EDIT_KEYNUM = SELECTED_KEYNUM.
    EDIT_KEYNAME = SELECTED_KEYNAME.
    EDIT_REFTABNAME = SELECTED_REFTABNAME.
    EDIT_FIELDNAME = SELECTED_FIELDNAME.
    EDIT_INTTYPE = SELECTED_INTTYPE.
    EDIT_INTLEN = SELECTED_INTLEN.
  ENDIF.
ENDMODULE.                 " STATUS_0400  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0400  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0400 INPUT.
  CASE OK_CODE.
    WHEN 'BACK' OR 'CANC' OR 'EXIT'.
      CLEAR OK_CODE.
      " 'D' implies that we need to pop up a confirmation dialog.
      ANSWER = 'D'.
      PERFORM UPDATE_KEY_TABLE CHANGING ANSWER.
      IF ANSWER = 'N' OR ANSWER = 'J' OR ANSWER = 'D'.
        SET SCREEN 300. LEAVE SCREEN.
      ELSE.
        SET SCREEN 400. LEAVE SCREEN.
      ENDIF.
    WHEN 'SAVE'.
      CLEAR OK_CODE.
      " 'N' implies that we do not need to pop up a confirmation dialog.
      ANSWER = 'N'.
      PERFORM UPDATE_KEY_TABLE CHANGING ANSWER.
      SET SCREEN 400. LEAVE SCREEN.
    WHEN 'NEW'.
      CLEAR OK_CODE.
      " 'D' implies that we need to pop up a confirmation dialog.
      ANSWER = 'D'.
      PERFORM UPDATE_KEY_TABLE CHANGING ANSWER.
      IF ANSWER = 'N' OR ANSWER = 'J' OR ANSWER = 'D'.
        SELECTED_KEYNUM = ''.
        SELECTED_KEYNAME = ''.
        SELECTED_REFTABNAME = ''.
        SELECTED_FIELDNAME = ''.
        SELECTED_INTTYPE = ''.
        SELECTED_INTLEN = ''.
      ENDIF.
      SET SCREEN 400. LEAVE SCREEN.
    WHEN 'ENT'.
      SELECTED_KEYNUM = KEYNUM.
      SELECTED_KEYNAME = KEYNAME.
      SELECTED_REFTABNAME = REFTABNAME.
      SELECTED_FIELDNAME = FIELDNAME.
      SELECTED_INTTYPE = INTTYPE.
      SELECTED_INTLEN = INTLEN.

      IF SELECTED_KEYNUM <> EDIT_KEYNUM OR
         SELECTED_KEYNAME <> EDIT_KEYNAME OR
         SELECTED_REFTABNAME <> EDIT_REFTABNAME OR
         SELECTED_FIELDNAME <> EDIT_FIELDNAME OR
         SELECTED_INTTYPE <> EDIT_INTTYPE OR
         SELECTED_INTLEN <> EDIT_INTLEN.
        DIRTY = 'Y'.
      ENDIF.

      SET SCREEN 400. LEAVE SCREEN.

    WHEN OTHERS.
      CLEAR OK_CODE.
      SET SCREEN 0. LEAVE SCREEN.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0400  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_SELECTED_KEY_ROW  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE GET_SELECTED_KEY_ROW INPUT.
  IF INT_CLUSTERKEY-SELECTED_KEY = 'X'.
    SELECTED_DBNAME = DBNAME.
    SELECTED_RELID = RELID.
    SELECTED_KEYNUM = INT_CLUSTERKEY-KEYNUM.
    SELECTED_KEYNAME = INT_CLUSTERKEY-KEYNAME.
    SELECTED_REFTABNAME = INT_CLUSTERKEY-REFTABNAME.
    SELECTED_FIELDNAME = INT_CLUSTERKEY-FIELDNAME.
    SELECTED_INTTYPE = INT_CLUSTERKEY-INTTYPE.
    SELECTED_INTLEN = INT_CLUSTERKEY-INTLEN.
  ENDIF.
ENDMODULE.                 " GET_SELECTED_KEY_ROW  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_SELECTED_DATA_ROW  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE GET_SELECTED_DATA_ROW INPUT.
  IF INT_CLUSTERDATA-SELECTED_DATA = 'X'.
    SELECTED_DISPNAME = INT_CLUSTERDATA-DISPNAME.
    SELECTED_DBNAME = DBNAME.
    SELECTED_RELID = RELID.
    SELECTED_PIECENAME = INT_CLUSTERDATA-PIECENAME.
    SELECTED_PIECECLASS = INT_CLUSTERDATA-PIECECLASS.
    SELECTED_REFTABNAME = INT_CLUSTERDATA-REFTAB.
    SELECTED_FIELDNAME = INT_CLUSTERDATA-REFFIELD.
    SELECTED_INTTYPE = INT_CLUSTERDATA-INTTYPE.
    SELECTED_INTLEN = INT_CLUSTERDATA-INTLEN.
  ENDIF.
ENDMODULE.                 " GET_SELECTED_DATA_ROW  INPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0500  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE STATUS_0500 OUTPUT.
  SET PF-STATUS 'RG0200'.
  SET TITLEBAR '500'.
  DISPNAME = SELECTED_DISPNAME.
  DBNAME = SELECTED_DBNAME.
  RELID = SELECTED_RELID.
  PIECENAME = SELECTED_PIECENAME.
  PIECECLASS = SELECTED_PIECECLASS.
  REFTABNAME = SELECTED_REFTABNAME.
  FIELDNAME = SELECTED_FIELDNAME.
  INTTYPE = SELECTED_INTTYPE.
  INTLEN = SELECTED_INTLEN.

  IF DIRTY <> 'Y'.
    EDIT_DISPNAME = SELECTED_DISPNAME.
    EDIT_PIECENAME = SELECTED_PIECENAME.
    EDIT_PIECECLASS = SELECTED_PIECECLASS.
    EDIT_REFTABNAME = SELECTED_REFTABNAME.
    EDIT_FIELDNAME = SELECTED_FIELDNAME.
    EDIT_INTTYPE = SELECTED_INTTYPE.
    EDIT_INTLEN = SELECTED_INTLEN.
  ENDIF.

ENDMODULE.                 " STATUS_0500  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0500  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0500 INPUT.
  CASE OK_CODE.
    WHEN 'BACK' OR 'CANC' OR 'EXIT'.
      CLEAR OK_CODE.
      " 'D' implies that we need to pop up a confirmation dialog.
      ANSWER = 'D'.
      PERFORM UPDATE_DATA_TABLE CHANGING ANSWER.

      IF ANSWER = 'N' OR ANSWER = 'J' OR ANSWER = 'D'.
        SET SCREEN 300. LEAVE SCREEN.
      ELSE.
        SET SCREEN 500. LEAVE SCREEN.
      ENDIF.
    WHEN 'ENT'.
      CLEAR OK_CODE.
      SELECTED_PIECENAME = PIECENAME.
      SELECTED_DBNAME = DBNAME.
      SELECTED_RELID = RELID.
      SELECTED_PIECECLASS = PIECECLASS.
      SELECTED_REFTABNAME = REFTABNAME.
      SELECTED_FIELDNAME = FIELDNAME.
      SELECTED_INTTYPE = INTTYPE.
      SELECTED_INTLEN = INTLEN.

      IF DISPNAME = '' AND PIECENAME <> ''.
        CONCATENATE DBNAME RELID PIECENAME INTO SELECTED_DISPNAME
                    SEPARATED BY '_'.
      ENDIF.

      IF SELECTED_PIECENAME <> EDIT_PIECENAME OR
         SELECTED_PIECECLASS <> EDIT_PIECECLASS OR
         SELECTED_REFTABNAME <> EDIT_REFTABNAME OR
         SELECTED_FIELDNAME <> EDIT_FIELDNAME OR
         SELECTED_INTTYPE <> EDIT_INTTYPE OR
         SELECTED_INTLEN <> EDIT_INTLEN.
        DIRTY = 'Y'.
      ENDIF.

      SET SCREEN 500. LEAVE SCREEN.
    WHEN 'SAVE'.
      CLEAR OK_CODE.
      " 'N' implies that we do not need to pop up a confirmation dialog.
      ANSWER = 'N'.
      PERFORM UPDATE_DATA_TABLE CHANGING ANSWER.
      SET SCREEN 500. LEAVE SCREEN.
    WHEN 'NEW'.
      CLEAR OK_CODE.
      " 'D' implies that we need to pop up a confirmation dialog.
      ANSWER = 'D'.
      PERFORM UPDATE_DATA_TABLE CHANGING ANSWER.
      IF ANSWER = 'N' OR ANSWER = 'J' OR ANSWER = 'D'.
        SELECTED_DISPNAME = ''.
        SELECTED_PIECENAME = ''.
        SELECTED_PIECECLASS = ''.
        SELECTED_REFTABNAME = ''.
        SELECTED_FIELDNAME = ''.
        SELECTED_INTTYPE = ''.
        SELECTED_INTLEN = ''.
      ENDIF.
      SET SCREEN 500. LEAVE SCREEN.
    WHEN OTHERS.
      CLEAR OK_CODE.
      SET SCREEN 0. LEAVE SCREEN.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0500  INPUT
*&---------------------------------------------------------------------*
*&      Form  UPDATE_DATA_TABLE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM UPDATE_DATA_TABLE CHANGING ANSWER.

  IF EDIT_DISPNAME <> DISPNAME OR
    EDIT_PIECENAME <> PIECENAME OR
    EDIT_PIECECLASS <> PIECECLASS OR
    EDIT_REFTABNAME <> REFTABNAME OR
    EDIT_FIELDNAME <> FIELDNAME OR
    EDIT_INTTYPE <> INTTYPE OR
    EDIT_INTLEN <> INTLEN
    OR DIRTY = 'Y'.

    DIRTY = 'Y'.
    SELECTED_DISPNAME = DISPNAME.
    SELECTED_PIECENAME = PIECENAME.
    SELECTED_PIECECLASS = PIECECLASS.
    SELECTED_REFTABNAME = REFTABNAME.
    SELECTED_FIELDNAME = FIELDNAME.
    SELECTED_INTTYPE = INTTYPE.
    SELECTED_INTLEN = INTLEN.

    IF ANSWER = 'D'.
      CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_VALUE'
      EXPORTING
        DEFAULTOPTION = 'J'
        OBJECTVALUE = ''
        TEXT_AFTER  = ' have not been saved.  Save before exiting?'(EX2)
        TEXT_BEFORE = 'Changes to values'(EX1)
        TITEL       = 'Exit Value Entry'(EXI)
      IMPORTING
        ANSWER = ANSWER
      EXCEPTIONS
        TEXT_TOO_LONG = 2.
    ELSE.
      ANSWER = 'J'.
    ENDIF.
    IF ANSWER EQ 'J'.
      IF DISPNAME = ''.
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL = 'Missing Values.'(MIS)
          TXT1 = 'A display name must be '(MI1)
          TXT2 = 'specified.'(MI2).
        ANSWER = 'X'.
        EXIT.
      ELSE.
        VALID_UPDATE = 'Y'.
        SELECT SINGLE * FROM ZCLUSTDATA WHERE DISPNAME = DISPNAME.
        IF SY-SUBRC EQ 0.
          VALID_UPDATE = 'N'.
        ENDIF.
        IF VALID_UPDATE = 'N' AND DISPNAME <> EDIT_DISPNAME.
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL       = 'Invalid Update'(IUP)
            TXT1  = 'The display name must be'(IU1)
            TXT2 = 'unique.'(IU2).
          ANSWER = 'X'.
          EXIT.
        ENDIF.
      ENDIF.

      IF PIECENAME = ''.
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL = 'Missing Values.'(MIS)
          TXT1 = 'A piece name must be'(MI3)
          TXT2 = 'specified.'(MI4).
        ANSWER = 'X'.
        EXIT.
      ELSE.
        PERFORM VALIDATE_PIECE_NAME USING PIECENAME
                                CHANGING VALID_UPDATE.
        IF VALID_UPDATE = 'N'.
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL       = 'Invalid Update'(IUP)
            TXT1 = 'The piece name must be a valid'(IU3)
            TXT2 = 'ABAP variable name.'(IU4).
          ANSWER = 'X'.
          EXIT.
        ENDIF.
      ENDIF.

      IF PIECECLASS <> 'B' AND PIECECLASS <> 'S' AND
         PIECECLASS <> 'T'.
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL       = 'Invalid Update'(IUP)
          TXT1  = 'The class must be set to T, S or B'(IU5)
          TXT2  = ''(IU6).
        ANSWER = 'X'.
        EXIT.
      ENDIF.

      IF PIECECLASS = 'B'.
        IF FIELDNAME = '' AND REFTABNAME = '' AND
          INTTYPE = '' AND INTLEN = ''.
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL = 'Missing Values For Class B.'(MIV)
            TXT1 = 'A reference field or a field'(MV1)
            TXT2 = 'definition must be specifed.'(MV2).
          ANSWER = 'X'.
          EXIT.
        ELSEIF ( FIELDNAME <> '' OR REFTABNAME <> '' ) AND
               ( INTTYPE <> '' OR INTLEN <> '' ).
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL = 'Missing Values.'(MIS)
            TXT1 = 'A reference field or an ABAP'(MV3)
            TXT2 = 'type must be specifed, not both.'(MV4).
          ANSWER = 'X'.
          EXIT.
        ELSEIF ( FIELDNAME  <> '' AND REFTABNAME = '' ) OR
           ( FIELDNAME = '' AND REFTABNAME <> '' ).
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL = 'Missing Values.'(MIS)
            TXT1 = 'Both a reference table and '(MV5)
            TXT2 = 'field must be specified.'(MV6).
          ANSWER = 'X'.
          EXIT.
        ELSEIF ( INTTYPE <> '' AND INTLEN = '' ) OR
           ( INTTYPE = '' AND INTLEN <> '' ).
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL = 'Missing Values.'(MIS)
            TXT1 = 'Both an ABAP type and length'(MV7)
            TXT2 = 'must be specified.'(MV8).
          ANSWER = 'X'.
          EXIT.
        ELSE.
            IF REFTABNAME <> ''.
              VALID_UPDATE = 'N'.
              SELECT SINGLE * FROM DD02L WHERE TABNAME = REFTABNAME.
              IF SY-SUBRC EQ 0.
                VALID_UPDATE = 'Y'.
              ENDIF.
              IF VALID_UPDATE = 'N'.
                CALL FUNCTION 'POPUP_TO_INFORM'
                EXPORTING
                  TITEL       = 'Invalid Update'(IUP)
                  TXT1 = 'The reference table must be an'(RF1)
                  TXT2 = 'existing database table.'(RF2).
                ANSWER = 'X'.
                EXIT.
              ENDIF.

              VALID_UPDATE = 'N'.
              SELECT SINGLE * FROM DD03L WHERE TABNAME = REFTABNAME AND
                                               FIELDNAME = FIELDNAME.
              IF SY-SUBRC EQ 0.
                VALID_UPDATE = 'Y'.
              ENDIF.
              IF VALID_UPDATE = 'N'.
                CALL FUNCTION 'POPUP_TO_INFORM'
                EXPORTING
                  TITEL       = 'Invalid Update'(IUP)
                  TXT1 = 'The reference field must be in'(RF3)
                  TXT2 = 'the specified referenced table.'(RF4).
                ANSWER = 'X'.
                EXIT.
              ENDIF.
            ENDIF.
            IF INTTYPE <> ''.
              PERFORM DETERMINE_IF_TYPE_IS_VALID USING INTTYPE INTLEN
                                                 CHANGING VALID_UPDATE.
              IF VALID_UPDATE = 'N'.
                CALL FUNCTION 'POPUP_TO_INFORM'
                EXPORTING
                  TITEL       = 'Invalid Update'(IUP)
                  TXT1 = 'The ABAP type or length is invalid.'(AT1)
                  TXT2 = ''(AT2).
                ANSWER = 'X'.
                EXIT.
              ENDIF.
            ENDIF.
          ENDIF.
        ELSE.
        " The type is T or S
          VALID_UPDATE = 'N'.
          IF REFTABNAME <> ''.
            SELECT SINGLE * FROM DD02L WHERE TABNAME = REFTABNAME.
            IF SY-SUBRC EQ 0.
              VALID_UPDATE = 'Y'.
            ENDIF.
          ENDIF.
          IF VALID_UPDATE = 'N'.
            CALL FUNCTION 'POPUP_TO_INFORM'
            EXPORTING
              TITEL       = 'Invalid Update for Class T or S'(ITS)
              TXT1 = 'The reference table must be an'(TB1)
              TXT2 = 'existing database table.'(TB2).
            ANSWER = 'X'.
            EXIT.
          ENDIF.

          IF FIELDNAME <> '' OR INTTYPE <> '' OR INTLEN <> ''.
            CALL FUNCTION 'POPUP_TO_INFORM'
            EXPORTING
              TITEL       = 'Invalid Update for Class T or S'(ITS)
              TXT1 = 'The Reference Field, ABAP Type'(TS1)
              TXT2 = 'and Length must be null.'(TS2).
            ANSWER = 'X'.
            EXIT.
          ENDIF.

        ENDIF.

        IF EDIT_PIECECLASS EQ SPACE AND
          EDIT_PIECENAME EQ SPACE AND
          EDIT_REFTABNAME EQ SPACE AND
          EDIT_DISPNAME EQ SPACE AND
          EDIT_FIELDNAME EQ SPACE AND
          EDIT_INTTYPE EQ SPACE AND
          EDIT_INTLEN EQ SPACE.
          CLUSTDATARECORD-DISPNAME = DISPNAME.
          CLUSTDATARECORD-DBNAME = DBNAME.
          CLUSTDATARECORD-RELID = RELID.
          CLUSTDATARECORD-PIECECLASS = PIECECLASS.
          CLUSTDATARECORD-PIECENAME = PIECENAME.
          CLUSTDATARECORD-REFTAB = REFTABNAME.
          CLUSTDATARECORD-REFFIELD = FIELDNAME.
          CLUSTDATARECORD-INTTYPE = INTTYPE.
          CLUSTDATARECORD-INTLEN = INTLEN.
          INSERT INTO ZCLUSTDATA VALUES CLUSTDATARECORD.
        ELSE.
          UPDATE ZCLUSTDATA SET
              DISPNAME = DISPNAME
              PIECENAME = PIECENAME
              PIECECLASS = PIECECLASS
              REFTAB = REFTABNAME
              REFFIELD = FIELDNAME
              INTTYPE = INTTYPE
              INTLEN = INTLEN
          WHERE DBNAME = SELECTED_DBNAME AND
              RELID = SELECTED_RELID AND
              DISPNAME = EDIT_DISPNAME AND
              PIECENAME = EDIT_PIECENAME AND
              PIECECLASS = EDIT_PIECECLASS AND
              REFTAB = EDIT_REFTABNAME AND
              REFFIELD = EDIT_FIELDNAME AND
              INTTYPE = EDIT_INTTYPE AND
              INTLEN = EDIT_INTLEN.
        ENDIF.
      DIRTY = 'N'.
    ENDIF.
  ENDIF.
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  UPDATE_KEY_TABLE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM UPDATE_KEY_TABLE CHANGING ANSWER.
  IF EDIT_KEYNUM <> KEYNUM OR
    EDIT_KEYNAME <> KEYNAME OR
    EDIT_REFTABNAME <> REFTABNAME OR
    EDIT_FIELDNAME <> FIELDNAME OR
    EDIT_INTTYPE <> INTTYPE OR
    EDIT_INTLEN <> INTLEN
    OR DIRTY = 'Y'.

    SELECTED_KEYNUM = KEYNUM.
    SELECTED_KEYNAME = KEYNAME.
    SELECTED_REFTABNAME = REFTABNAME.
    SELECTED_FIELDNAME = FIELDNAME.
    SELECTED_INTTYPE = INTTYPE.
    SELECTED_INTLEN = INTLEN.
    DIRTY = 'Y'.

    IF ANSWER = 'D'.
      CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_VALUE'
      EXPORTING
        DEFAULTOPTION = 'J'
        OBJECTVALUE = ''
        TEXT_AFTER  = ' have not been saved.  Save before exiting?'(EX2)
        TEXT_BEFORE = 'Changes to values'(EX1)
        TITEL       = 'Exit Value Entry'(EXI)
      IMPORTING
        ANSWER = ANSWER
      EXCEPTIONS
        TEXT_TOO_LONG = 2.
    ELSE.
      ANSWER = 'J'.
    ENDIF.
    IF ANSWER EQ 'J'.
      IF FIELDNAME = '' AND REFTABNAME = '' AND
         INTTYPE = '' AND INTLEN = ''.
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL = 'Missing Values.'(MIS)
          TXT1 = 'Either a reference field or an  '(RA1)
          TXT2 = 'ABAP type MUST be specifed.'(RA2).
        ANSWER = 'X'.
      ELSEIF ( FIELDNAME <> '' OR REFTABNAME <> '' ) AND
         ( INTTYPE <> '' OR INTLEN <> '' ).
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL = 'Missing Values.'(MIS)
          TXT1 = 'A reference field or an ABAP'(RA3)
          TXT2 = 'type must be specifed, not both.'(RA4).
        ANSWER = 'X'.
      ELSEIF ( FIELDNAME  <> '' AND REFTABNAME = '' ) OR
         ( FIELDNAME = '' AND REFTABNAME <> '' ).
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL = 'Missing Values.'(MIS)
          TXT1 = 'Both a reference table and field '(RA5)
          TXT2 = 'must be specified.'(RA6).
        ANSWER = 'X'.
      ELSEIF ( INTTYPE <> '' AND INTLEN = '' ) OR
         ( INTTYPE = '' AND INTLEN <> '' ).
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL = 'Missing Values.'(MIS)
          TXT1 = 'Both an ABAP type and length'(RA7)
          TXT2 = 'must be specified.'(RA8).
        ANSWER = 'X'.
      ELSEIF KEYNAME = ''.
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL = 'Missing Values.'(MIS)
          TXT1 = 'A key name must be specfied.'(KN1)
          TXT2 = ''(KN2).
        ANSWER = 'X'.
      ELSE.
        VALID_UPDATE = 'Y'.
        SELECT SINGLE * FROM ZCLUSTKEY WHERE DBNAME = DBNAME AND
                                             RELID = RELID AND
                                             KEYNUM = KEYNUM.
        IF SY-SUBRC EQ 0.
          VALID_UPDATE = 'N'.
        ENDIF.

        IF VALID_UPDATE = 'N' AND EDIT_KEYNUM <> KEYNUM.
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL       = 'Invalid Update'(IUP)
            TXT1  = 'The key number must be unique.'(KN3)
            TXT2 = ''(KN4).
          ANSWER = 'X'.
          EXIT.
        ELSE.
          VALID_UPDATE = 'Y'.
          SELECT SINGLE * FROM ZCLUSTKEY WHERE DBNAME = DBNAME AND
                                               RELID = RELID AND
                                               KEYNAME = KEYNAME.
          IF SY-SUBRC EQ 0.
            VALID_UPDATE = 'N'.
          ENDIF.

          IF VALID_UPDATE = 'N' AND EDIT_KEYNAME <> KEYNAME.
            CALL FUNCTION 'POPUP_TO_INFORM'
            EXPORTING
              TITEL       = 'Invalid Update'(IUP)
              TXT1 = 'The key name must be unique for'(KN5)
              TXT2 = 'a given cluster database and area.'(KN6).
            ANSWER = 'X'.
            EXIT.
          ENDIF.

          IF REFTABNAME <> ''.
            VALID_UPDATE = 'N'.
            SELECT SINGLE * FROM DD02L WHERE TABNAME = REFTABNAME.
            IF SY-SUBRC EQ 0.
              VALID_UPDATE = 'Y'.
            ENDIF.
            IF VALID_UPDATE = 'N'.
              CALL FUNCTION 'POPUP_TO_INFORM'
              EXPORTING
                TITEL       = 'Invalid Update'(IUP)
                TXT1 = 'The reference table must be an'(RT1)
                TXT2 = 'existing database table.'(RT2).
              ANSWER = 'X'.
              EXIT.
            ENDIF.

            VALID_UPDATE = 'N'.
            SELECT SINGLE * FROM DD03L WHERE TABNAME = REFTABNAME AND
                                             FIELDNAME = FIELDNAME.
            IF SY-SUBRC EQ 0.
              VALID_UPDATE = 'Y'.
            ENDIF.

            IF VALID_UPDATE = 'N'.
              CALL FUNCTION 'POPUP_TO_INFORM'
              EXPORTING
                TITEL       = 'Invalid Update'(IUP)
                TXT1 = 'The reference field must be in '(RT3)
                TXT2 = 'the specified referenced table.'(RT4).
              ANSWER = 'X'.
              EXIT.
            ENDIF.
          ENDIF.
          IF INTTYPE <> ''.
            PERFORM DETERMINE_IF_TYPE_IS_VALID USING INTTYPE INTLEN
                                               CHANGING VALID_UPDATE.
            IF VALID_UPDATE = 'N'.
              CALL FUNCTION 'POPUP_TO_INFORM'
              EXPORTING
                TITEL       = 'Invalid Update'(IUP)
                TXT1 = 'The ABAP type or length is invalid.'(AT1)
                TXT2 = ''(AT2).
              ANSWER = 'X'.
              EXIT.
            ENDIF.
          ENDIF.

          VALID_UPDATE = 'Y'.
          SELECT SINGLE * FROM DD03L WHERE FIELDNAME = KEYNAME AND
                                           TABNAME = DBNAME.
          IF SY-SUBRC EQ 0.
            VALID_UPDATE = 'N'.
          ENDIF.

          IF VALID_UPDATE = 'N'.
            CALL FUNCTION 'POPUP_TO_INFORM'
            EXPORTING
              TITEL       = 'Invalid Update'(IUP)
              TXT1 = 'The key name cannot be the same'(IK1)
              TXT2 = 'as a field name in the DD03l table.'(IK2).
            ANSWER = 'X'.
            EXIT.
          ENDIF.

          IF EDIT_KEYNUM EQ SPACE AND
             EDIT_KEYNAME EQ SPACE AND
             EDIT_REFTABNAME EQ SPACE AND
             EDIT_FIELDNAME EQ SPACE AND
             EDIT_INTTYPE EQ SPACE AND
             EDIT_INTLEN EQ SPACE.
            CLUSTKEYRECORD-DBNAME = DBNAME.
            CLUSTKEYRECORD-RELID = RELID.
            CLUSTKEYRECORD-KEYNUM = KEYNUM.
            CLUSTKEYRECORD-KEYNAME = KEYNAME.
            CLUSTKEYRECORD-REFTABNAME = REFTABNAME.
            CLUSTKEYRECORD-FIELDNAME = FIELDNAME.
            CLUSTKEYRECORD-INTTYPE = INTTYPE.
            CLUSTKEYRECORD-INTLEN = INTLEN.
            INSERT INTO ZCLUSTKEY VALUES CLUSTKEYRECORD.
          ELSE.
            UPDATE ZCLUSTKEY SET
                    KEYNUM = KEYNUM
                    KEYNAME = KEYNAME
                    REFTABNAME = REFTABNAME
                    FIELDNAME = FIELDNAME
                    INTTYPE = INTTYPE
                    INTLEN = INTLEN
              WHERE DBNAME = SELECTED_DBNAME AND
                    RELID = SELECTED_RELID AND
                    KEYNUM = EDIT_KEYNUM AND
                    KEYNAME = EDIT_KEYNAME AND
                    REFTABNAME = EDIT_REFTABNAME AND
                    FIELDNAME = EDIT_FIELDNAME AND
                    INTTYPE = EDIT_INTTYPE AND
                    INTLEN = EDIT_INTLEN.
          ENDIF.
          DIRTY = 'N'.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    " UPDATE_DATA_TABLE

*&---------------------------------------------------------------------*
*&      Form  UPDATE_ID_TABLE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_ANSWER  text                                               *
*      If answer = 'Y', then the user wants to update.
*                = 'N', then the user does not want to update.
*                = 'X', the operation was cancelled, or the data
*                       is invalid.
*----------------------------------------------------------------------*
FORM UPDATE_ID_TABLE CHANGING ANSWER.
  IF EDIT_DBNAME NE DBNAME OR
     EDIT_RELID NE RELID OR
     DIRTY = 'Y'.

    SELECTED_RELID = RELID.
    SELECTED_DBNAME = DBNAME.
    DIRTY = 'Y'.

    IF ANSWER = 'D'.
      CALL FUNCTION 'POPUP_TO_CONFIRM_WITH_VALUE'
      EXPORTING
        DEFAULTOPTION = 'J'
        OBJECTVALUE = ''
        TEXT_AFTER  = ' have not been saved.  Save before exiting?'(EX2)
        TEXT_BEFORE = 'Changes to values'(EX1)
        TITEL       = 'Save before Exit?'(EXI)
      IMPORTING
        ANSWER = ANSWER
      EXCEPTIONS
        TEXT_TOO_LONG = 2.
    ELSE.
      ANSWER = 'J'.
    ENDIF.

    IF ANSWER EQ 'N'.
       " We need these values to go on screen 300.
       SELECTED_DBNAME = EDIT_DBNAME.
       SELECTED_RELID = EDIT_RELID.

    ELSEIF ANSWER EQ 'J'.
      VALID_UPDATE = 'Y'.
      SELECT SINGLE * FROM ZCLUSTID WHERE RELID = RELID AND
                                    DBNAME = DBNAME.
      IF SY-SUBRC EQ 0.
        VALID_UPDATE = 'N'.
      ENDIF.

      IF VALID_UPDATE = 'N'.
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL       = 'Invalid Update'(IUP)
          TXT1  = 'The specified cluster database/key '(CE1)
          TXT2 = ' combination already exists.'(CE2).
        ANSWER = 'X'.
        EXIT.
      ENDIF.

      VALID_UPDATE = 'N'.
      " The dbname has to be in the data dictionary.
      SELECT SINGLE * FROM DD02L WHERE TABNAME = DBNAME.
      IF SY-SUBRC EQ 0.
        VALID_UPDATE = 'Y'.
      ENDIF.

      IF VALID_UPDATE = 'N'.
        CALL FUNCTION 'POPUP_TO_INFORM'
        EXPORTING
          TITEL       = 'Invalid Update'(IUP)
          TXT1  = 'The database name must be a valid '(VC1)
          TXT2 = 'cluster database.'(VC2).
        ANSWER = 'X'.
      ELSE.
        VALID_UPDATE = 'N'.
        SELECT SINGLE * FROM DD03L WHERE TABNAME = DBNAME AND
                                         FIELDNAME = 'RELID'.
        IF SY-SUBRC EQ 0.
          VALID_UPDATE = 'Y'.
        ENDIF.

        IF VALID_UPDATE = 'N'.
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
          TITEL       = 'Invalid Update'(IUP)
          TXT1  = 'The cluster database must have '(CA1)
          TXT2 = 'a cluster area specification.'(CA2).
          ANSWER = 'X'.
          EXIT.
        ENDIF.

        VALID_UPDATE = 'N'.
        SELECT SINGLE * FROM (DBNAME)
               INTO CORRESPONDING FIELDS OF INT_CLUSTERID
               WHERE RELID = RELID.
        IF SY-SUBRC EQ 0.
          VALID_UPDATE = 'Y'.
        ENDIF.

        IF VALID_UPDATE = 'N'.
          CALL FUNCTION 'POPUP_TO_INFORM'
          EXPORTING
            TITEL       = 'Invalid Update'(IUP)
            TXT1  = 'The specified cluster area does not'(CA3)
            TXT2 = ' exist for this cluster database.'(CA4).
          ANSWER = 'X'.
        ELSE.
          IF EDIT_DBNAME EQ SPACE AND EDIT_RELID EQ SPACE.
            CLUSTIDRECORD-DBNAME = DBNAME.
            CLUSTIDRECORD-RELID = RELID.
            INSERT INTO ZCLUSTID VALUES CLUSTIDRECORD.
            DIRTY = 'N'.
          ELSE.
             ANSWER = 'J'.
            IF ANSWER EQ 'J'.
              UPDATE ZCLUSTID SET DBNAME = DBNAME
                                  RELID = RELID
                            WHERE DBNAME = EDIT_DBNAME AND
                                  RELID = EDIT_RELID.
              UPDATE ZCLUSTKEY SET DBNAME = DBNAME
                                  RELID = RELID
                            WHERE DBNAME = EDIT_DBNAME AND
                                   RELID = EDIT_RELID.
              UPDATE ZCLUSTDATA SET DBNAME = DBNAME
                                  RELID = RELID
                            WHERE DBNAME = EDIT_DBNAME AND
                                  RELID = EDIT_RELID.
              DIRTY = 'N'.
            ELSEIF ANSWER EQ 'N'.
              UPDATE ZCLUSTID SET DBNAME = DBNAME
                                  RELID = RELID
                            WHERE DBNAME = EDIT_DBNAME AND
                                  RELID = EDIT_RELID.
              DIRTY = 'N'.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.



ENDFORM.                    " UPDATE_ID_TABLE
*&---------------------------------------------------------------------*
*&      Form  DETERMINE_IF_TYPE_IS_VALID
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM DETERMINE_IF_TYPE_IS_VALID USING ABAPTYPE TYPE C
                                      LENGTH TYPE N
                             CHANGING VALID TYPE C.

  VALID = 'Y'.
  IF ABAPTYPE = 'C' AND LENGTH >= 1 AND LENGTH <= 65535.
    EXIT.
  ENDIF.
  IF ABAPTYPE = 'D' AND LENGTH = 8.
    EXIT.
  ENDIF.
  IF ABAPTYPE = 'F' AND LENGTH = 8.
    EXIT.
  ENDIF.
  IF ABAPTYPE = 'I' AND LENGTH = 4.
    EXIT.
  ENDIF.
  IF ABAPTYPE = 'N' AND LENGTH >= 1 AND LENGTH <= 65535.
    EXIT.
  ENDIF.
  IF ABAPTYPE = 'P' AND LENGTH >= 1 AND LENGTH <= 16.
    EXIT.
  ENDIF.
  IF ABAPTYPE = 'T' AND LENGTH = 6.
    EXIT.
  ENDIF.
  IF ABAPTYPE = 'X' AND LENGTH >= 1 AND LENGTH <= 65535.
    EXIT.
  ENDIF.
  VALID = 'N'.
ENDFORM.                    " DETERMINE_IF_TYPE_IS_VALID
*&---------------------------------------------------------------------*
*&      Form  VALIDATE_PIECE_NAME
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM VALIDATE_PIECE_NAME USING PIECENAME TYPE C CHANGING VALID TYPE C.
  IF PIECENAME CA ':().+",'''.
    VALID = 'N'.
  ELSE.
    VALID = 'Y'.
  ENDIF.
ENDFORM.                    " VALIDATE_PIECE_NAME
*&---------------------------------------------------------------------*
*&      Module  VAL_REQ_DBNAME_AND_RELID  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE VAL_REQ_DBNAME_RELID INPUT.
  DATA UPDATE_FIELDS LIKE DYNPREAD OCCURS 2 WITH HEADER LINE.

  REFRESH SELECT_FIELDS.
  SELECT_FIELDS-FIELDNAME = 'RELID'.
  APPEND SELECT_FIELDS.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      DYNAME         = 'ZCIMPRBG'
      DYNUMB         = SY-DYNNR
    TABLES
      DYNPFIELDS     = SELECT_FIELDS
    EXCEPTIONS
      UNDEFIND_ERROR = 08
      OTHERS         = 04.
  READ TABLE SELECT_FIELDS INDEX 1.
  SELECTED_RELID = SELECT_FIELDS-FIELDVALUE..

  REFRESH SELECT_FIELDS.
  SELECT_FIELDS-FIELDNAME = 'DBNAME'.
  APPEND SELECT_FIELDS.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      DYNAME         = 'ZCIMPRBG'
      DYNUMB         = SY-DYNNR
    TABLES
      DYNPFIELDS     = SELECT_FIELDS
    EXCEPTIONS
      UNDEFIND_ERROR = 08
      OTHERS         = 04.
  READ TABLE SELECT_FIELDS INDEX 1.
  SELECTED_DBNAME = SELECT_FIELDS-FIELDVALUE.
  DBNAME_REQUIRED = 'Y'.
  CALL SCREEN 320 STARTING AT 1 1
                  ENDING AT 20 15.

  APPEND UPDATE_FIELDS.
  APPEND UPDATE_FIELDS.
  READ TABLE UPDATE_FIELDS INDEX 1.
  UPDATE_FIELDS-FIELDNAME = 'DBNAME'.
  UPDATE_FIELDS-FIELDVALUE = SELECTED_DBNAME.
  MODIFY UPDATE_FIELDS INDEX 1.

  READ TABLE UPDATE_FIELDS INDEX 2.
  UPDATE_FIELDS-FIELDNAME = 'RELID'.
  UPDATE_FIELDS-FIELDVALUE = SELECTED_RELID.
  MODIFY UPDATE_FIELDS INDEX 2.

  CALL FUNCTION 'DYNP_VALUES_UPDATE'
    EXPORTING
      DYNAME = 'ZCIMPRBG'
      DYNUMB = SY-DYNNR
    TABLES
      DYNPFIELDS = UPDATE_FIELDS
    EXCEPTIONS
      OTHERS = 04.
ENDMODULE.                 " VAL_REQ_DBNAME_AND_RELID  INPUT
*&---------------------------------------------------------------------*
*&      Module  RELID_DBNAME_SELECTION  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE RELID_DBNAME_SELECTION OUTPUT.
  DATA MODIFIED_DBNAME LIKE SELECTED_DBNAME.

  MODIFIED_RELID = SELECTED_RELID.
  MODIFIED_DBNAME = SELECTED_DBNAME.

*  TRANSLATE MODIFIED_RELID TO UPPER CASE.
*  TRANSLATE MODIFIED_DBNAME TO UPPER CASE.

  IF MODIFIED_RELID CA '+*'.
     TRANSLATE MODIFIED_RELID USING '*%+'.
  ELSEIF MODIFIED_RELID = '' OR MODIFIED_RELID = ' '.
     MODIFIED_RELID = '%'.
  ENDIF.

  IF MODIFIED_DBNAME CA '+*'.
     TRANSLATE MODIFIED_DBNAME USING '*%+'.
  ELSEIF MODIFIED_DBNAME = '' OR MODIFIED_DBNAME = ' '.
     MODIFIED_DBNAME = '%'.
  ENDIF.

  LEAVE TO LIST-PROCESSING AND RETURN TO SCREEN 0.
    NEW-PAGE LINE-SIZE 20.
    SET PF-STATUS 'RG0310'.
    SET TITLEBAR '310'.

    WRITE:
       SY-VLINE,
       'Database  '(RDB),
       SY-VLINE NO-GAP,
       'Area'(ARE),
       SY-VLINE NO-GAP.

    ULINE.

    SELECT * FROM ZCLUSTID INTO
                  CORRESPONDING FIELDS OF TABLE INT_CLUSTERID
                  WHERE RELID LIKE MODIFIED_RELID AND
                        DBNAME LIKE MODIFIED_DBNAME.

    LOOP AT INT_CLUSTERID.
      WRITE: / SY-VLINE,
        INT_CLUSTERID-DBNAME COLOR 4,
        SY-VLINE NO-GAP,
        INT_CLUSTERID-RELID COLOR 4,
        ' ',
        SY-VLINE NO-GAP.
      HIDE INT_CLUSTERID.
    ENDLOOP.
    ULINE.
    INT_CLUSTERID-DBNAME = DBNAME.
    INT_CLUSTERID-RELID = RELID.
    LEAVE SCREEN.

ENDMODULE.                 " RELID_DBNAME_SELECTION  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0320  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_0320 INPUT.
  CASE SY-UCOMM.
    WHEN 'CANC'. LEAVE LIST-PROCESSING.
    WHEN 'EXIT' OR 'BACK' OR 'PICK'.
      SELECTED_RELID = INT_CLUSTERID-RELID.
      SELECTED_DBNAME = INT_CLUSTERID-DBNAME.
      LEAVE LIST-PROCESSING.
    ENDCASE.
ENDMODULE.                 " USER_COMMAND_0320  INPUT
*&---------------------------------------------------------------------*
*&      Module  VAL_REQ_REFTABNAME  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE VAL_REQ_REFTABNAME INPUT.
  REFRESH SELECT_FIELDS.
  SELECT_FIELDS-FIELDNAME = 'reftabname'.
  APPEND SELECT_FIELDS.
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      DYNAME         = 'ZCIMPRBG'
      DYNUMB         = SY-DYNNR
    TABLES
      DYNPFIELDS     = SELECT_FIELDS
    EXCEPTIONS
      UNDEFIND_ERROR = 08
      OTHERS         = 04.
  READ TABLE SELECT_FIELDS INDEX 1.
  REFTABNAME = SELECT_FIELDS-FIELDVALUE.
  CALL FUNCTION 'F4_DD_TABLES'
    EXPORTING
      OBJECT = REFTABNAME
      SUPPRESS_SELECTION = 'X'
    IMPORTING
      RESULT = REFTABNAME.
ENDMODULE.                 " VAL_REQ_REFTABNAME  INPUT
