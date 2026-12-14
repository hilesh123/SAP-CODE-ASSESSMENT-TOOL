REPORT zcchartcheck LINE-SIZE 255.
TABLES : t001,
         dd02l,
         dd04l.

SELECT-OPTIONS: stabname FOR dd02l-tabname.
PARAMETERS: pbukrs LIKE t001-bukrs OBLIGATORY DEFAULT '1000'.

DATA: BEGIN OF idd03l OCCURS 0,
        tabname LIKE dd03l-tabname,
        fieldname LIKE dd03l-fieldname,
      END OF idd03l,
      isaknr LIKE ska1-saknr OCCURS 0 WITH HEADER LINE,
      BEGIN OF idetail OCCURS 0,
        saknr LIKE ska1-saknr,
        tabname LIKE dd03l-tabname,
        fieldname LIKE dd03l-fieldname,
      END OF idetail,
      BEGIN OF iresult OCCURS 0,
        saknr LIKE ska1-saknr,
        BEGIN OF zerror,
          zska1,
          zskat,
          zskb1,
          zbseg,
          zglt0,
          zothers,
        END OF zerror,
      END OF iresult.

DATA: ifieldname LIKE dd03l-fieldname OCCURS 0 WITH HEADER LINE,
      icond(72) OCCURS 0 WITH HEADER LINE,
      BEGIN OF iselection OCCURS 0,
        fieldname LIKE dd03l-fieldname,
        position LIKE dd03l-position,
      END OF iselection.

DATA: wzone(65),
      wok,
      wlength TYPE i,
      wtabix LIKE sy-tabix.

RANGES: rrollname FOR dd04l-rollname.

START-OF-SELECTION.
  SELECT SINGLE *
         FROM t001
         WHERE bukrs EQ pbukrs.
  IF sy-subrc NE 0.
    WRITE : / text-e00 COLOR COL_NEGATIVE.
    STOP.
  ENDIF.



  APPEND 'ECPALTKT*' TO rrollname.
  APPEND 'ECPBILKT*' TO rrollname.

*get list of field.
  SELECT tabname fieldname
         FROM dd03l
         INTO TABLE idd03l
         WHERE tabname IN ( select tabname
                                   FROM dd02l
                                   WHERE tabname IN stabname
                                     AND tabclass IN ('TRANSP',
                                                      'CLUSTER',
                                                      'POOL')
                                     AND clidep NE space
                                     AND as4local EQ 'A' )
           AND domname EQ 'SAKNR'
           AND as4local EQ 'A'
           AND rollname IN rrollname.


  SORT idd03l.


  LOOP AT idd03l.
    REFRESH icond.
    SELECT fieldname position
           FROM dd03l
           INTO TABLE iselection
           WHERE tabname EQ idd03l
             AND domname EQ 'BUKRS'.
    IF sy-subrc EQ 0.
      SORT iselection BY position.
      READ TABLE iselection INDEX 1.
      CONCATENATE iselection-fieldname ' EQ ''' pbukrs '''' INTO icond.
      APPEND icond.
    ELSE.
      SELECT fieldname position
             FROM dd03l
             INTO TABLE iselection
             WHERE tabname EQ idd03l
               AND domname EQ 'KTOPL'.
      IF sy-subrc EQ 0.
        SORT iselection BY position.
        READ TABLE iselection INDEX 1.
       CONCATENATE iselection-fieldname ' EQ ''' t001-ktopl ''''
                   INTO icond.
        APPEND icond.
      ENDIF.
    ENDIF.

    REFRESH ifieldname.
    APPEND idd03l-fieldname TO ifieldname.
    SELECT (ifieldname)
           FROM (idd03l-tabname)
           INTO TABLE isaknr
           WHERE (icond).
    SORT isaknr.
    DELETE ADJACENT DUPLICATES FROM isaknr.

    LOOP AT isaknr.
      CHECK NOT isaknr IS INITIAL.
      READ TABLE iresult WITH KEY saknr = isaknr
           BINARY SEARCH.
      MOVE sy-tabix TO wtabix.
      IF sy-subrc NE 0.
        CLEAR iresult.
        MOVE isaknr TO iresult-saknr.
        INSERT iresult INDEX wtabix.
      ENDIF.

      CASE idd03l-tabname.
        WHEN 'SKA1'. MOVE 'X' TO iresult-zerror-zska1.
        WHEN 'SKAT'. MOVE 'X' TO iresult-zerror-zskat.
        WHEN 'SKB1'. MOVE 'X' TO iresult-zerror-zskb1.
        WHEN 'BSEG'. MOVE 'X' TO iresult-zerror-zbseg.
        WHEN 'GLT0'. MOVE 'X' TO iresult-zerror-zglt0.
        WHEN OTHERS.
          MOVE 'X' TO iresult-zerror-zothers.
          CLEAR idetail.
          MOVE isaknr TO idetail-saknr.
          MOVE idd03l-tabname TO idetail-tabname.
          MOVE idd03l-fieldname TO idetail-fieldname.
          APPEND idetail.
      ENDCASE.

      MODIFY iresult INDEX wtabix.
    ENDLOOP.

  ENDLOOP.


  SORT idetail.
  LOOP AT iresult.
    CLEAR wok.
    IF iresult-zerror EQ  'XX    ' OR
       iresult-zerror EQ  'XXX   ' OR
       iresult-zerror EQ  'XXXXX ' OR
       iresult-zerror EQ  'XXXXXX'.
      MOVE 'X' TO wok.
    ENDIF.

    IF wok IS INITIAL.
      WRITE: / iresult-saknr COLOR COL_NEGATIVE.
    ELSE.
      WRITE: / iresult-saknr COLOR COL_POSITIVE.
    ENDIF.
    WRITE iresult-zerror COLOR COL_NORMAL.
    LOOP AT idetail WHERE saknr EQ iresult-saknr.
      CONCATENATE idetail-tabname '-' idetail-fieldname INTO wzone.
      wlength = strlen( wzone ).
      WRITE wzone+0(wlength) COLOR COL_KEY.
    ENDLOOP.

  ENDLOOP.





