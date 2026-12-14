*&---------------------------------------------------------------------*
*& Report  ZHEXPREIDX                                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZHEXPREIDX                              .

DATA report_list      TYPE TABLE OF abaplist.
DATA flag TYPE boolean.
CONSTANTS docspc TYPE sdok_docsp VALUE 'HR_KW'.
CLASS cl_hrexp_utils DEFINITION LOAD.

START-OF-SELECTION.

  IF sy-batch IS INITIAL.
    PERFORM confirm_reindex CHANGING flag.
    CHECK flag EQ cl_hrexp_utils=>true.
  ENDIF.

* delete Indexcatecory
  SUBMIT rstiridx_clear_idx_docuspace
         WITH docspc EQ docspc
         EXPORTING LIST TO MEMORY
         AND RETURN.
  PERFORM write_list.

* clear  Job- and Statusinfo of index
  SUBMIT rstiridx_clear_idx_docuspace
         WITH docspc EQ docspc
         EXPORTING LIST TO MEMORY
         AND RETURN.
  PERFORM write_list.

* consistency checks for indexing by KPRO
  SUBMIT rstiridx_consistency
         EXPORTING LIST TO MEMORY
         AND RETURN.
  PERFORM write_list.

* reindex complete docuspace
  SUBMIT rstiridx_reindex
         WITH docspace EQ docspc
         WITH cb_laiso EQ space
         WITH rb_class EQ space
         WITH rb_docsp EQ 'X'
         EXPORTING LIST TO MEMORY
         AND RETURN.
  PERFORM write_list.

* start indexing
  SUBMIT rstiridx
         EXPORTING LIST TO MEMORY
         AND RETURN.
  PERFORM write_list.

*&--------------------------------------------------------------------*
*&      Form  write_list
*&--------------------------------------------------------------------*
*       text
*---------------------------------------------------------------------*
FORM write_list.
  REFRESH report_list.
  CALL FUNCTION 'LIST_FROM_MEMORY'
    TABLES
      listobject = report_list.
  CALL FUNCTION 'WRITE_LIST'
    TABLES
      listobject = report_list.
ENDFORM.                    "write_list

*&---------------------------------------------------------------------*
*&      Form  confirm_reindex
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_FLAG  text
*----------------------------------------------------------------------*
FORM confirm_reindex  CHANGING p_flag TYPE boolean.
  DATA answer   VALUE '2'.
  DATA title    TYPE string.
  DATA question TYPE string.

  title = text-001.
  question = text-002.

  p_flag = cl_hrexp_utils=>false.

  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      titlebar                    = title
*       DIAGNOSE_OBJECT             = ' '
      text_question               = question
      text_button_1               = 'Ja'(003)
      icon_button_1               = 'ICON_OKAY'
      text_button_2               = 'Nein'(004)
      icon_button_2               = 'ICON_CANCEL'
      default_button              = '2'
      display_cancel_button       = ' '
*       USERDEFINED_F1_HELP         = ' '
*       START_COLUMN                = 25
*       START_ROW                   = 6
*       POPUP_TYPE                  =
    IMPORTING
      answer                      = answer
*     TABLES
*       PARAMETER                   =
    EXCEPTIONS
      text_not_found              = 1
      OTHERS                      = 2.
  IF sy-subrc NE 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  IF answer EQ '1'.
    p_flag = cl_hrexp_utils=>true.
  ENDIF.

ENDFORM.                    " confirm_reindex
