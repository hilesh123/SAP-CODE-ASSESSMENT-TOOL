*&---------------------------------------------------------------------*
*& Report  YFILL_VBRP                                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  YFILL_VBRP                    .

DATA: CALLTAB LIKE YCALL-YCALLID OCCURS 0 WITH HEADER LINE,
      YCALLTAB LIKE YCALL        OCCURS 0 WITH HEADER LINE,
      IND      LIKE SY-INDEX     VALUE 1,
      DBCNT    LIKE SY-DBCNT.

TABLES: YCALL, VBRP.
PARAMETERS: YCALLFIL AS CHECKBOX.
PARAMETERS: DAT  LIKE SY-DATUM DEFAULT '19980101'.

IF YCALLFIL = 'X'.
  PERFORM FILL_YCALLTAB.
ENDIF.

SELECT DISTINCT YCALLID FROM YCALL INTO TABLE CALLTAB.
DBCNT = SY-DBCNT.
PERFORM UPDATE_VBRP.

*---------------------------------------------------------------------*
*       FORM UPDATE_VBRP                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM UPDATE_VBRP.
  SELECT * FROM VBRP
    WHERE FBUDA > DAT.
    PERFORM READ_CALLTAB.
    VBRP-YYCALLID = CALLTAB.
    UPDATE VBRP.
  ENDSELECT.
  PERFORM ERROR USING SY-SUBRC SY-DBCNT.
ENDFORM.
*---------------------------------------------------------------------*
*       FORM READ_CALLTAB                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM READ_CALLTAB.
  READ TABLE CALLTAB INDEX IND.
  IND = IND + 1.
  IF IND > DBCNT.
    IND = 1.
  ENDIF.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM ERROR                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  SUBRC                                                         *
*  -->  DBCNT                                                         *
*---------------------------------------------------------------------*
FORM ERROR USING SUBRC LIKE SY-SUBRC
                 DBCNT LIKE SY-DBCNT.
  IF SY-SUBRC = 0.
    WRITE: SY-DBCNT, 'S tze in VBRP ge ndert' COLOR COL_NORMAL.
  ELSE.
    WRITE: 'Keine S tze in VBRP ge ndert'     COLOR COL_NEGATIVE.
  ENDIF.
  ULINE.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM FILL_YCALLTAB                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM FILL_YCALLTAB.
  YCALLTAB-YCALLID = 'SYD'.
  YCALLTAB-YCALLTEXT = 'Sydney'.
  APPEND YCALLTAB.
  YCALLTAB-YCALLID = 'NYC'.
  YCALLTAB-YCALLTEXT = 'New York'.
  APPEND YCALLTAB.
  YCALLTAB-YCALLID = 'FRA'.
  YCALLTAB-YCALLTEXT = 'Frankfurt'.
  APPEND YCALLTAB.
  INSERT YCALL FROM TABLE YCALLTAB ACCEPTING DUPLICATE KEYS.
  WRITE: SY-DBCNT, 'S tze in YCALL eingef gt' COLOR COL_NORMAL.
  ULINE.
ENDFORM.
