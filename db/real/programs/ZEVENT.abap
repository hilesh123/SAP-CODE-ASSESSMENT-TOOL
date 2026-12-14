REPORT zevent.

PARAMETER  date LIKE sy-datum DEFAULT sy-datum.



INITIALIZATION.

  IF sy-uname = 'HSU'.
    date = date + 7.
  ENDIF.



START-OF-SELECTION.

  WRITE date.
