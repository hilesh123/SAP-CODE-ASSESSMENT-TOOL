REPORT zcmassexcept LINE-SIZE 128 MESSAGE-ID zctb01.

INCLUDE <icon>.
TABLES: dd03l,
        zc012.


SELECTION-SCREEN: BEGIN OF BLOCK bsel WITH FRAME TITLE text-c0s.
PARAMETERS: pcurrenc RADIOBUTTON GROUP what,
            pcountry RADIOBUTTON GROUP what.
SELECTION-SCREEN: END OF BLOCK bsel.

DATA: BEGIN OF t_tabname OCCURS 0,
                 tabname LIKE dd02l-tabname,
                 fieldname LIKE dd03l-fieldname,
                 count TYPE i,
                 exception,
                 ddtext LIKE dd02t-ddtext,
               END OF t_tabname.

DATA: w_total TYPE i,
      w_filled TYPE i,
      w_repid LIKE sy-repid.

RANGES: rtabname FOR dd03l-tabname,
        rdatatype FOR dd03l-datatype,
        rdomname FOR dd03l-domname.


*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
AT LINE-SELECTION.
  check not t_tabname is initial.

  IF sy-cucol between 2 and 5.
    IF NOT t_tabname-exception IS INITIAL.
      CLEAR zc012.
      MOVE t_tabname-tabname TO zc012-tabname.
      MOVE t_tabname-fieldname TO zc012-fieldname.
      DELETE zc012.

      CLEAR t_tabname-exception.
      MODIFY t_tabname INDEX sy-tabix.

      REPLACE icon_include_in_selection
              WITH icon_remove_from_selection
              INTO sy-lisel.
      MODIFY CURRENT LINE.
    ELSE.
      CLEAR zc012.
      MOVE t_tabname-tabname TO zc012-tabname.
      MOVE t_tabname-fieldname TO zc012-fieldname.
      INSERT zc012.

      MOVE 'X' TO t_tabname-exception.
      MODIFY t_tabname INDEX sy-tabix.

      REPLACE icon_remove_from_selection
              WITH icon_include_in_selection
              INTO sy-lisel.
      MODIFY CURRENT LINE.
    ENDIF.
  ELSEIF sy-cucol between 7 and 67.
    CALL FUNCTION 'RS_TABLE_LIST_CREATE'
         EXPORTING
              table_name         = t_tabname-tabname
         EXCEPTIONS
              table_is_structure = 1
              table_not_exists   = 2
              db_not_exists      = 3
              no_permission      = 4
              no_change_allowed  = 5
              OTHERS             = 6.
  ELSEif sy-cucol between 69 and 128.
    CALL FUNCTION 'RS_DD_SHOW'
         EXPORTING
              objname              = t_tabname-tabname
              objtype              = 'T'
*           POPUP                = ' '
*           SECNAME              =
*           MONITOR_ACTIVATE     = 'X'
*      IMPORTING
*           FCODE                =
         EXCEPTIONS
              object_not_found     = 1
              object_not_specified = 2
              permission_failure   = 3
              type_not_valid       = 4
              OTHERS               = 5.
  ENDIF.

  CLEAR t_tabname.




*----------------------------------------------------------------------*
*                                                                      *
*----------------------------------------------------------------------*
START-OF-SELECTION.

  APPEND 'ECPY*' TO rtabname.
  APPEND 'ECPZ*' TO rtabname.

  CASE 'X'.
    WHEN pcurrenc.
      APPEND 'IEQCUKY' TO rdatatype.
    WHEN pcountry.
      APPEND 'IEQLAND1' TO rdomname.
  ENDCASE.

  SELECT DISTINCT tabname fieldname
         INTO TABLE t_tabname
         FROM dd03l
         WHERE datatype IN rdatatype
           AND domname IN rdomname
           AND as4local EQ 'A'
           AND keyflag  EQ 'X'
           AND tabname IN ( select tabname FROM dd02l
                            WHERE as4local EQ 'A'
                              AND tabclass IN ('TRANSP',
                                               'CLUSTER',
                                               'POOL')
                              AND tabname IN rtabname ).

  IF sy-subrc NE 0.
    WRITE: / text-e05 COLOR COL_NEGATIVE.
    STOP.
  ENDIF.

  IF sy-subrc NE 0.
    MESSAGE e006.
  ENDIF.

  MOVE sy-dbcnt TO w_total.

  LOOP AT t_tabname.
    SELECT COUNT(*)
         INTO t_tabname-count
         UP TO 1 ROWS
         FROM (t_tabname-tabname).
    IF sy-subrc EQ 0.
      SELECT ddtext
             INTO t_tabname-ddtext
             UP TO 1 ROWS
             FROM dd02t
             WHERE tabname    EQ t_tabname-tabname
               AND ddlanguage EQ sy-langu.
      ENDSELECT.
      SELECT SINGLE *
             FROM zc012
             WHERE tabname  EQ t_tabname-tabname
               AND fieldname EQ t_tabname-fieldname.
      IF sy-subrc EQ 0.
        MOVE 'X' TO t_tabname-exception.
      ENDIF.
      MODIFY t_tabname INDEX sy-tabix.
    ELSE.
      DELETE t_tabname INDEX sy-tabix.
    ENDIF.
  ENDLOOP.

  SORT t_tabname BY tabname fieldname.
  DESCRIBE TABLE t_tabname LINES w_filled.

  FORMAT RESET.
  LOOP AT t_tabname.
    NEW-LINE.
    IF t_tabname-exception IS INITIAL.
      WRITE icon_remove_from_selection HOTSPOT.
    ELSE.
      WRITE icon_include_in_selection HOTSPOT.
    ENDIF.

    ON CHANGE OF t_tabname-tabname.
      WRITE :   t_tabname-tabname COLOR COL_NORMAL HOTSPOT.
    ENDON.

    WRITE :   AT 37 t_tabname-fieldname COLOR COL_NORMAL HOTSPOT,
              t_tabname-ddtext INTENSIFIED HOTSPOT.
    HIDE: t_tabname, sy-tabix.
  ENDLOOP.

  CLEAR t_tabname.



