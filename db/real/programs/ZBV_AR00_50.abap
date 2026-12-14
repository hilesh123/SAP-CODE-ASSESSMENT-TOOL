
report zbv_ar00.
*
* Archivcustomizing SAP Walldorf (Main)
* Bertram Vielsack 16.07.98
*
* Bertram Vielsack 20.07.98
* Auswertung von Profile-Parametern
*
* Bertram Vielsack 23.07.98
* neue Kommando: NOTNEW, OPSYS
*
* Bertram Vielsack 27.07.98
* dbhost in Pfad f r Logdatei
* neue Kommandos DBHOST und NODBHOST
* infos zu verf gbaren Servern
*
* Bertram Vielsack 27.07.98
* upload von: ZBV_AR01,_AR02,_AR03,_AR21,_AR30,_AR40,_AR45,_AR46
* bei sy-batch = 'X'
*
* Bertram Vielsack 29.07.98
* neu ZBV_AR31
*
* Bertram Vielsack 07.08.98
* ZBV_AR31 erst ab 3.1H (zu 3.1G gibt es noch keinen Spoolpfad)
*
* Bertram Vielsack 11.08.98
* Ermittlung master f r Training und Kommando MASTER
*
* Bertram Vielsack 01.09.98
* Ermittlung codepage
*
* Bertram Vielsack 30.09.98
* Anpassung an neues Customizing Tabellen CREP*
*
* Bertram Vielsack 01.10.98
* Fehler in check_table_exists korrigiert
*
* Bertram Vielsack 16.03.99
* Syntax Rel. 2.1 ('SXPG_PROFILE_PARAMETER_GET' nicht verwenden)
*
* Bertram Vielsack 22.07.99/26.07.99
* Workarround (NEW-PAGE PRINT ON ..), siehe VER02502
*
* Bertram Vielsack 10.07.99
* Neue Variable ShHost f r unqualifizierten HOST
*
* Bertram Vielsack 01.08.00
* Neue Variante f r Unicode
*
* Bertram Vielsack 16.19.00
* Unicode form get_master
*
* Bertram Vielsack / Egon Lehmann 24.11.00
* Ausf hrliches Logging nur noch manuell (Parameter LOGALL)
* Kommandoo MOVE auch mehrfach m glich
* Kommandoo MASTER auch mehrfach m glich
* Zeilenendekommentare mit #
* neues Kommando TEXT
*
* SUsanne Decker 22.11.01
* Neues Kommando NO_SIG fuer Signatur HTTP-Archiv
*
* Susanne Decker 30.11.01
* Flag RFC_SRV gesetzt, wenn RFC-Programm sich beim SAP-GW registriert
*
parameter:
  batch  like sy-batch default 'X',
  test   like sy-input default ' ',
  logall like sy-input default ' '.
*
field-symbols: <hex>, <v>.
*
tables: toaar, toaom.
*
data:
  tmp type string,
  dir_path(200),
  cfg_path(200),
  log_path(200),
  log_ar_path(200),
*  DBHOST LIKE TPFYVALUE-VALUE,
  dbhost(200),
  line(200),
  arg1(200), arg2(200), arg3(200), arg4(200), arg5(200), arg6(200),
  rest(200),
  hex type x,
  hex_tab(1),
  len type i,
  max_version like toaar-version,
  master like sy-sysid,
  master_count type i,
  codepage like tcp00-cpcodepage,
*
  begin of data,
    valid       like sy-input,
    master      like sy-input,
    batch       like sy-batch,
    archiv_id   like toav0-archiv_id,
    archiv_text like toasr-objecttext,
    host        like toaar-rpc_host,
    shhost      like toaar-rpc_host,
    rpc         like toaar-rpc_servic,
    file_path(20),                     "TOAAR-FILEDIRECT,
    rfcdest     like rfcdes-rfcdest,
    rfcprog(50),
    rfctext(50),
    RFC_SRV(1),
    protocol      like toaar-protokoll,
    version       like toaar-version,
    patha         like toaar-archivpath,
    pathb         like toaar-basicpath,
    pathsp(70),                        " TOAAR-SPOOLPATH,
    texta(200),
    textb(200),
    lfuxa(100),
    lfnta(100),
    lfntb(100),
    lfuxb(100),
    gwhost(100),
    gwserv(100),
    gwopt(100),
    script(100),
    no_sig(20),
  end of data,
*
  begin of move occurs 1,
    oldarc      like toav0-archiv_id,
    sta1(1), sta2(1), sta3(1),
  end of move,
*
  begin of log occurs 1,
    line(255),
  end of log,
*
  begin of list occurs 1,
    archiv_id like toaar-archiv_id,
  end of list.
*
data:  begin of svlist occurs 1.
        include structure msxxlist.
data:  end of svlist.
*
data: params like pri_params.
*
if sy-batch = 'X'.
  submit zvujrepr_50 to sap-spool
         without spool dynpro
         with repna0   = 'ZBV_AR05'
         with repna1   = 'ZBV_AR50'
         with repna2   = 'ZBV_CR50'
*        with repna3   =
*        with repna4   =
*        with repna5   =
*        with repna6   =
         with mail     = 'N'
         cover text
  '@2U@ (..) ZBV_AR01,_AR02,_AR03,_AR04,_AR50,_CR50'
         dataset expiration 5
         department 'Basis BPT'
         destination 'WD01'
         immediately ' '
         layout 'X_65_80'
         line-count 65
         line-size 80
         new list identification 'X'
         receiver 'Bertram Vielsack'
         sap cover page 'X'
         and return.
*
  call function 'GET_PRINT_PARAMETERS'
    exporting
      mode ='CURRENT'
      no_dialog = 'X'
    importing
      out_parameters = params.
*
  new-page print on no dialog parameters params.
*
endif.
*
write: / '*** protocol: zbv_ar00 ***'.
*
case sy-opsys.
  when 'Windows NT'.
    concatenate
        '\\' 'hs5100.wdf.sap.corp' '/sapspool/'
        'spool_u/ARCHIV' into dir_path in character mode.
  when others.
    concatenate
        '/sapmnt/home2/uk/'
        'spool_u/ARCHIV' into dir_path in character mode.
endcase.
*
*UC HEX = '09'. ASSIGN HEX TO <HEX> TYPE 'C'. HEX_TAB = <HEX>.
*
if sy-saprl ge '300'.
  perform get_master using master master_count.
endif.
*
max_version = '00'.
max_version+2 = sy-saprl(2).
*
call 'C_SAPGPARAM' id 'NAME'  field 'SAPDBHOST'
                   id 'VALUE' field dbhost.
*
*CALL FUNCTION 'SXPG_PROFILE_PARAMETER_GET'
*     EXPORTING
*          PARAMETER_NAME  = 'SAPDBHOST'
*     IMPORTING
*          PARAMETER_VALUE = DBHOST.
*
concatenate dir_path '/log0/' sy-sysid
  into log_path in character mode.
concatenate log_path '_' dbhost into log_path in character mode.
concatenate log_path '.log' into log_path in character mode.
*
concatenate dir_path '/' 'config' into cfg_path in character mode.
*
open dataset cfg_path for input in text mode encoding non-unicode.
if sy-subrc <> 0.
  write: / 'Fehler beim  ffnen'(001), cfg_path intensified, '!'.
  exit.
endif.
*
call function 'SYSTEM_CODEPAGE'
     importing
          codepage = codepage.
*
concatenate 'SY-SYSID='  sy-sysid
  into log-line in character mode.
append log.
concatenate 'SY-HOST='   sy-host
  into log-line in character mode.
append log.
concatenate 'SY-SAPRL='  sy-saprl
  into log-line in character mode.
append log.
concatenate 'SY-BATCH='  sy-batch
  into log-line in character mode.
append log.
concatenate 'BATCH='     batch
  into log-line in character mode.
append log.
concatenate 'COPDEPAGE=' codepage
  into log-line in character mode.
append log.
if master <> space.
  concatenate 'MASTER='  master
    into log-line in character mode.
  append log.
endif.
*
call function 'TH_SERVER_LIST'
     tables
          list           = svlist
     exceptions
          no_server_list = 1
          others         = 2.
loop at svlist.
  concatenate 'SERVER=' svlist-name
    into log-line in character mode.
  concatenate log-line ',' svlist-host
    into log-line in character mode.
  concatenate log-line ',' svlist-serv
    into log-line in character mode.
  tmp = svlist-msgtypes.
  concatenate log-line ','  tmp
    into log-line in character mode.
  tmp = svlist-hostadr.
  concatenate log-line ','  tmp
    into log-line in character mode.
  tmp = svlist-servno.
  concatenate log-line ',' tmp
    into log-line in character mode.
  append log.
endloop.
*
do.
  read dataset cfg_path into line.
  if sy-subrc <> 0.  exit. endif.      " end of file
  check line(1) <> '#'.                " skip comment
*
  if line ca '#'.
    clear line+sy-fdpos.
  endif.
*
  perform replace using hex_tab space line.
  perform replace2 using '(Host)' data-host       line.
  perform replace2 using '(ShHost)' data-shhost   line.
  perform replace2 using '(Sid)'  sy-sysid        line.
  perform replace2 using '(Aid)'  data-archiv_id  line.
  perform replace2 using '(Vers)' data-version    line.
  perform replace2 using '(Prot)' data-protocol   line.
  perform replace2 using '(Dbhost)' dbhost        line.
*
  condense line.
  perform split6 using line changing arg1 arg2 arg3 arg4 arg5 arg6.
  perform split2 using line changing arg1 rest.
  case arg1.
    when 'PROFILE'.
      perform get_profile using arg2.
      perform get_profile using arg3.
      perform get_profile using arg4.
      perform get_profile using arg5.
      perform get_profile using arg6.
    when 'BEGIN'.
      clear data.
      clear move.
      refresh move.
    when 'END'.
      if data-master = '-'.
        data-valid = space.
      endif.
      if data-valid = 'X'.
        perform customize.
      endif.
    when 'SID'.
      if sy-sysid cp arg2 or
         sy-sysid cp arg3 or
         sy-sysid cp arg4 or
         sy-sysid cp arg5 or
         sy-sysid cp arg6.
        data-valid = 'X'.
      endif.
    when 'NOSID'.
      if sy-sysid cp arg2 or
         sy-sysid cp arg3 or
         sy-sysid cp arg4 or
         sy-sysid cp arg5 or
         sy-sysid cp arg6.
        data-valid = space.
      endif.
    when 'NOTNEW'.
      select single * from toaar where archiv_id = data-archiv_id.
      if sy-subrc <> 0.
        data-valid = space.
      endif.
    when 'OPSYS'.
      if not ( sy-opsys cp arg2 or
         sy-opsys cp arg3 or
         sy-opsys cp arg4 or
         sy-opsys cp arg5 or
         sy-opsys cp arg6 ).
        data-valid = space.
      endif.
    when 'MASTER'.
      if data-master is initial.
        data-master = '-'.
      endif.
      if master <> space and
       ( master cp arg2 or
         master cp arg3 or
         master cp arg4 or
         master cp arg5 or
         master cp arg6 ).
        data-master = 'X'.
      endif.
    when 'MOVE'.
      move-oldarc = arg2.
      move-sta1 = arg3.
      move-sta2 = arg4.
      move-sta3 = arg5.
      append move.
    when 'DBHOST'.
      if not ( dbhost cp arg2 or
         dbhost cp arg3 or
         dbhost cp arg4 or
         dbhost cp arg5 or
         dbhost cp arg6 ).
        data-valid = space.
      endif.
    when 'NODBHOST'.
      if dbhost cp arg2 or
         dbhost cp arg3 or
         dbhost cp arg4 or
         dbhost cp arg5 or
         dbhost cp arg6.
        data-valid = space.
      endif.
    when 'REL'.
      if not ( sy-saprl cp arg2 or
         sy-saprl cp arg3 or
         sy-saprl cp arg4 or
         sy-saprl cp arg5 or
         sy-saprl cp arg6 ).
        data-valid = space.
      endif.
    when 'ARCHIV'.
      data-archiv_id = arg2.
      data-host = arg3.
      perform splithost using arg3 data-shhost.
      data-protocol = arg4.
      if arg5 gt max_version.
        data-version = max_version.
      else.
        data-version = arg5.
      endif.
    when 'BATCH'.
      data-batch = 'X'.
    when 'TEXTAR'.
      data-archiv_text = rest.
    when 'RPC'.
      data-rpc = arg2.
    WHEN 'RFC_SRV'.
      DATA-RFC_SRV = ARG2.
    when 'RFC'.
      data-rfcdest = arg2.
      data-rfcprog = arg3.
      data-gwhost  = arg4.
      data-gwserv  = arg5.
      data-gwopt   = arg6.
    when 'SPOOL'.
      data-pathsp = arg2.
    when 'TEXT'.
      data-texta = rest.
      data-textb = rest.
    when 'TEXTA'.
      data-texta = rest.
    when 'TEXTB'.
      data-textb = rest.
    when 'TEXTRFC'.
      data-rfctext = rest.
    when 'FILE'.
      data-file_path = arg2.
    when 'HTTP'.
      data-script = arg2.
    when 'PATH'.
      data-patha = data-pathb = arg2.
      data-lfuxa = data-lfuxb = arg3.
      data-lfnta = data-lfntb = arg4.
    when 'PATHA'.
      data-patha = arg2.
      data-lfuxa = arg3.
      data-lfnta = arg4.
    when 'PATHB'.
      data-pathb = arg2.
      data-lfuxb = arg3.
      data-lfntb = arg4.
    when 'NO_SIG'.
      data-no_sig = arg2.
    when space.
    when others.
      concatenate '# ERROR:' line
        into log-line in character mode.
      append log.
  endcase.
enddo.
*
*
if sy-opsys = 'OS/400'.
  write: / '*** no logging for OS/400'.
  exit.
endif.
*
perform write_log.
*
if logall = 'X'.
  if sy-saprl ge '500'.
    write: / '*** start zbv_ar04'.
    submit zbv_ar05 with dir_path = dir_path with dbhost = dbhost
       and return.
  endif.
endif.
*
*---------------------------------------------------------------------*
*       FORM CUSTOMIZE                                                *
*---------------------------------------------------------------------*
form customize.
*
  if sy-batch = 'X' or batch = 'X'.
    if data-batch = space.
      concatenate
        'AID=' data-archiv_id ' (NO BATCH)'
          into log-line in character mode.
      append log.
      exit.
    endif.
  endif.
*
  if test = 'X'.
    concatenate
      'AID=' data-archiv_id ' (TEST ONLY)'
        into log-line in character mode.
    append log.
    exit.
  endif.
*
  concatenate 'AID=' data-archiv_id into log-line in character mode.
  append log.
*
  list-archiv_id = data-archiv_id.
  append list.
*
*
*
  if sy-saprl ge '500'.
    write: / '*** start zbv_ar50', 'for', data-archiv_id.
    if batch = 'X'.
      submit zbv_ar50
        with archivid  = data-archiv_id
        with arctext   = data-archiv_text
        with host      = data-host
        with lfnta     = data-lfnta
        with lfntb     = data-lfntb
        with lfuxa     = data-lfuxa
        with lfuxb     = data-lfuxb
        with patha     = data-patha
        with pathb     = data-pathb
        with pathf     = data-file_path
        with pathsp    = data-pathsp
        with protocol  = data-protocol
        with rfcdest   = data-rfcdest
        with rfcprog   = data-rfcprog
        with gwhost    = data-gwhost
        with gwserv    = data-gwserv
        with gwopt     = data-gwopt
        with rfctext   = data-rfctext
        with rfc_srv   = data-rfc_srv
        with rpc       = data-rpc
        with script    = data-script
        with texta     = data-texta
        with textb     = data-textb
        with version   = data-version
      and return.
    else.
      submit zbv_ar50
        via selection-screen
        with archivid  = data-archiv_id
        with arctext   = data-archiv_text
        with host      = data-host
        with lfnta     = data-lfnta
        with lfntb     = data-lfntb
        with lfuxa     = data-lfuxa
        with lfuxb     = data-lfuxb
        with patha     = data-patha
        with pathb     = data-pathb
        with pathf     = data-file_path
        with pathsp    = data-pathsp
        with protocol  = data-protocol
        with rfcdest   = data-rfcdest
        with rfcprog   = data-rfcprog
        with gwhost    = data-gwhost
        with gwserv    = data-gwserv
        with gwopt     = data-gwopt
        with rfctext   = data-rfctext
        with rfc_srv   = data-rfc_srv
        with rpc       = data-rpc
        with script    = data-script
        with texta     = data-texta
        with textb     = data-textb
        with version   = data-version
      and return.
    endif.
    write: / '*** start zbv_cr50', 'for', data-archiv_id.
    if batch = 'X'.
      submit zbv_cr50
        with archivid  = data-archiv_id
        with arctext   = data-archiv_text
        with host      = data-host
        with lfnta     = data-lfnta
        with lfntb     = data-lfntb
        with lfuxa     = data-lfuxa
        with lfuxb     = data-lfuxb
        with patha     = data-patha
        with pathb     = data-pathb
        with pathf     = data-file_path
        with pathsp    = data-pathsp
        with protocol  = data-protocol
        with rfcdest   = data-rfcdest
        with rfcprog   = data-rfcprog
        with gwhost    = data-gwhost
        with gwserv    = data-gwserv
        with gwopt     = data-gwopt
        with rfctext   = data-rfctext
        with rfc_srv   = data-rfc_srv
        with rpc       = data-rpc
        with script    = data-script
        with texta     = data-texta
        with textb     = data-textb
        with version   = data-version
        with no_sig    = data-no_sig
      and return.
    else.
      submit zbv_cr50
        via selection-screen
        with archivid  = data-archiv_id
        with arctext   = data-archiv_text
        with host      = data-host
        with lfnta     = data-lfnta
        with lfntb     = data-lfntb
        with lfuxa     = data-lfuxa
        with lfuxb     = data-lfuxb
        with patha     = data-patha
        with pathb     = data-pathb
        with pathf     = data-file_path
        with pathsp    = data-pathsp
        with protocol  = data-protocol
        with rfcdest   = data-rfcdest
        with rfcprog   = data-rfcprog
        with gwhost    = data-gwhost
        with gwserv    = data-gwserv
        with gwopt     = data-gwopt
        with rfctext   = data-rfctext
        with rfc_srv   = data-rfc_srv
        with rpc       = data-rpc
        with script    = data-script
        with texta     = data-texta
        with textb     = data-textb
        with version   = data-version
        with no_sig    = data-no_sig
      and return.
*
    endif.
  else.
    write: / '*** nothing to start', 'for', data-archiv_id.
  endif.
  loop at move.
    write: / '*** start move_connections', 'for',
             move-oldarc, move-sta1, move-sta2, move-sta3.
    perform move_connections.
  endloop.
endform.
*
*---------------------------------------------------------------------*
*       FORM MOVE_CONNECTIONS                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form move_connections.
  data: begin of s_toaom.
          include structure toaom.
  data: end of s_toaom.
  select * from toaom client specified
    where archiv_id like move-oldarc and ar_status like move-sta1.
    s_toaom = toaom.
    if move-sta2 <> '*'.
      delete toaom client specified.
      toaom-ar_status = move-sta2.
      insert toaom client specified.
    endif.
    s_toaom-archiv_id = data-archiv_id.
    if move-sta3 <> '*'. s_toaom-ar_status = move-sta3. endif.
    toaom = s_toaom.
    insert toaom client specified.
  endselect.
endform.
*
*---------------------------------------------------------------------*
*       FORM WRITE_LOG                                                *
*---------------------------------------------------------------------*
form write_log.
  data:
    begin of list2 occurs 1.
          include structure toaar.
  data:
    end of list2.
  select * from toaar into table list2.
  loop at list2.
    read table list with key list2-archiv_id.
    if sy-subrc <> 0.
      write: / '*** no info for', list2-archiv_id.
      concatenate 'AID=' list2-archiv_id ' (NO INFO)'
        into log-line in character mode.
      append log.
    endif.
  endloop.
*
  if sy-opsys = 'OS/400'.
    write: / '*** no logging for OS/400'.
    exit.
  endif.
*
  delete dataset log_path.
  open dataset log_path for output in text mode encoding non-unicode.
  if sy-subrc <> 0.
    write: / 'Fehler beim  ffnen'(001), log_path intensified, '!'.
    exit.
  endif.
  log-line = '#'.
  log-line+2 = sy-repid.
  transfer log to log_path.
  loop at log.
    transfer log to log_path.
  endloop.
  close dataset log_path.
endform.
*
*
*---------------------------------------------------------------------*
*       FORM REPLACE2                                                 *
*---------------------------------------------------------------------*
form replace2 using value(pat) value(rep) line.
  perform replace using pat rep line.
  translate pat to upper case.
  translate rep to upper case.
  perform replace using pat rep line.
  translate pat to lower case.
  translate rep to lower case.
  perform replace using pat rep line.
endform.
*
*---------------------------------------------------------------------*
*       FORM REPLACE                                                  *
*---------------------------------------------------------------------*
form replace using pat rep line.
  check pat <> rep.
  check pat = hex_tab or rep <> space.
  if pat <> space.
    len = strlen( rep ).
    if len = 0. len = 1. endif.
    assign rep(len) to <v>.
    replace pat with <v> into line.
    while sy-subrc = 0.
      replace pat with <v> into line.
    endwhile.
  endif.
endform.
*
*---------------------------------------------------------------------*
*       FORM split6                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VALUE(LINE)                                                   *
*  -->  ARG1                                                          *
*  -->  ARG2                                                          *
*  -->  ARG3                                                          *
*  -->  ARG4                                                          *
*  -->  ARG5                                                          *
*  -->  ARG6                                                          *
*---------------------------------------------------------------------*
form split6
  using
    value(line) type c
  changing
    arg1 type c
    arg2 type c
    arg3 type c
    arg4 type c
    arg5 type c
    arg6 type c.
*
  condense line.
  split line at ' ' into arg1 arg2 arg3 arg4 arg5 arg6.
endform.
*
*---------------------------------------------------------------------*
*       FORM SPLIT6                                                   *
*---------------------------------------------------------------------*
form split6x using line arg1 arg2 arg3 arg4 arg5 arg6.
  data:
    len type i,
    pos type i.
  field-symbols:
    <f> type c.
  describe field line length len in character mode.
  pos = 0.
  arg1 = arg2 = arg3 = arg4 = arg5 = arg6 = space.
*
  check len > 0.
  assign line+pos(len) to <f>.
  if <f> ca ' '.
    if sy-fdpos > 0.
      assign line+pos(sy-fdpos) to <f>.
      arg1 = <f>.
    endif.
    pos = pos + sy-fdpos + 1.
    len = len - sy-fdpos - 1.
  endif.
*
  check len > 0.
  assign line+pos(len) to <f>.
  if <f> ca ' '.
    if sy-fdpos > 0.
      assign line+pos(sy-fdpos) to <f>.
      arg2 = <f>.
    endif.
    pos = pos + sy-fdpos + 1.
    len = len - sy-fdpos.
  endif.
*
  check len > 0.
  assign line+pos(len) to <f>.
  if <f> ca ' '.
    if sy-fdpos > 0.
      assign line+pos(sy-fdpos) to <f>.
      arg3 = <f>.
    endif.
    pos = pos + sy-fdpos + 1.
    len = len - sy-fdpos.
  endif.
*
  check len > 0.
  assign line+pos(len) to <f>.
  if <f> ca ' '.
    if sy-fdpos > 0.
      assign line+pos(sy-fdpos) to <f>.
      arg4 = <f>.
    endif.
    pos = pos + sy-fdpos + 1.
    len = len - sy-fdpos - 1.
  endif.
*
  check len > 0.
  assign line+pos(len) to <f>.
  if <f> ca ' '.
    if sy-fdpos > 0.
      assign line+pos(sy-fdpos) to <f>.
      arg5 = <f>.
    endif.
    pos = pos + sy-fdpos + 1.
    len = len - sy-fdpos - 1.
  endif.
*
  check len > 0.
*
  assign line+pos(len) to <f>.
  arg6 = <f>.
*
endform.
*
*---------------------------------------------------------------------*
*       FORM SPLIT2                                                   *
*---------------------------------------------------------------------*
form split2x using line arg1 rest.
  data:
    len type i,
    pos type i.
  field-symbols:
    <f>.
  describe field line length len in character mode.
  pos = 0.
  arg1 = rest = space.
*
  check len > 0.
  assign line+pos(len) to <f>.
  if <f> ca ' '.
    if sy-fdpos > 0.
      assign line+pos(sy-fdpos) to <f>.
      arg1 = <f>.
    endif.
    pos = pos + sy-fdpos + 1.
    len = len - sy-fdpos - 1.
  endif.
*
  check len > 0.
  assign line+pos(len) to <f>.
  rest = <f>.
endform.
*
*---------------------------------------------------------------------*
*       FORM split2                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  VALUE(LINE)                                                   *
*  -->  ARG1                                                          *
*  -->  ARG2                                                          *
*---------------------------------------------------------------------*
form split2
  using
    value(line) type c
  changing
    arg1 type c
    arg2 type c.
*
  condense line.
  split line at ' ' into arg1 arg2.
endform.
*
*---------------------------------------------------------------------*
*       FORM SPLITHOST                                                *
*---------------------------------------------------------------------*
form splithost
  using line type c
  changing arg1 type c.
*
  data: rest type c.
*
  split line at '.' into arg1 rest.
endform.
*
*
*---------------------------------------------------------------------*
*       FORM GET_PROFILE                                              *
*---------------------------------------------------------------------*
form get_profile using arg.
  data:
    parameter_name(60),                "LIKE TPFET-PARNAME,
    parameter_value(320).              "LIKE TPFYVALUE-VALUE.
*
  check arg <> space.
*
  parameter_name  = arg.
  parameter_value = space.
*
*  CALL FUNCTION 'SXPG_PROFILE_PARAMETER_GET'
*       EXPORTING
*            PARAMETER_NAME  = PARAMETER_NAME
*       IMPORTING
*            PARAMETER_VALUE = PARAMETER_VALUE.
  call 'C_SAPGPARAM' id 'NAME'  field parameter_name
                     id 'VALUE' field parameter_value .
*
  if parameter_value <> space.
    concatenate
      'PROFILE-' arg '=' parameter_value
        into log-line in character mode.
    append log.
  endif.
endform.
*
*---------------------------------------------------------------------*
*       FORM CHECK_TABLE_EXISTS                                       *
*---------------------------------------------------------------------*
form check_table_exists using tabname.
  data: subrc like sy-subrc.
  call function 'DD_EXIST_TABLE'
       exporting
            tabname      = tabname
            status       = 'A'
            ntab         = ' '
       importing
            subrc        = subrc
       exceptions
            wrong_status = 1
            others       = 2.
  sy-subrc = subrc.
endform.
*
*
*---------------------------------------------------------------------*
*       FORM get_master                                               *
*---------------------------------------------------------------------*
form get_master using master count.
  data:
    begin of itab occurs 1,
      sys like sy-sysid,
      systems like sy-sysid,
      datum like sy-datum,
    end of itab,
  subrc like sy-subrc,
  tab(10) value 'ZZCOPYTEST'.
*
  call function 'DD_EXIST_TABLE'
       exporting
            tabname      = 'ZZCOPYTEST'
            status       = 'A'
*           NTAB         = ' '
       importing
            subrc        = subrc
       exceptions
            wrong_status = 1
            others       = 2
            .
  if sy-subrc = 0 and subrc = 0.
    select * from (tab) into corresponding fields of table itab.
    describe table itab lines count.
    sort itab descending by datum.
    read table itab index 2.
    if sy-subrc = 0.
      master = itab-sys.
      if master = space.
        master = itab-systems.
      endif.
    endif.
  endif.
*
endform.
