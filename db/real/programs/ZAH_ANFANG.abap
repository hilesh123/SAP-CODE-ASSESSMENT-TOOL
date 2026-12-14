REPORT  zah_anfang.

PARAMETERS: pa_form(16) DEFAULT 'ZAH_DEMO'.     " Formular
SELECTION-SCREEN SKIP 2.
PARAMETERS:  pa_disp AS CHECKBOX DEFAULT space, " mit Druckpopup
  pa_add(20) LOWER CASE,                        " Versandart
  pa_text(20).                                  " Includetext


DATA: l_options TYPE itcpo.

l_options-tdpreview = 'X'.

CALL FUNCTION 'OPEN_FORM'
  EXPORTING
    form     = pa_form
    dialog   = pa_disp
    options  = l_options
  EXCEPTIONS
    canceled = 1
    OTHERS   = 9.

CASE sy-subrc.
  WHEN 0.
  WHEN 1.
    LEAVE PROGRAM.
  WHEN OTHERS.
    WRITE: / 'Fehler im Funktionsbaustein open_form:', sy-subrc.
ENDCASE.

CALL FUNCTION 'WRITE_FORM'
  EXPORTING
    element = 'INTRODUCTION'
  EXCEPTIONS
    OTHERS  = 8.

CALL FUNCTION 'WRITE_FORM'
  EXPORTING
    element = 'ITEMS'
  EXCEPTIONS
    OTHERS  = 8.

CALL FUNCTION 'WRITE_FORM'
  EXPORTING
    element = 'CLOSING_REMARK'
  EXCEPTIONS
    OTHERS  = 8.

CALL FUNCTION 'CLOSE_FORM'
  EXCEPTIONS
    OTHERS = 1.

IF sy-subrc <> 0.
  WRITE: / 'Fehler im Funktionsbaustein close_form:', sy-subrc.
ENDIF.
