REPORT YIDAGEN1.
INCLUDE YIDAOTAB.
*
DATA L(72) TYPE C.

* POOL : coding ========================================================

* POOL : programm begin ------------------------------------------------
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN1 LIKE L VALUE
'Program YIDAPOOL."> IDA: Generated Subroutine Pool . Date &&d <'.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN2 LIKE L VALUE
'include yidacons.                                              '.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN3 LIKE L VALUE
'include yidaotab.                                              '.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN4 LIKE L VALUE
'tables: yis_detail.                                            '.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN5 LIKE L VALUE
'data last_rang like CONST_RANGE_IDENT_INIT occurs 0 with header line.'.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN6 LIKE L VALUE
'data last_utyp like yit_r1mat-utype.                                '.
* POOL : data ----------------------------------------------------------
DATA: BEGIN OF SUBCODE_DATA,
001 LIKE L VALUE '* database table for datatype &&1 -----------------*',
002 LIKE L VALUE 'tables: yit_o1&&11,',
003 LIKE L VALUE '        yit_r1&&11.',
004 LIKE L VALUE 'data:   tab_o1&&1 like yit_o1&&1 occurs 0',
005 LIKE L VALUE '                  with header line.',
006 LIKE L VALUE 'data:   buffer_r1&&1 like yit_r1&&1 occurs 0',
007 LIKE L VALUE '                  with header line.          ',
008 LIKE L VALUE 'data:   begin of buffer_o3&&1 occurs 0.      ',
009 LIKE L VALUE '          include structure yis_key&&1.      ',
010 LIKE L VALUE '          include structure yis_otext.       ',
011 LIKE L VALUE 'data:   end   of buffer_o3&&1.               ',
      END   OF SUBCODE_DATA.
DATA  WA_SCOD_DAT___ LIKE SUBCODE_DATA.
* POOL : special forms manually implemented ----------------------------
DATA: BEGIN OF SUBCODE_SPECIAL,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form YPOOL_..: Special forms manually implemented*',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE '"*deactiv"  include yidapf01.',
      END   OF SUBCODE_SPECIAL.
DATA  WA_SCOD_SPE___ LIKE SUBCODE_SPECIAL.
* POOL : insert forms --------------------------------------------------
* relationship
data: begin of subcode_relins,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form IREL_&&1 : Insert Relationship DataType &&1 *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form IREL_&&1  tables  tab_ref structure yis_tabref',
005 LIKE L VALUE '                       tab_dummy                   ',
006 LIKE L VALUE '               using   utype   like yit_r1mat-utype',
007 LIKE L VALUE '                       ident   like yit_r1mat-ident.',
008 LIKE L VALUE 'data:   tab_sav&&1 like yit_r1&&1 ',
009 LIKE L VALUE '                   occurs 0 with header line.',
010 LIKE L VALUE 'data:   tab_view1&&11 like yit_o1&&11 ',
011 LIKE L VALUE '                   occurs 0 with header line.',
012 LIKE L VALUE 'Refresh tab_sav&&1.',
013 LIKE L VALUE 'loop at tab_ref.',
014 LIKE L VALUE '  move-corresponding tab_ref to tab_sav&&1.',
015 LIKE L VALUE '  tab_sav&&1-utype = utype.',
016 LIKE L VALUE '  tab_sav&&1-ident = ident.',
017 LIKE L VALUE '  append tab_sav&&1.',
018 LIKE L VALUE '  move-corresponding tab_ref to tab_view1&&11.',
019 LIKE L VALUE '  tab_view1&&11-flgnus = space.',
020 LIKE L VALUE '  append tab_view1&&11.',
021 LIKE L VALUE 'endloop. "at tab_ref.',
022 LIKE L VALUE 'insert yit_r1&&1 client specified',
023 LIKE L VALUE '                 from table tab_sav&&1.',
024 LIKE L VALUE 'update yit_o1&&11 client specified',
025 LIKE L VALUE '                  from table tab_view1&&11.',
026 LIKE L VALUE 'clear sy-subrc.',
027 LIKE L VALUE 'endform. "IREL_&&1 ',
      end   of subcode_relins.
DATA  WA_SCOD_RELINS LIKE SUBCODE_RELINS.
* original maintainance data
DATA: BEGIN OF SUBCODE_ORGINS,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form IORG_&&1 : Insert Origin.Maint.Data Type &&1*',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form IORG_&&1  tables tab_org  structure yis_taborg ',
005 LIKE L VALUE '                      tab_org2 structure yis_tabdet ',
006 LIKE L VALUE '               using  utype    like yit_r1mat-utype',
007 LIKE L VALUE '                      ident    like yit_r1mat-ident.',
008 LIKE L VALUE 'data: tab_sav&&1 like yit_o1&&1 ',
009 LIKE L VALUE '                 occurs 0 with header line.',
010 LIKE L VALUE 'data: tab_sav&&1_det like yit_o2&&1 ',
011 LIKE L VALUE '                     occurs 0 with header line.',
012 LIKE L VALUE 'Refresh: tab_sav&&1, tab_sav&&1_det.',
013 LIKE L VALUE 'loop at tab_org.',
014 LIKE L VALUE '  move-corresponding tab_org to tab_sav&&1.',
015 LIKE L VALUE '  tab_sav&&1-flgnus = const_on.        ',
016 LIKE L VALUE '  tab_sav&&1-flgman = const_on.        ',
017 LIKE L VALUE '  append tab_sav&&1.',
018 LIKE L VALUE 'endloop. "at tab_org.',
019 LIKE L VALUE 'loop at tab_org2.',
020 LIKE L VALUE '  move-corresponding tab_org2 to tab_sav&&1_det.',
021 LIKE L VALUE '  append tab_sav&&1_det.',
022 LIKE L VALUE 'endloop. "at tab_org2.',
023 LIKE L VALUE 'if not tab_sav&&1[] is initial.',
024 LIKE L VALUE '  insert yit_o1&&1 client specified      ',
025 LIKE L VALUE '                   from table tab_sav&&1.',
026 LIKE L VALUE 'endif.',
027 LIKE L VALUE 'if not tab_sav&&1_det[] is initial.          ',
028 LIKE L VALUE '  insert yit_o2&&1 client specified          ',
029 LIKE L VALUE '                   from table tab_sav&&1_det.',
030 LIKE L VALUE 'endif.',
031 LIKE L VALUE 'clear sy-subrc.',
032 LIKE L VALUE 'endform. "IORG_&&1 ',
      END   OF SUBCODE_ORGINS.
DATA  WA_SCOD_ORGINS LIKE SUBCODE_ORGINS.
* POOL : change forms --------------------------------------------------
* relationship
DATA: BEGIN OF SUBCODE_RELCHA,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form CREL_&&1 : Change Relationship DataType &&1 *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form CREL_&&1  tables  tab_ref structure yis_tabref',
005 LIKE L VALUE '                       tab_dummy                   ',
006 LIKE L VALUE '               using   utype   like yit_r1mat-utype',
007 LIKE L VALUE '                       ident   like yit_r1mat-ident.',
008 LIKE L VALUE 'data:   tab_sav&&1 like yit_r1&&1 ',
009 LIKE L VALUE '                   occurs 0 with header line.',
010 LIKE L VALUE 'Refresh tab_sav&&1.',
011 LIKE L VALUE 'loop at tab_ref.',
012 LIKE L VALUE '  move-corresponding tab_ref to tab_sav&&1.',
013 LIKE L VALUE '  tab_sav&&1-utype = utype.',
014 LIKE L VALUE '  tab_sav&&1-ident = ident.',
015 LIKE L VALUE '  append tab_sav&&1.',
016 LIKE L VALUE 'endloop. "at tab_ref.',
017 LIKE L VALUE 'if not tab_sav&&1[] is initial.',
018 LIKE L VALUE '  update yit_r1&&1 client specified      ',
019 LIKE L VALUE '                   from table tab_sav&&1.',
020 LIKE L VALUE 'endif.',
021 LIKE L VALUE 'clear sy-subrc.',
022 LIKE L VALUE 'endform. "CREL_&&1 ',
      END   OF SUBCODE_RELCHA.
DATA  WA_SCOD_RELCHA LIKE SUBCODE_RELCHA.
* original maintainance data
DATA: BEGIN OF SUBCODE_ORGCHA,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form CORG_&&1 : Change Origin.Maint.Data Type &&1*',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form CORG_&&1  tables tab_org  structure yis_taborg',
005 LIKE L VALUE '                      tab_org2 structure yis_tabdet',
006 LIKE L VALUE '               using   utype   like yit_r1mat-utype',
007 LIKE L VALUE '                       ident   like yit_r1mat-ident.',
008 LIKE L VALUE 'data: tab_sav&&1 like yit_o1&&1 ',
009 LIKE L VALUE '                 occurs 0 with header line.',
010 LIKE L VALUE 'data: tab_sav&&1_det like yit_o2&&1 ',
011 LIKE L VALUE '                     occurs 0 with header line.',
012 LIKE L VALUE 'Refresh: tab_sav&&1, tab_sav&&1_det.',
013 LIKE L VALUE 'loop at tab_org.',
014 LIKE L VALUE '  move-corresponding tab_org to tab_sav&&1.',
015 LIKE L VALUE '  append tab_sav&&1.',
016 LIKE L VALUE 'endloop. "at tab_org.',
017 LIKE L VALUE 'loop at tab_org2.',
018 LIKE L VALUE '  move-corresponding tab_org2 to tab_sav&&1_det.',
019 LIKE L VALUE '  append tab_sav&&1_det.',
020 LIKE L VALUE 'endloop. "at tab_org2.',
021 LIKE L VALUE 'if not tab_sav&&1[] is initial.',
022 LIKE L VALUE '  update yit_o1&&1 client specified      ',
023 LIKE L VALUE '                   from table tab_sav&&1.',
024 LIKE L VALUE 'endif.',
025 LIKE L VALUE 'if not tab_sav&&1_det[] is initial.',
026 LIKE L VALUE '  update yit_o2&&1 client specified      ',
027 LIKE L VALUE '                   from table tab_sav&&1_det.',
028 LIKE L VALUE 'endif.',
029 LIKE L VALUE 'clear sy-subrc.',
030 LIKE L VALUE 'endform. "CORG_&&1 ',
      END   OF SUBCODE_ORGCHA.
DATA  WA_SCOD_ORGCHA LIKE SUBCODE_ORGCHA.
* POOL : delete forms --------------------------------------------------
data: begin of subcode_reldel,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form DREL_&&1 : Delete Relationship DataType &&1 *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form DREL_&&1  tables  tab_ref structure yis_tabref',
005 LIKE L VALUE '                       tab_dummy                   ',
006 LIKE L VALUE '               using   utype   like yit_r1mat-utype',
007 LIKE L VALUE '                       ident   like yit_r1mat-ident.',
008 LIKE L VALUE 'data:   tab_sav&&1 like yit_r1&&1 ',
009 LIKE L VALUE '                   occurs 0 with header line,',
010 LIKE L VALUE '        tab_savview1&&11 like yit_o1&&11 ',
011 LIKE L VALUE '                         occurs 0 with header line,',
012 LIKE L VALUE '        tab_allview1&&11 like yit_o1&&11 ',
013 LIKE L VALUE '                         occurs 0 with header line.',
014 LIKE L VALUE 'Refresh tab_sav&&1.',
015 LIKE L VALUE 'loop at tab_ref.',
016 LIKE L VALUE '  move-corresponding tab_ref to tab_sav&&1.',
017 LIKE L VALUE '  tab_sav&&1-utype = utype.',
018 LIKE L VALUE '  tab_sav&&1-ident = ident.',
019 LIKE L VALUE '  append tab_sav&&1.',
020 LIKE L VALUE '  move-corresponding tab_ref to tab_savview1&&11.',
021 LIKE L VALUE '  append tab_savview1&&11.',
022 LIKE L VALUE 'endloop. "at tab_ref.',
023 LIKE L VALUE 'if not tab_sav&&1[] is initial.',
024 LIKE L VALUE '  delete yit_r1&&1 client specified',
025 LIKE L VALUE '                   from table tab_sav&&1.',
026 LIKE L VALUE '" view: all referenced data objects',
027 LIKE L VALUE '  select * from yit_r1&&11',
028 LIKE L VALUE '  client specified',
029 LIKE L VALUE '  into table tab_allview1&&11.',
030 LIKE L VALUE '" check left references : data object referenced ?',
031 LIKE L VALUE '  loop at tab_savview1&&11 into tab_allview1&&11.',
032 LIKE L VALUE '    read table tab_allview1&&11.',
033 LIKE L VALUE '    check not sy-subrc is initial.',
034 LIKE L VALUE '"   no reference left : set unused-flag !',
035 LIKE L VALUE '    move-corresponding tab_allview1&&11',
036 LIKE L VALUE '                       to yit_o1&&11.',
037 LIKE L VALUE '    yit_o1&&11-flgnus = const_on.',
038 LIKE L VALUE '    update yit_o1&&11 client specified.',
039 LIKE L VALUE '  endloop.',
040 LIKE L VALUE 'endif.',
041 LIKE L VALUE 'clear sy-subrc.',
042 LIKE L VALUE 'endform. "DREL_&&1 ',
      end   of subcode_reldel.
DATA  WA_SCOD_RELDEL LIKE SUBCODE_RELDEL.
* original maintainance data
DATA: BEGIN OF SUBCODE_ORGDEL,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form DORG_&&1 : Delete Origin.Maint.Data Type &&1*',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form DORG_&&1  tables tab_org  structure yis_taborg ',
005 LIKE L VALUE '                      tab_org2 structure yis_tabdet ',
006 LIKE L VALUE '               using  utype    like yit_r1mat-utype',
007 LIKE L VALUE '                      ident    like yit_r1mat-ident.',
008 LIKE L VALUE 'data: tab_sav&&1 like yit_o1&&1 ',
009 LIKE L VALUE '                 occurs 0 with header line.',
010 LIKE L VALUE 'data: tab_sav&&1_det like yit_o2&&1 ',
011 LIKE L VALUE '                     occurs 0 with header line.',
012 LIKE L VALUE 'Refresh: tab_sav&&1, tab_sav&&1_det.',
013 LIKE L VALUE 'loop at tab_org.',
014 LIKE L VALUE '  move-corresponding tab_org to tab_sav&&1.',
015 LIKE L VALUE '  append tab_sav&&1.',
016 LIKE L VALUE 'endloop. "at tab_org.',
017 LIKE L VALUE 'loop at tab_org2.',
018 LIKE L VALUE '  move-corresponding tab_org2 to tab_sav&&1_det.',
019 LIKE L VALUE '  append tab_sav&&1_det.',
020 LIKE L VALUE 'endloop. "at tab_org2.',
021 LIKE L VALUE 'if not tab_sav&&1[] is initial.',
022 LIKE L VALUE '  delete yit_o1&&1 client specified      ',
023 LIKE L VALUE '                   from table tab_sav&&1.',
024 LIKE L VALUE 'endif.',
025 LIKE L VALUE 'if not tab_sav&&1_det[] is initial.',
026 LIKE L VALUE '  delete yit_o2&&1 client specified      ',
027 LIKE L VALUE '                   from table tab_sav&&1_det.',
028 LIKE L VALUE 'endif.',
029 LIKE L VALUE 'clear sy-subrc.',
030 LIKE L VALUE 'endform. "CORG_&&1 ',
      END   OF SUBCODE_ORGDEL.
DATA  WA_SCOD_ORGDEL LIKE SUBCODE_ORGDEL.
* select reference data
DATA: BEGIN OF SUBCODE_RELSEL,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form SREL_&&1 : Select Reference Data Type &&1   *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form SREL_&&1  tables tab_ref structure yis_tabref  ',
005 LIKE L VALUE '          tab_txt   structure yis_tabtxt            ',
006 LIKE L VALUE '          rng_ident structure CONST_RANGE_IDENT_INIT',
007 LIKE L VALUE '               using   p_utype like yit_r1mat-utype',
008 LIKE L VALUE '                       p_incl_text.                 ',
009 LIKE L VALUE 'data loctab like YIS_KEY&&1                   ',
010 LIKE L VALUE '            occurs 0 with header line.        ',
011 LIKE L VALUE 'Clear tab_ref.                                ',
012 LIKE L VALUE 'loop at buffer_r1&&1                          ',
013 LIKE L VALUE '  where ident in rng_ident                    ',
014 LIKE L VALUE '  and   utype = p_utype.                      ',
015 LIKE L VALUE '  move-corresponding buffer_r1&&1 to tab_ref. ',
016 LIKE L VALUE '  append tab_ref.                             ',
017 LIKE L VALUE '  check p_incl_text <> space.                 ',
018 LIKE L VALUE '  move-corresponding buffer_r1&&1 to loctab.  ',
019 LIKE L VALUE '  append loctab.                           ',
020 LIKE L VALUE 'endloop.                                   ',
021 LIKE L VALUE 'check p_incl_text <> space.                ',
022 LIKE L VALUE 'check not loctab[] is initial.             ',
023 LIKE L VALUE 'refresh tab_txt. clear tab_txt.            ',
024 LIKE L VALUE 'sort loctab.                               ',
025 LIKE L VALUE 'DELETE ADJACENT DUPLICATES FROM loctab.    ',
026 LIKE L VALUE 'loop at loctab.                            ',
027 LIKE L VALUE '  read table buffer_o3&&1 with key loctab  ',
028 LIKE L VALUE '                    binary search.        ',
029 LIKE L VALUE '  check sy-subrc is initial.              ',
030 LIKE L VALUE '  move-corresponding buffer_o3&&1 to tab_txt.',
031 LIKE L VALUE '  append tab_txt.                         ',
032 LIKE L VALUE 'endloop.                                  ',
033 LIKE L VALUE 'endform. "SREL_&&1                        ',
      END   OF SUBCODE_RELSEL.
DATA  WA_SCOD_RELSEL LIKE SUBCODE_RELSEL.
* select reference data
DATA: BEGIN OF SUBCODE_BUF,
        BEGIN OF P1,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form DATA_BUFFER   : Prefetch of Data            *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'FORM DATA_BUFFER                                    ',
005 LIKE L VALUE '  TABLES  RNG_IDENT STRUCTURE CONST_RANGE_IDENT_INIT',
006 LIKE L VALUE '  USING   P_Refresh                                 ',
007 LIKE L VALUE '          P_UTYPE LIKE YIT_R1MAT-UTYPE.             ',
008 LIKE L VALUE '  data:   locflag_refresh,                          ',
009 LIKE L VALUE '          locflag_read.                             ',
010 LIKE L VALUE '  locflag_refresh = P_Refresh.                      ',
011 LIKE L VALUE '  if locflag_refresh <> const_on.                   ',
012 LIKE L VALUE '    data: loc_rng like CONST_RANGE_IDENT_INIT       ',
013 LIKE L VALUE '                  occurs 0 with header line.        ',
014 LIKE L VALUE '    loc_rng[] = rng_ident[].                        ',
015 LIKE L VALUE '    import last_utyp last_rang from memory          ',
016 LIKE L VALUE '                     id CONST_MEMID_BUFFER.         ',
017 LIKE L VALUE '    if last_utyp = p_utype.                         ',
018 LIKE L VALUE '      loop at loc_rng.                              ',
019 LIKE L VALUE '        read table last_rang with key loc_rng       ',
020 LIKE L VALUE '             binary search   transporting no fields.',
021 LIKE L VALUE '        check sy-subrc is initial.                  ',
022 LIKE L VALUE '        delete loc_rng.                             ',
023 LIKE L VALUE '      endloop.                                      ',
024 LIKE L VALUE '    endif.                                          ',
025 LIKE L VALUE '    if not loc_rng[] is initial.                    ',
026 LIKE L VALUE '      locflag_refresh = const_on.                   ',
027 LIKE L VALUE '    endif.                                          ',
028 LIKE L VALUE '  endif.                                            ',
029 LIKE L VALUE '  if not rng_ident[] is initial.                    ',
030 LIKE L VALUE '    locflag_read = const_on.                        ',
031 LIKE L VALUE '  endif.                                            ',
032 LIKE L VALUE '  if  locflag_refresh is initial                    ',
033 LIKE L VALUE '  and locflag_read    = const_on.   "allocate memory',
034 LIKE L VALUE '    data locname_reftab like CONST_NAME_REFTAB.     ',
035 LIKE L VALUE '    data locname_txttab like CONST_NAME_TXTTAB.     ',
036 LIKE L VALUE '    locname_reftab  = CONST_NAME_REFTAB.            ',
037 LIKE L VALUE '    locname_txttab  = CONST_NAME_TXTTAB.            ',
038 LIKE L VALUE '  endif.                                            ',
        END   OF P1,
        BEGIN OF P2,
001 LIKE L VALUE '  REFRESH BUFFER_R1&&1.                             ',
002 LIKE L VALUE '  REFRESH BUFFER_O3&&1.                             ',
003 LIKE L VALUE '  if locflag_refresh is initial                     ',
004 LIKE L VALUE '  and    locflag_read = const_on.                   ',
005 LIKE L VALUE '    import BUFFER_R1&&1 from memory                 ',
006 LIKE L VALUE '                     id CONST_YIT_R1&&1.            ',
007 LIKE L VALUE '    import BUFFER_O3&&1 from memory                 ',
008 LIKE L VALUE '                     id CONST_YIT_O3&&1.            ',
009 LIKE L VALUE '  elseif locflag_refresh = const_on                 ',
010 LIKE L VALUE '  and    locflag_read = const_on.                   ',
011 LIKE L VALUE '    SELECT * FROM YIT_R1&&1  INTO TABLE BUFFER_R1&&1',
012 LIKE L VALUE '      where ident in rng_ident                      ',
013 LIKE L VALUE '      and   utype = p_utype.                        ',
014 LIKE L VALUE '    SORT BUFFER_R1&&1.                              ',
015 LIKE L VALUE '    if  SY-SUBRC IS INITIAL.                        ',
016 LIKE L VALUE '      SELECT * FROM YIT_O3&&1 CLIENT SPECIFIED into ',
017 LIKE L VALUE '      corresponding fields of TABLE BUffer_o3&&1    ',
018 LIKE L VALUE '      FOR ALL ENTRIES IN BUFFER_R1&&1 WHERE         ',
019 LIKE L VALUE '      LANGU   = SY-LANGU       AND  "Language-dep.  ',
020 LIKE L VALUE '        KEY_EXT1 = BUFFER_R1&&1-KEY_EXT1  AND       ',
021 LIKE L VALUE '        KEY_EXT2 = BUFFER_R1&&1-KEY_EXT2  AND       ',
022 LIKE L VALUE '        KEY_EXT3 = BUFFER_R1&&1-KEY_EXT3  AND       ',
023 LIKE L VALUE '        KEY_EXT4 = BUFFER_R1&&1-KEY_EXT4  AND       ',
024 LIKE L VALUE '        KEY_EXT5 = BUFFER_R1&&1-KEY_EXT5  AND       ',
025 LIKE L VALUE '        KEY_EXT6 = BUFFER_R1&&1-KEY_EXT6  AND       ',
026 LIKE L VALUE '        KEY_EXT7 = BUFFER_R1&&1-KEY_EXT7  AND       ',
027 LIKE L VALUE '      SORT BUFFER_O3&&1.                            ',
028 LIKE L VALUE '      export BUFFER_R1&&1 to memory                 ',
029 LIKE L VALUE '                       id CONST_YIT_R1&&1.          ',
030 LIKE L VALUE '      export BUFFER_O3&&1 to memory                 ',
031 LIKE L VALUE '                       id CONST_YIT_O3&&1.          ',
032 LIKE L VALUE '    endif.                                          ',
033 LIKE L VALUE '  endif.                                            ',
        END   OF P2,
        BEGIN OF P3,
001 LIKE L VALUE '  if locflag_refresh = const_on.                    ',
002 LIKE L VALUE '    REFRESH last_rang.                              ',
003 LIKE L VALUE '    clear   last_utyp.                              ',
004 LIKE L VALUE '  endif.                                            ',
005 LIKE L VALUE '  if locflag_read = const_on.                       ',
006 LIKE L VALUE '    last_rang[] = rng_ident[].                      ',
007 LIKE L VALUE '    sort last_rang.                                 ',
008 LIKE L VALUE '    last_utyp = p_utype.                            ',
009 LIKE L VALUE '  endif.                                            ',
010 LIKE L VALUE '  export last_utyp last_rang to memory              ',
011 LIKE L VALUE '                   id CONST_MEMID_BUFFER.           ',
012 LIKE L VALUE 'ENDFORM.                                            ',
        END   OF P3,
      END   OF SUBCODE_BUF.
DATA  WA_SCOD_BUF LIKE SUBCODE_BUF.

* DATA =================================================================

* name of coding work area subroutine
DATA: BEGIN OF NAME_O3TAB,
        PART1(6) VALUE 'YIT_O3',
        PART2(3) VALUE '   ',
      END   OF NAME_O3TAB.
* name of coding work area subroutine
DATA: BEGIN OF WA_SCOD_LINENAME,
        WA(8)      TYPE C VALUE 'WA_SCOD_',
        KIND(3)  TYPE C VALUE '???',
        MODIF(3) TYPE C,
        SEPER             VALUE '-',
        LINE(3)    TYPE N VALUE '000',
      END   OF WA_SCOD_LINENAME.
DATA  KIND_SPE  LIKE WA_SCOD_LINENAME-KIND  VALUE 'SPE'.
DATA  KIND_DAT  LIKE WA_SCOD_LINENAME-KIND  VALUE 'DAT'.
DATA  KIND_REL  LIKE WA_SCOD_LINENAME-KIND  VALUE 'REL'.
DATA  KIND_ORG  LIKE WA_SCOD_LINENAME-KIND  VALUE 'ORG'.
DATA  KIND_BUF  LIKE WA_SCOD_LINENAME-KIND  VALUE 'BUF'.
* coding table
DATA: BEGIN OF CODING OCCURS 0,
        LINE LIKE L,
      end   of coding.
DATA  NUMBER_LINES  LIKE SY-TABIX.
DATA  CODING_LENGTH LIKE SY-TABIX.
FIELD-SYMBOLS: <LINE>.
FIELD-SYMBOLS: <FS>.
DATA  LOC_NAME(40).
DATA  LOC_TYPE.
DATA  LOC_FLAG.
DATA  LOC_LINES LIKE SY-TABIX.

* POOL : main programm =================================================

* determine data types
  TABLES: YIT_DATYP.
  DATA    TAB_DATYP LIKE YIT_DATYP OCCURS 0 WITH HEADER LINE.
  SELECT * FROM YIT_DATYP INTO TABLE TAB_DATYP.
  SORT TAB_DATYP.
  REFRESH CODING.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN1.
  REPLACE '&&d' WITH SY-DATUM INTO CODING.
  append coding.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN2.
  append coding.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN3.
  append coding.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN4.
  append coding.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN5.
  append coding.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN6.
  append coding.
  WA_SCOD_LINENAME-MODIF = '___'.
  WA_SCOD_LINENAME-KIND  = KIND_DAT.
* > data
  LOOP AT TAB_DATYP.
    WA_SCOD_DAT___ = SUBCODE_DATA.
    DESCRIBE FIELD SUBCODE_DATA TYPE LOC_TYPE COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_DAT___.
  ENDLOOP.
* > special forms im include yidapf01
  WA_SCOD_LINENAME-KIND  = KIND_SPE.
  WA_SCOD_SPE___ = SUBCODE_SPECIAL.
  DESCRIBE FIELD SUBCODE_SPECIAL TYPE LOC_TYPE COMPONENTS NUMBER_LINES.
  PERFORM APPEND_LINES USING WA_SCOD_SPE___.
  LOOP AT TAB_DATYP.
    NAME_O3TAB-PART2 = TAB_DATYP-DATYP.
* > relationship
    WA_SCOD_LINENAME-KIND = KIND_REL.
*   insert
    WA_SCOD_RELINS = SUBCODE_RELINS.
    WA_SCOD_LINENAME-MODIF = 'ins'.
    CLEAR NUMBER_LINES.
    describe field subcode_relins type       loc_type
                                             COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_RELINS.
*   change
    WA_SCOD_RELCHA = SUBCODE_RELCHA.
    WA_SCOD_LINENAME-MODIF = 'cha'.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_RELCHA TYPE    LOC_TYPE
                                          COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_RELCHA.
*   delete
    WA_SCOD_RELDEL = SUBCODE_RELDEL.
    WA_SCOD_LINENAME-MODIF = 'del'.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_RELDEL TYPE    LOC_TYPE
                                          COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_RELDEL.
*   select
    WA_SCOD_RELSEL = SUBCODE_RELSEL.
    WA_SCOD_LINENAME-MODIF = 'sel'.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_RELSEL TYPE    LOC_TYPE
                                          COMPONENTS NUMBER_LINES.
    DESCRIBE TABLE CODING LINES LOC_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_RELSEL.
    LOC_LINES = LOC_LINES + 1.
    LOC_NAME = 'LANGU'.
    CONCATENATE NAME_O3TAB '-' LOC_NAME INTO LOC_NAME.
    CONDENSE LOC_NAME NO-GAPS.
    ASSIGN (LOC_NAME) TO <FS>.
    IF NOT SY-SUBRC IS INITIAL.  "no language dependant text
      LOOP AT CODING FROM LOC_LINES INTO L.
        SEARCH L FOR 'Language-dep.'.
        CHECK SY-SUBRC IS INITIAL.
        DELETE CODING.
        EXIT.
      ENDLOOP.
    ENDIF.
    LOOP AT CODING FROM LOC_LINES INTO L.
      SEARCH L FOR 'KEY_EXT'.
      CHECK SY-SUBRC IS INITIAL.
      CLEAR LOC_NAME.
      LOC_NAME = L+SY-FDPOS(8).
      CONCATENATE NAME_O3TAB '-' LOC_NAME INTO LOC_NAME.
      CONDENSE LOC_NAME NO-GAPS.
      ASSIGN (LOC_NAME) TO <FS>.
      CHECK SY-SUBRC <> 0.
      DELETE CODING.
    ENDLOOP.
    CLEAR LOC_FLAG.
    LOOP AT CODING FROM LOC_LINES INTO L.
      SEARCH L FOR 'KEY_EXT'.
      IF SY-SUBRC IS INITIAL.
        LOC_FLAG = 'X'.
      ELSE.
        CHECK LOC_FLAG = 'X'.
        LOC_LINES = SY-TABIX - 1.
        EXIT.
      ENDIF.
    ENDLOOP.
    READ TABLE CODING INDEX LOC_LINES.
    REPLACE 'AND' WITH '.' INTO CODING.
    MODIFY CODING INDEX LOC_LINES.
* > original data maintain
    WA_SCOD_LINENAME-KIND = KIND_ORG.
*   insert
    WA_SCOD_ORGINS = SUBCODE_ORGINS.
    WA_SCOD_LINENAME-MODIF = 'ins'.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_ORGINS TYPE       LOC_TYPE
                                             COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_ORGINS.
*   change
    WA_SCOD_ORGCHA = SUBCODE_ORGCHA.
    WA_SCOD_LINENAME-MODIF = 'cha'.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_ORGCHA TYPE    LOC_TYPE
                                          COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_ORGCHA.
*   delete
    WA_SCOD_ORGDEL = SUBCODE_ORGDEL.
    WA_SCOD_LINENAME-MODIF = 'del'.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_ORGDEL TYPE    LOC_TYPE
                                          COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_ORGDEL.
  ENDLOOP.
* buffer forms
  WA_SCOD_LINENAME-KIND  = KIND_BUF.
  WA_SCOD_LINENAME-MODIF = '-P1'.
  WA_SCOD_BUF-P1 = SUBCODE_BUF-P1.
  DESCRIBE TABLE CODING LINES LOC_LINES.
  CLEAR NUMBER_LINES.
  DESCRIBE FIELD SUBCODE_BUF-P1 TYPE    LOC_TYPE
                                COMPONENTS NUMBER_LINES.
  PERFORM APPEND_LINES USING WA_SCOD_BUF-P1.
  WA_SCOD_LINENAME-MODIF = '-P2'.
  LOOP AT TAB_DATYP.
    NAME_O3TAB-PART2 = TAB_DATYP-DATYP.
    WA_SCOD_BUF-P2 = SUBCODE_BUF-P2.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_BUF-P2 TYPE    LOC_TYPE
                                  COMPONENTS NUMBER_LINES.
    DESCRIBE TABLE CODING LINES LOC_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_BUF-P2.
    LOC_LINES = LOC_LINES + 1.
    LOC_NAME = 'LANGU'.
    CONCATENATE NAME_O3TAB '-' LOC_NAME INTO LOC_NAME.
    CONDENSE LOC_NAME NO-GAPS.
    ASSIGN (LOC_NAME) TO <FS>.
    IF NOT SY-SUBRC IS INITIAL.  "no language dependant text
      LOOP AT CODING FROM LOC_LINES INTO L.
        SEARCH L FOR 'Language-dep.'.
        CHECK SY-SUBRC IS INITIAL.
        DELETE CODING.
        EXIT.
      ENDLOOP.
    ENDIF.
    LOOP AT CODING FROM LOC_LINES INTO L.
      SEARCH L FOR 'KEY_EXT'.
      CHECK SY-SUBRC IS INITIAL.
      CLEAR LOC_NAME.
      LOC_NAME = L+SY-FDPOS(8).
      CONCATENATE NAME_O3TAB '-' LOC_NAME INTO LOC_NAME.
      CONDENSE LOC_NAME NO-GAPS.
      ASSIGN (LOC_NAME) TO <FS>.
      CHECK SY-SUBRC <> 0.
      DELETE CODING.
    ENDLOOP.
    CLEAR LOC_FLAG.
    LOOP AT CODING FROM LOC_LINES INTO L.
      SEARCH L FOR 'KEY_EXT'.
      IF SY-SUBRC IS INITIAL.
        LOC_FLAG = 'X'.
      ELSE.
        CHECK LOC_FLAG = 'X'.
        LOC_LINES = SY-TABIX - 1.
        EXIT.
      ENDIF.
    ENDLOOP.
    READ TABLE CODING INDEX LOC_LINES.
    REPLACE 'AND' WITH '.' INTO CODING.
    MODIFY CODING INDEX LOC_LINES.
  ENDLOOP.
  WA_SCOD_LINENAME-MODIF = '-P3'.
  WA_SCOD_BUF-P3 = SUBCODE_BUF-P3.
  DESCRIBE FIELD SUBCODE_BUF-P3 TYPE    LOC_TYPE
                             COMPONENTS NUMBER_LINES.
  DESCRIBE TABLE CODING LINES LOC_LINES.
  PERFORM APPEND_LINES USING WA_SCOD_BUF-P3.
*
 DELETE   REPORT 'YIDAPOOL'.
 insert   report 'YIDAPOOL'  from coding.
 GENERATE REPORT 'YIDAPOOL'.


* General Forms ========================================================

FORM APPEND_LINES USING CODING_WORKAREA.
    CLEAR SY-SUBRC.
    WHILE SY-SUBRC IS INITIAL.
      REPLACE '&&1' WITH TAB_DATYP-DATYP
                    INTO CODING_WORKAREA. "
    ENDWHILE.
    DO NUMBER_LINES TIMES.
      WA_SCOD_LINENAME-LINE = SY-INDEX.
      ASSIGN (WA_SCOD_LINENAME) TO <LINE>.
      append <line> to coding.
    ENDDO.
ENDFORM.

FORM TADIR_UPDATE.
*  tables: tadir.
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
  TADIR-OBJ_NAME = 'YIDAPOOL'.
  UPDATE TADIR.
  CHECK NOT SY-SUBRC IS INITIAL.
  INSERT TADIR.
ENDFORM.
