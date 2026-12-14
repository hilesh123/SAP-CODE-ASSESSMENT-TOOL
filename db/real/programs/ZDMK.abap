*&---------------------------------------------------------------------*
*& Report  ZDMK
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  ZDMK.
TYPE-POOLS: SMODI.
INCLUDE <ICON>.

data:
     LT_kako        type standard table of kako,
     LS_kako        type kako,
     lv_OP6         type smodi_switch,
     ANSWER LIKE  RSNEWLENG-FCODE,
     PARAMS LIKE SPAR OCCURS 0 WITH HEADER LINE,
     USER_BUTTONS LIKE SMP_DYNTXT OCCURS 0 WITH HEADER LINE
.

PARAMS-PARAM = 'V1'.
PARAMS-VALUE = 'Table KAKO'.
APPEND PARAMS.

* Display
USER_BUTTONS-TEXT    = 'Display KAKO Selection Report?'(007).
USER_BUTTONS-ICON_ID = ICON_DISPLAY.
APPEND USER_BUTTONS.
* Change
USER_BUTTONS-TEXT    = 'Just run the Cleanup Job, Monkey Boy'(008).
USER_BUTTONS-ICON_ID = ICON_CHANGE.
APPEND USER_BUTTONS.

CALL FUNCTION 'POPUP_DISPLAY_TEXT_USER_BUTTON'
  EXPORTING
    LANGUAGE              = SY-LANGU
    POPUP_TITLE           = TEXT-010
    START_COLUMN          = 5
    START_ROW             = 5
    TEXT_OBJECT           = 'Z_KAKO_MOD'
    DISPLAY_OK_BUTTON     = 'X'
    DISPLAY_CANCEL_BUTTON = SPACE
  IMPORTING
    ANSWER                = ANSWER
  TABLES
    USER_BUTTONS          = USER_BUTTONS
    PARAMETER             = PARAMS
  EXCEPTIONS
    ERROR_IN_TEXT         = 1
    TEXT_NOT_FOUND        = 2
    OTHERS                = 3.
IF SY-SUBRC = 0.
  CASE ANSWER.
    WHEN 'OKAY'.    "SMODI_C_CONTINUE.
    WHEN 'BUTTON1'. "SMODI_C_DISPLAY.
*   Select all records with SNPLC = 'X' and display
      SELECT * from kako
      INTO CORRESPONDING FIELDS OF TABLE LT_kako
      WHERE snplc <> ' '.

      loop at LT_kako into LS_kako.
        write: /10 'Capacity ID:', ls_kako-kapid, 35 'Not SNP relvnt:',
        ls_kako-snplc.
      endloop.

    WHEN 'BUTTON2'. "SMODI_C_EDIT.
*   Directly update SNPLC to ' ' in table KAKO
      update kako set snplc = ' ' where kapid  <> ' '
                                    and snplc <> ' '.

      write: /10 'Upadte complete, please verify in KAKO'.
    WHEN 'BUTTON3'. "SMODI_C_VERSION_ADM.
    WHEN OTHERS.    "SMODI_C_CANCEL.
  ENDCASE.
ELSE.
  lv_op6 = SMODI_C_CANCEL.
ENDIF.
