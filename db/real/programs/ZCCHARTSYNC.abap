REPORT zcchartsync MESSAGE-ID zctb01.
TABLES: t004,
        zc003.


PARAMETERS : test_run AS CHECKBOX DEFAULT 'X'.
DATA: wshift TYPE i.
DATA: wzccnvset LIKE zc003-zccnvset.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
INITIALIZATION.
  CALL FUNCTION 'Z_GET_CONVERSION_SET'
       EXPORTING
            message_type = 'W'.



*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
START-OF-SELECTION.
  CALL FUNCTION 'Z_GET_CONVERSION_SET'
       EXPORTING
            message_type = 'E'
       IMPORTING
            zccnvset     = wzccnvset.
  SELECT SINGLE *
         FROM zc003
         WHERE zccnvset EQ wzccnvset.
  IF sy-subrc NE 0.
    MESSAGE e007 WITH wzccnvset.
  ENDIF.

  SELECT SINGLE * FROM t004 WHERE ktopl EQ zc003-ktopl.
  CHECK sy-subrc EQ 0.
  wshift = 10 - t004-sakln.
  CHECK wshift BETWEEN 0 AND 9.


************************************************************************
* CHART OF ACCOUNT                                                     *
*                                                                      *
*                                                                      *
************************************************************************
  DATA: iska1 LIKE ska1 OCCURS 0 WITH HEADER LINE.

  DATA: BEGIN OF ilogska1 OCCURS 0,
          saknr LIKE ska1-saknr,
          sakan1 LIKE ska1-sakan,
          sakan2 LIKE ska1-sakan,
        END OF ilogska1.

  DATA:: wsakan LIKE ska1-sakan,
         wtotska1 TYPE i,
         wmodska1 TYPE i,
         wupdska1 TYPE i.


  SELECT *
         FROM ska1
         INTO TABLE iska1
         WHERE ktopl EQ t004-ktopl.
  MOVE sy-dbcnt TO wtotska1.
  LOOP AT iska1.
    MOVE iska1-saknr TO wsakan.
    IF wsakan CO '0123456789'.
      DO wshift TIMES.
        SHIFT wsakan LEFT.
      ENDDO.
    ENDIF.

    IF wsakan NE iska1-sakan.
      CLEAR ilogska1.
      MOVE iska1-saknr TO ilogska1-saknr.
      MOVE iska1-sakan TO ilogska1-sakan1.
      MOVE wsakan TO ilogska1-sakan2.
      APPEND ilogska1.
      MOVE wsakan TO iska1-sakan.
      MODIFY iska1.
    ELSE.
      DELETE iska1.
    ENDIF.
  ENDLOOP.
  DESCRIBE TABLE iska1 LINES wmodska1.

  IF test_run IS INITIAL.
    UPDATE ska1
           FROM TABLE iska1.
    MOVE sy-dbcnt TO wupdska1.
  ENDIF.
  FORMAT INTENSIFIED ON.
  WRITE: / 'SKA1',
           wtotska1 COLOR COL_TOTAL,
           wmodska1 COLOR COL_NEGATIVE,
           wupdska1 COLOR COL_POSITIVE.
  FORMAT RESET.
  LOOP AT ilogska1.
    WRITE: / ilogska1-saknr COLOR COL_KEY,
             ilogska1-sakan1 COLOR COL_NEGATIVE,
             ilogska1-sakan2 COLOR COL_POSITIVE.
  ENDLOOP.


  NEW-PAGE.

************************************************************************
* COSTS ELEMENTS                                                       *
*                                                                      *
*                                                                      *
************************************************************************
  DATA: icska LIKE cska OCCURS 0 WITH HEADER LINE.

  DATA: BEGIN OF ilogcska OCCURS 0,
          kstar LIKE cska-kstar,
          kstsn1 LIKE cska-kstsn,
          kstsn2 LIKE cska-kstsn,
        END OF ilogcska.

  DATA:: wkstsn LIKE cska-kstsn,
         wtotcska TYPE i,
         wmodcska TYPE i,
         wupdcska TYPE i.


  SELECT *
         FROM cska
         INTO TABLE icska
         WHERE ktopl EQ t004-ktopl.
  MOVE sy-dbcnt TO wtotcska.
  LOOP AT icska.
    MOVE icska-kstar TO wkstsn.
    IF wkstsn CO '0123456789'.
      DO wshift TIMES.
        SHIFT wkstsn LEFT.
      ENDDO.
    ENDIF.

    IF wkstsn NE icska-kstsn.
      CLEAR ilogcska.
      MOVE icska-kstar TO ilogcska-kstar.
      MOVE icska-kstsn TO ilogcska-kstsn1.
      MOVE wkstsn TO ilogcska-kstsn2.
      APPEND ilogcska.
      MOVE wkstsn TO icska-kstsn.
      MODIFY icska.
    ELSE.
      DELETE icska.
    ENDIF.
  ENDLOOP.
  DESCRIBE TABLE icska LINES wmodcska.

  IF test_run IS INITIAL.
    UPDATE cska
           FROM TABLE icska.
    MOVE sy-dbcnt TO wupdcska.
  ENDIF.
  FORMAT INTENSIFIED ON.
  WRITE: / 'cska',
           wtotcska COLOR COL_TOTAL,
           wmodcska COLOR COL_NEGATIVE,
           wupdcska COLOR COL_POSITIVE.
  FORMAT RESET.
  LOOP AT ilogcska.
    WRITE: / ilogcska-kstar COLOR COL_KEY,
             ilogcska-kstsn1 COLOR COL_NEGATIVE,
             ilogcska-kstsn2 COLOR COL_POSITIVE.
  ENDLOOP.


  NEW-PAGE.


