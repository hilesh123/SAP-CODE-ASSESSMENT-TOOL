REPORT YIDES_INFOBASE_GENERATE1.
TABLES TADIR.
*
DATA L(80) TYPE C.
* must be included becauseof assign-statement: .._infobase_original_tab
INCLUDE LYIDES_INFOBASE_ORIGINAL_TAB.

* POOL : coding ========================================================

* POOL : programm begin ------------------------------------------------
DATA  NAME_PROGRAM1(30) VALUE 'LYIDES_INFOBASE_DBDG1'.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN1 LIKE L VALUE
'***INCLUDE LYIDES_INFOBASE_DBDG1.          Generated : Date &&d <'.
DATA  NAME_PROGRAM2(30) VALUE 'LYIDES_INFOBASE_DBFG1'.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN2 LIKE L VALUE
'***INCLUDE LYIDES_INFOBASE_DBFG1.          Generated : Date &&d <'.
DATA  NAME_PROGRAM3(30) VALUE 'LYIDES_INFOBASE_DBFG2'.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN3 LIKE L VALUE
'***INCLUDE LYIDES_INFOBASE_DBFG2.          Generated : Date &&d <'.
DATA  SUBROUTINE_CODE-PROGRAM_BEGIN4 LIKE L VALUE
'***INCLUDE LYIDES_INFOBASE_SUBSCR.         Generated : Date &&d <'.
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
* check existence of any reference_data
DATA: BEGIN OF SUBCODE_EXI,
        BEGIN OF P1,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form data_exist                                  *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form data_exist using p_utype like yit_r1mat-utype  ',
005 LIKE L VALUE '                      p_ident.                      ',
        END   OF P1,
        BEGIN OF P2,
001 LIKE L VALUE '  select utype from YIT_R1&&1 into YIT_R1&&1-utype  ',
002 LIKE L VALUE '      where ident = p_ident and utype = p_utype.    ',
003 LIKE L VALUE '    exit.                                           ',
004 LIKE L VALUE '  endselect.                                        ',
005 LIKE L VALUE '  check not sy-subrc is initial. "goon if nothing  *',
        END   OF P2,
        BEGIN OF P3,
001 LIKE L VALUE 'endform. "data_exist                                ',
        END   OF P3,
      END   OF SUBCODE_EXI.
DATA  WA_SCOD_EXI LIKE SUBCODE_EXI.
* select reference data from buffer
DATA: BEGIN OF SUBCODE_RELSEL,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form SREL_&&1 : Select Reference Data Type &&1   *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form SREL_&&1  tables tab_ref structure yis_tabref  ',
005 LIKE L VALUE '          tab_txt   structure yis_tabtxt            ',
006 LIKE L VALUE '          rng_ident structure CONST_RANGE_IDENT_INIT',
007 LIKE L VALUE '               using   p_utype like yit_r1mat-utype',
008 LIKE L VALUE '                       p_incl_text.                 ',
009 LIKE L VALUE 'data loctab like YIS_KEY&&1                         ',
010 LIKE L VALUE '            occurs 0 with header line.              ',
011 LIKE L VALUE 'refresh tab_ref. clear tab_ref.                     ',
012 LIKE L VALUE 'loop at buffer_r1&&1                                ',
013 LIKE L VALUE '  where  ident in rng_ident  and  utype = p_utype. ',
014 LIKE L VALUE '  if p_incl_text is initial.                       ',
015 LIKE L VALUE '    move-corresponding buffer_r1&&1 to tab_ref.    ',
016 LIKE L VALUE '    append tab_ref.                                ',
017 LIKE L VALUE '  else.                                            ',
018 LIKE L VALUE '    move-corresponding buffer_r1&&1 to loctab.     ',
019 LIKE L VALUE '    append loctab.                                 ',
020 LIKE L VALUE '  endif.                                           ',
021 LIKE L VALUE 'endloop.                                   ',
022 LIKE L VALUE 'check not p_incl_text is initial.          ',
023 LIKE L VALUE 'refresh tab_txt. clear tab_txt.            ',
024 LIKE L VALUE 'check not loctab[] is initial.             ',
025 LIKE L VALUE 'sort loctab.                               ',
026 LIKE L VALUE 'DELETE ADJACENT DUPLICATES FROM loctab.    ',
027 LIKE L VALUE 'loop at loctab.                            ',
028 LIKE L VALUE '  read table buffer_o3&&1 with key loctab  ',
029 LIKE L VALUE '                    binary search.        ',
030 LIKE L VALUE '  check sy-subrc is initial.              ',
031 LIKE L VALUE '  move-corresponding buffer_o3&&1 to tab_txt.',
032 LIKE L VALUE '  append tab_txt.                         ',
033 LIKE L VALUE 'endloop.                                  ',
034 LIKE L VALUE 'endform. "SREL_&&1                        ',
      END   OF SUBCODE_RELSEL.
DATA  WA_SCOD_RELSEL LIKE SUBCODE_RELSEL.
* select reference data directly from database
DATA: BEGIN OF SUBCODE_RELSDB,
001 LIKE L VALUE '*--------------------------------------------------*',
002 LIKE L VALUE '* Form SRDB_&&1 : Select Ref.Data Type &&1 from DB *',
003 LIKE L VALUE '*--------------------------------------------------*',
004 LIKE L VALUE 'Form SRDB_&&1  tables tab_ref structure yis_tabref  ',
005 LIKE L VALUE '                      tab_txt structure yis_tabtxt  ',
006 LIKE L VALUE '          rng_ident structure CONST_RANGE_IDENT_INIT',
007 LIKE L VALUE '               using   p_utype like yit_r1mat-utype ',
008 LIKE L VALUE '                       p_incl_text.                 ',
009 LIKE L VALUE '    data loc_rbuf like BUFFER_R1&&1 occurs 0        ',
010 LIKE L VALUE '                       with header line.            ',
011 LIKE L VALUE '    select * from YIT_R1&&1                         ',
012 LIKE L VALUE '    into corresponding fields of table loc_rbuf     ',
013 LIKE L VALUE '      where ident in rng_ident and utype = p_utype. ',
014 LIKE L VALUE '    check SY-SUBRC IS INITIAL.                      ',
015 LIKE L VALUE '    SORT loc_rbuf.                                  ',
016 LIKE L VALUE '    if p_incl_text is initial.                      ',
017 LIKE L VALUE '      loop at loc_rbuf.                             ',
018 LIKE L VALUE '       move-corresponding loc_rbuf to tab_ref.      ',
019 LIKE L VALUE '       append tab_ref.                              ',
020 LIKE L VALUE '      endloop.                                      ',
021 LIKE L VALUE '      exit. "<================================(EXIT)',
022 LIKE L VALUE '    endif.                                          ',
023 LIKE L VALUE '    data loc_obuf like BUFFER_O3&&1 occurs 0        ',
024 LIKE L VALUE '                       with header line.            ',
025 LIKE L VALUE '    SELECT * FROM YIT_O3&&1 CLIENT SPECIFIED        ',
026 LIKE L VALUE '    appending corresponding fields                  ',
027 LIKE L VALUE '    of TABLE loc_obuf                               ',
028 LIKE L VALUE '    FOR ALL ENTRIES IN loc_rbuf WHERE               ',
029 LIKE L VALUE '      LANGU   = SY-LANGU       AND  "Language-dep.  ',
030 LIKE L VALUE '        KEY_EXT1 = loc_rbuf-KEY_EXT1  AND       ',
031 LIKE L VALUE '        KEY_EXT2 = loc_rbuf-KEY_EXT2  AND       ',
032 LIKE L VALUE '        KEY_EXT3 = loc_rbuf-KEY_EXT3  AND       ',
033 LIKE L VALUE '        KEY_EXT4 = loc_rbuf-KEY_EXT4  AND       ',
034 LIKE L VALUE '        KEY_EXT5 = loc_rbuf-KEY_EXT5  AND       ',
035 LIKE L VALUE '        KEY_EXT6 = loc_rbuf-KEY_EXT6  AND       ',
036 LIKE L VALUE '        KEY_EXT7 = loc_rbuf-KEY_EXT7  AND       ',
037 LIKE L VALUE '    SORT loc_obuf.                                  ',
038 LIKE L VALUE '    loop at loc_obuf.                               ',
039 LIKE L VALUE '      move-corresponding loc_obuf to tab_txt.       ',
040 LIKE L VALUE '      append tab_txt.                               ',
041 LIKE L VALUE '    endloop.                                        ',
042 LIKE L VALUE 'endform. "SRDB_&&1                                  ',
      END   OF SUBCODE_RELSDB.
DATA  WA_SCOD_RELSDB LIKE SUBCODE_RELSDB.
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
014 LIKE L VALUE '    if  last_utyp = p_utype                         ',
015 LIKE L VALUE '    and last_rang[] is initial.                     ',
016 LIKE L VALUE '     loc_rng[] = rng_ident[].                       ',
017 LIKE L VALUE '    elseif last_utyp <> p_utype.                    ',
018 LIKE L VALUE '     locflag_refresh = const_on.                    ',
019 LIKE L VALUE '     loc_rng[] = rng_ident[].                       ',
020 LIKE L VALUE '    elseif rng_ident[] is initial.                  ',
021 LIKE L VALUE '     locflag_refresh = const_on.                    ',
022 LIKE L VALUE '     loc_rng[] = rng_ident[].                       ',
023 LIKE L VALUE '    else.                                           ',
024 LIKE L VALUE '     loc_rng[] = rng_ident[].                       ',
025 LIKE L VALUE '     loop at loc_rng.                               ',
026 LIKE L VALUE '       read table last_rang with key loc_rng        ',
027 LIKE L VALUE '            binary search   transporting no fields. ',
028 LIKE L VALUE '       check sy-subrc is initial.                   ',
029 LIKE L VALUE '       delete loc_rng.                              ',
030 LIKE L VALUE '     endloop.                                       ',
031 LIKE L VALUE '    endif.                                          ',
032 LIKE L VALUE '    check not loc_rng[] is initial. "<========(EXIT)',
033 LIKE L VALUE '  else.                                             ',
034 LIKE L VALUE '    loc_rng[] = rng_ident[].                        ',
035 LIKE L VALUE '  endif.                                            ',
036 LIKE L VALUE '  if not p_utype is initial.                        ',
037 LIKE L VALUE '    locflag_read = const_on.                        ',
038 LIKE L VALUE '  endif.                                            ',
        END   OF P1,
        BEGIN OF P2,
001 LIKE L VALUE '  if not locflag_refresh is initial.                ',
002 LIKE L VALUE '    REFRESH BUFFER_O3&&1.                           ',
003 LIKE L VALUE '    REFRESH BUFFER_R1&&1.                           ',
004 LIKE L VALUE '  endif.                                            ',
005 LIKE L VALUE '  if locflag_read = const_on.                       ',
006 LIKE L VALUE '    SELECT * FROM YIT_R1&&1                         ',
007 LIKE L VALUE '    appending TABLE BUFFER_R1&&1                    ',
008 LIKE L VALUE '      where ident in loc_rng                        ',
009 LIKE L VALUE '      and   utype = p_utype.                        ',
010 LIKE L VALUE '    SORT BUFFER_R1&&1.                              ',
011 LIKE L VALUE '    if  SY-SUBRC IS INITIAL.                        ',
012 LIKE L VALUE '      SELECT * FROM YIT_O3&&1 CLIENT SPECIFIED      ',
013 LIKE L VALUE '      appending corresponding fields                ',
014 LIKE L VALUE '      of TABLE BUffer_o3&&1                         ',
015 LIKE L VALUE '      FOR ALL ENTRIES IN BUFFER_R1&&1 WHERE         ',
016 LIKE L VALUE '      LANGU   = SY-LANGU       AND  "Language-dep.  ',
017 LIKE L VALUE '        KEY_EXT1 = BUFFER_R1&&1-KEY_EXT1  AND       ',
018 LIKE L VALUE '        KEY_EXT2 = BUFFER_R1&&1-KEY_EXT2  AND       ',
019 LIKE L VALUE '        KEY_EXT3 = BUFFER_R1&&1-KEY_EXT3  AND       ',
020 LIKE L VALUE '        KEY_EXT4 = BUFFER_R1&&1-KEY_EXT4  AND       ',
021 LIKE L VALUE '        KEY_EXT5 = BUFFER_R1&&1-KEY_EXT5  AND       ',
022 LIKE L VALUE '        KEY_EXT6 = BUFFER_R1&&1-KEY_EXT6  AND       ',
023 LIKE L VALUE '        KEY_EXT7 = BUFFER_R1&&1-KEY_EXT7  AND       ',
024 LIKE L VALUE '      SORT BUFFER_O3&&1.                            ',
025 LIKE L VALUE '    endif.                                          ',
026 LIKE L VALUE '  endif.                                            ',
        END   OF P2,
        BEGIN OF P3,
001 LIKE L VALUE '*************************************************** ',
002 LIKE L VALUE '   perform data2_buffer                             ',
003 LIKE L VALUE '                 tables  loc_rng                    ',
004 LIKE L VALUE '                 using   locflag_refresh            ',
005 LIKE L VALUE '                         locflag_read               ',
006 LIKE L VALUE '                         p_utype.                   ',
007 LIKE L VALUE '*************************************************** ',
008 LIKE L VALUE '  if locflag_refresh = const_on.                    ',
009 LIKE L VALUE '    REFRESH last_rang.                              ',
010 LIKE L VALUE '    clear   last_utyp.                              ',
011 LIKE L VALUE '  endif.                                            ',
012 LIKE L VALUE '  if locflag_read = const_on.                       ',
013 LIKE L VALUE '    append lines of loc_rng to last_rang.           ',
014 LIKE L VALUE '    sort last_rang.                                 ',
015 LIKE L VALUE '    last_utyp = p_utype.                            ',
016 LIKE L VALUE '  endif.                                            ',
017 LIKE L VALUE 'ENDFORM.                                            ',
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
DATA  KIND_EXI  LIKE WA_SCOD_LINENAME-KIND  VALUE 'EXI'.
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
* include 1 ------------------------------------------------------------
  REFRESH CODING.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN1.
  REPLACE '&&d' WITH SY-DATUM INTO CODING.
  append coding.
  WA_SCOD_LINENAME-MODIF = '___'.
  WA_SCOD_LINENAME-KIND  = KIND_DAT.
* > data
  LOOP AT TAB_DATYP.
    WA_SCOD_DAT___ = SUBCODE_DATA.
    DESCRIBE FIELD SUBCODE_DATA TYPE LOC_TYPE COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_DAT___.
  ENDLOOP.
* generate include 1
  DELETE   REPORT NAME_PROGRAM1.
  INSERT   REPORT NAME_PROGRAM1  FROM CODING.
  GENERATE REPORT NAME_PROGRAM1.
* include 2 ------------------------------------------------------------
  REFRESH CODING.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN2.
  REPLACE '&&d' WITH SY-DATUM INTO CODING.
  append coding.
* > buffer forms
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
* buffer routine
  WA_SCOD_LINENAME-MODIF = '-P3'.
  WA_SCOD_BUF-P3 = SUBCODE_BUF-P3.
  DESCRIBE FIELD SUBCODE_BUF-P3 TYPE    LOC_TYPE
                             COMPONENTS NUMBER_LINES.
  DESCRIBE TABLE CODING LINES LOC_LINES.
  PERFORM APPEND_LINES USING WA_SCOD_BUF-P3.
* existence check
  WA_SCOD_LINENAME-KIND  = KIND_EXI.
  WA_SCOD_LINENAME-MODIF = '-P1'.
  WA_SCOD_EXI-P1 = SUBCODE_EXI-P1.
  DESCRIBE TABLE CODING LINES LOC_LINES.
  CLEAR NUMBER_LINES.
  DESCRIBE FIELD SUBCODE_EXI-P1 TYPE    LOC_TYPE
                                COMPONENTS NUMBER_LINES.
  PERFORM APPEND_LINES USING WA_SCOD_BUF-P1.
  WA_SCOD_LINENAME-MODIF = '-P2'.
  LOOP AT TAB_DATYP.
    WA_SCOD_EXI-P2 = SUBCODE_EXI-P2.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_EXI-P2 TYPE    LOC_TYPE
                                  COMPONENTS NUMBER_LINES.
    DESCRIBE TABLE CODING LINES LOC_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_EXI-P2.
  ENDLOOP.
  APPEND SUBCODE_EXI-P3 TO CODING.
* generate include 2
  DELETE   REPORT NAME_PROGRAM2.
  INSERT   REPORT NAME_PROGRAM2  FROM CODING.
  GENERATE REPORT NAME_PROGRAM2.
* include 3 ------------------------------------------------------------
  REFRESH CODING.
  CODING = SUBROUTINE_CODE-PROGRAM_BEGIN3.
  REPLACE '&&d' WITH SY-DATUM INTO CODING.
  append coding.
* > update forms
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
*   select from db
    WA_SCOD_RELSDB = SUBCODE_RELSDB.
    WA_SCOD_LINENAME-MODIF = 'sdb'.
    CLEAR NUMBER_LINES.
    DESCRIBE FIELD SUBCODE_RELSDB TYPE    LOC_TYPE
                                          COMPONENTS NUMBER_LINES.
    DESCRIBE TABLE CODING LINES LOC_LINES.
    PERFORM APPEND_LINES USING WA_SCOD_RELSDB.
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
* generate include 2
  DELETE   REPORT NAME_PROGRAM3.
  INSERT   REPORT NAME_PROGRAM3  FROM CODING.
  GENERATE REPORT NAME_PROGRAM3.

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

FORM TADIR_UPDATE USING P_NAME.
  CONSTANTS: BEGIN OF CONST_TADIR,
               PGMID       LIKE TADIR-PGMID       VALUE 'R3TR',
               OBJECT      LIKE TADIR-OBJECT      VALUE 'PROG',
               GENFLAG     LIKE TADIR-GENFLAG     VALUE 'X',
             END   OF CONST_TADIR.
  SELECT SINGLE * FROM TADIR  WHERE  PGMID  = CONST_TADIR-PGMID
                              AND  OBJECT   = CONST_TADIR-OBJECT
                              AND  OBJ_NAME = P_NAME.
  TADIR-GENFLAG  = CONST_TADIR-GENFLAG.
  TADIR-OBJ_NAME = P_NAME.
  UPDATE TADIR.
ENDFORM.
