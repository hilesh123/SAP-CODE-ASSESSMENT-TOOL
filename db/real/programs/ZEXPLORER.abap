REPORT zexplorer.

CALL FUNCTION 'WS_EXECUTE'
  EXPORTING
    commandline = ' '             " Aufrufparameter
    inform      = ' '             " Warten auf Programmende
    program     = 'EXPLORER.EXE'
  EXCEPTIONS
    OTHERS      = 17.

WRITE: 'sy-subrc =', sy-subrc.
