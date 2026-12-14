REPORT ZALEDELE.

TABLES: TBD03, TBDLS.

DATA: CLIENT800 LIKE SY-MANDT VALUE '800'.

DATA: NUMBER TYPE I,
      DEL TYPE I,
      H_CUSTMOD LIKE TBD03-CUSTMODEL,
      H_MESTYP  LIKE TBD03-MESTYP,
      H_SOURCE  LIKE TBD03-SNDSYSTEM,
      H_TARGET  LIKE TBD03-RCVSYSTEM.
PARAMETER: CUSTMOD LIKE TBD03-CUSTMODEL DEFAULT 'CONTRLDATA',
           MESTYP    LIKE TBD03-MESTYP  DEFAULT 'CONDAT',
           SOURCE    LIKE TBD03-SNDSYSTEM,
           TARGET    LIKE TBD03-RCVSYSTEM,
           TEST AS CHECKBOX DEFAULT 'X'.

PERFORM CHECK_SYSTEM.

START-OF-SELECTION.
  PERFORM INITIALIZE.

  PERFORM DELETE_TBD03.

TOP-OF-PAGE.
  IF TEST NE SPACE.
    WRITE: /15 'T E S T    M O D E    O N L Y '(001).
  ELSE.
    WRITE: /15 'L I V E    M O D E'(007).
  ENDIF.
  SKIP.

*---------------------------------------------------------------------*
*       FORM CHECK_SYSTEM                                             *
*---------------------------------------------------------------------*
*       Ensures that no updates are possible in the central system    *
*---------------------------------------------------------------------*
FORM CHECK_SYSTEM.
  IF SY-MANDT EQ CLIENT800.
    TEST = 'X'.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM DELETE_TBD03                                             *
*---------------------------------------------------------------------*
*       Deletes entries from TBD03 (ALE Control Table)                *
*---------------------------------------------------------------------*
FORM DELETE_TBD03.
  DATA: ANSWER.
  IF TEST EQ SPACE.
    CALL FUNCTION 'POPUP_TO_CONFIRM_LOSS_OF_DATA'
         EXPORTING
        TITEL = 'De-activate ALE Model(s)?'(008)
        TEXTLINE1 = 'You are about to de-activate ALE.'(009)
        TEXTLINE2 = 'Are you sure? (No = Test mode on)'(010)
         IMPORTING
         ANSWER = ANSWER.
    CASE ANSWER.
     WHEN 'N'.
       TEST = 'X'.
     WHEN OTHERS.
    ENDCASE.
  ENDIF.
  SELECT * FROM TBD03 WHERE CUSTMODEL LIKE H_CUSTMOD
                       AND  MESTYP    LIKE H_MESTYP
                       AND  SNDSYSTEM LIKE H_SOURCE
                       AND  RCVSYSTEM LIKE H_TARGET.
    WRITE: / TBD03-MANDT,
             TBD03-CUSTMODEL,
             TBD03-MESTYP,
             TBD03-OBJVALUE,
             TBD03-SNDSYSTEM,
             TBD03-RCVSYSTEM.
    NUMBER = NUMBER + 1.
    IF TEST EQ SPACE.
      DELETE TBD03.
      IF SY-SUBRC EQ 0.
        DEL = DEL + 1.
      ENDIF.
    ENDIF.
  ENDSELECT.
  WRITE: / NUMBER, 'entries found.'(002).

  IF TEST EQ SPACE.
    WRITE: / DEL, 'entries successfully deleted.'(003).
  ENDIF.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM INITIALIZE                                               *
*---------------------------------------------------------------------*
*       Initialize values                                             *
*---------------------------------------------------------------------*
FORM INITIALIZE.

  IF SY-MANDT EQ CLIENT800.
    CALL FUNCTION 'POPUP_WITH_WARNING'
         EXPORTING
        TEXTLINE1 = 'Updates possible in ALE target systems only.'(004)
        TEXTLINE2 = 'This list is for information purposes only.'(005).
  ENDIF.
  SY-TVAR1 = CUSTMOD.
  CLEAR NUMBER.
  H_CUSTMOD = CUSTMOD.
  H_MESTYP = MESTYP.
  H_SOURCE = SOURCE.
  H_TARGET = TARGET.
  IF H_CUSTMOD EQ SPACE.
    H_CUSTMOD = '%'.
    SY-TVAR1 = 'All Models'(006).
  ENDIF.
  IF H_MESTYP EQ SPACE.
    H_MESTYP = '%'.
  ENDIF.
  IF H_SOURCE EQ SPACE.
    H_SOURCE = '%'.
  ENDIF.
  IF H_TARGET EQ SPACE.
    H_TARGET = '%'.
  ENDIF.
ENDFORM.
