PROGRAM ZADRUSAB MESSAGE-ID ZUSAB.
TABLES: ZADRUSAB, T005T.
DATA: OK-CODE LIKE SY-UCOMM.
DATA: ANSWER(1).
DATA: DATAR LIKE SY-DATAR.
DATA: MODE(1).

* The PBO Modules

*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
MODULE STATUS_0100 OUTPUT.
  SET PF-STATUS 'MAIN' EXCLUDING 'SAVE'.
  SET TITLEBAR '100'.
  CLEAR ZADRUSAB.
ENDMODULE.                             " STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
MODULE STATUS_0200 OUTPUT.
  SET PF-STATUS 'MAIN' EXCLUDING 'BUSI'.
  SET TITLEBAR '200' WITH ZADRUSAB-ID.         .
* Read checktext for field COUNTRY
  CLEAR T005T.
  SELECT SINGLE * FROM T005T
            WHERE SPRAS EQ SY-LANGU
              AND LAND1 EQ ZADRUSAB-B_COUNTRY.
ENDMODULE.                             " STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0250  OUTPUT
*&---------------------------------------------------------------------*
MODULE STATUS_0250 OUTPUT.
  SET PF-STATUS 'MAIN' EXCLUDING 'PRIV'.
  SET TITLEBAR '250' WITH ZADRUSAB-ID.         .
* Read checktext for field COUNTRY
  CLEAR T005T.
  SELECT SINGLE * FROM T005T
            WHERE SPRAS EQ SY-LANGU
              AND LAND1 EQ ZADRUSAB-P_COUNTRY.
ENDMODULE.                             " STATUS_0250  OUTPUT
*&---------------------------------------------------------------------*

* The PAI Modules

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
MODULE USER_COMMAND_0100 INPUT.
  CLEAR DATAR.
  CASE OK-CODE.
    WHEN 'BACK' OR 'EXIT' OR 'CANC'.
      LEAVE PROGRAM.
    WHEN 'PRIV'.
      PERFORM CHECK_ID.
      CLEAR OK-CODE.
      SET SCREEN 250.
      LEAVE SCREEN.
    WHEN 'BUSI'.
      PERFORM CHECK_ID.
      CLEAR OK-CODE.
      SET SCREEN 200.
      LEAVE SCREEN.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.                             " USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100EXIT  INPUT
*&---------------------------------------------------------------------*
MODULE USER_COMMAND_0100EXIT INPUT.
  IF OK-CODE = 'EXIT' OR OK-CODE = 'CANC'.
    LEAVE PROGRAM.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_DATA_SCREENS INPUT
*&---------------------------------------------------------------------*
MODULE USER_COMMAND_DATA_SCREENS INPUT.
** Save sy-datar during transaction runs
*  if datar = space.
*    datar = sy-datar.
*  endif.
** For initial exercise purpose DATAR is set always
  DATAR = 'X'.
  PERFORM OK-CODE_PROCESSING.
ENDMODULE.
*&---------------------------------------------------------------------*

* The form routines

*&---------------------------------------------------------------------*
*&      Form  save_n_init
*&---------------------------------------------------------------------*
* Jump to initial screen of transaction (Screen 100)
*&---------------------------------------------------------------------*
FORM SAVE_N_INIT.
  IF DATAR = 'X'.                      "Data-Input by user > Save prompt
    CALL FUNCTION 'POPUP_TO_CONFIRM_STEP'
         EXPORTING
              DEFAULTOPTION  = 'Y'
              TEXTLINE1      = TEXT-001
              TITEL          = TEXT-P01
              CANCEL_DISPLAY = 'X'
         IMPORTING
              ANSWER         = ANSWER
         EXCEPTIONS
              OTHERS         = 1.
    IF SY-SUBRC = 0.
      CASE ANSWER.
        WHEN 'J'.
          PERFORM SAVE_DATA.
          SET SCREEN 100.
          LEAVE SCREEN.
        WHEN 'N'.
          SET SCREEN 100.
          LEAVE SCREEN.
        WHEN 'A'.
      ENDCASE.
    ENDIF.
  ELSE.
    SET SCREEN 100.
    LEAVE SCREEN.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  Save_n_leave.
*&---------------------------------------------------------------------*
* Leave the transaction completely
*&---------------------------------------------------------------------*
FORM SAVE_N_LEAVE.
  IF DATAR = 'X'.                      "Data-Input by user > Save prompt
    CALL FUNCTION 'POPUP_TO_CONFIRM_STEP'
         EXPORTING
              DEFAULTOPTION  = 'Y'
              TEXTLINE1      = TEXT-001
              TITEL          = TEXT-P02
              CANCEL_DISPLAY = 'X'
         IMPORTING
              ANSWER         = ANSWER
         EXCEPTIONS
              OTHERS         = 1.
    IF SY-SUBRC = 0.
      CASE ANSWER.
        WHEN 'J'.
          PERFORM SAVE_DATA.
          LEAVE PROGRAM.
        WHEN 'N'.
          LEAVE PROGRAM.
        WHEN 'A'.
      ENDCASE.
    ENDIF.
  ELSE.
    LEAVE PROGRAM.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  CHECK_N_CANCEL
*&---------------------------------------------------------------------*
* Jump to initial screen (Screen 100)
*&---------------------------------------------------------------------*
FORM CHECK_N_CANCEL.
  IF DATAR = 'X'.
    CALL FUNCTION 'POPUP_TO_CONFIRM_LOSS_OF_DATA'
         EXPORTING
              TEXTLINE1 = TEXT-002
              TITEL     = TEXT-P03
         IMPORTING
              ANSWER    = ANSWER
         EXCEPTIONS
              OTHERS    = 1.
    IF SY-SUBRC = 0.
      CASE ANSWER.
        WHEN 'J'.  "Yes, data should be lost!
          SET SCREEN 100.
          LEAVE SCREEN.
        WHEN 'N'.  "No, continue
        WHEN 'A'.  "Cancel, continue
      ENDCASE.
    ENDIF.
  ELSE.                    "DATAR NE 'X', nothing will be lost
    SET SCREEN 100.
    LEAVE SCREEN.
  ENDIF.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM OK-CODE_PROCESSING                                       *
*---------------------------------------------------------------------*
FORM OK-CODE_PROCESSING.
* User-commands
  CASE OK-CODE.

    WHEN 'BACK'.                       "Back
* Jump to initial screen without save prompt
      SET SCREEN 100.
      LEAVE SCREEN.
* Jump to initial screen with save prompt
*     perform save_n_init.

    WHEN 'CANC'.                       "Cancel
* Jump to initial screen without save prompt
      SET SCREEN 100.
      LEAVE SCREEN.
* Jump to initial screen with save prompt
*     perform check_n_cancel.

    WHEN 'EXIT'.                       "Exit
* Leave without save prompt
      LEAVE PROGRAM.
* Leave with save prompt
*     perform save_n_leave.

    WHEN 'PRIV'.                       "Goto Private Data
      CLEAR OK-CODE.
      SET SCREEN 250.
      LEAVE SCREEN.
    WHEN 'BUSI'.                       "Goto Business Data
      CLEAR OK-CODE.
      SET SCREEN 200.
      LEAVE SCREEN.
    WHEN 'SAVE'.                     "Save data and goto initial screen
      CLEAR OK-CODE.
      PERFORM SAVE_DATA.
      SET SCREEN 100.
      LEAVE SCREEN.
    WHEN OTHERS.
  ENDCASE.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  CHECK_ID
*&---------------------------------------------------------------------*
FORM CHECK_ID.
  SELECT SINGLE * FROM ZADRUSAB WHERE ID = ZADRUSAB-ID.
  IF SY-SUBRC = 0.
* Change Mode
    MODE = 'C'.
    PERFORM CHECK_RADIOBUTTONS.      "Only during exercise!
  ELSE.
* Create Mode / New
    MODE = 'N'.
  ENDIF.
ENDFORM.                               " CHECK_ID
*&---------------------------------------------------------------------*
*&      Form  SAVE_DATA
*&---------------------------------------------------------------------*
FORM SAVE_DATA.
  IF MODE = 'C'.
    UPDATE ZADRUSAB.
  ELSE.
    INSERT ZADRUSAB.
  ENDIF.
  IF SY-SUBRC = 0.
    MESSAGE S001 WITH ZADRUSAB-ID.
  ELSE.
    MESSAGE S002 WITH ZADRUSAB-ID.
  ENDIF.
ENDFORM.                               " SAVE_DATA
*&---------------------------------------------------------------------*
*&      Form  CHECK_RADIOBUTTONS
*&---------------------------------------------------------------------*
* This form checks whether more than one radiobutton is set. This
* is usually prevented by system routines, but may occurs while radio
* button group definitions are wrong (during exercise).
*----------------------------------------------------------------------*
FORM CHECK_RADIOBUTTONS.
  DATA COUNT TYPE I.
* Gender
  COUNT = 0.
  IF ZADRUSAB-MALE = 'X'.
    COUNT = COUNT + 1.
  ENDIF.
  IF ZADRUSAB-FEMALE = 'X'.
    COUNT = COUNT + 1.
  ENDIF.
  IF COUNT > 1.
    ZADRUSAB-MALE = 'X'.
    ZADRUSAB-FEMALE = SPACE.
  ENDIF.
* Birthday Present
  COUNT = 0.
  IF ZADRUSAB-P_PRESENT0 = 'X'.
    COUNT = COUNT + 1.
  ENDIF.
  IF ZADRUSAB-P_PRESENT1 = 'X'.
    COUNT = COUNT + 1.
  ENDIF.
  IF ZADRUSAB-P_PRESENT2 = 'X'.
    COUNT = COUNT + 1.
  ENDIF.
  IF COUNT > 1.
    ZADRUSAB-P_PRESENT0 = 'X'.
    ZADRUSAB-P_PRESENT1 = SPACE.
    ZADRUSAB-P_PRESENT2 = SPACE.
  ENDIF.
ENDFORM.                               " CHECK_RADIOBUTTONS
*&---------------------------------------------------------------------*
*&      Module  INSERT_CHECKTEXT  OUTPUT
*&---------------------------------------------------------------------*
* Insert checktext on screen 100
*&---------------------------------------------------------------------*
MODULE INSERT_CHECKTEXT OUTPUT.
  GET PARAMETER ID 'ZADR' FIELD ZADRUSAB-ID.
  IF SY-SUBRC = 0.
    SELECT SINGLE * FROM ZADRUSAB WHERE ID = ZADRUSAB-ID.
  ENDIF.
ENDMODULE.                 " INSERT_CHECKTEXT  OUTPUT
