REPORT ZDH00001.

  PARAMETERS: SETNAME   LIKE TKA01-KHINR,
              NEWKOKRS LIKE CSKS-KOKRS.

  DATA: H LIKE RGSBS,
        F LIKE RGSBF OCCURS 0,
        B LIKE RGSBV OCCURS 0,
        D LIKE RGSB3 OCCURS 0,
        M LIKE RGSB2 OCCURS 0,
        S LIKE RGSB1 OCCURS 0,
        OLDKOKRS LIKE T800S-SEARCHFLD.

  REFRESH: F, B, D, M, S.
  CALL FUNCTION 'G_SET_FETCH'
       EXPORTING
            CLASS              = '0H  '
            NO_AUTHORITY_CHECK = 'X'
            SETNR              = SETNAME
            TABLE              = 'CCSS      '
       IMPORTING
            SET_HEADER         = H
       TABLES
            FORMULA_LINES      = F
            SET_LINES_BASIC    = B
            SET_LINES_DATA     = D
            SET_LINES_MULTI    = M
            SET_LINES_SINGLE   = S
       EXCEPTIONS
            NO_AUTHORITY       = 1
            SET_IS_BROKEN      = 2
            SET_NOT_FOUND      = 3.
  CHECK SY-SUBRC = 0.

  OLDKOKRS =  H-SEARCHFLD.
  H-SEARCHFLD = NEWKOKRS.

  CALL FUNCTION 'G_SET_GENERATE'
       EXPORTING
            SET_HEADER       = H
       TABLES
            FORMULA_LINES    = F
            SET_LINES_BASIC  = B
            SET_LINES_DATA   = D
            SET_LINES_MULTI  = M
            SET_LINES_SINGLE = S.
  CHECK SY-SUBRC = 0.
  WRITE: / 'Zuordnung ge ndert:' COLOR 1, OLDKOKRS, '-->', NEWKOKRS.
