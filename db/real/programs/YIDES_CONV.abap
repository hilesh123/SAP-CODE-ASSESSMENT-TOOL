REPORT YIDES_CONV MESSAGE-ID YI.
*-----------------------------------------------------------------------
INCLUDE CNT4DEFS.
DATA    NULL    TYPE I.
DATA    KEYCNT(2).
DATA    CNTNOD LIKE YIT_TREE_C-CNTNOD.
DATA    CNTREL LIKE YIT_TREE_C-CNTREL.
DATA    CNTUPP LIKE YIT_TREE_C-CNTUPP.
DATA    CMPNOD LIKE YIT_TREE_C-CMPNOD.
DATA    CMPREL LIKE YIT_TREE_C-CMPREL.
DATA    CMPUPP LIKE YIT_TREE_C-CMPUPP.
TABLES: YIT_TREE_C, *YIT_TREE_C.
TABLES: YIT_TREE_P, *YIT_TREE_P.
TABLES: YIT_TREE_E, *YIT_TREE_E.
TABLES: YIT_TREE_T, *YIT_TREE_T.
TABLES: YIT_SAP, YIT_IBU.
TABLES: YIT_SAPT, YIT_IBUT.
TABLES: YIT_PROC, YIT_EXAM, YIT_TRAI.
TABLES: YIS_NODE_KEY_PROC, *YIS_NODE_KEY_PROC.
TABLES: YIS_NODE_KEY_TRAI, *YIS_NODE_KEY_TRAI.
TABLES: YIS_NODE_KEY_EXAM, *YIS_NODE_KEY_EXAM.
DATA TREEV_RELAT LIKE TREEV_RELAT_FIRST_CHILD.
*-----------------------------------------------------------------------
INCLUDE LYIDES_INFOBASE_CONST.
INCLUDE LYIDES_INFOBASE_COMMONCONST.
*-----------------------------------------------------------------------
DATA TAB_SAPT       LIKE YIT_SAPT       OCCURS 0 WITH HEADER LINE.
DATA TAB_SAP        LIKE YIT_SAP        OCCURS 0 WITH HEADER LINE.
DATA TAB_IBU        LIKE YIT_IBU        OCCURS 0 WITH HEADER LINE.
DATA TAB_IBUT       LIKE YIT_IBUT       OCCURS 0 WITH HEADER LINE.
DATA TAB_TREE_C     LIKE YIT_TREE_C     OCCURS 0 WITH HEADER LINE.
DATA TAB_TREE_P     LIKE YIT_TREE_P     OCCURS 0 WITH HEADER LINE.
DATA TAB_TREE_T     LIKE YIT_TREE_T     OCCURS 0 WITH HEADER LINE.
DATA TAB_TREE_E     LIKE YIT_TREE_E     OCCURS 0 WITH HEADER LINE.
*-----------------------------------------------------------------------
*initialization.
RANGES: R_LANGU FOR SY-LANGU.
R_LANGU-SIGN   = 'I'.
R_LANGU-OPTION = 'EQ'.
*
SELECT LANGU FROM YIT_PROC INTO R_LANGU-LOW WHERE LANGU <> SPACE.
  APPEND R_LANGU.
ENDSELECT.
SELECT LANGU FROM YIT_TRAI INTO R_LANGU-LOW WHERE LANGU <> SPACE.
  APPEND R_LANGU.
ENDSELECT.
SELECT LANGU FROM YIT_EXAM INTO R_LANGU-LOW WHERE LANGU <> SPACE.
  APPEND R_LANGU.
ENDSELECT.
*
SORT R_LANGU.
DELETE ADJACENT DUPLICATES FROM R_LANGU.
*-----------------------------------------------------------------------
*end-of-selection.
*
* Components ***********************************************************
*
PERFORM BUILD_HIERA_COMP.
*
* Processes / Sorted by ident ******************************************
*
LOOP AT R_LANGU.
  PERFORM BUILD_HIERA USING CONST_HIERA_BY_IDENT R_LANGU-LOW.
ENDLOOP.
*
* end ******************************************************************
*

*-----------------------------------------------------------------------
*      COMP
*-----------------------------------------------------------------------
DEFINE COMP.                           "comp/relcomp/rel/level
*
  CLEAR YIT_TREE_C.
* level 1 and deeper: rel_count
  IF &4 > 0.
*   1.child sets upp_count
    IF &3 = TREEV_RELAT_FIRST_CHILD.
      LOOP AT TAB_TREE_C INTO *YIT_TREE_C
        WHERE CMPNOD = &2.
        CMPUPP = *YIT_TREE_C-CMPNOD.
        CNTUPP = *YIT_TREE_C-CNTNOD.
        EXIT.
      ENDLOOP.
      IF SY-SUBRC <> 0. MESSAGE A900 WITH 'A01' 'cmnod' &2. ENDIF.
*   2.child and higher set only rel_count
    ELSE.
      DESCRIBE TABLE TAB_TREE_C LINES SY-TABIX.
      READ TABLE TAB_TREE_C INDEX SY-TABIX INTO *YIT_TREE_C.
      IF SY-SUBRC <> 0. MESSAGE A900 WITH 'A02' 'index' SY-TABIX. ENDIF.
    ENDIF.
*   fill key_count's
    PERFORM SET_CNT CHANGING CNTNOD.
    YIT_TREE_C-CNTREL  = *YIT_TREE_C-CNTNOD.
    YIT_TREE_C-CNTNOD  = CNTNOD.
    YIT_TREE_C-CNTUPP  = CNTUPP.
  ENDIF.
*
  YIT_TREE_C-CMPNOD     = &1.
  YIT_TREE_C-CMPREL     = &2.
  YIT_TREE_C-CMPUPP     = CMPUPP.
  YIT_TREE_C-RELATSHIP  = &3.
  YIT_TREE_C-HLEVEL     = &4.
  YIT_TREE_C-COUNTER    = LOC_COUNTER.
  APPEND YIT_TREE_C TO TAB_TREE_C.
  ADD 1 TO LOC_COUNTER.
*
END-OF-DEFINITION.
*----------------------------------------------------------------------*
*     BUILD_HIERA_COMP
*----------------------------------------------------------------------*
FORM BUILD_HIERA_COMP.
  DATA: LOC_COUNTER LIKE YIT_TREE_C-COUNTER.
*
  SELECT * FROM YIT_SAP INTO TABLE TAB_SAP.
  SELECT * FROM YIT_IBU  INTO TABLE TAB_IBU.
*  break-point.
  CLEAR LOC_COUNTER.
* root/comps
  " comp const_roots '      '     null                      null.
  " comp const_core  const_roots  treev_relat_first_child   1.
  " comp const_is    const_core   treev_relat_next_sibling  1.
  COMP CONST_CORE  '      '     NULL                      NULL.
  COMP CONST_IS    CONST_CORE   TREEV_RELAT_NEXT_SIBLING  NULL.
  "?  comp const_new   const_is     treev_relat_next_sibling  null.
* 3rd level core
  COMP 'CA'       CONST_CORE    TREEV_RELAT_FIRST_CHILD   1.
  COMP 'AC'       'CA'          TREEV_RELAT_NEXT_SIBLING  1.
  COMP 'HR'       'AC'          TREEV_RELAT_NEXT_SIBLING  1.
  COMP 'LO'       'HR'          TREEV_RELAT_NEXT_SIBLING  1.
  COMP 'X-EURO'   'LO'          TREEV_RELAT_NEXT_SIBLING  1.
  COMP 'X-WEB'    'X-EURO'      TREEV_RELAT_NEXT_SIBLING  1.

* 3rd level IS

  COMP 'A&D'      CONST_IS     TREEV_RELAT_FIRST_CHILD   2.
  COMP 'AUTO'     'A&D'        TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'BANK'     'AUTO'       TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'CHEM'     'BANK'       TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'CP'       'CHEM'       TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'E&C'      'CP'         TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'HIGH'     'E&C'        TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'PHAR'     'HIGH'       TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'RETA'     'PHAR'       TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'SERV'     'RETA'       TREEV_RELAT_NEXT_SIBLING  2.
  COMP 'REAL'     'SERV'       TREEV_RELAT_NEXT_SIBLING  2.

* 4th level AC
  COMP 'FI '      'AC'          TREEV_RELAT_FIRST_CHILD   3.
  COMP 'TR '      'FI'          TREEV_RELAT_NEXT_SIBLING  3.
  COMP 'CO '      'TR'          TREEV_RELAT_NEXT_SIBLING  3.
  COMP 'IM '      'CO'          TREEV_RELAT_NEXT_SIBLING  3.
  COMP 'PS '      'IM'          TREEV_RELAT_NEXT_SIBLING  3.
  COMP 'EC '      'PS'          TREEV_RELAT_NEXT_SIBLING  3.
* 4th level LO
  COMP 'SD '      'LO'          TREEV_RELAT_FIRST_CHILD    3.
  COMP 'MM '      'SD'          TREEV_RELAT_NEXT_SIBLING   3.
  COMP 'LE '      'MM'          TREEV_RELAT_NEXT_SIBLING   3.
  COMP 'QM '      'LE'          TREEV_RELAT_NEXT_SIBLING   3.
  COMP 'PM '      'QM'          TREEV_RELAT_NEXT_SIBLING   3.
  COMP 'SM '      'PM'          TREEV_RELAT_NEXT_SIBLING   3.
  COMP 'PP '      'SM'          TREEV_RELAT_NEXT_SIBLING   3.
  COMP 'PS '      'PP'          TREEV_RELAT_NEXT_SIBLING   3.
*
  DELETE FROM YIT_TREE_C WHERE CMPNOD <> SPACE.
  INSERT YIT_TREE_C      FROM TABLE TAB_TREE_C.
ENDFORM.                               "build_hiera_comp
*----------------------------------------------------------------------*
*     BUILD_HIERA_LINE_IBU
*----------------------------------------------------------------------*
DEFINE BUILD_HIERA_LINE_IBU.
  IF TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
     *YIS_NODE_KEY_&2-ID  = YIS_NODE_KEY_&2-ID.
    YIT_TREE_&1-NODE_KEY    = YIS_NODE_KEY_&2.
    YIT_TREE_&1-RELATKEY    = TAB_IBU-BCOMP.
    YIT_TREE_&1-RELATSHIP   = TREEV_RELAT.
    TREEV_RELAT = TREEV_RELAT_NEXT_SIBLING.
  ELSE.
    YIT_TREE_&1-NODE_KEY    = YIS_NODE_KEY_&2.
    YIT_TREE_&1-RELATKEY    = *YIS_NODE_KEY_&2.
    YIT_TREE_&1-RELATSHIP   = TREEV_RELAT.
     *YIS_NODE_KEY_&2-ID  = YIS_NODE_KEY_&2-ID.
  ENDIF.
  YIT_TREE_&1-COUNTER = LOC_COUNTER.
END-OF-DEFINITION.
*----------------------------------------------------------------------*
*     BUILD_HIERA_LINE_SAP
*----------------------------------------------------------------------*
DEFINE BUILD_HIERA_LINE_SAP.
  IF TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
     *YIS_NODE_KEY_&2-ID  = YIS_NODE_KEY_&2-ID.
    YIT_TREE_&1-NODE_KEY    = YIS_NODE_KEY_&2.
    YIT_TREE_&1-RELATKEY    = TAB_SAP-SCOMP.
    YIT_TREE_&1-RELATSHIP   = TREEV_RELAT.
    TREEV_RELAT = TREEV_RELAT_NEXT_SIBLING.
  ELSE.
    YIT_TREE_&1-NODE_KEY    = YIS_NODE_KEY_&2.
    YIT_TREE_&1-RELATKEY    = *YIS_NODE_KEY_&2.
    YIT_TREE_&1-RELATSHIP   = TREEV_RELAT.
     *YIS_NODE_KEY_&2-ID  = YIS_NODE_KEY_&2-ID.
  ENDIF.
  YIT_TREE_&1-COUNTER = LOC_COUNTER.
END-OF-DEFINITION.
*----------------------------------------------------------------------*
*     BUILD_HIERA
*----------------------------------------------------------------------*
FORM BUILD_HIERA USING P_HIERATYPE LIKE CONST_HIERA_BY_IDENT
                       P_LANGU     LIKE SY-LANGU.
  DATA: LOC_COUNTER LIKE YIT_TREE_P-COUNTER.
  DATA: LOC_ERROR.
*
* proc
  SORT TAB_SAP.
  YIT_TREE_P-HIERARCHY = P_HIERATYPE.
  YIT_TREE_P-LANGU     = P_LANGU.
  LOOP AT TAB_SAP.
    CHECK NOT TAB_SAP-SCOMP IS INITIAL.
    CLEAR: YIS_NODE_KEY_PROC.
    CLEAR: *YIS_NODE_KEY_PROC.
    YIT_TREE_P-COMPONENT = TAB_SAP-SCOMP.
    TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
    IF P_HIERATYPE = CONST_HIERA_BY_IDENT.
      SELECT IDENT FROM YIT_PROC INTO YIS_NODE_KEY_PROC-ID
                                 WHERE LANGU = P_LANGU
                                 AND (    CORE1 = TAB_SAP-SCOMP
                                      OR  CORE2 = TAB_SAP-SCOMP
                                      OR  CORE3 = TAB_SAP-SCOMP )
                             ORDER BY IDENT.
        BUILD_HIERA_LINE_SAP P PROC.
        APPEND YIT_TREE_P TO TAB_TREE_P.
        ADD 1 TO LOC_COUNTER.
      ENDSELECT.
    ELSE.
      LOC_ERROR = CONST_ON.
      EXIT.                            "<===============(EXIT)
    ENDIF.
  ENDLOOP.
  IF LOC_ERROR IS INITIAL.             "<===============(EXIT)
    SORT TAB_IBU.
    LOOP AT TAB_IBU.
      CHECK NOT TAB_IBU-BCOMP IS INITIAL.
      YIT_TREE_P-COMPONENT = TAB_IBU-BCOMP.
      TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
      IF P_HIERATYPE = CONST_HIERA_BY_IDENT.
        SELECT IDENT FROM YIT_PROC  INTO YIS_NODE_KEY_PROC-ID
                                   WHERE LANGU = P_LANGU
                                   AND ICOMP = TAB_IBU-BCOMP
                               ORDER BY IDENT.
          BUILD_HIERA_LINE_IBU P PROC.
          APPEND YIT_TREE_P TO TAB_TREE_P.
          ADD 1 TO LOC_COUNTER.
        ENDSELECT.
      ENDIF.
    ENDLOOP.
    DELETE FROM YIT_TREE_P WHERE LANGU = P_LANGU
                           AND   HIERARCHY = P_HIERATYPE.
    INSERT YIT_TREE_P FROM TABLE TAB_TREE_P.
    REFRESH TAB_TREE_P.
  ENDIF.
*
* trai
  CLEAR LOC_ERROR.
  SORT TAB_SAP.
  YIT_TREE_T-HIERARCHY = P_HIERATYPE.
  YIT_TREE_T-LANGU     = P_LANGU.
  LOOP AT TAB_SAP.
    CHECK NOT TAB_SAP-SCOMP IS INITIAL.
    CLEAR: YIS_NODE_KEY_TRAI.
    CLEAR: *YIS_NODE_KEY_TRAI.
    YIT_TREE_T-COMPONENT = TAB_SAP-SCOMP.
    TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
    IF P_HIERATYPE = CONST_HIERA_BY_IDENT.
      SELECT IDENT FROM YIT_TRAI INTO YIS_NODE_KEY_TRAI-ID
                                 WHERE LANGU = P_LANGU
                                 AND (    CORE1 = TAB_SAP-SCOMP )
                             ORDER BY IDENT.
        BUILD_HIERA_LINE_SAP T TRAI.
        APPEND YIT_TREE_T TO TAB_TREE_T.
        ADD 1 TO LOC_COUNTER.
      ENDSELECT.
    ELSE.
      LOC_ERROR = CONST_ON.
      EXIT.                            "<===============(EXIT)
    ENDIF.
  ENDLOOP.
  IF LOC_ERROR IS INITIAL.             "<===============(EXIT)
    SORT TAB_IBU.
    LOOP AT TAB_IBU.
      CHECK NOT TAB_IBU-BCOMP IS INITIAL.
      YIT_TREE_T-COMPONENT = TAB_IBU-BCOMP.
      TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
      IF P_HIERATYPE = CONST_HIERA_BY_IDENT.
        SELECT IDENT FROM YIT_TRAI  INTO YIS_NODE_KEY_TRAI-ID
                                   WHERE LANGU = P_LANGU
                                   AND ICOMP = TAB_IBU-BCOMP
                               ORDER BY IDENT.
          BUILD_HIERA_LINE_IBU T TRAI.
          APPEND YIT_TREE_T TO TAB_TREE_T.
          ADD 1 TO LOC_COUNTER.
        ENDSELECT.
      ENDIF.
    ENDLOOP.
    DELETE FROM YIT_TREE_T WHERE LANGU = P_LANGU
                           AND   HIERARCHY = P_HIERATYPE.
    INSERT YIT_TREE_T FROM TABLE TAB_TREE_T.
    REFRESH TAB_TREE_T.
  ENDIF.
*
* exam
  CLEAR LOC_ERROR.
  SORT TAB_SAP.
  YIT_TREE_E-HIERARCHY = P_HIERATYPE.
  YIT_TREE_E-LANGU     = P_LANGU.
  LOOP AT TAB_SAP.
    CHECK NOT TAB_SAP-SCOMP IS INITIAL.
    CLEAR: YIS_NODE_KEY_EXAM.
    CLEAR: *YIS_NODE_KEY_EXAM.
    YIT_TREE_E-COMPONENT = TAB_SAP-SCOMP.
    TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
    IF P_HIERATYPE = CONST_HIERA_BY_IDENT.
      SELECT IDENT FROM YIT_EXAM INTO YIS_NODE_KEY_EXAM-ID
                                 WHERE LANGU = P_LANGU
                                 AND (    CORE1 = TAB_SAP-SCOMP )
                             ORDER BY IDENT.
        BUILD_HIERA_LINE_SAP E EXAM.
        APPEND YIT_TREE_E TO TAB_TREE_E.
        ADD 1 TO LOC_COUNTER.
      ENDSELECT.
    ELSE.
      LOC_ERROR = CONST_ON.
      EXIT.                            "<===============(EXIT)
    ENDIF.
  ENDLOOP.
  IF LOC_ERROR IS INITIAL.             "<===============(EXIT)
    SORT TAB_IBU.
    LOOP AT TAB_IBU.
      CHECK NOT TAB_IBU-BCOMP IS INITIAL.
      YIT_TREE_E-COMPONENT = TAB_IBU-BCOMP.
      TREEV_RELAT = TREEV_RELAT_FIRST_CHILD.
      IF P_HIERATYPE = CONST_HIERA_BY_IDENT.
        SELECT IDENT FROM YIT_EXAM  INTO YIS_NODE_KEY_EXAM-ID
                                   WHERE LANGU = P_LANGU
                                   AND ICOMP = TAB_IBU-BCOMP
                               ORDER BY IDENT.
          BUILD_HIERA_LINE_IBU E EXAM.
          APPEND YIT_TREE_E TO TAB_TREE_E.
          ADD 1 TO LOC_COUNTER.
        ENDSELECT.
      ENDIF.
    ENDLOOP.
    DELETE FROM YIT_TREE_E WHERE LANGU = P_LANGU
                           AND   HIERARCHY = P_HIERATYPE.
    INSERT YIT_TREE_E FROM TABLE TAB_TREE_E.
    REFRESH TAB_TREE_E.
  ENDIF.

ENDFORM.                               "build_hiera
*----------------------------------------------------------------------*
*     SET_CNT
*----------------------------------------------------------------------*
CONSTANTS: CONST_DIGITS(36) VALUE
'0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ'.
*---------------------------------------------------------------------*
*       FORM SET_CNT                                                  *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  P_CNT                                                         *
*---------------------------------------------------------------------*
FORM SET_CNT CHANGING P_CNT.
  DATA: LOC_LEN LIKE SY-FLENG.
  DATA: LOC_POS LIKE SY-FDPOS.
  DATA: BEGIN OF LOC_F,
          TEN,
          ONE,
        END OF LOC_F.
  DESCRIBE FIELD CONST_DIGITS LENGTH LOC_LEN IN CHARACTER MODE.
  LOC_LEN = LOC_LEN - 1.
  LOC_F   = P_CNT.
  SEARCH CONST_DIGITS FOR LOC_F-ONE.
  IF SY-SUBRC IS INITIAL AND SY-FDPOS < LOC_LEN.
    LOC_POS = SY-FDPOS + 1.
    LOC_F-ONE = CONST_DIGITS+LOC_POS(1).
  ELSEIF  SY-SUBRC IS INITIAL AND SY-FDPOS = LOC_LEN.
    LOC_F-ONE = CONST_DIGITS+0(1).
    SEARCH CONST_DIGITS FOR LOC_F-TEN.
    IF SY-SUBRC IS INITIAL AND SY-FDPOS < LOC_LEN.
      LOC_POS = SY-FDPOS + 1.
      LOC_F-TEN = CONST_DIGITS+LOC_POS(1).
    ELSE.
      MESSAGE A900 WITH 'too much nodes'.
    ENDIF.
  ELSE.
    LOC_F-ONE = CONST_DIGITS+0(1).
    LOC_F-TEN = CONST_DIGITS+0(1).
  ENDIF.
  P_CNT = LOC_F.
ENDFORM.
