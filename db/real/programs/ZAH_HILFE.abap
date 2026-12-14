REPORT  zah_hilfe.
DATA:
  mess TYPE sm04dic-popupmsg.

START-OF-SELECTION.
  WRITE sy-uname TO mess.
  CALL FUNCTION 'TH_POPUP'
    EXPORTING
      client               = sy-mandt
      user                 = 'HERRMANNSPAH'
      MESSAGE              = mess
   EXCEPTIONS
     user_not_found       = 1
     OTHERS               = 2
            .
  CASE sy-subrc.
    WHEN 0.
      FORMAT COLOR COL_POSITIVE.
      WRITE: / 'Andreas Herrmannspahn kommt sofort.'.
    WHEN 1.
      FORMAT COLOR COL_NEGATIVE.
      WRITE: / 'Andreas Herrmannspahn ist nicht eingeloggt.'.
    WHEN OTHERS.
  ENDCASE.
