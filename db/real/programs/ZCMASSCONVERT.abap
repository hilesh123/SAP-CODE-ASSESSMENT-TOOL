REPORT zcmassconvert LINE-SIZE 120 MESSAGE-ID zctb01.

TABLES : dd02l,
         zc001,
         zc003,
         zc011,
         zc012.

SELECTION-SCREEN: BEGIN OF BLOCK bsel WITH FRAME TITLE text-c0s.
PARAMETERS: pcurrenc RADIOBUTTON GROUP what,
            pcountry RADIOBUTTON GROUP what.
SELECTION-SCREEN: END OF BLOCK bsel.

SELECTION-SCREEN: SKIP,
                  BEGIN OF BLOCK bexe WITH FRAME TITLE text-c0e.
PARAMETERS:       see_code AS CHECKBOX,
                  test_run AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN: END OF BLOCK bexe.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
DATA: w_prog LIKE sy-repid,
      wline(72),
      windex(72),
      wkeyflag,
      wdbcnt LIKE sy-dbcnt,
      wzccnvset LIKE zc003-zccnvset.

RANGES: rtabname FOR dd02l-tabname.

DATA: tabname LIKE dd02l-tabname OCCURS 0 WITH HEADER LINE,
      t_code(72) OCCURS 0 WITH HEADER LINE,
      BEGIN OF t_fields OCCURS 0,
        tabname LIKE dd02l-tabname,
        fieldname LIKE dd03l-fieldname,
        keyflag LIKE dd03l-keyflag,
      END OF t_fields.

DATA: wvalue1(20) VALUE '''&''',
      wvalue2(20) VALUE '''&''',
      wvaluex(20) VALUE '''&''',
      wkey.

RANGES: rdatatype FOR dd03l-datatype,
        rdomname FOR dd03l-domname.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
TOP-OF-PAGE.
  IF NOT test_run IS INITIAL.
    WRITE 'TEST RUN!' COLOR COL_NEGATIVE.
  ENDIF.
  WRITE : / text-h00 COLOR COL_HEADING,
            text-h01 COLOR COL_HEADING.
  ULINE.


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

  PERFORM check_parameters.
  APPEND 'ECPY*' TO rtabname.
  APPEND 'ECPZ*' TO rtabname.


  CASE 'X'.
    WHEN pcurrenc.
      APPEND 'IEQCUKY' TO rdatatype.
    WHEN pcountry.
      APPEND 'IEQLAND1' TO rdomname.
  ENDCASE.

  SELECT tabname fieldname keyflag
         INTO TABLE t_fields
         FROM dd03l
         WHERE datatype IN rdatatype
           AND domname IN rdomname
           AND as4local EQ 'A'
           AND tabname IN ( SELECT tabname FROM dd02l
                                   WHERE tabname IN rtabname
                                     AND as4local EQ 'A'
                                     AND clidep EQ 'X'
                                     AND tabclass IN ('TRANSP',
                                                      'CLUSTER',
                                                      'POOL' ) ).
  IF sy-subrc NE 0.
    WRITE: / text-e05 COLOR COL_NEGATIVE.
    STOP.
  ENDIF.
  LOOP AT t_fields WHERE keyflag = 'X'.
    SELECT SINGLE *
           FROM zc012
           WHERE tabname EQ t_fields-tabname
             AND fieldname EQ t_fields-fieldname.
    IF sy-subrc NE 0.
      DELETE t_fields.
    ENDIF.
  ENDLOOP.

  SORT t_fields BY tabname fieldname.
  tabname[] = t_fields[].
  DELETE ADJACENT DUPLICATES FROM tabname.

  PERFORM code_header.

  LOOP AT tabname.

*check table is not empty.
    SELECT COUNT(*)
           INTO wdbcnt
           UP TO 1 ROWS
           FROM (tabname).
    IF sy-subrc NE 0.
      CONTINUE.
    ENDIF.

*Check table is not already converted.
    CASE 'X'.
      WHEN pcurrenc.
        SELECT SINGLE *
               FROM zc011
               WHERE zconversion EQ 'C'
                 AND tabname EQ tabname.
        IF sy-subrc EQ 0.
          CONTINUE.
        ENDIF.
      WHEN pcountry.
        SELECT SINGLE *
               FROM zc011
               WHERE zconversion EQ 'L'
                 AND tabname EQ tabname.
        IF sy-subrc EQ 0.
          CONTINUE.
        ENDIF.
    ENDCASE.



    PERFORM code_pre_step.
    IF wkeyflag IS INITIAL.
      PERFORM code_step_bis.
    ELSE.
      PERFORM code_step_key.
    ENDIF.
    PERFORM code_post_step.

  ENDLOOP.

  PERFORM code_footer.

  CALL FUNCTION 'Z_CODE_GENERATE'
       EXPORTING
            see_code = see_code
       IMPORTING
            repid    = w_prog
       TABLES
            icode    = t_code.

  IF NOT w_prog IS INITIAL.
    PERFORM main IN PROGRAM (w_prog).
  ENDIF.


*---------------------------------------------------------------------*
*       FORM code_header                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_header.

  APPEND 'PROGRAM subpool.' TO t_code.
  APPEND space TO t_code.
  APPEND 'TABLES: zc011.' TO t_code.
  APPEND space TO t_code.

  DO 99 TIMES.
    WRITE sy-index TO windex LEFT-JUSTIFIED.
    CONCATENATE '      wcount' windex '_1 TYPE I,'
                INTO wline.
    IF sy-index EQ 1.
      MOVE 'DATA: ' TO wline(6).
    ENDIF.
    APPEND wline TO t_code.
    CONCATENATE '      wcount' windex '_2 TYPE I,'
                INTO wline.
    IF sy-index EQ 99.
      REPLACE ',' WITH '.' INTO wline.
    ENDIF.
    APPEND wline TO t_code.
  ENDDO.
  APPEND space TO t_code.

  APPEND 'FORM main.' TO t_code.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM code_footer                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_footer.

  APPEND space TO t_code.
  APPEND 'ENDFORM.' TO t_code.
  APPEND space TO t_code.

ENDFORM.


*---------------------------------------------------------------------*
*       FORM code_step_key                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_step_key.

  DATA: l_intern LIKE dd02l-tabname.
  DATA: l_field(62).
  CONCATENATE 'T_' tabname INTO l_intern.

*table definition
  CONCATENATE '  DATA:' l_intern 'LIKE' tabname
              INTO t_code SEPARATED BY ' '.
  APPEND t_code.
  APPEND '        OCCURS 0 WITH HEADER LINE.' TO t_code.
*Select statement

  APPEND space TO t_code.
  CONCATENATE '  SELECT * FROM' tabname INTO t_code SEPARATED BY ' '.
  APPEND t_code.
  CONCATENATE '         INTO TABLE ' l_intern
              INTO t_code SEPARATED BY ' '.
  APPEND t_code.
  MOVE        '         WHERE' TO t_code.

  CLEAR wkey.
  LOOP AT t_fields WHERE tabname EQ tabname.
    IF NOT t_fields-keyflag IS INITIAL.
      MOVE 'X' TO wkey.
    ENDIF.
    MOVE        '            OR' TO t_code.
    AT NEW tabname.
      MOVE        '         WHERE' TO t_code.
    ENDAT.
    CONCATENATE t_code t_fields-fieldname 'EQ' wvalue1
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
    MOVE        '            OR' TO t_code.
    CONCATENATE t_code t_fields-fieldname 'EQ' wvalue2
                INTO t_code SEPARATED BY ' '.
    AT END OF tabname.
      CONCATENATE t_code '.' INTO t_code.
    ENDAT.
    APPEND t_code.
  ENDLOOP.


* Delete all records
  IF NOT wkey IS INITIAL.
    CONCATENATE '  DELETE' tabname 'FROM TABLE' l_intern '.'
                INTO t_code SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO t_code(1).
    ENDIF.
    APPEND t_code.
  ENDIF.

*Change all records.
  APPEND space TO t_code.
  CONCATENATE '  LOOP AT' l_intern '.' INTO t_code SEPARATED BY ' '.
  APPEND t_code.

*TEST Fields

  CLEAR windex.
  LOOP AT t_fields WHERE tabname EQ tabname.
    ADD 1 TO windex.
    CONDENSE windex.
    CONCATENATE l_intern '-' t_fields-fieldname INTO l_field.

    CONCATENATE '    IF' l_field 'EQ' wvalue1 '.'
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
    CONCATENATE '      MOVE' wvalue2 'TO' l_field '.'
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
    CONCATENATE '      ADD 1 TO wcount' windex '_1.'
                INTO wline.
    APPEND wline TO t_code.
    CONCATENATE '    ELSEIF' l_field 'EQ' wvalue2 '.'
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
    CONCATENATE '      MOVE' wvalue1 'TO' l_field '.'
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
    CONCATENATE '      ADD 1 TO wcount' windex '_2.'
                INTO wline.
    APPEND wline TO t_code.
    APPEND '    ENDIF.' TO t_code.

  ENDLOOP.
  CONCATENATE '    MODIFY' l_intern 'INDEX SY-TABIX.'
              INTO t_code SEPARATED BY ' '.
  APPEND t_code.
  APPEND '  ENDLOOP.' TO t_code.
  APPEND space TO t_code.

  IF wkey IS INITIAL.

    CONCATENATE ' UPDATE' tabname 'FROM TABLE' l_intern '.'
                  INTO t_code SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO t_code(1).
    ENDIF.
    APPEND t_code.
  ELSE.
    CONCATENATE '  INSERT' tabname 'FROM TABLE' l_intern '.'
                INTO t_code SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO t_code(1).
    ENDIF.
    APPEND t_code.
  ENDIF.
  CONCATENATE '  REFRESH' l_intern '.'
              INTO t_code SEPARATED BY ' '.
  APPEND t_code.

ENDFORM.


*---------------------------------------------------------------------*
*       FORM code_step_bis                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_step_bis.
  CLEAR windex.
  LOOP AT t_fields WHERE tabname EQ tabname.
    ADD 1 TO windex.
    CONDENSE windex.
    CHECK t_fields-keyflag IS INITIAL.

    APPEND '*Update' TO t_code.

*CURR2 -> XXX
    PERFORM swap USING tabname
                       t_fields-fieldname
                       wvaluex
                       wvalue2.

*CURR2 -> CURR1
    PERFORM swap USING tabname
                       t_fields-fieldname
                       wvalue2
                       wvalue1.
    CONCATENATE '  MOVE sy-dbcnt TO wcount' windex '_1.'
                INTO wline.
    APPEND wline TO t_code.

*XXX -> curr2
    PERFORM swap USING tabname
                       t_fields-fieldname
                       wvalue1
                       wvaluex.
    CONCATENATE '  MOVE sy-dbcnt TO wcount' windex '_2.'
                INTO wline.
    APPEND wline TO t_code.

  ENDLOOP.

ENDFORM.


*---------------------------------------------------------------------*
*       FORM swap                                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  atabname                                                      *
*  -->  afieldname                                                    *
*  -->  avalue1                                                       *
*  -->  avalue2                                                       *
*---------------------------------------------------------------------*
FORM swap USING atabname LIKE dd02l-tabname
                afieldname LIKE dd03l-fieldname
                avalue1
                avalue2.

  IF test_run IS INITIAL.
    CONCATENATE '  UPDATE' atabname
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
    CONCATENATE '         SET' afieldname '=' avalue1
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
  ELSE.
    CONCATENATE '  SELECT COUNT(*) FROM' atabname
                INTO t_code SEPARATED BY ' '.
    APPEND t_code.
    APPEND '         INTO sy-dbcnt' TO t_code.
  ENDIF.

  CONCATENATE '         WHERE' afieldname '=' avalue2 '.'
              INTO t_code SEPARATED BY ' '.
  APPEND t_code.

ENDFORM.



*---------------------------------------------------------------------*
*       FORM code_pre_step                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_pre_step.

*comment
  APPEND space TO t_code.
  APPEND space TO t_code.
  CONCATENATE '*' tabname INTO wline.
  APPEND wline TO t_code.

*Variables.
  CLEAR wkeyflag.
  LOOP AT t_fields WHERE tabname EQ tabname.
    IF NOT t_fields-keyflag IS INITIAL.
      MOVE 'X' TO wkeyflag.
    ENDIF.
*    CONCATENATE '        w'
*                tabname '_' t_fields-fieldname '_' p_value1
*                ' type i,'
*                INTO wline.
*    AT NEW tabname.
*      MOVE '  DATA: ' TO wline(8).
*    ENDAT.
*    APPEND wline TO t_code.
*    CONCATENATE '        w'
*                tabname '_' t_fields-fieldname '_' p_value2
*                ' type i,'
*                INTO wline.
*    AT END OF tabname.
*      REPLACE ',' WITH '.' INTO wline.
*    ENDAT.
*    APPEND wline TO t_code.
  ENDLOOP.
*  APPEND space TO t_code.
ENDFORM.


*---------------------------------------------------------------------*
*       FORM code_post_step                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_post_step.

*Display counter.
  APPEND space TO t_code.
  APPEND '*Display counter' TO t_code.


  CLEAR windex.
  LOOP AT t_fields WHERE tabname EQ tabname.
    ADD 1 TO windex.
    CONDENSE windex.
    MOVE '  Write: / ''                              '',' TO wline.
    AT NEW tabname.
      MOVE '  Write: / ''&'' COLOR COL_GROUP,' TO wline.
      REPLACE '&' WITH tabname INTO wline.
    ENDAT.
    APPEND wline TO t_code.
    IF t_fields-keyflag IS INITIAL.
      MOVE '           ''&'' COLOR COL_NORMAL,' TO wline.
    ELSE.
      MOVE '           ''&'' COLOR COL_KEY,' TO wline.
    ENDIF.
    REPLACE '&' WITH t_fields-fieldname INTO wline.
    APPEND wline TO t_code.
    CONCATENATE '           wcount' windex '_1,'
                INTO wline.
    APPEND wline TO t_code.
    CONCATENATE '           wcount' windex '_2.'
                INTO wline.
    APPEND wline TO t_code.
  ENDLOOP.

*LOG Table
  APPEND '*LOG TABLE' TO t_code.
  APPEND '  CLEAR ZC011.' TO t_code.
  CASE 'X'.
    WHEN pcurrenc.
      APPEND '  MOVE ''C'' TO zc011-zconversion.' TO t_code.
    WHEN pcountry.
      APPEND '  MOVE ''L'' TO zc011-zconversion.' TO t_code.
  ENDCASE.
  CONCATENATE '  MOVE ''' tabname ''' TO zc011-tabname.' INTO t_code.
  APPEND t_code.
  MOVE '  INSERT zc011.' TO t_code.
  IF NOT test_run IS INITIAL.
    MOVE '*' TO t_code(1).
  ENDIF.
  APPEND t_code.
  APPEND space TO t_code.


*Commit work
  MOVE '  COMMIT WORK.' TO t_code.
  IF NOT test_run IS INITIAL.
    MOVE '*' TO t_code(1).
  ENDIF.
  APPEND t_code.

  CONCATENATE '*-----------------------------------'
              '-----------------------------------*'
              INTO wline.
  APPEND wline TO t_code.


ENDFORM.

*---------------------------------------------------------------------*
*       FORM check_parameters                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM check_parameters.
  DATA: lwaers LIKE t001-waers,
        lland1 LIKE t001-land1.

  SELECT SINGLE * FROM zc003 WHERE zccnvset EQ wzccnvset.
  IF sy-subrc NE 0.
    MESSAGE e007 WITH wzccnvset.
  ENDIF.

*read values.
  CASE 'X'.
    WHEN pcurrenc.
      SELECT SINGLE waers
             FROM t001
             INTO lwaers
             WHERE bukrs EQ zc003-bukrs1.
      IF sy-subrc NE 0.
        WRITE: / text-e03 COLOR COL_NEGATIVE.
        STOP.
      ENDIF.
      REPLACE '&' WITH lwaers INTO wvalue1.
      REPLACE '&' WITH zc003-waers INTO wvalue2.
      REPLACE '&' WITH 'XXXXX' INTO wvaluex.

    WHEN pcountry.
      SELECT SINGLE land1
             FROM t001
             INTO lland1
             WHERE bukrs EQ zc003-bukrs1.
      IF sy-subrc NE 0.
        WRITE: / text-e03 COLOR COL_NEGATIVE.
        STOP.
      ENDIF.
      REPLACE '&' WITH lland1 INTO wvalue1.
      REPLACE '&' WITH zc003-land1 INTO wvalue2.
      REPLACE '&' WITH 'XXX' INTO wvaluex.

  ENDCASE.

  IF wvalue1 CO ' ''' OR
     wvalue2 CO ' ''' OR
     wvaluex CO ' ''' OR
     wvalue1 EQ wvalue2 OR
     wvalue2 EQ wvaluex OR
     wvaluex EQ wvalue1.
    WRITE : / text-e07 COLOR COL_NEGATIVE, wvalue1, wvalue2, wvaluex.
    STOP.
  ENDIF.
     Write : / text-i00 color col_positive, wvalue1, wvalue2.

ENDFORM.
