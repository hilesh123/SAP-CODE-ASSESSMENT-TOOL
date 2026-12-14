REPORT YIDES_INFOBASE_GENERATE2.
*
* must be included becauseof assign-statement: .._infobase_original_tab
INCLUDE LYIDES_INFOBASE_ORIGINAL_TAB.
*
TABLES: YIT_DATYP.
*
*
FIELD-SYMBOLS: <FS>.
*
DATA: ACT_SELSCR_DYNNR(4) TYPE N VALUE '7100'.
DATA: BEG_SELSCR_DYNNR(4) TYPE N VALUE '7100'.
DATA: END_SELSCR_DYNNR(4) TYPE N VALUE '7999'.
DATA: NUM(1) TYPE N.
*
* POOL : coding ========================================================
CONSTANTS:
BEGIN OF CODING_SEL,
01(60) VALUE '* SelectionScreen DataType &&& -------------------------',
02(60) VALUE 'constants: const_selscr_&&& like sy-dynnr value &&&&.   ',
03(60) VALUE 'constants: begin of n_&&&_key,                          ',
K1(60) VALUE '             1(20)  value %YIS_KEY&&&-KEY_EXT1%,        ',
K2(60) VALUE '             2(20)  value %YIS_KEY&&&-KEY_EXT2%,        ',
K3(60) VALUE '             3(20)  value %YIS_KEY&&&-KEY_EXT3%,        ',
K4(60) VALUE '             4(20)  value %YIS_KEY&&&-KEY_EXT4%,        ',
04(60) VALUE '           end   of n_&&&_key.                          ',
S1(60) VALUE 'selection-screen begin of screen &&&&         as window ',
S2(60) VALUE '                                          title tit_&&&.',
R1(60) VALUE 'select-options: rg_&&&_1 for (n_&&&_key-1) no-extension.',
R2(60) VALUE 'select-options: rg_&&&_2 for (n_&&&_key-2) no-extension.',
R3(60) VALUE 'select-options: rg_&&&_3 for (n_&&&_key-3) no-extension.',
R4(60) VALUE 'select-options: rg_&&&_4 for (n_&&&_key-4) no-extension.',
S3(60) VALUE 'selection-screen end   of screen &&&&.                  ',
END   OF CODING_SEL.
* POOL : coding ========================================================
CONSTANTS:
BEGIN OF CODING_READ1,
00(60) VALUE '* References analog Selection Screen -------------------',
01(60) VALUE 'data: begin of tab_references occurs 0,                 ',
02(60) VALUE '        ident like yit_r1acc-ident.                     ',
03(60) VALUE '        include structure yis_orgky1.                   ',
04(60) VALUE '        include structure yis_orgky2.                   ',
05(60) VALUE 'data  end of tab_references.                            ',
END   OF CODING_READ1,
BEGIN OF CODING_READ2,
00(60) VALUE '* Read References Type &&& -----------------------------',
01(60) VALUE 'form select_ref_&&&.                                    ',
02(60) VALUE '  select * from yit_r1&&&                               ',
03(60) VALUE '    into corresponding fields of table tab_references   ',
04(60) VALUE '      where utype = entry-type_of_use                   ',
R1(60) VALUE '      and  key_ext1 in rg_&&&_1                         ',
R2(60) VALUE '      and  key_ext2 in rg_&&&_2                         ',
R3(60) VALUE '      and  key_ext3 in rg_&&&_3                         ',
R4(60) VALUE '      and  key_ext4 in rg_&&&_4                         ',
05(60) VALUE '  . "end of select                                      ',
06(60) VALUE 'endform. "select_ref_&&&.                               ',
END   OF CODING_READ2.
*
*
* GENERATE SELSCR ======================================================
DATA: BEGIN OF TAB_CODE OCCURS 0,
        LINE LIKE CODING_SEL-01,
      END   OF TAB_CODE.
*
REFRESH TAB_CODE.
ACT_SELSCR_DYNNR = BEG_SELSCR_DYNNR.
SELECT * FROM YIT_DATYP.
* 01,..3
  PERFORM APP_LINE USING CODING_SEL-01.
  PERFORM APP_LINE USING CODING_SEL-02.
  PERFORM APP_LINE USING CODING_SEL-03.
* k1,..k4
  PERFORM CHECK_EXIST USING 1.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-K1.
  ENDIF.
  PERFORM CHECK_EXIST USING 2.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-K2.
  ENDIF.
  PERFORM CHECK_EXIST USING 3.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-K3.
  ENDIF.
  PERFORM CHECK_EXIST USING 4.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-K4.
  ENDIF.
* 04
  PERFORM APP_LINE USING CODING_SEL-04.
* s1,s2
  PERFORM APP_LINE USING CODING_SEL-S1.
  PERFORM APP_LINE USING CODING_SEL-S2.
* r1,...,r4
  PERFORM CHECK_EXIST USING 1.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-R1.
  ENDIF.
  PERFORM CHECK_EXIST USING 2.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-R2.
  ENDIF.
  PERFORM CHECK_EXIST USING 3.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-R3.
  ENDIF.
  PERFORM CHECK_EXIST USING 4.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP_LINE USING CODING_SEL-R4.
  ENDIF.
* s3
  PERFORM APP_LINE USING CODING_SEL-S3.
*
  ADD 1 TO ACT_SELSCR_DYNNR.
ENDSELECT.
*
*
* GENERATE SELCODE =====================================================
*
DATA: BEGIN OF TAB_CODE2 OCCURS 0,
        LINE LIKE CODING_SEL-01,
      END   OF TAB_CODE2.
*
PERFORM APP2_LINE USING CODING_READ1-00.
PERFORM APP2_LINE USING CODING_READ1-01.
PERFORM APP2_LINE USING CODING_READ1-02.
PERFORM APP2_LINE USING CODING_READ1-03.
PERFORM APP2_LINE USING CODING_READ1-04.
SELECT * FROM YIT_DATYP.
* 00,..,04
  PERFORM APP2_LINE USING CODING_READ2-00.
  PERFORM APP2_LINE USING CODING_READ2-01.
  PERFORM APP2_LINE USING CODING_READ2-02.
  PERFORM APP2_LINE USING CODING_READ2-03.
  PERFORM APP2_LINE USING CODING_READ2-04.
  PERFORM APP2_LINE USING CODING_READ2-05.
* r1,.,r4
  PERFORM CHECK_EXIST USING 1.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP2_LINE USING CODING_READ2-R1.
  ENDIF.
  PERFORM CHECK_EXIST USING 2.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP2_LINE USING CODING_READ2-R2.
  ENDIF.
  PERFORM CHECK_EXIST USING 3.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP2_LINE USING CODING_READ2-R3.
  ENDIF.
  PERFORM CHECK_EXIST USING 4.
  IF SY-SUBRC IS INITIAL.
    PERFORM APP2_LINE USING CODING_READ2-R4.
  ENDIF.
* 05,06
  PERFORM APP2_LINE USING CODING_READ2-05.
  PERFORM APP2_LINE USING CODING_READ2-06.
ENDSELECT.
*
* WRITE INCLUDE ========================================================
*
APPEND LINES OF TAB_CODE2 TO TAB_CODE.
DELETE REPORT 'YIDES_INFOBASE_SELECTIONSCREEN'.
INSERT REPORT 'YIDES_INFOBASE_SELECTIONSCREEN' FROM TAB_CODE.
*
LEAVE PROGRAM.
*
* FORMS    =============================================================
*
FORM APP_LINE USING P_LINE LIKE TAB_CODE-LINE.
  TAB_CODE-LINE = P_LINE.
  REPLACE '&&&&' WITH  ACT_SELSCR_DYNNR INTO TAB_CODE-LINE.
  REPLACE '&&&'  WITH  YIT_DATYP-DATYP  INTO TAB_CODE-LINE.
  REPLACE '&&&'  WITH  YIT_DATYP-DATYP  INTO TAB_CODE-LINE.
  REPLACE '%'    WITH  TEXT-HKO         INTO TAB_CODE-LINE.
  REPLACE '%'    WITH  TEXT-HKO         INTO TAB_CODE-LINE.
  APPEND TAB_CODE.
ENDFORM. "app_line
FORM APP2_LINE USING P_LINE LIKE TAB_CODE2-LINE.
  TAB_CODE2-LINE = P_LINE.
  REPLACE '&&&&' WITH  ACT_SELSCR_DYNNR INTO TAB_CODE2-LINE.
  REPLACE '&&&'  WITH  YIT_DATYP-DATYP  INTO TAB_CODE2-LINE.
  REPLACE '&&&'  WITH  YIT_DATYP-DATYP  INTO TAB_CODE2-LINE.
  REPLACE '%'    WITH  TEXT-HKO         INTO TAB_CODE2-LINE.
  REPLACE '%'    WITH  TEXT-HKO         INTO TAB_CODE2-LINE.
  APPEND TAB_CODE2.
ENDFORM. "app_line
FORM CHECK_EXIST USING P_N LIKE NUM.
DATA LOC_F(20) VALUE 'YIS_KEY&&&-KEY_EXT&'.
  REPLACE '&&&' WITH YIT_DATYP-DATYP INTO LOC_F.
  REPLACE '&' WITH P_N INTO LOC_F.
  ASSIGN (LOC_F) TO <FS>.
ENDFORM.
