REPORT YIDAGEN3.
INCLUDE YIDAOTAB.
INCLUDE YIDAMACR.
SELECT_OPTION_LIST.
*
* YIDAINF5 Include =====================================================
CONSTANTS: INCLUDE_NAME(8) VALUE 'YIDAPF02'.
*
* ----------------------------------------------------------------------
DATA: L(72) TYPE C,
*     begin of tab_coding occurs 0,
*       l like l,
*     end   of tab_coding.
     TAB_CODING LIKE L         OCCURS 0 WITH HEADER LINE.
* ----------------------------------------------------------------------
CONSTANTS:
PROGRAM_BEGIN1 LIKE L VALUE
'"Include YIDAPF02  > IDA: Generated FormRoutinePool . Date &&d <'.
CONSTANTS:
CALL_BEGI LIKE L VALUE '  if not listcall is initial.               ',
CALL_LIN1 LIKE L VALUE '    refresh &.                              ',
CALL_LIN2 LIKE L VALUE '    loop at &.                              ',
CALL_LIN3 LIKE L VALUE '      move-corresponding & to &.            ',
CALL_LIN4 LIKE L VALUE '      append &.                             ',
CALL_LIN5 LIKE L VALUE '    endloop.                                ',
CALL_ENDE LIKE L VALUE '  endif.                                    ',
SEL11LINE LIKE L VALUE '  select * from YIT_R1&&1 client specified  ',
SEL12LINE LIKE L VALUE '  into corresponding fields                 ',
SEL13LINE LIKE L VALUE '  of table tab_use where   ',
SEL14LINE LIKE L VALUE '  &&1                      ',
SEL21LINE LIKE L VALUE '  select * from YIT_O1&&1 client specified  ',
SEL22LINE LIKE L VALUE '  into corresponding fields                 ',
SEL23LINE LIKE L VALUE '  of table tab_dat_info where   ',
SEL24LINE LIKE L VALUE '  &&1                      ',
SELW_LINE LIKE L VALUE ' ( key_ext& IN & )   AND   ',
FORM_BEG1 LIKE L VALUE 'FORM &&1.                       ',
FORM_BEG2 LIKE L VALUE '  data loc_tfill like sy-tfill. ',
FORM_END1 LIKE L VALUE '  sort: tab_use, tab_dat_info.  ',
FORM_END2 LIKE L VALUE '  delete adjacent duplicates from tab_use.  ',
FORM_END3 LIKE L VALUE 'ENDFORM. "&&1.  '.


* Generate              ------------------------------------------------
DATA LOCTAB_DATYP LIKE YIT_DATYP OCCURS 100 WITH HEADER LINE.
DATA LOCTAB_WLINE LIKE L         OCCURS 100 WITH HEADER LINE.
DATA LOCTAB_CLINE LIKE L         OCCURS 100 WITH HEADER LINE.
DATA LOC_NUM TYPE N.
DATA:   LOC_TAB_EMPTY.
DATA:   LOC_INDEX LIKE SY-TABIX.
DATA:   LOC_TABIX LIKE SY-TABIX.
FIELD-SYMBOLS: <FS1>.
DATA: BEGIN OF R_NAME,
        BEGIN OF RANGE,
          DATYP LIKE YIT_DATYP-DATYP,
          PART2(4) TYPE C VALUE '_EXT',
          NUMBER(1) TYPE N,
        END OF RANGE,
        BEGIN OF LOW,
          PART1(4) TYPE C VALUE '-LOW',
        END OF LOW,
      END   OF R_NAME.
DATA: BEGIN OF R2_NAME,
        PART1(7)  TYPE C VALUE 'CALLRNG',
        NUMBER(1) TYPE N,
      END   OF R2_NAME.
*
INITIALIZATION.
* tab_coding-l = program_begin1.
* replace '&&d' with sy-datum into tab_coding-l.
  TAB_CODING   = PROGRAM_BEGIN1.
  REPLACE '&&d' WITH SY-DATUM INTO TAB_CODING.
  APPEND TAB_CODING.
  SELECT * FROM YIT_DATYP INTO TABLE LOCTAB_DATYP.
  LOOP AT LOCTAB_DATYP.
*   tab_coding-l = form_beg1.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = FORM_BEG1.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   tab_coding-l = form_beg2.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = FORM_BEG2.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   build loctab_cline
    CLEAR LOC_NUM.
    LOC_TAB_EMPTY = 'X'.
    REFRESH LOCTAB_CLINE.
    R_NAME-RANGE-DATYP =  LOCTAB_DATYP-DATYP.
    LOCTAB_CLINE = CALL_BEGI.
    APPEND LOCTAB_CLINE.
    WHILE LOC_NUM < '9'.
      ADD 1 TO LOC_NUM.
      R_NAME-RANGE-NUMBER =  LOC_NUM.
      ASSIGN (R_NAME) TO <FS1>.
      IF NOT SY-SUBRC IS INITIAL.
        CHECK LOC_NUM <> '1'.              "Client?
        EXIT.
      ENDIF.
      R2_NAME-NUMBER =  LOC_NUM.
      LOCTAB_CLINE = CALL_LIN1.
      REPLACE '&' WITH R_NAME-RANGE INTO LOCTAB_CLINE.
      APPEND LOCTAB_CLINE.
      LOCTAB_CLINE = CALL_LIN2.
      REPLACE '&' WITH R2_NAME INTO LOCTAB_CLINE.
      APPEND LOCTAB_CLINE.
      LOCTAB_CLINE = CALL_LIN3.
      REPLACE '&' WITH R2_NAME INTO LOCTAB_CLINE.
      REPLACE '&' WITH R_NAME-RANGE INTO LOCTAB_CLINE.
      APPEND LOCTAB_CLINE.
      LOCTAB_CLINE = CALL_LIN4.
      REPLACE '&' WITH R_NAME-RANGE INTO LOCTAB_CLINE.
      APPEND LOCTAB_CLINE.
      LOCTAB_CLINE = CALL_LIN5.
      APPEND LOCTAB_CLINE.
      CLEAR LOC_TAB_EMPTY.
    ENDWHILE.
    LOCTAB_CLINE = CALL_ENDE.
    APPEND LOCTAB_CLINE.
*   build loctab_wline
    CLEAR LOC_NUM.
    REFRESH LOCTAB_WLINE.
    R_NAME-RANGE-DATYP =  LOCTAB_DATYP-DATYP.
    WHILE LOC_NUM < '9'.
      LOCTAB_WLINE = SELW_LINE.
      ADD 1 TO LOC_NUM.
      R_NAME-RANGE-NUMBER =  LOC_NUM.
      ASSIGN (R_NAME) TO <FS1>.
      IF NOT SY-SUBRC IS INITIAL.
        CHECK LOC_NUM <> '1'.              "Client?
        EXIT.
      ENDIF.
      REPLACE '&' WITH LOC_NUM      INTO LOCTAB_WLINE.
      REPLACE '&' WITH R_NAME-RANGE INTO LOCTAB_WLINE.
      APPEND LOCTAB_WLINE.
    ENDWHILE.
    DESCRIBE TABLE LOCTAB_WLINE LINES LOC_INDEX.
    IF LOC_INDEX > 0.
      READ TABLE LOCTAB_WLINE INDEX LOC_INDEX.
      REPLACE '  AND ' WITH '.' INTO LOCTAB_WLINE.
      MODIFY LOCTAB_WLINE INDEX LOC_INDEX.
    ENDIF.
*
*   loop at loctab_cline into tab_coding.
    LOOP AT LOCTAB_CLINE INTO TAB_CODING.
      APPEND TAB_CODING.
    ENDLOOP.
*
*   tab_coding-l = sel11line.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = SEL11LINE.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   tab_coding-l = sel12line.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = SEL12LINE.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   tab_coding-l = sel13line.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = SEL13LINE.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
    LOOP AT LOCTAB_WLINE.
*     tab_coding-l = sel14line.
*     replace '&&1' with loctab_wline into tab_coding-l.
      TAB_CODING = SEL14LINE.
      REPLACE '&&1' WITH LOCTAB_WLINE INTO TAB_CODING.
      APPEND TAB_CODING.
    ENDLOOP.
*
*   tab_coding-l = sel21line.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = SEL21LINE.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   tab_coding-l = sel22line.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = SEL22LINE.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   tab_coding-l = sel23line.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = SEL23LINE.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
    LOOP AT LOCTAB_WLINE.
*     tab_coding-l = sel24line.
*     replace '&&1' with loctab_wline into tab_coding-l.
      TAB_CODING = SEL24LINE.
      REPLACE '&&1' WITH LOCTAB_WLINE INTO TAB_CODING.
      APPEND TAB_CODING.
    ENDLOOP.
*
*
*   tab_coding-l = form_end1.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = FORM_END1.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   tab_coding-l = form_end2.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = FORM_END2.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
*   tab_coding-l = form_end3.
*   replace '&&1' with loctab_datyp-datyp into tab_coding-l.
    TAB_CODING = FORM_END3.
    REPLACE '&&1' WITH LOCTAB_DATYP-DATYP INTO TAB_CODING.
    APPEND TAB_CODING.
  ENDLOOP. "at loc_tab_datyp.
*
  DELETE   REPORT INCLUDE_NAME.
  INSERT   REPORT INCLUDE_NAME FROM TAB_CODING.
  GENERATE REPORT INCLUDE_NAME.
  PERFORM TADIR_UPDATE.
  GENERATE REPORT 'YIDAINF5'.
  LEAVE PROGRAM.
FORM TADIR_UPDATE.
  TABLES:  D010SINF.
  CONSTANTS: BEGIN OF CONST_TADIR,
               PGMID       LIKE TADIR-PGMID       VALUE 'R3TR',
               OBJECT      LIKE TADIR-OBJECT      VALUE 'PROG',
               GENFLAG     LIKE TADIR-GENFLAG     VALUE 'X',
             END   OF CONST_TADIR.
  SELECT SINGLE * FROM TADIR  WHERE  PGMID  = CONST_TADIR-PGMID
                              AND  OBJECT   = CONST_TADIR-OBJECT
                              AND  OBJ_NAME = SY-REPID.
  CHECK SY-SUBRC IS INITIAL.
  TADIR-GENFLAG  = CONST_TADIR-GENFLAG.
  TADIR-OBJ_NAME = INCLUDE_NAME.
  UPDATE TADIR.
  IF NOT SY-SUBRC IS INITIAL.
    INSERT TADIR.
  ENDIF.
  SELECT SINGLE * FROM D010SINF WHERE  PROG  = INCLUDE_NAME.
  IF NOT SY-SUBRC IS INITIAL.
    CLEAR D010SINF.
    D010SINF-PROG = INCLUDE_NAME.
    D010SINF-SUBC = 'I'.
    INSERT D010SINF.
  ELSE.
    D010SINF-SUBC = 'I'.
    UPDATE D010SINF.
  ENDIF.
ENDFORM.
