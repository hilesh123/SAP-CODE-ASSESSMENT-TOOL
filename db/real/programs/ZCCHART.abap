REPORT zcchart LINE-SIZE 132 MESSAGE-ID zctb01.

*----------------------------------------------------------------------*
* Tables                                                               *
*----------------------------------------------------------------------*
TABLES: t001,
        zc003,
        zc011.


*----------------------------------------------------------------------*
* SELECTION                                                            *
*----------------------------------------------------------------------*
SELECTION-SCREEN: BEGIN OF BLOCK bexec WITH FRAME TITLE text-t01.
PARAMETERS: see_code AS CHECKBOX,
            test_run AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN: END OF BLOCK bexec.


*----------------------------------------------------------------------*
* Constants                                                            *
*----------------------------------------------------------------------*
CONSTANTS: BEGIN OF cline,
             left(36) VALUE '*-----------------------------------',
             rigth(36) VALUE '-----------------------------------*',
           END OF cline.


*----------------------------------------------------------------------*
* Internal tables                                                      *
*----------------------------------------------------------------------*

*List of fields 'chart of account'
DATA: BEGIN OF ifieldchart OCCURS 0,
        tabname   LIKE dd03l-tabname,
        fieldname LIKE dd03l-fieldname,
        position  LIKE dd03l-position,
        keyflag   LIKE dd03l-keyflag,
      END OF ifieldchart.

*List of fields 'Account'
DATA: BEGIN OF ifieldaccount OCCURS 0,
        tabname   LIKE dd03l-tabname,
        fieldname LIKE dd03l-fieldname,
        position  LIKE dd03l-position,
        keyflag   LIKE dd03l-keyflag,
      END OF ifieldaccount.

*List of tables to change
DATA: BEGIN OF itables OCCURS 0,
        tabname LIKE dd03l-tabname,
        chart_in_key TYPE i,
        account_in_key TYPE i,
        chart_not_key TYPE i,
        account_not_key TYPE i,
        selfield LIKE dd03l-fieldname,
        seltype, "Bukrs(company) Ktopl(chart of account) Caccd(Co area)
        selambigous,
      END OF itables.

*List of tables changed.
DATA: BEGIN OF iresult OCCURS 0,
        tabname LIKE dd03l-tabname,
        empty,
        selrecords TYPE i,
        modrecords TYPE i,
        insrecords TYPE i,
        updrecords TYPE i,
        delrecords TYPE i,
        undrecords TYPE i,
      END OF iresult.

*correspondance table for account
DATA: BEGIN OF icorresp OCCURS 0,
        saknrold LIKE ska1-saknr,
        saknrnew LIKE ska1-saknr,
        notfound,
      END OF icorresp.

*log table for account.
DATA: BEGIN OF iaccountuse OCCURS 0,
        saknr LIKE ska1-saknr,
        zone(65),
        counter TYPE i,
      END OF iaccountuse.

*Generated code
DATA: icode(72) OCCURS 0 WITH HEADER LINE.

*----------------------------------------------------------------------*
* Various data                                                         *
*----------------------------------------------------------------------*
DATA: wrepid LIKE sy-repid,
      iheader(132) OCCURS 0 WITH HEADER LINE,
      wcntmissing TYPE i,              "Number of missing
      wcntmodif TYPE i,
      wzccnvset LIKE zc003-zccnvset.

RANGES: rtabname FOR dd02l-tabname.


*----------------------------------------------------------------------*
* TOP-OF-PAGE.
*----------------------------------------------------------------------*
TOP-OF-PAGE.
  IF NOT test_run IS INITIAL.
    WRITE 'TEST RUN !' COLOR COL_NEGATIVE INTENSIFIED.
  ENDIF.
  LOOP AT iheader.
    WRITE: / iheader COLOR COL_HEADING INTENSIFIED.
  ENDLOOP.
  IF sy-subrc EQ 0.
    ULINE.
  ENDIF.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
INITIALIZATION.
  CALL FUNCTION 'Z_GET_CONVERSION_SET'
       EXPORTING
            message_type = 'W'.


*----------------------------------------------------------------------*
* START-OF-SELECTION.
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

  PERFORM initialize.
  PERFORM list_tables.
  PERFORM code_header.
  LOOP AT itables.
    ADD 1 TO wcntmodif.
    IF itables-account_in_key IS INITIAL.
      PERFORM table_update_direct.
    ELSE.
      PERFORM table_update.
    ENDIF.
  ENDLOOP.
  PERFORM code_footer.
  CALL FUNCTION 'Z_CODE_GENERATE'
       EXPORTING
            see_code = see_code
       IMPORTING
            repid    = wrepid
       TABLES
            icode    = icode.
  IF NOT wrepid IS INITIAL.
    PERFORM main IN PROGRAM (wrepid).
    PERFORM display_result.
  ENDIF.


*---------------------------------------------------------------------*
*       FORM list_tables                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM list_tables.
  RANGES: rdomname FOR dd03l-domname,
          rrollname FOR dd03l-rollname.

  DATA: lcount LIKE sy-dbcnt,
        ltabix LIKE sy-tabix,
        lfieldname LIKE dd03l-fieldname.

*exclude BILKT if there is a group chart of account
  APPEND 'ECPBILKT*' TO rrollname.
  APPEND 'ECPALTKT*' TO rrollname.

*read all fields type 'chart of account'
  REFRESH rdomname. CLEAR rdomname.
  APPEND 'IEQKTOPL' TO rdomname.
  SELECT tabname fieldname position keyflag
         INTO TABLE ifieldchart
         FROM dd03l
         WHERE tabname  IN ( SELECT tabname
                             FROM dd02l
                             WHERE tabname IN rtabname
                               AND as4local EQ 'A'
                               AND tabclass IN ('TRANSP',
                                                'CLUSTER',
                                                'POOL')
                               AND clidep EQ 'X' )
           AND as4local EQ 'A'
           AND domname IN rdomname.
  SORT ifieldchart.

*Read all account fields
  REFRESH rdomname. CLEAR rdomname.
  APPEND 'IEQSAKNR' TO rdomname.
  APPEND 'IEQKSTAR' TO rdomname.
  SELECT tabname fieldname position keyflag
         INTO TABLE ifieldaccount
         FROM dd03l
         WHERE tabname  IN ( SELECT tabname
                             FROM dd02l
                             WHERE tabname IN rtabname
                               AND as4local EQ 'A'
                               AND tabclass IN ('TRANSP',
                                                'CLUSTER',
                                                'POOL')
                               AND clidep EQ 'X' )
           AND as4local EQ 'A'
           AND rollname IN rrollname
           AND domname IN rdomname.
  SORT ifieldaccount.

*Build list of tables with accounts
  LOOP AT ifieldaccount.
    AT NEW tabname.
      CLEAR itables.
      MOVE ifieldaccount TO itables-tabname.
    ENDAT.

    IF NOT ifieldaccount-keyflag IS INITIAL.
      ADD 1 TO itables-account_in_key.
    ELSE.
      ADD 1 TO itables-account_not_key.
    ENDIF.

    AT END OF tabname.
      APPEND itables.
    ENDAT.
  ENDLOOP.


*Build list of tables
  LOOP AT ifieldchart.
    AT NEW tabname.
      READ TABLE itables
           WITH KEY tabname = ifieldchart-tabname
           BINARY SEARCH.
      MOVE sy-tabix TO ltabix.
      IF sy-subrc NE 0.
        CLEAR itables.
        MOVE ifieldchart-tabname TO itables-tabname.
        INSERT itables INDEX ltabix.
      ENDIF.
    ENDAT.
    IF NOT ifieldchart-keyflag IS INITIAL.
      ADD 1 TO itables-chart_in_key.
    ELSE.
      ADD 1 TO itables-chart_not_key.
    ENDIF.
    IF itables-selfield IS INITIAL.
      MOVE ifieldchart-fieldname TO itables-selfield.
      MOVE 'C' TO itables-seltype.
    ELSE.
      MOVE 'X' TO itables-selambigous.
    ENDIF.

    AT END OF tabname.
      MODIFY itables INDEX ltabix.
    ENDAT.
  ENDLOOP.

*complete the list of tables.
  LOOP AT itables.

*remove converted tables.
    SELECT SINGLE *
           FROM zc011
           WHERE zconversion EQ 'A'
             AND tabname EQ itables-tabname.
    IF sy-subrc EQ 0.
      DELETE itables INDEX sy-tabix.
      CONTINUE.
    ENDIF.

*remove empty tables.
    SELECT COUNT(*)
           FROM (itables-tabname)
           INTO lcount
           UP TO 1 ROWS.
    IF lcount EQ 0.
      DELETE itables INDEX sy-tabix.
      CONTINUE.
    ENDIF.

    SELECT fieldname
            FROM dd03l
            INTO lfieldname
*         ORDER BY position
            WHERE tabname EQ itables-tabname
              AND domname EQ 'BUKRS'.
      IF itables-seltype EQ 'B'.
        MOVE 'X' TO itables-selambigous.
        EXIT.
      ELSE.
        MOVE lfieldname TO itables-selfield.
        MOVE 'B' TO itables-seltype.
        CLEAR itables-selambigous.
      ENDIF.
    ENDSELECT.

*    IF itables-selfield IS INITIAL AND NOT costelem IS INITIAL.
*      SELECT fieldname
*             FROM dd03l
*             INTO lfieldname
*         ORDER BY position
*             WHERE tabname EQ itables-tabname
*               AND domname EQ 'CACCD'.
*        IF itables-seltype IS INITIAL.
*          MOVE lfieldname TO itables-selfield.
*          MOVE 'B' TO itables-seltype.
*          CLEAR itables-selambigous.
*        ELSE.
*          MOVE 'X' TO itables-selambigous.
*          EXIT.
*        ENDIF.
*      ENDSELECT.
*    ENDIF.

    MODIFY itables.
  ENDLOOP.

  sort itables by tabname descending.
ENDFORM.

*---------------------------------------------------------------------*
*       FORM table_update_direct                                      *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM table_update_direct.

  DATA:       lchar1(20), lchar2(20), lchar3(20), lchar4(20),
              lfirst,
              lwhere,
              lfield(63).

*comment
  APPEND cline TO icode.
  WRITE itables-chart_in_key  TO lchar1 LEFT-JUSTIFIED.
  WRITE itables-account_in_key  TO lchar2 LEFT-JUSTIFIED.
  WRITE itables-chart_not_key  TO lchar3 LEFT-JUSTIFIED.
  WRITE itables-account_not_key  TO lchar4 LEFT-JUSTIFIED.
  CONCATENATE '*' itables-tabname
              ' [' lchar1 '][' lchar2 '][' lchar3 '][' lchar4 ']'
              INTO icode.
  APPEND icode.
  APPEND cline TO icode.

*DATA
  CONCATENATE '  TABLES:' itables-tabname '.'
              INTO icode SEPARATED BY ' '.
  APPEND icode.
  APPEND space TO icode.

*RESET
  APPEND '*RESET' TO icode.
  APPEND '  CLEAR: lselect,' TO icode.
  APPEND '         lmodify,' TO icode.
  APPEND '         linsert,' TO icode.
  APPEND '         lupdate,' TO icode.
  APPEND '         ldelete.' TO icode.
  APPEND space TO icode.

*SELECT.
  APPEND '  SELECT *' TO icode.
  CONCATENATE '         FROM' itables-tabname
              INTO icode SEPARATED BY ' '.
  APPEND icode.

  MOVE 'X' TO lwhere.
  CASE itables-seltype.
    WHEN 'B'.                          "Company code.
      CONCATENATE '         WHERE' itables-selfield 'EQ '''
                  INTO icode SEPARATED BY ' '.
      CONCATENATE icode zc003-bukrs1 '''' INTO icode.
      APPEND icode.
    WHEN 'C'.                          "Chart of acount
      CONCATENATE '         WHERE' itables-selfield 'EQ '''
                  INTO icode SEPARATED BY ' '.
      CONCATENATE icode t001-ktopl '''' INTO icode.
      APPEND icode.
    WHEN OTHERS.
      CLEAR lwhere.
  ENDCASE.

  MOVE 'X' TO lfirst.
  LOOP AT ifieldchart WHERE tabname EQ itables-tabname.
    CONCATENATE '              OR' ifieldchart-fieldname 'EQ '''
                INTO icode SEPARATED BY ' '.
    CONCATENATE icode t001-ktopl '''' INTO icode.
    IF NOT lfirst IS INITIAL.
      CLEAR lfirst.
      IF lwhere IS INITIAL.
        MOVE 'WHERE (' TO icode+9(7).
      ELSE.
        MOVE '  AND (' TO icode+9(7).
      ENDIF.
    ENDIF.
    APPEND icode.
  ENDLOOP.
  LOOP AT ifieldaccount WHERE tabname EQ itables-tabname.
    CONCATENATE '              OR' ifieldaccount-fieldname 'NE SPACE'
                INTO icode SEPARATED BY ' '.
    IF NOT lfirst IS INITIAL.
      CLEAR lfirst.
      IF lwhere IS INITIAL.
        MOVE 'WHERE (' TO icode+9(7).
      ELSE.
        MOVE '  AND (' TO icode+9(7).
      ENDIF.
    ENDIF.
    APPEND icode.
  ENDLOOP.
  IF lfirst IS INITIAL.
    APPEND '                 ).' TO icode.
  ELSE.
    APPEND '                  .' TO icode.
  ENDIF.
  APPEND space TO icode.

*number of select records.
  APPEND '    ADD 1 TO lselect.' TO icode.
  APPEND '    CLEAR lerror.' TO icode.
  APPEND space TO icode.

*Change all chart of account fields.
  LOOP AT ifieldchart WHERE tabname EQ itables-tabname.
    AT NEW tabname.
      APPEND '*Change Chart of account' TO icode.
    ENDAT.
    CONCATENATE itables-tabname '-' ifieldchart-fieldname INTO lfield.
    CONCATENATE '    IF' lfield 'EQ ''' INTO icode SEPARATED BY ' '.
    CONCATENATE icode t001-ktopl '''.' INTO icode.
    APPEND icode.

    CONCATENATE '      MOVE ''' zc003-ktopl ''' TO' INTO icode.
    CONCATENATE icode lfield '.' INTO icode SEPARATED BY ' '.
    APPEND icode.
    APPEND '    ENDIF.' TO icode.
  ENDLOOP.
  APPEND space TO icode.

*Change all account fields.
  LOOP AT ifieldaccount WHERE tabname EQ itables-tabname.
    AT NEW tabname.
      APPEND '*Change account' TO icode.
    ENDAT.
    CONCATENATE itables-tabname '-' ifieldaccount-fieldname INTO lfield.
    CONCATENATE '    IF NOT' lfield 'IS INITIAL.'
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '      PERFORM cb_account IN PROGRAM' sy-repid
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '              USING ''' ifieldaccount-tabname ''''
                INTO icode.
    APPEND icode.
    CONCATENATE '                    ''' ifieldaccount-fieldname ''''
                INTO icode.
    APPEND icode.
    CONCATENATE lfield '.' INTO icode.
    SHIFT icode BY 20 PLACES RIGHT.
    APPEND icode.
    IF NOT ifieldaccount-keyflag IS INITIAL.
      CONCATENATE '      IF' lfield 'IS INITIAL.'
                  INTO icode SEPARATED BY ' '.
      APPEND icode.
      APPEND '        MOVE ''X'' to lerror.' TO icode.
      APPEND '      ENDIF.' TO icode.
    ENDIF.
    APPEND '    ENDIF.' TO icode.
  ENDLOOP.
  APPEND space TO icode.

*check changes
  APPEND '    CHECK lerror IS INITIAL.' TO icode.
  APPEND '    ADD 1 TO lmodify.' TO icode.
  APPEND space TO icode.



*UPDATE TABLE.
  APPEND '*UPDATE database' TO icode.
  IF itables-chart_in_key IS INITIAL AND
     itables-account_in_key IS INITIAL.

*UPDATE : No key in field.
    CONCATENATE '    UPDATE' itables-tabname '.'
                INTO icode SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '    IF sy-subrc EQ 0.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '      ADD 1 TO lupdate.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '    ENDIF.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    APPEND space TO icode.

  ELSE.
    IF itables-chart_in_key IS INITIAL.
*DELETE.
      CONCATENATE '    DELETE' itables-tabname 'FROM lraw_undo.'
                  INTO icode SEPARATED BY ' '.
      IF NOT test_run IS INITIAL.
        MOVE '*' TO icode(1).
      ENDIF.
      APPEND icode.
      MOVE '    IF sy-subrc EQ 0.' TO icode.
      IF NOT test_run IS INITIAL.
        MOVE '*' TO icode(1).
      ENDIF.
      APPEND icode.
      MOVE '      ADD 1 TO ldelete.' TO icode.
      IF NOT test_run IS INITIAL.
        MOVE '*' TO icode(1).
      ENDIF.
      APPEND icode.
      MOVE '    ENDIF.' TO icode.
      IF NOT test_run IS INITIAL.
        MOVE '*' TO icode(1).
      ENDIF.
      APPEND icode.
      APPEND space TO icode.


    ENDIF.


*INSERT NEW RECORD.
    CONCATENATE '    INSERT' itables-tabname '.'
                INTO icode SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '    IF sy-subrc EQ 0.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '      ADD 1 TO linsert.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '    ENDIF.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    APPEND space TO icode.

  ENDIF.

*ENDSELECT.
  APPEND '  ENDSELECT.' TO icode.
  APPEND space TO icode.


*LOG List of tables.
  APPEND '*Log tables changes' TO icode.
  CONCATENATE '  PERFORM cb_tables in program' sy-repid
              INTO icode SEPARATED BY ' '.
  APPEND icode.
  CONCATENATE '          using ''' itables-tabname '''' INTO icode.
  APPEND icode.
  APPEND      '                lselect' TO icode.
  APPEND      '                lmodify' TO icode.
  APPEND      '                linsert' TO icode.
  APPEND      '                lupdate' TO icode.
  APPEND      '                ldelete.' TO icode.
  APPEND space TO icode:,,.

ENDFORM.





*---------------------------------------------------------------------*
*       FORM table_update                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  atabname                                                      *
*  -->  aaction                                                       *
*  -->  aselection                                                    *
*  -->  afields                                                       *
*---------------------------------------------------------------------*
FORM table_update.

  DATA: lintern LIKE dd02l-tabname,
        lfield(65),
        lchar1(20), lchar2(20), lchar3(20), lchar4(20),
        lfirst, lwhere,
        iselect(72) OCCURS 0 WITH HEADER LINE.

  CONCATENATE 'i' itables-tabname INTO lintern.

*build table of selection.
  REFRESH iselect.
  MOVE 'X' TO lwhere.
  CASE itables-seltype.
    WHEN 'B'.                          "Company code.
      CONCATENATE '         WHERE' itables-selfield 'EQ '''
                  INTO iselect SEPARATED BY ' '.
      CONCATENATE iselect zc003-bukrs1 ''''
                                     INTO iselect.
      APPEND iselect.
    WHEN 'C'.                          "Chart of acount
      CONCATENATE '         WHERE' itables-selfield 'EQ '''
                  INTO iselect SEPARATED BY ' '.
      CONCATENATE iselect t001-ktopl '''' INTO iselect.
      APPEND iselect.
    WHEN OTHERS.
      CLEAR lwhere.
  ENDCASE.

  MOVE 'X' TO lfirst.
  LOOP AT ifieldchart WHERE tabname EQ itables-tabname.
    CONCATENATE '              OR' ifieldchart-fieldname 'EQ '''
                INTO iselect SEPARATED BY ' '.
    CONCATENATE iselect t001-ktopl '''' INTO iselect.
    IF NOT lfirst IS INITIAL.
      CLEAR lfirst.
      IF lwhere IS INITIAL.
        MOVE 'WHERE (' TO iselect+9(7).
      ELSE.
        MOVE '  AND (' TO iselect+9(7).
      ENDIF.
    ENDIF.
    APPEND iselect.
  ENDLOOP.
  LOOP AT ifieldaccount WHERE tabname EQ itables-tabname.
    CONCATENATE '              OR' ifieldaccount-fieldname 'NE SPACE'
                INTO iselect SEPARATED BY ' '.
    IF NOT lfirst IS INITIAL.
      CLEAR lfirst.
      IF lwhere IS INITIAL.
        MOVE 'WHERE (' TO iselect+9(7).
      ELSE.
        MOVE '  AND (' TO iselect+9(7).
      ENDIF.
    ENDIF.
    APPEND iselect.
  ENDLOOP.
  IF lfirst IS INITIAL.
    APPEND '                 )' TO iselect.
  ENDIF.

*comment
  APPEND cline TO icode.
  WRITE itables-chart_in_key  TO lchar1 LEFT-JUSTIFIED.
  WRITE itables-account_in_key  TO lchar2 LEFT-JUSTIFIED.
  WRITE itables-chart_not_key  TO lchar3 LEFT-JUSTIFIED.
  WRITE itables-account_not_key  TO lchar4 LEFT-JUSTIFIED.
  CONCATENATE '*' itables-tabname
              ' [' lchar1 '][' lchar2 '][' lchar3 '][' lchar4 ']'
              INTO icode.
  APPEND icode.
  APPEND cline TO icode.

*DATA
  APPEND '*Data' TO icode.
  CONCATENATE '  DATA:' lintern INTO icode SEPARATED BY ' '.
  APPEND icode.
  CONCATENATE '        LIKE' itables-tabname
              INTO icode SEPARATED BY ' '.
  APPEND icode.
  APPEND '        OCCURS 0 WITH HEADER LINE.' TO icode.
  APPEND space TO icode.

*reset.
  APPEND '*RESET' TO icode.
  APPEND '  CLEAR: lselect,' TO icode.
  APPEND '         lmodify,' TO icode.
  APPEND '         linsert,' TO icode.
  APPEND '         lupdate,' TO icode.
  APPEND '         ldelete.' TO icode.
  APPEND space TO icode.


*UPLOAD OF TABLE.
  APPEND '*load table' TO icode.
  APPEND '  SELECT *' TO icode.
  CONCATENATE '         FROM' itables-tabname
              INTO icode SEPARATED BY ' '.
  APPEND icode.
  CONCATENATE '         INTO TABLE' lintern
              INTO icode SEPARATED BY ' '.
  APPEND icode.
  APPEND LINES OF iselect TO icode.
  APPEND '.' TO icode.

  APPEND '  MOVE sy-dbcnt TO lselect.' TO icode.
  APPEND space TO icode.

*LOOP
  APPEND '*LOOP' TO icode.
  CONCATENATE '  LOOP AT' lintern '.' INTO icode SEPARATED BY ' '.
  APPEND icode.
  APPEND space TO icode.

  APPEND '    CLEAR lerror.' TO icode.
  APPEND space TO icode.

*Store the undo value.
  IF itables-chart_in_key IS INITIAL.  "no chart delete or update
    IF itables-account_in_key IS INITIAL. " update.
      CONCATENATE '    MOVE' lintern 'TO lraw_undo.'
                  INTO icode SEPARATED BY ' '.
      APPEND icode.
      APPEND space TO icode.
    ENDIF.
  ENDIF.

*Change all chart of account fields.
  LOOP AT ifieldchart WHERE tabname EQ itables-tabname.
    AT NEW tabname.
      APPEND '*Change Chart of account' TO icode.
    ENDAT.
    CONCATENATE lintern '-' ifieldchart-fieldname INTO icode.
    CONCATENATE '    IF' icode 'EQ ''' INTO icode SEPARATED BY ' '.
    CONCATENATE icode t001-ktopl '''.' INTO icode.
    APPEND icode.

    CONCATENATE '      MOVE ''' zc003-ktopl ''' TO' INTO icode.
    CONCATENATE icode lintern INTO icode SEPARATED BY ' '.
    CONCATENATE icode '-' ifieldchart-fieldname '.' INTO icode.
    APPEND icode.
    APPEND '    ENDIF.' TO icode.
  ENDLOOP.
  APPEND space TO icode.

*Change all account fields.
  LOOP AT ifieldaccount WHERE tabname EQ itables-tabname.
    AT NEW tabname.
      APPEND '*Change account' TO icode.
    ENDAT.
    CONCATENATE lintern '-' ifieldaccount-fieldname INTO lfield.
    CONCATENATE '    IF NOT' lfield 'IS INITIAL.'
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '      PERFORM cb_account IN PROGRAM' sy-repid
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '              USING ''' ifieldaccount-tabname ''''
                INTO icode.
    APPEND icode.
    CONCATENATE '                    ''' ifieldaccount-fieldname ''''
                INTO icode.
    APPEND icode.
    CONCATENATE lfield '.' INTO icode.
    SHIFT icode BY 20 PLACES RIGHT.
    APPEND icode.
    IF NOT ifieldaccount-keyflag IS INITIAL.
      CONCATENATE '      IF' lfield 'IS INITIAL.'
                  INTO icode SEPARATED BY ' '.
      APPEND icode.
      APPEND '        MOVE ''X'' to lerror.' TO icode.
      APPEND '      ENDIF.' TO icode.
    ENDIF.
    APPEND '    ENDIF.' TO icode.
  ENDLOOP.

*Check errors only if there're some account
  IF sy-subrc EQ 0.
    APPEND space TO icode.
*Check that there are no errors of account
    APPEND '    IF NOT lerror IS INITIAL.' TO icode.
    CONCATENATE '      DELETE' lintern '.' INTO icode SEPARATED BY ' '.
    APPEND icode.
    APPEND '      CONTINUE.' TO icode.
    APPEND '    ELSE.' TO icode.
    CONCATENATE '      MODIFY' lintern '.' INTO icode SEPARATED BY ' '.
    APPEND icode.
    APPEND '    ENDIF.' TO icode.
    APPEND space TO icode.
  ELSE.
    CONCATENATE '    MODIFY' lintern '.' INTO icode SEPARATED BY ' '.
    APPEND icode.
    APPEND space TO icode.
  ENDIF.


*Undo record.
  IF itables-chart_in_key IS INITIAL AND
     itables-account_in_key IS INITIAL.

*Key not changed - Just Update the record.
    CONCATENATE '    IF' lintern 'EQ lraw_undo.'
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    CONCATENATE '      DELETE' lintern '.'
                INTO icode SEPARATED BY ' '.
    APPEND icode.
    APPEND '    ENDIF.' TO icode.
    APPEND space TO icode.
  ENDIF.

*ENDLOOP.
  APPEND '*ENDLOOP' TO icode.
  APPEND '  ENDLOOP.' TO icode.
  APPEND space TO icode.

  CONCATENATE '  DESCRIBE TABLE' lintern 'LINES lmodify.'
              INTO icode SEPARATED BY ' '.
  APPEND icode.
  APPEND space TO icode.


*UPDATE.
  APPEND '*Update' TO icode.
  IF itables-chart_in_key IS INITIAL AND
     itables-account_in_key IS INITIAL.

    CONCATENATE '  UPDATE' itables-tabname INTO icode SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    CONCATENATE '            FROM TABLE' lintern '.'
                INTO icode SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '  MOVE sy-dbcnt TO lupdate.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.


  ELSE.

    IF itables-chart_in_key IS INITIAL."Delete + Insert.
      CONCATENATE '    DELETE FROM' itables-tabname
                  INTO icode SEPARATED BY ' '.
      IF NOT test_run IS INITIAL.
        MOVE '*' TO icode(1).
      ENDIF.
      APPEND icode.
      LOOP AT iselect INTO icode.
        IF NOT test_run IS INITIAL.
          MOVE '*' TO icode(1).
        ENDIF.
        APPEND icode.
      ENDLOOP.
      APPEND '.' TO icode.


      MOVE '  MOVE sy-dbcnt TO ldelete.' TO icode.
      IF NOT test_run IS INITIAL.
        MOVE '*' TO icode(1).
      ENDIF.
      APPEND icode.
      APPEND space TO icode.

    ENDIF.

    CONCATENATE '  INSERT' itables-tabname INTO icode SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    CONCATENATE '         FROM TABLE' lintern '.'
                INTO icode SEPARATED BY ' '.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.
    MOVE '  MOVE sy-dbcnt TO linsert.' TO icode.
    IF NOT test_run IS INITIAL.
      MOVE '*' TO icode(1).
    ENDIF.
    APPEND icode.

  ENDIF.

*Clean space.
  APPEND '*Clean space' TO icode.
  CONCATENATE '  REFRESH' lintern '.' INTO icode SEPARATED BY ' '.
  APPEND icode.
  APPEND space TO icode.


*LOG List of tables.
  APPEND '*Log tables changes' TO icode.
  CONCATENATE '  PERFORM cb_tables in program' sy-repid
              INTO icode SEPARATED BY ' '.
  APPEND icode.
  CONCATENATE '          using ''' itables-tabname '''' INTO icode.
  APPEND icode.
  APPEND      '                lselect' TO icode.
  APPEND      '                lmodify' TO icode.
  APPEND      '                linsert' TO icode.
  APPEND      '                lupdate' TO icode.
  APPEND      '                ldelete.'  TO icode.
  APPEND space TO icode:,,.


ENDFORM.

*---------------------------------------------------------------------*
*       FORM code_header                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_header.
  APPEND 'PROGRAM subpool.' TO icode.
  APPEND space TO icode.

  APPEND 'FORM main.' TO icode.
  APPEND '  DATA: lcounter like zc005-counter,' TO icode.
  APPEND '        lerror,' TO icode.
  APPEND '        lselect type i,' TO icode.
  APPEND '        lmodify type i,' TO icode.
  APPEND '        linsert type i,' TO icode.
  APPEND '        lupdate type i,' TO icode.
  APPEND '        ldelete type i,' TO icode.
  APPEND '        lundo   type i.' TO icode.
  APPEND space TO icode.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM code_footer                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM code_footer.
  APPEND space TO icode.
  APPEND 'ENDFORM.' TO icode.
  APPEND space TO icode.
ENDFORM.


*&---------------------------------------------------------------------*
*&      Form  INITIALIZE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM initialize.

  SELECT saknr sakn2
         FROM zc015
         INTO TABLE icorresp
         WHERE ktopl EQ t001-ktopl
           AND ktop2 EQ zc003-ktopl.


ENDFORM.                               " INITIALIZE


*---------------------------------------------------------------------*
*       FORM cb_account                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  tabname                                                       *
*  -->  account                                                       *
*---------------------------------------------------------------------*
FORM cb_account USING    atabname LIKE dd03l-tabname
                         afieldname LIKE dd03l-fieldname
                CHANGING asaknr LIKE ska1-saknr.
  CHECK NOT asaknr IS INITIAL.

*count n of use
  CLEAR iaccountuse.
  MOVE asaknr TO iaccountuse-saknr.
  CONCATENATE atabname '-' afieldname INTO iaccountuse-zone.
  MOVE 1 TO iaccountuse-counter.
  COLLECT iaccountuse.

*search the new account.
  READ TABLE icorresp
       WITH KEY saknrold = asaknr
       BINARY SEARCH.

*If not found, insert a record with dummy account.
  IF sy-subrc NE 0.
    CLEAR icorresp.
    MOVE asaknr TO icorresp-saknrold.
    MOVE 'X' TO icorresp-notfound.
    INSERT icorresp INDEX sy-tabix.
    CLEAR asaknr.
    ADD 1 TO wcntmissing.
  ENDIF.

  MOVE icorresp-saknrnew TO asaknr.

ENDFORM.

*---------------------------------------------------------------------*
*       FORM cb_tables                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  atabname                                                      *
*  -->  aselect                                                       *
*  -->  achange                                                       *
*---------------------------------------------------------------------*
FORM cb_tables USING atabname LIKE dd03l-tabname
                     aselect  TYPE i
                     amodify  TYPE i
                     ainsert  TYPE i
                     aupdate  TYPE i
                     adelete  TYPE i.
*                     aundo    TYPE i.

  DATA: lcount LIKE sy-dbcnt.

  CLEAR iresult.
  MOVE atabname TO iresult-tabname.
  MOVE aselect  TO iresult-selrecords.
  MOVE amodify  TO iresult-modrecords.
  MOVE ainsert  TO iresult-insrecords.
  MOVE aupdate  TO iresult-updrecords.
  MOVE adelete  TO iresult-delrecords.
*  MOVE aundo    TO iresult-undrecords.
  IF aselect IS INITIAL.
    SELECT COUNT(*)
           FROM (atabname)
           INTO lcount
           UP TO 1 ROWS.
    IF lcount IS INITIAL.
      MOVE 'X' TO iresult-empty.
    ENDIF.
  ENDIF.
  APPEND iresult.



  IF test_run IS INITIAL.

*insert in log table.
    CLEAR zc011.
    MOVE 'A' TO zc011-zconversion.
    MOVE atabname TO zc011-tabname.
    INSERT zc011.

*commit work
    COMMIT WORK.
  ENDIF.


ENDFORM.




*---------------------------------------------------------------------*
*       FORM display_result                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM display_result.

  DATA: llength TYPE i.

*List of missing account
  NEW-PAGE.
  REFRESH iheader.
  WRITE wcntmissing LEFT-JUSTIFIED TO iheader.
  CONCATENATE text-h01 ' (' iheader ')' INTO iheader.
  APPEND iheader.
  DATA: lreturn TYPE i.
  LOOP AT icorresp WHERE notfound NE space.
    IF lreturn GT 0.
      SUBTRACT 1 FROM lreturn.
    ELSE.
      MOVE 10 TO lreturn.
      NEW-LINE.
    ENDIF.
    WRITE icorresp-saknrold COLOR COL_NEGATIVE.
  ENDLOOP.


*List of unconverted tables.
*  NEW-PAGE.
*  REFRESH iheader.
*  WRITE wcntnosel LEFT-JUSTIFIED TO iheader.
*  CONCATENATE text-h02 ' (' iheader ')' INTO iheader.
*  APPEND iheader.
*  LOOP AT itables WHERE selfield EQ space.
*    WRITE:  / itables-tabname.
*  ENDLOOP.


*list of tables.
  NEW-PAGE.
  REFRESH iheader.
  DESCRIBE TABLE iresult LINES iheader.
  CONDENSE iheader.
  CONCATENATE text-h03 ' (' iheader ')' INTO iheader.
  APPEND iheader.
  APPEND text-h00 TO iheader.
  SORT iresult.
  LOOP AT iresult.
    READ TABLE itables
         WITH KEY tabname = iresult-tabname
         BINARY SEARCH.
    IF sy-subrc NE 0.
      CLEAR itables.
    ENDIF.

    NEW-LINE.
    WRITE: iresult-tabname COLOR COL_KEY.
    IF NOT itables-selambigous IS INITIAL
        OR itables-selfield IS INITIAL.
      WRITE (3) itables-seltype COLOR COL_NEGATIVE CENTERED.
    ELSE.
      WRITE (3) itables-seltype COLOR COL_POSITIVE CENTERED.
    ENDIF.


    WRITE: (5) itables-chart_in_key COLOR COL_GROUP,
           (5) itables-account_in_key COLOR COL_GROUP,
           (5) itables-chart_not_key COLOR COL_GROUP,
           (5) itables-account_not_key COLOR COL_GROUP,
           iresult-selrecords COLOR COL_TOTAL.
    IF iresult-selrecords EQ iresult-modrecords.
      WRITE: iresult-modrecords COLOR COL_POSITIVE.
    ELSE.
      WRITE: iresult-modrecords COLOR COL_NEGATIVE.
    ENDIF.
    WRITE: iresult-insrecords,
           iresult-updrecords,
           iresult-delrecords,
           iresult-undrecords.
  ENDLOOP.


*List of account.
  NEW-PAGE.
  REFRESH iheader.
  DESCRIBE TABLE iaccountuse LINES iheader.
  CONDENSE iheader.
  CONCATENATE text-h04 ' (' iheader ')' INTO iheader.
  APPEND iheader.


  SORT iaccountuse.

  LOOP AT icorresp
       WHERE notfound NE space
          OR saknrnew IS INITIAL.
    LOOP AT iaccountuse
         WHERE saknr EQ icorresp-saknrold.

      AT NEW saknr.
        SUM.
        IF icorresp-notfound IS INITIAL.
          WRITE: / icorresp-saknrold COLOR COL_TOTAL.
        ELSE.
          WRITE: / icorresp-saknrold COLOR COL_NEGATIVE.
        ENDIF.
        WRITE iaccountuse-counter COLOR COL_KEY.
      ENDAT.
      llength = strlen( iaccountuse-zone ).
      WRITE iaccountuse-zone(llength) COLOR COL_GROUP.

    ENDLOOP.
  ENDLOOP.

ENDFORM.



*&---------------------------------------------------------------------*
*&      Form  CHECK_PARAMETERS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM check_parameters.
  SELECT SINGLE *
         FROM zc003
         WHERE zccnvset EQ wzccnvset.
  IF sy-subrc NE 0.
    MESSAGE e007 WITH wzccnvset.
  ENDIF.
if zc003-ktopl is initial.
  message e018.
  endif.

  SELECT SINGLE *
         FROM t001
         WHERE bukrs EQ zc003-bukrs1.
  IF sy-subrc NE 0.
    MESSAGE e017 WITH zc003-bukrs1.
  ENDIF.
ENDFORM.                               " CHECK_PARAMETERS
