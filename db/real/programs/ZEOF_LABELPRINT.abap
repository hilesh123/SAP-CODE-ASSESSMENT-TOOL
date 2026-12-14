*&---------------------------------------------------------------------*
*& Report  ZEOF_LABELPRINT
*&
*&---------------------------------------------------------------------*
*&Print program for EOF label Print
*&
*&---------------------------------------------------------------------*

REPORT  zeof_labelprint.

DATA: w_formname(30),  " Smart Form name
      w_fmname(30).    " Function Module Name


SELECTION-SCREEN BEGIN OF BLOCK b_ipdata WITH FRAME TITLE text-100.
PARAMETERS: p_vbeln LIKE vbak-vbeln OBLIGATORY,  " Sales Order Number
            p_posnr LIKE vbap-posnr OBLIGATORY,  " Line Item Number
            p_instr(50).                         " Instructions

SELECTION-SCREEN END OF BLOCK b_ipdata.

START-OF-SELECTION.
  w_formname = 'ZEOF_LABELPRINT'.

* Get the Function Module Name of the Smart Form

  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = w_formname
    IMPORTING
      fm_name            = w_fmname
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc = 0.
* If successfully got the name, call the smartform to print
    CALL FUNCTION w_fmname
      EXPORTING
        zvbeln           = p_vbeln
        zposnr           = p_posnr
        zinstr           = p_instr
      EXCEPTIONS
        formatting_error = 1
        internal_error   = 2
        send_error       = 3
        user_canceled    = 4
        OTHERS           = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.


  ENDIF.
