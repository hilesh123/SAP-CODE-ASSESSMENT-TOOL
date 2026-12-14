REPORT YIDAGEN2.
*
DATA L(72) TYPE C.
* YIORG : General ------------------------------------------------------
DATA: BEGIN OF YIORG,
001 LIKE L VALUE
      'report yiorg&&1 message-id YI.  "> IDA:Generated Report . &&d <',
002 LIKE L VALUE '*--------------------------------------------------*',
003 LIKE L VALUE '* IDA: Fill Admin Table Original Data Type &&1     *',
004 LIKE L VALUE '*--------------------------------------------------*',
005 LIKE L VALUE 'include yidacons.',
006 LIKE L VALUE 'include yidadata.',
007 LIKE L VALUE 'include yidamacr.',
008 LIKE L VALUE 'include yidaotab.',
009 LIKE L VALUE '* data definition &&1 ------------------------------',
010 LIKE L VALUE '  parameters: s_rese, "resetswitch: deletes all data',
011 LIKE L VALUE '              s_1cln no-display default space,      ',
012 LIKE L VALUE '              s_prot no-display.                    ',
013 LIKE L VALUE '  data tab1_key like yis_key&&1.                    ',
014 LIKE L VALUE '  data tab1_dat like yis_orgflg.                    ',
015 LIKE L VALUE '  data tab1 like yit_o1&&1 occurs 0                 ',
016 LIKE L VALUE '                                  with header line. ',
017 LIKE L VALUE '  data tabdet like yit_o2&&1 occurs 0               ',
018 LIKE L VALUE '                                  with header line. ',
019 LIKE L VALUE '  data tablan like yit_o3&&1 occurs 0               ',
020 LIKE L VALUE '                                  with header line. ',
021 LIKE L VALUE '  data tabref like yit_r1&&11 occurs 0              ',
022 LIKE L VALUE '                                  with header line. ',
023 LIKE L VALUE '  data tab2  like tab1  occurs 0  with header line. ',
024 LIKE L VALUE '  data tab2i like tab1  occurs 0 with header line.  ',
025 LIKE L VALUE '  data tab2u like tab1  occurs 0 with header line.  ',
026 LIKE L VALUE '  ranges: r_client    for t000-mandt,               ',
027 LIKE L VALUE '          r_langu     for sy-langu,                 ',
028 LIKE L VALUE '          r_ext2_all  for yit_o1&&1-key_ext2.       ',
029 LIKE L VALUE '* main programm start >>>===========================',
030 LIKE L VALUE 'perform extern_actualize      using s_1cln s_prot.  ',
031 LIKE L VALUE 'perform extern_actualize_text using s_1cln s_prot.  ',
032 LIKE L VALUE 'leave program.                                      ',
033 LIKE L VALUE '* main programm end   <<<===========================',
034 LIKE L VALUE '* Form extern_actualize ----------------------------',
035 LIKE L VALUE 'Form extern_actualize  using   p_1clnt  type c      ',
036 LIKE L VALUE '                               p_prot  type c.      ',
037 LIKE L VALUE '* specific: read data table                         ',
038 LIKE L VALUE '  perform read_original_data using p_1clnt.         ',
039 LIKE L VALUE '  check not r_client[] is initial.  "<========(EXIT)',
040 LIKE L VALUE '* read admin table                                  ',
041 LIKE L VALUE '  if p_1clnt = space.                               ',
042 LIKE L VALUE '    select * from yit_o1&&1 client specified        ',
043 LIKE L VALUE '      into table tab2  where key_ext2 in r_ext2_all.',
044 LIKE L VALUE '  else.                                             ',
045 LIKE L VALUE '    select * from yit_o1&&1                         ',
046 LIKE L VALUE '      into table tab2  where key_ext2 in r_ext2_all.',
047 LIKE L VALUE '  endif.                                            ',
048 LIKE L VALUE '* new original data of type &&1 ?                   ',
049 LIKE L VALUE '  sort: tab1, tab2.                                 ',
050 LIKE L VALUE '  loop at tab1.                                     ',
051 LIKE L VALUE '    tab1_key = tab1.                                ',
052 LIKE L VALUE '    read table tab2 with key tab1_key binary search.',
053 LIKE L VALUE '    if sy-subrc <> 0.                               ',
054 LIKE L VALUE '      clear tab2i.                                  ',
055 LIKE L VALUE '      move-corresponding tab1 to tab2i.             ',
056 LIKE L VALUE '      tab2i-flgnus = const_on.                      ',
057 LIKE L VALUE '      append tab2i.                                 ',
058 LIKE L VALUE '    else.                                           ',
059 LIKE L VALUE '      if not tab2-flgnex is initial.                ',
060 LIKE L VALUE '        clear tab2-flgnex.                          ',
061 LIKE L VALUE '        tab2u = tab2.                               ',
062 LIKE L VALUE '        append tab2u.                               ',
063 LIKE L VALUE '      endif.                                        ',
064 LIKE L VALUE '    endif.                                          ',
065 LIKE L VALUE '  endloop.                                          ',
066 LIKE L VALUE '* deleted original data of type &&1 ?               ',
067 LIKE L VALUE '  data: loc_tabix like sy-tabix.                    ',
068 LIKE L VALUE '  loop at tab2 into tab2u.                          ',
069 LIKE L VALUE '    tab1_key = tab2u.                               ',
070 LIKE L VALUE '    read table tab1 with key tab1_key binary search.',
071 LIKE L VALUE '    if sy-subrc <> 0.                               ',
072 LIKE L VALUE '      tab2u-flgnex = const_on.                      ',
073 LIKE L VALUE '      append tab2u.                                 ',
074 LIKE L VALUE '    else.                                           ',
075 LIKE L VALUE '      if tab2u-flgnex <> space.                     ',
076 LIKE L VALUE '        tab2u-flgnex = space.                       ',
077 LIKE L VALUE '        append tab2u.                               ',
078 LIKE L VALUE '      endif.                                        ',
079 LIKE L VALUE '    endif.                                          ',
080 LIKE L VALUE '  endloop.                                          ',
081 LIKE L VALUE '* insert new entries in admin table                 ',
082 LIKE L VALUE '  if not tab2i[] is initial.                        ',
083 LIKE L VALUE '    insert yit_o1&&1 client specified               ',
084 LIKE L VALUE '                    from table tab2i.               ',
085 LIKE L VALUE '    if sy-subrc = 0.                                ',
086 LIKE L VALUE '      perform pli using const_yit_o1&&1             ',
087 LIKE L VALUE '                        const_modif-insert          ',
088 LIKE L VALUE '                        sy-dbcnt                    ',
089 LIKE L VALUE '                        p_prot.                     ',
090 LIKE L VALUE '    else.                                           ',
091 LIKE L VALUE '      perform pli using const_yit_o1&&1             ',
092 LIKE L VALUE '                        const_modif-insert          ',
093 LIKE L VALUE '                        const_failed                ',
094 LIKE L VALUE '                        p_prot.                     ',
095 LIKE L VALUE '    endif.                                          ',
096 LIKE L VALUE '  else.                                             ',
097 LIKE L VALUE '    perform pli using const_yit_o1&&1               ',
098 LIKE L VALUE '            const_modif-insert const_noread p_prot. ',
099 LIKE L VALUE '    perform pli using const_yit_o2&&1               ',
100 LIKE L VALUE '            const_modif-insert const_noread p_prot. ',
101 LIKE L VALUE '  endif.                                            ',
102 LIKE L VALUE '* modify changed entries in admin table             ',
103 LIKE L VALUE '  if not tab2u[] is initial.                        ',
104 LIKE L VALUE '    update yit_o1&&1 client specified               ',
105 LIKE L VALUE '                    from table tab2u.               ',
106 LIKE L VALUE '    if sy-subrc = 0.                                ',
107 LIKE L VALUE '      perform pli using const_yit_o1&&1             ',
108 LIKE L VALUE '             const_modif-change sy-dbcnt p_prot.    ',
109 LIKE L VALUE '    else.                                           ',
110 LIKE L VALUE '      perform pli using const_yit_o1&&1             ',
111 LIKE L VALUE '             const_modif-change const_failed p_prot.',
112 LIKE L VALUE '    endif.                                          ',
113 LIKE L VALUE '  else.                                             ',
114 LIKE L VALUE '    perform pli using const_yit_o1&&1               ',
115 LIKE L VALUE '             const_modif-change const_noread p_prot.',
116 LIKE L VALUE '  endif.                                            ',
117 LIKE L VALUE '  free: tab2i, tab2u, tab2.                         ',
118 LIKE L VALUE '  perform export_tprot_to_memory using p_prot.      ',
119 LIKE L VALUE '* delete not used (referenced) data objects         ',
120 LIKE L VALUE '  if p_1clnt = space.                               ',
121 LIKE L VALUE '    select * from yit_r1&&11 client specified       ',
122 LIKE L VALUE '     into table tabref where key_ext2 in r_ext2_all.',
123 LIKE L VALUE '    select * from yit_o1&&1  client specified       ',
124 LIKE L VALUE '     into table tab2   where flgnex <> space.       ',
125 LIKE L VALUE '  else.                                             ',
126 LIKE L VALUE '    select * from yit_r1&&11  into table tabref     ',
127 LIKE L VALUE '     where key_ext2 in r_ext2_all.                  ',
128 LIKE L VALUE '    select * from yit_o1&&1  into table tab2        ',
129 LIKE L VALUE '     where flgnex <> space and flglck = space.      ',
130 LIKE L VALUE '  endif.                                            ',
131 LIKE L VALUE '  loop at tabref.                                   ',
132 LIKE L VALUE '    read table tab2 with key tabref.                ',
133 LIKE L VALUE '    check sy-subrc is initial.                      ',
134 LIKE L VALUE '    delete tab2 index sy-tabix.                     ',
135 LIKE L VALUE '  endloop.                                          ',
136 LIKE L VALUE '  check not tab2[] is initial.                      ',
137 LIKE L VALUE '  delete yit_o1&&1 client specified from table tab2.',
138 LIKE L VALUE '  delete yit_o2&&1 client specified from table tab2.',
139 LIKE L VALUE '  delete yit_o3&&1 client specified from table tab2.',
140 LIKE L VALUE 'endForm. "extern_actualize                          ',
141 LIKE L VALUE '* Form build_Up_Admin ------------------------------',
142 LIKE L VALUE 'Form Build_Up_Admin.                                ',
143 LIKE L VALUE '  sort tab1.                                        ',
144 LIKE L VALUE '  delete adjacent duplicates from tab1.             ',
145 LIKE L VALUE '  loop at tab1.                                     ',
146 LIKE L VALUE '    move-corresponding tab1_dat to tab1.            ',
147 LIKE L VALUE '    modify tab1.                                    ',
148 LIKE L VALUE '  endloop.                                          ',
149 LIKE L VALUE 'endform. "build_Up_Admin                            ',
150 LIKE L VALUE '* Form range_client ------------------------------  ',
151 LIKE L VALUE 'Form range_client using p_1clnt type c.             ',
152 LIKE L VALUE '  tables: yit_omdt.                                 ',
153 LIKE L VALUE '  clear r_client. refresh r_client.                 ',
154 LIKE L VALUE '  r_client-sign   = const_range_init-sign.          ',
155 LIKE L VALUE '  r_client-option = const_range_init-option.        ',
156 LIKE L VALUE '  if p_1clnt = space.                               ',
157 LIKE L VALUE '    select clnt from yit_omdt into r_client-low     ',
158 LIKE L VALUE '                        where clnt <> space.        ',
159 LIKE L VALUE '      append r_client.                              ',
160 LIKE L VALUE '    endselect.                                      ',
161 LIKE L VALUE '  else.                                             ',
162 LIKE L VALUE '    select clnt from yit_omdt into r_client-low     ',
163 LIKE L VALUE '                        where clnt = sy-mandt.      ',
164 LIKE L VALUE '      append r_client.                              ',
165 LIKE L VALUE '    endselect.                                      ',
166 LIKE L VALUE '  endif.                                            ',
167 LIKE L VALUE 'endform. "range_client                              ',
168 LIKE L VALUE '* Form range_langu  ------------------------------  ',
169 LIKE L VALUE 'Form range_langu.                                   ',
170 LIKE L VALUE '  perform system_languages_read.                    ',
171 LIKE L VALUE '  clear r_langu.                                    ',
172 LIKE L VALUE '  r_langu-sign   = const_range_init-sign.           ',
173 LIKE L VALUE '  r_langu-option = const_range_init-option.         ',
174 LIKE L VALUE '  loop at ides_languages into r_langu-low.          ',
175 LIKE L VALUE '    append r_langu.                                 ',
176 LIKE L VALUE '  endloop.                                          ',
177 LIKE L VALUE 'endform. "range_langu                               ',
178 LIKE L VALUE '* Form pli  --------------------------------------  ',
179 LIKE L VALUE 'data: begin of tprot occurs 0,                      ',
180 LIKE L VALUE '        line(80) type c,                            ',
181 LIKE L VALUE '      end   of tprot.                               ',
182 LIKE L VALUE 'form pli using p_tab p_modif p_count p_prot.        ',
183 LIKE L VALUE '  if p_prot = CONST_W.                              ',
184 LIKE L VALUE '    new-line.                                       ',
185 LIKE L VALUE '    write 2     p_tab.                              ',
186 LIKE L VALUE '    write 13    p_modif.                            ',
187 LIKE L VALUE '    write 15(6) p_count.                            ',
188 LIKE L VALUE '  elseif p_prot = CONST_T.                          ',
189 LIKE L VALUE '    clear            tprot-line.                    ',
190 LIKE L VALUE '    tprot-line+0      = p_tab.                      ',
191 LIKE L VALUE '    tprot-line+15     = p_modif.                    ',
192 LIKE L VALUE '    tprot-line+17(6)  = p_count.                    ',
193 LIKE L VALUE '    append           tprot.                         ',
194 LIKE L VALUE '  endif.                                            ',
195 LIKE L VALUE 'endform.                                            ',
196 LIKE L VALUE 'form export_tprot_to_memory using p_prot type c.    ',
197 LIKE L VALUE '  check p_prot = CONST_T.                           ',
198 LIKE L VALUE '  export tprot to memory.                           ',
199 LIKE L VALUE '  refresh tprot. clear tprot.                       ',
200 LIKE L VALUE 'endform. "export_tprot_to_memory                    ',
201 LIKE L VALUE '* Form actualize_text ------------------------------',
202 LIKE L VALUE 'Form extern_actualize_text using p_1clnt type c     ',
203 LIKE L VALUE '                                 p_prot  type c.    ',
204 LIKE L VALUE '  perform read_original_text using p_1clnt.         ',
205 LIKE L VALUE '  check not r_client[] is initial.  "<========(EXIT)',
206 LIKE L VALUE '  if p_1clnt = space.                               ',
207 LIKE L VALUE '    delete from yit_o3&&1 client specified          ',
208 LIKE L VALUE '                where  key_ext2 in r_ext2_all.      ',
209 LIKE L VALUE '  else.                                             ',
210 LIKE L VALUE '    delete from yit_o3&&1                           ',
211 LIKE L VALUE '                where  key_ext2 in r_ext2_all.      ',
212 LIKE L VALUE '  endif.                                            ',
213 LIKE L VALUE '  insert yit_o3&&1 client specified                 ',
214 LIKE L VALUE '                   from table tablan.               ',
215 LIKE L VALUE '  perform pli using const_yit_o3&&1                 ',
216 LIKE L VALUE '         const_modif-insert sy-dbcnt p_prot.        ',
217 LIKE L VALUE '  perform export_tprot_to_memory using p_prot.      ',
218 LIKE L VALUE 'endForm. "extern_actualize_text                     ',
219 LIKE L VALUE '* Form extern_actualize_text_noprot ----------------',
220 LIKE L VALUE 'Form extern_actualize_text_noprot.                  ',
221 LIKE L VALUE ' perform extern_actualize_text using const_on space.',
222 LIKE L VALUE 'endForm. "extern_actualize_text_noprot.             ',
223 LIKE L VALUE '*                                                   ',
224 LIKE L VALUE 'include yidagen2_&&1.                               ',
225 LIKE L VALUE 'include yidaform.                                   ',
226 LIKE L VALUE '*                                                   ',
      END   OF YIORG.
DATA  WA_YIORG LIKE YIORG.

* DATA =================================================================

DATA: BEGIN OF INFO_REPORT,
             DEVCLASS    LIKE TADIR-DEVCLASS    VALUE '$TMP',
             AUTHOR      LIKE TADIR-AUTHOR      VALUE 'STADEL',
             MASTERLANG  LIKE TADIR-MASTERLANG  VALUE 'D',
      END   OF INFO_REPORT.
* name of coding work area part 2 YIORG-Reports
DATA: BEGIN OF NAME_YIORG_PART2,
        YIORG(6) TYPE C VALUE 'YIORG_',
        DTYPE(3) TYPE C,
      END   OF NAME_YIORG_PART2.
* name of YIORG-Report
DATA: BEGIN OF NAME_YIORG_REPORT,
        YIORG(5) TYPE C VALUE 'YIORG',
        DTYPE(3) TYPE C,
      END   OF NAME_YIORG_REPORT.
* coding table
DATA: BEGIN OF CODING OCCURS 0,
        LINE LIKE L,
      end   of coding.
* others
TABLES: YIT_DATYP.
TABLES: TADIR.
DATA    TAB_DATYP LIKE YIT_DATYP OCCURS 0 WITH HEADER LINE.
DATA    NUMBER_LINES  LIKE SY-TABIX.
DATA    CODING_LENGTH LIKE SY-TABIX.
FIELD-SYMBOLS: <FS>.
DATA  LOC_TYPE.

* YIORG  main programm =================================================

* determine data types
  SELECT * FROM YIT_DATYP INTO TABLE TAB_DATYP.
  SORT TAB_DATYP BY DATYP.
* build reports
  REPLACE '&&d' WITH SY-DATUM INTO YIORG-001.
  LOOP AT TAB_DATYP.
    REFRESH CODING.
*   general coding
    WA_YIORG = YIORG.
    DESCRIBE FIELD YIORG TYPE LOC_TYPE COMPONENTS NUMBER_LINES.
    PERFORM APPEND_LINES USING WA_YIORG 'wa_yiorg'.
*   data type specific coding        --> eigene includes yidagen2_&&1
"   CLEAR WA_YIORG.
"   NAME_YIORG_PART2-DTYPE = TAB_DATYP-DATYP.
"   ASSIGN (NAME_YIORG_PART2) TO <FS>.
"   MOVE <FS> TO WA_YIORG.
"   DESCRIBE FIELD <FS> TYPE LOC_TYPE COMPONENTS NUMBER_LINES.
"   PERFORM APPEND_LINES USING WA_YIORG NAME_YIORG_PART2.
*   generate report
    NAME_YIORG_REPORT-DTYPE = TAB_DATYP-DATYP.
    DELETE   REPORT NAME_YIORG_REPORT.
    INSERT   REPORT NAME_YIORG_REPORT FROM CODING.
    GENERATE REPORT NAME_YIORG_REPORT.
    PERFORM TADIR_UPDATE USING NAME_YIORG_REPORT.
  ENDLOOP.
*

* General Forms ========================================================

FORM APPEND_LINES USING CODING_WORKAREA NAME_WORKAREA.
  DATA LOC_LINENAME(40)  TYPE C.
  DATA LOC_LINENUMBER(3) TYPE N.
  DATA LOC_SEPER         TYPE C VALUE '-'.
  CLEAR SY-SUBRC.
  WHILE SY-SUBRC IS INITIAL.
    REPLACE '&&1' WITH TAB_DATYP-DATYP
                  INTO CODING_WORKAREA. "
  ENDWHILE.
  DO NUMBER_LINES TIMES.
    LOC_LINENUMBER = SY-INDEX.
    CONCATENATE NAME_WORKAREA
                LOC_SEPER
                LOC_LINENUMBER
           INTO LOC_LINENAME.
    ASSIGN (LOC_LINENAME) TO <FS>.
    APPEND <FS> TO CODING.
  ENDDO.
ENDFORM.

FORM TADIR_UPDATE USING REP_NAME.
  CONSTANTS: BEGIN OF CONST_TADIR,
               PGMID       LIKE TADIR-PGMID       VALUE 'R3TR',
               OBJECT      LIKE TADIR-OBJECT      VALUE 'PROG',
               GENFLAG     LIKE TADIR-GENFLAG     VALUE 'X',
             END   OF CONST_TADIR.
  IF TADIR IS INITIAL.
    SELECT SINGLE * FROM TADIR  WHERE  PGMID  = CONST_TADIR-PGMID
                                AND  OBJECT   = CONST_TADIR-OBJECT
                                AND  OBJ_NAME = SY-REPID.
  ELSE.
    CLEAR SY-SUBRC.
  ENDIF.
  CHECK SY-SUBRC IS INITIAL.
  TADIR-GENFLAG  = CONST_TADIR-GENFLAG.
  TADIR-OBJ_NAME = REP_NAME.
  UPDATE TADIR.
  CHECK NOT SY-SUBRC IS INITIAL.
  INSERT TADIR.
ENDFORM.
