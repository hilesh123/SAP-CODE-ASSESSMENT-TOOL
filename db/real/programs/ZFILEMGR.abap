REPORT zfilemgr.

CALL FUNCTION 'WS_EXECUTE'
     EXPORTING
          commandline = ' '             " Aufrufparameter
          inform      = ' '             " Warten
          program     = 'WINFILE.EXE'   " Executable
     EXCEPTIONS
          OTHERS      = 17.

WRITE: 'sy-subrc =', sy-subrc.
