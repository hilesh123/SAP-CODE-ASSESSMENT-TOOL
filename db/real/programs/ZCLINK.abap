REPORT zcexclude LINE-SIZE 128.


INCLUDE <icon>.
TABLES: dd02l,
        dd02t,
        dd03l.

SELECTION-SCREEN: BEGIN OF BLOCK btab WITH FRAME TITLE text-c0t.

SELECT-OPTIONS:   tabname  FOR dd02l-tabname,
                  as4local FOR dd02l-as4local DEFAULT 'A',
                  tabclass FOR dd02l-tabclass,
                  clidep   FOR dd02l-clidep DEFAULT 'X',
                  contflag FOR dd02l-contflag.

SELECTION-SCREEN: END OF BLOCK btab,
                  SKIP,
                  BEGIN OF BLOCK bfield1 WITH FRAME TITLE text-c0f.

SELECT-OPTIONS:   fieldna1 FOR dd03l-fieldname,
                  keyflag1 FOR dd03l-keyflag,
                  checkta1 FOR dd03l-checktable,
                  datatyp1 FOR dd03l-datatype,
                  domname1 FOR dd03l-domname.

SELECTION-SCREEN: END OF BLOCK bfield1,
                  SKIP,
                  BEGIN OF BLOCK bfield2 WITH FRAME TITLE text-c0g.

SELECT-OPTIONS:   fieldna2 FOR dd03l-fieldname,
                  keyflag2 FOR dd03l-keyflag,
                  checkta2 FOR dd03l-checktable,
                  datatyp2 FOR dd03l-datatype,
                  domname2 FOR dd03l-domname.

SELECTION-SCREEN: END OF BLOCK bfield2.

DATA: BEGIN OF ifield1 OCCURS 0,
        tabname   LIKE dd02l-tabname,
        fieldname LIKE dd03l-fieldname,
        keyflag   LIKE dd03l-keyflag,
        position  LIKE dd03l-position,
      END OF ifield1.

DATA: BEGIN OF ifield2 OCCURS 0,
        tabname   LIKE dd02l-tabname,
        fieldname LIKE dd03l-fieldname,
        keyflag   LIKE dd03l-keyflag,
        position  LIKE dd03l-position,
      END OF ifield2.

DATA: itabname LIKE dd02l-tabname OCCURS 0 WITH HEADER LINE.


INITIALIZATION.
  CLEAR tabclass.
  MOVE 'I' TO tabclass-sign.
  MOVE 'EQ' TO tabclass-option.
  MOVE 'TRANSP' TO tabclass-low.
  APPEND tabclass.
  CLEAR tabclass.
  MOVE 'I' TO tabclass-sign.
  MOVE 'EQ' TO tabclass-option.
  MOVE 'POOL' TO tabclass-low.
  APPEND tabclass.
  CLEAR tabclass.
  MOVE 'I' TO tabclass-sign.
  MOVE 'EQ' TO tabclass-option.
  MOVE 'CLUSTER' TO tabclass-low.
  APPEND tabclass.


START-OF-SELECTION.

  SELECT tabname fieldname keyflag position
         FROM dd03l
         INTO TABLE ifield1
         WHERE fieldname  IN fieldna1
           AND keyflag    IN keyflag1
           AND checktable IN checkta1
           AND datatype   IN datatyp1
           AND domname    IN domname1
           AND tabname    IN ( select tabname FROM dd02l
                                      WHERE tabname  IN tabname
                                        AND as4local IN as4local
                                        AND tabclass IN tabclass
                                        AND clidep   IN clidep
                                        AND contflag IN contflag ).
  WRITE: / sy-dbcnt COLOR COL_TOTAL.

  SELECT tabname fieldname keyflag position
         FROM dd03l
         INTO TABLE ifield2
         WHERE fieldname  IN fieldna2
           AND keyflag    IN keyflag2
           AND checktable IN checkta2
           AND datatype   IN datatyp2
           AND domname    IN domname2
           AND tabname    IN ( select tabname FROM dd02l
                                      WHERE tabname  IN tabname
                                        AND as4local IN as4local
                                        AND tabclass IN tabclass
                                        AND clidep   IN clidep
                                        AND contflag IN contflag ).
  WRITE: / sy-dbcnt COLOR COL_TOTAL.


  SORT ifield1.
  SORT ifield2.

  APPEND LINES OF ifield1 TO itabname.
  APPEND LINES OF ifield2 TO itabname.
  SORT itabname.
  DELETE ADJACENT DUPLICATES FROM itabname.

  LOOP AT itabname.

    READ TABLE ifield1 WITH KEY tabname = itabname
         BINARY SEARCH TRANSPORTING NO FIELDS.
    CHECK sy-subrc EQ 0.
    READ TABLE ifield2 WITH KEY tabname = itabname
         BINARY SEARCH TRANSPORTING NO FIELDS.
    CHECK sy-subrc EQ 0.

    WRITE : / itabname COLOR COL_KEY.
    LOOP AT ifield1 WHERE tabname = itabname.
      WRITE: ifield1-position COLOR COL_NORMAL,
             ifield1-keyflag COLOR COL_POSITIVE,
             ifield1-fieldname COLOR COL_GROUP.
    ENDLOOP.
    WRITE sy-vline.
    LOOP AT ifield2 WHERE tabname = itabname.
      WRITE: ifield2-position COLOR COL_NORMAL,
             ifield2-keyflag COLOR COL_POSITIVE,
             ifield2-fieldname COLOR COL_HEADING.
    ENDLOOP.


  ENDLOOP.


