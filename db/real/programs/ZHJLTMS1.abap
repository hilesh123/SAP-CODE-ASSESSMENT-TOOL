REPORT rsts0043 LINE-SIZE 132 MESSAGE-ID ts.
*
* Konsistenzcheck Filesystem <-> TemSe, if rspo/store_location=G or L
* Copyright 1996, 1997 1998 SAP AG                  Autor HJ Lattrell
*
* development name rststms1, release name rsts0043 rel 4.6
* internal name zhjltms1 (-> uk)
*
* Anpassung an ABAP 2.1 M glichkeiten...
*
* 01.10.1998 Kleinschreibung entfernt. Wir erwarten wie bisher, dass
* Die Directorynamen in Grossbuchstaben erscheinen.
* Falls nicht, muss SAMBA umkonfiguriert werden.
*
* 05.10.1998 keine Ausgabe nach dev_TemSe mehr, nur noch Listausgabe der
* geloeschten Dateien bzw direktes L schen.
*
*
PARAMETER: client       DEFAULT sy-mandt LIKE tst01-dclient,
           idi(5)       DEFAULT 'SPOOL' TYPE c,
           locat(1)     DEFAULT 'G' TYPE c,
           delflag      AS CHECKBOX DEFAULT ' '
          .
TABLES: t000, tst01.
*
DATA: dnam LIKE tst01-dname.
DATA: dpart LIKE tst01-dpart.
DATA: t_limit TYPE i, t_back TYPE i, days(1) TYPE c VALUE 7.
DATA: partfile(20) TYPE c, fil LIKE tst01-dname VALUE 'TEST0TESTIT'.
DATA: buff(550) TYPE c, process(1) TYPE c, nlen TYPE i, cmd(250) TYPE c.
DATA: etyp(2), owner(14), mode(9), group(5), errno(5), sid(3), dir(512),
      dsn(14) VALUE 'dev_TemSe    ', errmsg(128), mark(2), id(5) TYPE c.
DATA: z_time(10) TYPE p.
*
DATA: BEGIN OF msgt OCCURS 0,
        line(200) TYPE c,
      END OF msgt.
DATA: BEGIN OF outline,
        com(1),
        txt(25),
        dat LIKE sy-datum,
        tim LIKE sy-uzeit,
        sys LIKE sy-sysid,
        ops LIKE sy-opsys,
      END OF outline.
*
DATA: BEGIN OF NEWTAB OCCURS 1,
        LINE(80),
      END OF NEWTAB.
*
DATA: BEGIN OF remtab OCCURS 20,
         dir(512),
         nam(38),
      END OF remtab.
DATA: BEGIN OF xx,
           file(50),
           text(50),
           text2(50),
      END OF xx.
DATA: filemask(32) TYPE c, testmask(32) TYPE c.
DATA: globdir(512) TYPE c, locdir(512) TYPE c, tmpstr(550) TYPE c.
DATA: while_rc LIKE sy-subrc, sepa(1) TYPE c.
DATA: len(9), mtime(9) TYPE p.
DATA: count TYPE i, match TYPE i, notf TYPE i, errc TYPE i.
DATA: tcount TYPE i, tmatch TYPE i, tnotf TYPE i, terrc TYPE i.
DATA: pos TYPE i, slen TYPE i, rec TYPE i.
*
*
START-OF-SELECTION.
  outline-com = '#'.
  outline-txt = 'TemSe Dateisystempruefung'(120).
  GET TIME FIELD outline-tim.
  outline-dat = sy-datum.
  outline-sys = sy-sysid.
  outline-ops = sy-opsys.
  testmask = '&c&5.5n/&4p&.15n'.       "assume unix default
  sepa = '/'.                          "assume unix default
  IF sy-opsys = 'Windows NT'.          "#EC NOTEXT
    testmask = '&c&5.5n\&4p&.15n'.     "NT halt
    sepa = '\'.
    dsn = 'dev_TemSe.bat'.
  ENDIF.
  AUTHORITY-CHECK OBJECT 'S_ADMI_FCD'
                  ID     'S_ADMI_FCD'
                  FIELD  'SPAD'.
  IF sy-subrc <> 0.
                                       "nicht erlaubt
    AUTHORITY-CHECK OBJECT 'S_ADMI_FCD'
                    ID     'S_ADMI_FCD'
                    FIELD  'SPAR'.
    IF sy-subrc <> 0.
                                       "auch nicht erlaubt
      WRITE: / 'Ihnen fehlt die Berechtigung'(015)
           , / 'S_ADMI_FCD-S_ADMI_FCD=SPAR'
           ,   'und'(016)
           , / 'S_ADMI_FCD-S_ADMI_FCD=SPAD'.
      EXIT.
    ELSE.
      WRITE: / 'Ihnen fehlt die Berechtigung'(015)
           , / 'S_ADMI_FCD-S_ADMI_FCD=SPAD'
           ,   '. Daher wird nur im Mandanten '(017)
           ,   sy-mandt
           ,   'geprueft.'(018)
           .
      client = sy-mandt.
    ENDIF.
  ENDIF.
  CALL 'C_SAPGPARAM' ID 'NAME'  FIELD 'SAPSYSTEMNAME'
                     ID 'VALUE' FIELD sid.
  CALL 'C_SAPGPARAM' ID 'NAME'  FIELD 'rsts/files/root/G'
                     ID 'VALUE' FIELD tmpstr.
  PERFORM get_fixnam USING tmpstr CHANGING globdir.
  CALL 'C_SAPGPARAM' ID 'NAME'  FIELD 'rsts/files/root/L'
                     ID 'VALUE' FIELD tmpstr.
  PERFORM get_fixnam USING tmpstr CHANGING locdir.
  CALL 'C_SAPGPARAM' ID 'NAME'  FIELD 'rspo/store_location'
                     ID 'VALUE' FIELD mark.
  CALL 'C_SAPGPARAM' ID 'NAME'  FIELD 'rsts/filename'
                     ID 'VALUE' FIELD filemask.
  ULINE.
  WRITE: / 'Eingabeparameter:'(100)
         , '<', sy-sysid, ',', sy-opsys, ',', sy-dbsys, '>'
         , outline-dat, outline-tim.
  DETAIL.
  WRITE: / 'Mandant:'(103).
 IF client <> '*'. WRITE client.ELSE.WRITE 'alle Mandanten'(101). ENDIF.
  WRITE: / 'Objekte:'(121).
  IF idi <> '*'.
    WRITE idi.
  ELSE.
    WRITE 'SPOOL (Spool), JOBLG (JobLog)'(102).
  ENDIF.
  WRITE: / 'Speicherort:'(110), locat.
  IF locat <> 'G' and locat <> 'L'.
    WRITE: / 'nur Speicherort L oder G erlaubt.'(111).
    EXIT.
  ENDIF.
  WRITE: / 'Loeschen:'(112).
  IF delflag = 'X'.
    WRITE: 'Ja'(113).
  ELSE.
    WRITE: 'Nein'(114).
  ENDIF.
*
  ULINE.
  WRITE: / 'Speicherort aus Profile:'(130), mark.
  WRITE: / 'Dateimaske:'(106), filemask.
  testmask+7(1) = sepa.
  WRITE: '- Testmaske:'(107), testmask.
  IF filemask <> testmask.
    WRITE: / 'Dateimaske passt nicht zu Testmaske (rsts/filename)'(108),
             'keine Auswertung moeglich.'(109).
    EXIT.
  ENDIF.
  IF locat = 'G'.
    nlen = strlen( globdir ).
    WRITE: / 'Global Verzeichnis'(104), AT (nlen) globdir.
  ELSE.
    nlen = strlen( locdir ).
    WRITE: / 'Local Verzeichnis'(105), AT (nlen) locdir.
  ENDIF.
  SUMMARY.
*
*--------------------------------------------------------------------
  partfile = '0001'.
  partfile+4 = fil+5.
  t_back = days * 24 * 3600.           "7 days in seconds
  PERFORM l2.                          "create testobject
  PERFORM l1 USING z_time.             "fetch mtime
  t_limit = z_time - t_back.       "process only files older than limit
  IF t_limit < 0.
    WRITE: / 'Zeitlimit kleiner Null. Stop.'(011).
    EXIT.
  ENDIF.
  CALL FUNCTION 'RSTS_REMOVE_OBJECT'
       EXPORTING
            force         = 'X'
            name          = fil
       EXCEPTIONS
            fb_error      = 1
            fb_rsts_other = 2
            no_object     = 3
            no_permission = 4
            OTHERS        = 5.
*--------------------------------------------------------------------
*
  ULINE. ULINE.
  IF mark = 'db' and idi = 'SPOOL'.
    WRITE: / 'Keine SPOOL Pruefung bei DB Speicherung noetig.'(014).
* EXIT.
  ENDIF.
  IF idi <> '*'.
    id = idi.
  ENDIF.
*
* wir wissen nicht was vorher war, also erstmal finish read.
  CALL 'C_DIR_READ_FINISH' ID 'ERRNO'  FIELD errno
                           ID 'ERRMSG' FIELD errmsg.
  REFRESH remtab.
  tcount = tmatch = tnotf = terrc = 0.
  IF client = '*'.
    SELECT * FROM t000.
      client = t000-mandt.
      IF idi = '*'.
        id = 'SPOOL'.
        PERFORM check_it.
        terrc = terrc + errc. tcount = tcount + count.
        tmatch = tmatch + match. tnotf = tnotf + notf.
*       id = 'spool'.
*       PERFORM check_it.
*       terrc = terrc + errc. tcount = tcount + count.
*       tmatch = tmatch + match. tnotf = tnotf + notf.
        id = 'JOBLG'.
        PERFORM check_it.
        terrc = terrc + errc. tcount = tcount + count.
        tmatch = tmatch + match. tnotf = tnotf + notf.
*       id = 'joblg'.
*        PERFORM check_it.
*       terrc = terrc + errc. tcount = tcount + count.
*       tmatch = tmatch + match. tnotf = tnotf + notf.
        id = 'BDCLG'.
        PERFORM check_it.
        terrc = terrc + errc. tcount = tcount + count.
        tmatch = tmatch + match. tnotf = tnotf + notf.
*       id = 'bdclg'.
*       PERFORM check_it.
*       terrc = terrc + errc. tcount = tcount + count.
*       tmatch = tmatch + match. tnotf = tnotf + notf.
      ELSE.
        PERFORM check_it.
        terrc = terrc + errc. tcount = tcount + count.
        tmatch = tmatch + match. tnotf = tnotf + notf.
      ENDIF.
    ENDSELECT.
  ELSE.
    IF idi = '*'.
      id = 'SPOOL'.
      PERFORM check_it.
      terrc = terrc + errc. tcount = tcount + count.
      tmatch = tmatch + match. tnotf = tnotf + notf.
*   id = 'spool'.
*   PERFORM check_it.
*   terrc = terrc + errc. tcount = tcount + count.
*   tmatch = tmatch + match. tnotf = tnotf + notf.
      id = 'JOBLG'.
      PERFORM check_it.
      terrc = terrc + errc. tcount = tcount + count.
      tmatch = tmatch + match. tnotf = tnotf + notf.
*   id = 'joblg'.
*   PERFORM check_it.
*   terrc = terrc + errc. tcount = tcount + count.
*   tmatch = tmatch + match. tnotf = tnotf + notf.
      id = 'BDCLG'.
      PERFORM check_it.
      terrc = terrc + errc. tcount = tcount + count.
      tmatch = tmatch + match. tnotf = tnotf + notf.
*   id = 'bdclg'.
*   PERFORM check_it.
*   terrc = terrc + errc. tcount = tcount + count.
*   tmatch = tmatch + match. tnotf = tnotf + notf.
    ELSE.
      PERFORM check_it.
      terrc = terrc + errc. tcount = tcount + count.
      tmatch = tmatch + match. tnotf = tnotf + notf.
    ENDIF.
  ENDIF.
  ULINE. DETAIL.
  WRITE: / tcount, 'Dateien gefunden.'(003)
         , terrc,  'fehlerhafte Namen.'(004).
  WRITE: / tnotf,  'nicht in TST01.  '(005)
         , tmatch, 'in TST01 gefunden.'(006).
  ULINE.
  IF rec > 0.
    IF delflag = 'X'.
      WRITE: / 'geloeschte Dateien:'(009).
      WRITE: / '-------------------'.  "#ec notext
      LOOP AT remtab.
        CONDENSE remtab.
        REPLACE ' ' WITH sepa INTO remtab.
        WRITE: / remtab.
      ENDLOOP.
    ENDIF.
  ENDIF.
  ULINE.
  GET TIME FIELD outline-tim.
  SUMMARY.
  WRITE: / '--- Report beendet ---'(123), outline-tim.
  EXIT.
*-----------------------------------------------------------------------
*-----------------------------------------------------------------------
*
*
FORM check_it.
  DATA: off TYPE i, tname(38) TYPE c, orig_rc LIKE sy-subrc.
*
  CLEAR dir.
  group = 'OTHER'.
  count = match = notf = errc = 0.
  MOVE id TO dnam+0(5).
  IF locat = 'G'.
    dir = globdir.
  ELSE.
    dir = locdir.
  ENDIF.
  off = strlen( dir ).
  dir+off = client.
  off = off + STRLEN( client ).
  dir+off = id.
  off = off + STRLEN( id ).
*
  ULINE.
  DETAIL.
  nlen = strlen( dir ).
  WRITE: / 'Pruefe Pfadname:'(008), AT (nlen) dir.
                                       "uline. uline.
  SUMMARY.
*
  CALL 'C_DIR_READ_START' ID 'DIR'    FIELD dir
                          ID 'FILE'   FIELD xx-file
                          ID 'GROUP'  FIELD group
                          ID 'ERRNO'  FIELD errno
                          ID 'ERRMSG' FIELD errmsg.
  IF sy-subrc <> 0.
    WRITE: / 'DIR_READ_START sy-subrc / errno ='(124)
           , sy-subrc, '/',errno.
    WRITE: errmsg(60).
    ULINE.
    EXIT.
  ENDIF.
  while_rc = 0.
*
  WHILE while_rc = 0.
    CLEAR xx. CLEAR buff. CLEAR off. CLEAR process. CLEAR etyp.
    CALL 'C_DIR_READ_NEXT' ID 'TYPE'   FIELD etyp
                           ID 'NAME'   FIELD xx-file
*                        ID 'LEN'    FIELD len
*                        ID 'OWNER'  FIELD owner
                           ID 'MTIME'  FIELD mtime
*                        ID 'MODE'   FIELD mode
                           ID 'ERRNO'  FIELD errno
                           ID 'ERRMSG' FIELD errmsg.
    orig_rc = while_rc = sy-subrc.
    CASE while_rc.
      WHEN '0'.                        "entry found
      WHEN '1'.                        "End of entries
        EXIT.                          "leave while loop
      WHEN '2'.                        "not used
        EXIT.                          "leave while loop
      WHEN '3'.                        "internal error
        EXIT.                          "leave while loop
      WHEN '4'.                        "name truncated
        EXIT.                          "leave while loop
      WHEN '5'.      "only name is valid, internal / stat error
        while_rc = 0.  ".. via SAMBA not accessible, error ignored
      WHEN OTHERS.
        EXIT.                          "should not occur
    ENDCASE.
    IF etyp = 'fi'.
      IF sy-opsys = 'Windows NT'.
        MOVE 'DEL ' TO buff.
        off = off + 4.
      ELSE.
        MOVE 'rm ' TO buff.
        off = off + 3.
      ENDIF.
      MOVE dir TO buff+off.
      off = off + STRLEN( dir ).
      MOVE sepa TO buff+off.
      off = off + 1.
      count = count + 1.
      MOVE xx-file+4 TO dnam+5(15).
      PERFORM testfn.
      IF process = 1.
        MOVE xx-file+0(4) TO dpart.
      ELSE.  "the name is no valid TemSe object name, log with no delete
        xx-text = '<- Kein TemSe Dateiname.'(001). CONDENSE xx.
        WRITE: / xx. errc = errc + 1.
        process = 0.
      ENDIF.
*   write: count, dnam, xx-file.
      IF process = 1.
        SELECT SINGLE * FROM tst01 CLIENT SPECIFIED
                        WHERE dclient = client
                        AND dname = dnam
                        AND dpart = dpart.
        IF sy-subrc <> 0.
          notf = notf + 1.
          buff+off = xx-file.
          slen = strlen( buff ).
          REFRESH msgt. CLEAR cmd.
          cmd = buff.
          IF delflag = 'X' and mtime < t_limit.
            CALL 'SYSTEM' ID 'COMMAND' FIELD cmd
                          ID 'TAB'     FIELD msgt-*sys*.
            xx-text2 = 'Datei gel scht.'(007).
            remtab-dir = dir.
            remtab-nam = xx-file.
            APPEND remtab.
          ENDIF.
          xx-text = 'nicht in TST01 gefunden.'(002).
          IF DELFLAG = ' ' AND MTIME < T_LIMIT.
            XX-TEXT2 = 'Wird gel scht.'.
          ENDIF.
          CONDENSE xx.                 "no-gaps.
          WRITE: / xx.
        ELSE.
          match = match + 1.
        ENDIF.
      ENDIF.                           "process = 1.
    ENDIF.
    IF etyp = 'di'.
      xx-text = '<- ist ein Verzeichnis'(010). CONDENSE xx.
      WRITE: / xx.
    ENDIF.
    IF etyp = '? '.
      xx-text = '<- Dateityp unbekannt'(131). CONDENSE xx.
      WRITE: / xx.
    ENDIF.
  ENDWHILE.
*
  IF while_rc > 1.
    WRITE: / 'DIR_READ_NEXT sy-subrc / errno ='(125)
           , while_rc, '/',errno.
    WRITE: errmsg(60).
  ENDIF.
*
  CALL 'C_DIR_READ_FINISH' ID 'ERRNO'  FIELD errno
                           ID 'ERRMSG' FIELD errmsg.
ENDFORM.                               "checkit
*----------------------------------------------------------------------
*
FORM get_fixnam USING str CHANGING dir_p.
  DATA: gpos TYPE i.
  sy-fdpos = 0.
  IF str cs '&'.
    dir_p = str(sy-fdpos).
  ELSE.
    dir_p = str.
  ENDIF.
ENDFORM.                               "get_fixnam
*----------------------------------------------------------------------
*
FORM testfn.
  DATA: len TYPE i.
*
  process = 0.
  len = strlen( xx-file ).
  CASE id.
    WHEN 'SPOOL'.
      IF len = 9 and xx-file co '0123456789 '.
        process = 1.
      ENDIF.
      IF len = 14 and xx-file co '0123456789 '.
        process = 1.
      ENDIF.
    WHEN 'JOBLG'.
      IF len = 19 and xx-file co '0123456789X '.
        process = 1.
        IF xx-file+4(1) = 'X' and xx-file+13(1) ='X'.
          process = 1.
        ELSE.
          process = 0.
        ENDIF.
      ELSE.
        process = 0.
      ENDIF.
    WHEN 'BDCLG'.
      IF len = 19 and xx-file co '0123456789 '.
        process = 1.
*     IF xx-file+4(1) = 'X' AND xx-file+13(1) ='X'.
*       process = 1.
*     ELSE.
*       process = 0.
*     ENDIF.
      ELSE.
        process = 0.
      ENDIF.
    WHEN OTHERS.
      process = 0.
  ENDCASE.
ENDFORM.                               "testfn
*----------------------------------------------------------------------
FORM l1 USING a_time.
  DATA: x_time(10) TYPE p, fnam(128) TYPE c, gdir(256) TYPE c.
  DATA: l1off TYPE i.
*
  gdir       = globdir.
  l1off      = strlen( gdir ).
  gdir+l1off = sy-mandt.
  l1off      = strlen( gdir ).
  gdir+l1off = 'TEST0'.
  CALL 'C_DIR_READ_FINISH' ID 'ERRNO'  FIELD errno
                           ID 'ERRMSG' FIELD errmsg.
*
  CALL 'C_DIR_READ_START' ID 'DIR'    FIELD gdir
                          ID 'FILE'   FIELD fnam
                          ID 'GROUP'  FIELD group
                          ID 'ERRNO'  FIELD errno
                          ID 'ERRMSG' FIELD errmsg.
  IF sy-subrc <> 0.
    WRITE: / 'DIR_READ_START sy-subrc / errno ='(124)
           , sy-subrc, '/',errno.
    WRITE: errmsg(60).
    EXIT.
  ENDIF.
*
  WHILE sy-subrc <> 1.
    CLEAR fnam.
    CALL 'C_DIR_READ_NEXT' ID 'TYPE'   FIELD etyp
                           ID 'NAME'   FIELD fnam
*                        ID 'LEN'    FIELD len
*                        ID 'OWNER'  FIELD owner
                           ID 'MTIME'  FIELD x_time
*                        ID 'MODE'   FIELD mode
                           ID 'ERRNO'  FIELD errno
                           ID 'ERRMSG' FIELD errmsg.
    IF fnam = partfile and sy-subrc = 0.
      a_time = x_time.
    ENDIF.
  ENDWHILE.
*
  CALL 'C_DIR_READ_FINISH' ID 'ERRNO'  FIELD errno
                           ID 'ERRMSG' FIELD errmsg.
ENDFORM.
*----------------------------------------------------------------------
FORM l2.
  CALL FUNCTION 'RSTS_OPEN_WL'
       EXPORTING
            name             = fil
            path             = '&G'
       EXCEPTIONS
            fb_call_handle   = 1
            fb_error         = 2
            fb_rsts_noconv   = 3
            fb_rsts_other    = 4
            no_object        = 5
            no_permission    = 6
            enq_foreign_lock = 7
            enq_sys_fail     = 8
            enq_other        = 9
            OTHERS           = 10.
*
  CLEAR NEWTAB.
  NEWTAB-LINE = 'Test Line ................................'.
  APPEND NEWTAB.
*
  CALL FUNCTION 'RSTS_WRITE'
       EXPORTING
*         BUFFLG         = '*'
*         FBHANDLE       = 0
*         SHOWLG         = ' '
            ROWS           = 1
            STARTROW       = 1
       TABLES
            DATATAB        = NEWTAB
       EXCEPTIONS
            FB_CALL_HANDLE = 1
            FB_ERROR       = 2
            FB_RSTS_NOCONV = 3
            FB_RSTS_OTHER  = 4
            OTHERS         = 5.
*
* call function 'RSTS_WRITE_L'
*      exporting
*        buff = 'Test Line ................................' "#EC NOTEXT
*      exceptions
*           fb_call_handle = 1
*           fb_error       = 2
*           fb_rsts_noconv = 3
*           fb_rsts_other  = 4
*           others         = 5
  .
  CALL FUNCTION 'RSTS_CLOSE'
       EXCEPTIONS
            fb_call_handle = 1
            fb_error       = 2
            fb_rsts_other  = 3
            OTHERS         = 4.
ENDFORM.
